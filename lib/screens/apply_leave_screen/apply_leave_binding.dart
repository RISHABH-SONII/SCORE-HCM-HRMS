import 'package:get/get.dart';
import 'package:score_hcm/screens/apply_leave_screen/apply_leave_controller.dart';

class ApplyLeaveBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ApplyLeaveController());
  }
}
