import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/attendance_approve/outfencing_record/outfencing_record_controller.dart';

class OutFencingRecordBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => OutFencingRecordController());
  }
}