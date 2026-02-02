class ApiEndpoints {
  // ⚠️ Mets ton URL Laravel ici
  static const String baseUrl = "http://192.168.0.18:8000/api";

  // Auth
  static const String register = "/register";
  static const String login = "/login";
  static const String logout = "/logout";
  static const String me = "/me";

  // Password reset (adapte selon tes routes Laravel)
  static const String forgotPassword = "/forgot-password";
  static const String verifyCode = "/verify-code";
  static const String resetPassword = "/reset-password";

  // Tasks
  static const String tasks = "/tasks";
}
