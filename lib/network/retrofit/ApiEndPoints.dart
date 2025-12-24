class ApiUrls {
  //Base URL
  static const String baseUrl = "https://www.scorehcm.com";

  //Static URLs
  static const String markAttendance =
      "$baseUrl/company/markattendanceAndroid.html";
  static const String fetchApproverList =
      "$baseUrl/company/approverlistandroid.html";
  static const String applayForLeaveAndroid =
      "$baseUrl/company/applayForLeaveAndroid.html";
  static const String leaveInfoAndroid =
      "$baseUrl/company/leaveInfoAndroid.html";
  static const String saveLeaveRequestAndroid =
      "$baseUrl/company/saveLeaveRequestAndroid.html";
  static const String requestForAttendanceRegularization =
      "$baseUrl/company/saveAttendanceRequest4.html";
  static const String changeInOutTimeRequest =
      "$baseUrl/company/saveChangeTimeRequestAndroid.html";
  static const String registerFaceIdRequest =
      "$baseUrl/company/registerFacialId.html";
  static const String viewLeaveStatusAndroid =
      "$baseUrl/company/viewLeaveStatusAndroid.html";
  static const String showLeaveBalanceAndroid =
      "$baseUrl/company/showLeaveBalanceAndroid.html";
  static const String punchOut = "$baseUrl/company/punchOutTimeAndroid.html";
  static const String logOut = "$baseUrl/logoutAndroid.html";

  //admin access api's
  static const String attendanceListForApprover =
      "$baseUrl/company/manageAttendanceRequestAndroid.html";
  static const String rejectAttendanceRequestAndroid =
      "$baseUrl/company/rejectAttendanceRequestAndroid.html";
  static const String approveMultipleAttendanceRequest =
      "$baseUrl/company/approveMultipleAttendanceRequestAndroid.html";
  static const String rejectMultipleAttendanceRequestAndroid =
      "$baseUrl/company/rejectMultipleAttendanceRequestAndroid.html";

  static const String approveMultipleLeaveRequest =
      "$baseUrl/company/approveMultipleLeaveRequestAndroid.html";

  static const String rejectLeaveRequestAndroid =
      "$baseUrl/company/rejectLeaveRequestAndroid.html";

  static const String rejectMultipleLeaveRequestAndroid =
      "$baseUrl/company/rejectMultipleLeaveRequestAndroid.html";

  //Get the the list of changeAttendance Request
  static const String attendanceChangeRequestListForApprover =
      "$baseUrl/company/manageAttendanceChangeRequestAndroid.html";

  //approve multiple changeAttendance Request
  static const String approveMultipleAttendanceChangeRequest =
      "$baseUrl/company/approveMultipleChangeAttendanceRequestAndroid.html";

  //reject multiple changeAttendance Request
  static const String rejectMultipleAttendanceChangeRequest =
      "$baseUrl/company/rejectMultipleChangeRequestAndroid.html";

  static const String rejectSingleAttendanceChangeRequest =
      "$baseUrl/company/rejectChangeAttendanceRequestAndroid.html";


  // Dynamic URLs
  static String login(String username, String password, String companyCode) =>
      "$baseUrl/login.html?uname=$username&pwd=$password&loginCompanycode=$companyCode";

  static String approveAttendanceRequestAndroid(String id) =>
      "$baseUrl/company/approveAttendanceRequestAndroid.html?id=$id";

  static String approveLeaveRequestAndroid(String leaveId, String reason) =>
      "$baseUrl/company/approveLeaveRequestAndroid.html?leaveId=$leaveId&reason=$reason";

  static String getLeaveRequestListAndroid(int employeeId) =>
      "$baseUrl/company/getLeaveRequestListAndroid.html?employeeId=$employeeId";

  static String attendnaceHistoryAndroid(String fromDate, String toDate) =>
      "$baseUrl/company/attendnaceHistoryAndroid.html?fromDate=$fromDate&toDate=$toDate";

  static String attendanceOutFencingHistory(String employeeId, String date) =>
      "$baseUrl/company/attendanceOutFencingHistoryAndroid.html?employeeId=$employeeId&date=$date";

  static String approveSingleAttendanceChangeRequest(String employeeId) =>
      "$baseUrl/company/approveChangeAttendanceRequestAndroid.html?id=$employeeId";

// static String approveLeaveRequestAndroid(String leaveId,String reason) => "$baseUrl/company/approveAttendanceRequestAndroid.html?leaveId=$leaveId&reason=$reason";
}
