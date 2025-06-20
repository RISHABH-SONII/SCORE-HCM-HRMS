class ApiUrls {

  //Base URL
  static const String baseUrl = "https://www.scorehcm.com";

  //Static URLs
  static const String markAttendance = "$baseUrl/company/markattendanceAndroid.html";
  static const String fetchApproverList = "$baseUrl/company/approverlistandroid.html";
  static const String applayForLeaveAndroid = "$baseUrl/company/applayForLeaveAndroid.html";
  static const String leaveInfoAndroid = "$baseUrl/company/leaveInfoAndroid.html";
  static const String saveLeaveRequestAndroid = "$baseUrl/company/saveLeaveRequestAndroid.html";
  static const String requestForAttendanceRegularization = "$baseUrl/company/saveAttendanceRequest4.html";
  static const String changeInOutTimeRequest = "$baseUrl/company/saveChangeTimeRequestAndroid.html";

  // Dynamic URLs
  static String login(String username, String password, String companyCode) =>
      "$baseUrl/login.html?uname=$username&pwd=$password&loginCompanycode=$companyCode";
}