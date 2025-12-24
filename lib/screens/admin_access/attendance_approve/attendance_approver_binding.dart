import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/attendance_approve/attendance_approve_controller.dart';

class AttendanceApproverBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> AttendanceApproveController());
  }
}