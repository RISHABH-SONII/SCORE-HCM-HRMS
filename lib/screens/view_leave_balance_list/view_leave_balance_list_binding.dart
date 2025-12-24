import 'package:get/get.dart';
import 'package:score_hcm/screens/view_leave_balance_list/view_leave_balance_list_controller.dart';

class ViewLeaveBalanceListBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ViewLeaveBalanceListController());
  }
}