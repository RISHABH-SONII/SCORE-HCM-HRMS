import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/leave_list_for_approver/leave_list_for_approver_controller.dart';

class LeaveListForApproverBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => LeaveListForApproverController());
  }
}