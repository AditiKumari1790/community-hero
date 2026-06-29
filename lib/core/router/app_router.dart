import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/signup_screen.dart';
import '../../presentation/screens/main/main_shell.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/map/map_screen.dart';
import '../../presentation/screens/report/report_issue_screen.dart';
import '../../presentation/screens/issue/issue_detail_screen.dart';
import '../../presentation/screens/leaderboard/leaderboard_screen.dart';
import '../../presentation/screens/rewards/rewards_screen.dart';
import '../../presentation/screens/community/community_screen.dart';
import '../../presentation/screens/notifications/notifications_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/settings/settings_screen.dart';
import '../../presentation/screens/admin/admin_dashboard_screen.dart';
import '../../presentation/screens/volunteer/volunteer_dashboard_screen.dart';
import '../../presentation/screens/ai/ai_assistant_screen.dart';
import '../../presentation/screens/impact/impact_dashboard_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const map = '/map';
  static const report = '/report';
  static const issueDetail = '/issue/:id';
  static const leaderboard = '/leaderboard';
  static const rewards = '/rewards';
  static const community = '/community';
  static const notifications = '/notifications';
  static const profile = '/profile';
  static const settings = '/settings';
  static const admin = '/admin';
  static const volunteer = '/volunteer';
  static const aiAssistant = '/ai-assistant';
  static const impact = '/impact';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, __) => const SplashScreen()),
      GoRoute(path: AppRoutes.onboarding, builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: AppRoutes.login, builder: (_, __) => const LoginScreen()),
      GoRoute(path: AppRoutes.signup, builder: (_, __) => const SignupScreen()),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(path: AppRoutes.home, builder: (_, __) => const HomeScreen()),
          GoRoute(path: AppRoutes.map, builder: (_, __) => const MapScreen()),
          GoRoute(path: AppRoutes.community, builder: (_, __) => const CommunityScreen()),
          GoRoute(path: AppRoutes.rewards, builder: (_, __) => const RewardsScreen()),
          GoRoute(path: AppRoutes.profile, builder: (_, __) => const ProfileScreen()),
        ],
      ),
      GoRoute(path: AppRoutes.report, builder: (_, __) => const ReportIssueScreen()),
      GoRoute(
        path: AppRoutes.issueDetail,
        builder: (context, state) => IssueDetailScreen(issueId: state.pathParameters['id']!),
      ),
      GoRoute(path: AppRoutes.leaderboard, builder: (_, __) => const LeaderboardScreen()),
      GoRoute(path: AppRoutes.notifications, builder: (_, __) => const NotificationsScreen()),
      GoRoute(path: AppRoutes.settings, builder: (_, __) => const SettingsScreen()),
      GoRoute(path: AppRoutes.admin, builder: (_, __) => const AdminDashboardScreen()),
      GoRoute(path: AppRoutes.volunteer, builder: (_, __) => const VolunteerDashboardScreen()),
      GoRoute(path: AppRoutes.aiAssistant, builder: (_, __) => const AiAssistantScreen()),
      GoRoute(path: AppRoutes.impact, builder: (_, __) => const ImpactDashboardScreen()),
    ],
  );
});
