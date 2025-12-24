import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/leave_approve/leave_approve_controller.dart';

class LeaveApproveBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => LeaveApproveController());
  }
}