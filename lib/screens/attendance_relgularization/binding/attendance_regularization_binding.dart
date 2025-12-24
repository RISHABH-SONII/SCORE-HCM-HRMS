import 'package:get/get.dart';
import 'package:score_hcm/screens/attendance_relgularization/controller/attendance_regularization_controller.dart';

class AttendanceRegularizationBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => AttendanceRegularizationController());
  }
}