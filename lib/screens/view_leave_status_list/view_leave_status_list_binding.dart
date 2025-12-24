import 'package:get/get.dart';
import 'package:score_hcm/screens/view_leave_status_list/view_leave_status_list_controller.dart';

class ViewLeaveStatusBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ViewLeaveStatusListController());
  }
}