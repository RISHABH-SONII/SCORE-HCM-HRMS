import 'package:get/get.dart';
import 'package:score_hcm/routes/routes.dart';
import 'package:score_hcm/screens/apply_leave_screen/apply_leave_binding.dart';
import 'package:score_hcm/screens/apply_leave_screen/apply_leave_screen.dart';
import 'package:score_hcm/screens/attendance_relgularization/binding/attendance_regularization_binding.dart';
import 'package:score_hcm/screens/attendance_relgularization/screen/attendance_regularization_screen.dart';
import 'package:score_hcm/screens/forgot_password_screen/binding/forgot_password_binding.dart';
import 'package:score_hcm/screens/forgot_password_screen/view/forgot_password_screen.dart';
import 'package:score_hcm/screens/home_screen/binding/home_binding.dart';
import 'package:score_hcm/screens/home_screen/view/home_view.dart';
import 'package:score_hcm/screens/log_in_screen/binding/login_binding.dart';

import '../screens/change_inTime_outTime/binding/change_inTime_outTime_binding.dart';
import '../screens/change_inTime_outTime/screen/change_inTime_outTime_screen.dart';
import '../screens/log_in_screen/view/login_screen.dart';

class AppPages {
  static const initialRoute = Routes.login;
  static final routes = [
    GetPage(name: Routes.login, page: () => LoginScreen(), binding: LoginBinding()),
    GetPage(name: Routes.homeScreen, page: () => HomeView(), binding: HomeBinding()),
    GetPage(name: Routes.forgetPass, page: () => const ForgotPasswordScreen(), binding: ForgotPasswordBinding()),
    GetPage(name: Routes.applyLeave, page: () => ApplyLeaveScreen(), binding: ApplyLeaveBinding()),
    GetPage(name: Routes.attendanceRegularization, page: () => AttendanceRegularizationScreen(), binding: AttendanceRegularizationBinding()),
    GetPage(name: Routes.changeInTimeOutTime, page: () => ChangeInTimeOutTimeScreen(), binding: ChangeInTimeOutTimeBinding()),
  ];
}
