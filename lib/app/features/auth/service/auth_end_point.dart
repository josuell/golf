class AuthEndPoint {
  static String signup = '/api/user/register';
  static String signin = '/api/login_check';
  static String googleSignin = '/api/user/google/sign';
  static String appleSignin = '/api/user/apple/sign';
  static String sendMailToReset = '/password/forgot';
  static String resetPassword = '/api/user/reset/password';
  static String changePassword = '/api/user/password/update';
  static String deleteFirebaseToken = '/api/user/delete/firebase/token';
}
