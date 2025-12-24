import 'package:get/get.dart';
import 'package:score_hcm/screens/forgot_password_screen/controller/forgot_password_controller.dart';

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ForgotPasswordController());
  }
}
