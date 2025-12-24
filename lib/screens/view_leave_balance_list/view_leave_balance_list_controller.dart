import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/response_models/view_leave_balance_list_response/view_leave_balance_list_response.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;


class ViewLeaveBalanceListController extends GetxController{

  LeaveBalanceListResponse? leaveBalanceListResponse;
  final SecureStorage _secureStorage = SecureStorage();
  RxList leaveBalanceList = [].obs;


  @override
  void onInit() {
    super.onInit();
    fetchLeaveBalanceList();
  }

  Future<void> fetchLeaveBalanceList() async{
    final cookie = await _secureStorage.readSecureData("cookie");
    if(cookie == null || cookie.isEmpty){
      _handleError("Authentication cookie not found");
    }

    DialogHelper.showLoading();

    try{
      final response = await http.get(
        Uri.parse(ApiUrls.showLeaveBalanceAndroid),
        headers: {
          "Cookie": cookie
        },
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if(response.statusCode != 200){
        _handleError("Failed to fetch leave balance: HTTP ${response.statusCode}");
        return;
      }

      leaveBalanceListResponse = LeaveBalanceListResponse.fromJson(json.decode(response.body));
      if(leaveBalanceListResponse != null && leaveBalanceListResponse!.success == true){
        leaveBalanceList.assignAll(leaveBalanceListResponse?.leaveBalanceData ?? []);
      }

    }on TimeoutException{
      await _handleError("Request timed out");
    }on http.ClientException catch(e){
      await _handleError("Network error: ${e.message}");
    }on FormatException{
      await _handleError("Invalid server response");
    }catch(e){
      _handleError("Something went wrong : ${e.toString()}");
    }
  }

  Future<void> _handleError(String error) async{
    if(Get.isDialogOpen == true){
      DialogHelper.dismissDialog();
    }
    SnackbarHelper.showSnackbar(title: "Failed", message: error);
  }

  String formatDate(String? timestamp) {
    if (timestamp == null) return '-';
    try {
      final date = DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp));
      return DateFormat('dd MMM yyyy').format(date);
    } catch (e) {
      return '-';
    }
  }
}