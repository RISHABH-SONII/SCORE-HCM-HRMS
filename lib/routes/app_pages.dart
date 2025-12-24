import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/approve_attendance_change_time/request/approve_attendance_change_time_binding.dart';
import 'package:score_hcm/screens/admin_access/approve_attendance_change_time/request/approve_attendance_change_time_screen.dart';
import 'package:score_hcm/screens/admin_access/approve_attendance_change_time/requestList/approve_attendance_change_time_list_binding.dart';
import 'package:score_hcm/screens/admin_access/approve_attendance_change_time/requestList/approve_attendance_change_time_list_screen.dart';
import 'package:score_hcm/screens/admin_access/attendance_approve/attendance_approve_screen.dart';
import 'package:score_hcm/screens/admin_access/attendance_approve/attendance_approver_binding.dart';
import 'package:score_hcm/screens/admin_access/attendance_approve/outfencing_record/outfencing_record_binding.dart';
import 'package:score_hcm/screens/admin_access/attendance_approve/outfencing_record/outfencing_record_screen.dart';
import 'package:score_hcm/screens/admin_access/attendance_list_for_approver/attendance_list_for_approver_binding.dart';
import 'package:score_hcm/screens/admin_access/attendance_list_for_approver/attendance_list_for_approver_screen.dart';
import 'package:score_hcm/screens/admin_access/leave_approve/leave_approve_binding.dart';
import 'package:score_hcm/screens/admin_access/leave_approve/leave_approve_screen.dart';
import 'package:score_hcm/screens/admin_access/leave_list_for_approver/leave_list_for_approver_binding.dart';
import 'package:score_hcm/screens/admin_access/leave_list_for_approver/leave_list_for_approver_screen.dart';
import 'package:score_hcm/screens/apply_leave_screen/apply_leave_binding.dart';
import 'package:score_hcm/screens/apply_leave_screen/apply_leave_screen.dart';
import 'package:score_hcm/screens/attendance_relgularization/binding/attendance_regularization_binding.dart';
import 'package:score_hcm/screens/attendance_relgularization/screen/attendance_regularization_screen.dart';
import 'package:score_hcm/screens/change_inTime_outTime/binding/change_inTime_outTime_binding.dart';
import 'package:score_hcm/screens/change_inTime_outTime/screen/change_inTime_outTime_screen.dart';
import 'package:score_hcm/screens/forgot_password_screen/binding/forgot_password_binding.dart';
import 'package:score_hcm/screens/forgot_password_screen/view/forgot_password_screen.dart';
import 'package:score_hcm/screens/home_screen/binding/home_binding.dart';
import 'package:score_hcm/screens/home_screen/view/home_view.dart';
import 'package:score_hcm/screens/log_in_screen/binding/login_binding.dart';
import 'package:score_hcm/screens/log_in_screen/view/login_screen.dart';
import 'package:score_hcm/screens/view_attendance_history_list/view_attendance_history_list_binding.dart';
import 'package:score_hcm/screens/view_attendance_history_list/view_attendance_history_list_screen.dart';
import 'package:score_hcm/screens/view_leave_balance_list/view_leave_balance_list_binding.dart';
import 'package:score_hcm/screens/view_leave_balance_list/view_leave_balance_list_screen.dart';
import 'package:score_hcm/screens/view_leave_status_list/view_leave_status_list_binding.dart';
import 'package:score_hcm/screens/view_leave_status_list/view_leave_status_list_screen.dart';



part './routes.dart';

abstract class AppPages {
  static var initialRoute = Routes.login;
  static final routes = [
    GetPage(name: Routes.login, page: () => LoginScreen(), binding: LoginBinding()),
    GetPage(name: Routes.homeScreen, page: () => HomeView(), binding: HomeBinding()),
    GetPage(name: Routes.forgetPass, page: () => const ForgotPasswordScreen(), binding: ForgotPasswordBinding()),
    GetPage(name: Routes.applyLeave, page: () => ApplyLeaveScreen(), binding: ApplyLeaveBinding()),
    GetPage(name: Routes.attendanceRegularization, page: () => AttendanceRegularizationScreen(), binding: AttendanceRegularizationBinding()),
    GetPage(name: Routes.changeInTimeOutTime, page: () => ChangeInTimeOutTimeScreen(), binding: ChangeInTimeOutTimeBinding()),
    GetPage(name: Routes.approveAttendanceChangeRequestList, page: () => ApproveAttendanceChangeTimeListScreen(), binding: ApproveAttendanceChangeTimeListBinding()),
    GetPage(name: Routes.approveAttendanceChangeRequest, page: () => ApproveAttendanceChangeTimeScreen(), binding: ApproveAttendanceChangeTimeBinding()),
    GetPage(name: Routes.approveAttendanceList, page: () => AttendanceListForApproverScreen(), binding: AttendanceListForApproverBinding()),
    GetPage(name: Routes.approveAttendance, page: () => AttendanceApproveScreen(), binding: AttendanceApproverBinding()),
    GetPage(name: Routes.outFencingRecord, page: () => OutFencingRecordScreen(), binding: OutFencingRecordBinding()),
    GetPage(name: Routes.approveLeaveList, page: () => LeaveListForApproverScreen(), binding: LeaveListForApproverBinding()),
    GetPage(name: Routes.approveLeave, page: () => LeaveApproveScreen(), binding: LeaveApproveBinding()),
    GetPage(name: Routes.leaveStatus, page: () => ViewLeaveStatusScreen(), binding: ViewLeaveStatusBinding()),
    GetPage(name: Routes.leaveBalance, page: () => ViewLeaveBalanceListScreen(), binding: ViewLeaveBalanceListBinding()),
    GetPage(name: Routes.attendanceHistory, page: () => ViewAttendanceHistoryListScreen(), binding: ViewAttendanceHistoryListBinding()),
  ];
}
