const { onCall, HttpsError } = require('firebase-functions/v2/https');
const { onDocumentCreated } = require('firebase-functions/v2/firestore');
const { initializeApp } = require('firebase-admin/app');
const { getFirestore, FieldValue } = require('firebase-admin/firestore');
const { getMessaging } = require('firebase-admin/messaging');

initializeApp();
const db = getFirestore();

/**
 * POST /createIssue (callable)
 * Creates a new issue and triggers AI processing pipeline.
 */
exports.createIssue = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError('unauthenticated', 'Authentication required');
  }

  const { title, description, category, latitude, longitude, address, mediaUrls } = request.data;

  if (!title || !description || !category) {
    throw new HttpsError('invalid-argument', 'Missing required fields');
  }

  const issueRef = db.collection('issues').doc();
  const issue = {
    id: issueRef.id,
    title,
    description,
    category,
    latitude: latitude || 0,
    longitude: longitude || 0,
    address: address || '',
    reporterId: request.auth.uid,
    status: 'reported',
    imageUrls: mediaUrls || [],
    voteCount: 0,
    commentCount: 0,
    createdAt: FieldValue.serverTimestamp(),
    updatedAt: FieldValue.serverTimestamp(),
    timeline: [{ status: 'reported', timestamp: FieldValue.serverTimestamp() }],
  };

  await issueRef.set(issue);
  return { issueId: issueRef.id, status: 'reported' };
});

/**
 * Triggered when issue is created — runs AI processing stub.
 */
exports.processIssueWithAi = onDocumentCreated('issues/{issueId}', async (event) => {
  const snap = event.data;
  if (!snap) return;

  const data = snap.data();
  const aiResult = {
    category: data.category,
    confidence: 0.89,
    priority: 'medium',
    department: 'Public Works',
    riskScore: 55,
    spamScore: 0.05,
    isDuplicate: false,
    processedAt: FieldValue.serverTimestamp(),
  };

  await snap.ref.update({
    aiAnalysis: aiResult,
    status: 'ai_verified',
    'timeline': FieldValue.arrayUnion({
      status: 'ai_verified',
      timestamp: new Date().toISOString(),
      note: 'AI verification complete',
    }),
  });
});

/**
 * POST /sendNotification (callable)
 * Sends FCM notification to user.
 */
exports.sendNotification = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError('unauthenticated', 'Authentication required');
  }

  const { userId, title, body, type } = request.data;

  const userDoc = await db.collection('users').doc(userId).get();
  const fcmToken = userDoc.data()?.fcmToken;
  if (!fcmToken) {
    throw new HttpsError('not-found', 'FCM token not found');
  }

  await getMessaging().send({
    token: fcmToken,
    notification: { title, body },
    data: { type: type || 'general' },
  });

  await db.collection('notifications').add({
    userId,
    title,
    body,
    type: type || 'general',
    isRead: false,
    createdAt: FieldValue.serverTimestamp(),
  });

  return { success: true };
});

/**
 * POST /assignWorker (callable) — Admin only
 */
exports.assignWorker = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError('unauthenticated', 'Authentication required');
  }

  const adminDoc = await db.collection('users').doc(request.auth.uid).get();
  if (adminDoc.data()?.role !== 'admin') {
    throw new HttpsError('permission-denied', 'Admin access required');
  }

  const { issueId, workerId, departmentId, eta } = request.data;
  const issueRef = db.collection('issues').doc(issueId);

  await issueRef.update({
    workerId,
    departmentId,
    eta: eta ? new Date(eta) : null,
    status: 'worker_assigned',
    updatedAt: FieldValue.serverTimestamp(),
    'timeline': FieldValue.arrayUnion({
      status: 'worker_assigned',
      timestamp: new Date().toISOString(),
      note: `Worker ${workerId} assigned`,
    }),
  });

  return { success: true, issueId };
});
