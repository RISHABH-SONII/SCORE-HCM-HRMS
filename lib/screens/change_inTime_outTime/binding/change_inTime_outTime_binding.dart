import 'package:get/get.dart';
import 'package:score_hcm/screens/change_inTime_outTime/controller/change_inTime_outTime_controller.dart';

class ChangeInTimeOutTimeBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ChangeInTimeOutTimeController());
  }
}