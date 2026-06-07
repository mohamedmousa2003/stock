class EndPointConst {
  static const String baseUrl ="http://10.0.2.2:8000";
  static const String predict="$baseUrl/predict";
  static const String lastFive="$baseUrl/last5";
  static const String lastTwentyHistory="$baseUrl/history";

}


class ApiEndPoints {
  static const String baseUrl = "https://exam.elevateegy.com/api/v1";
  static const String login = "/auth/signin";
  static const String register = "/auth/signup";
  static const String enterEmail = '/auth/forgotPassword';
  static const String verifyOtp = '/auth/verifyResetCode';
  static const String getNewPassword = '/auth/resetPassword';
  static const String getAllSubjects = '/subjects';
  static const String getProfileData = '/auth/profileData';
  static const String getEditProfile = '/auth/editProfile';
  static const String changePassword = '/auth/changePassword';
  static const String editProfile = '/auth/editProfile';
  static const String getUserData = '/auth/profileData';
}

class ApiEndPointsTime {
  static const String baseUrl = "https://www.alphavantage.co";
  static const String times = "$baseUrl/query";
}