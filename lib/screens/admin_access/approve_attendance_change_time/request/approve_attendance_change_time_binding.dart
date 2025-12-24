import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/approve_attendance_change_time/request/approve_attendance_change_time_controller.dart';

class ApproveAttendanceChangeTimeBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>ApproveAttendanceChangeTimeController());
  }
}