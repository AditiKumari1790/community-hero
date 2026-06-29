import 'package:flutter/material.dart';

enum IssueCategory {
  roadDamage('Road Damage', Color(0xFF795548)),
  streetlights('Streetlights', Color(0xFFFFEB3B)),
  garbage('Garbage', Color(0xFF607D8B)),
  waterLeakage('Water Leakage', Color(0xFF2196F3)),
  electricity('Electricity', Color(0xFFFF9800)),
  trees('Trees', Color(0xFF4CAF50)),
  drainage('Drainage', Color(0xFF009688)),
  traffic('Traffic', Color(0xFFE91E63)),
  illegalDumping('Illegal Dumping', Color(0xFF9C27B0)),
  animals('Animals', Color(0xFF8D6E63)),
  flooding('Flooding', Color(0xFF03A9F4)),
  construction('Construction', Color(0xFFFF5722)),
  healthcare('Healthcare', Color(0xFFF44336)),
  others('Others', Color(0xFF9E9E9E));

  const IssueCategory(this.label, this.markerColor);
  final String label;
  final Color markerColor;
}

enum IssueStatus {
  reported('Reported', 0),
  aiVerified('AI Verified', 1),
  communityVerified('Community Verified', 2),
  authorityAccepted('Authority Accepted', 3),
  workerAssigned('Worker Assigned', 4),
  inProgress('In Progress', 5),
  inspection('Inspection', 6),
  resolved('Resolved', 7),
  closed('Closed', 8),
  rejected('Rejected', -1);

  const IssueStatus(this.label, this.order);
  final String label;
  final int order;
}

enum UserRole {
  guest('Guest'),
  citizen('Citizen'),
  volunteer('Volunteer'),
  worker('Worker'),
  admin('Admin');

  const UserRole(this.label);
  final String label;
}

enum HeroRank {
  newcomer('Newcomer', 0),
  helper('Community Helper', 100),
  volunteer('Volunteer Rank', 500),
  champion('Community Champion', 1500),
  hero('City Hero', 5000);

  const HeroRank(this.label, this.minXp);
  final String label;
  final int minXp;
}
