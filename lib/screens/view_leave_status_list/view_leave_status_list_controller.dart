import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import 'package:score_hcm/network/response_models/view_leave_status_list_response/view_leave_status_list_response.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;


class ViewLeaveStatusListController extends GetxController{

  LeaveStatusListResponse? leaveStatusListResponse;
  final SecureStorage _secureStorage = SecureStorage();
  RxList leaveStatusList = [].obs;


  @override
  void onInit() {
    super.onInit();
    fetchLeaveStatusList();
  }

  Future<void> fetchLeaveStatusList() async{
    final cookie = await _secureStorage.readSecureData("cookie");
    if(cookie != null || cookie.isEmpty){
      _handleError("Authentication cookie not found");
    }

    DialogHelper.showLoading();

    try{
      final response = await http.get(
        Uri.parse(ApiUrls.viewLeaveStatusAndroid),
        headers: {
          "Cookie": cookie
        },
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if(response.statusCode == 200){
        leaveStatusListResponse = LeaveStatusListResponse.fromJson(json.decode(response.body));
        if(leaveStatusListResponse != null && leaveStatusListResponse!.success == true){
          leaveStatusList.assignAll(leaveStatusListResponse?.leaveRequestList ?? []);
        }
      }else{
        _handleError("Failed to load leave status data: HTTP ${response.statusCode}");
        return;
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
}