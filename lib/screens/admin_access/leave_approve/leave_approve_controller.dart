import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class LeaveApproveController extends GetxController{
  late final Map<String, dynamic> fetchedJson;

  TextEditingController leaveRequestIdController = TextEditingController();
  TextEditingController employeeNameController = TextEditingController();
  TextEditingController employeeIdController = TextEditingController();
  TextEditingController employeeNoController = TextEditingController();
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();


  TextEditingController reasonController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  TextEditingController approveReasonController = TextEditingController();
  TextEditingController rejectReasonController = TextEditingController();

  @override
  void onInit() async{
    super.onInit();
    fetchedJson = await Get.arguments;
    await assigner();
  }

  Future<void> assigner() async{
    leaveRequestIdController.text = fetchedJson["leaveId"].toString();
    employeeNameController.text = fetchedJson["employeeName"];
    employeeIdController.text = fetchedJson["employeeId"].toString();
    employeeNoController.text = fetchedJson["employeeNo"];

    fromDateController.text = _formatDate(fetchedJson["leaveFromDate"].toString());
    toDateController.text = _formatDate(fetchedJson["leaveToDate"].toString());

    reasonController.text = fetchedJson["reasonForLeave"];
    descriptionController.text = fetchedJson["description"];

  }

  String _formatDate(dynamic date) {
    try {
      if (date is int) {
        return DateFormat('dd/MM/yy')
            .format(DateTime.fromMillisecondsSinceEpoch(date));
      } else if (date is String && RegExp(r'^\d+$').hasMatch(date)) {
        // In case timestamp comes as string
        return DateFormat('dd/MM/yy')
            .format(DateTime.fromMillisecondsSinceEpoch(int.parse(date)));
      } else {
        return DateFormat('dd/MM/yy').format(DateTime.parse(date));
      }
    } catch (e) {
      debugPrint('Date parsing failed for: $date -> $e');
      return '';
    }
  }

}