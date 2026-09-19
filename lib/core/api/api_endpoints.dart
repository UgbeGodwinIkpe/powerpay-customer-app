class ApiEndpoints {
  static const String baseUrl = "http://localhost:5000/api";

  static const login = "/auth/login";

  static const activate = "/auth/activate-account";

  static const verifyOtp = "/auth/verify-otp";
  static const creatPassword="/auth/create-password";
  static const forgotPassword = "/auth/forgot-password";
  static const resetPassword = "/auth/reset-password";

  static const me = "/auth/me";
  static const activateAccount ="/auth/activate-account";

  static const String dashboard = "/dashboard";
  static const initializePayment = "/payments/initialize";
  static const verifyPayment = "/payments/verify";
  static const bills = "/bills";
}