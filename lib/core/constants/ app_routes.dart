// no magic strings or numbers anywhere
// lib/core/constants/app_routes.dart
class AppRoutes {
  AppRoutes._();

  static const String splash      = '/';
  static const String login       = '/login';
  static const String register    = '/register';
  static const String dashboard   = '/dashboard';
  static const String courses     = '/courses';
  static const String courseDetail = '/courses/:id';
  static const String booking     = '/booking';
  static const String progress    = '/progress';
  static const String certificate = '/certificate';
  static const String notifications = '/notifications';

  // Mentor
  static const String mentorDashboard = '/mentor';
  static const String slotManagement  = '/mentor/slots';
  static const String reviewScreen    = '/mentor/review';

  // Admin
  static const String adminDashboard  = '/admin';
  static const String userManagement  = '/admin/users';
  static const String analytics       = '/admin/analytics';
  static const String courseApproval  = '/admin/courses';
}