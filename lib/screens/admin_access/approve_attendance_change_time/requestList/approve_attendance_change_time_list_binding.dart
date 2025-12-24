import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/approve_attendance_change_time/requestList/approve_attendance_change_time_list_controller.dart';

class ApproveAttendanceChangeTimeListBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ApproveAttendanceChangeTimeListController());
  }
}
