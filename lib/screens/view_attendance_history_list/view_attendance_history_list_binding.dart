import 'package:get/get.dart';
import 'package:score_hcm/screens/view_attendance_history_list/view_attendance_history_list_controller.dart';

class ViewAttendanceHistoryListBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ViewAttendanceHistoryListController());
  }
}