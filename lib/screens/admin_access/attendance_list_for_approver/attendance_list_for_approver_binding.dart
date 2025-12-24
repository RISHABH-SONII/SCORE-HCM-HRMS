import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/attendance_list_for_approver/attendance_list_for_approver_controller.dart';

class AttendanceListForApproverBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => AttendanceListForApproverController());
  }
}