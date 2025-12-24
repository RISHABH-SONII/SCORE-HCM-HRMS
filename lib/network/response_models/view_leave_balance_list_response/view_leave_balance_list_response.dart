import 'package:json_annotation/json_annotation.dart';
part 'view_leave_balance_list_response.g.dart';

@JsonSerializable()
class LeaveBalanceListResponse {
  List<LeaveBalanceData>? leaveBalanceData;
  bool? success;

  LeaveBalanceListResponse({this.leaveBalanceData, this.success});

  factory LeaveBalanceListResponse.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveBalanceListResponseToJson(this);
}

@JsonSerializable()
class LeaveBalanceData {
  String? leaveTaken;
  String? openingBalance;
  String? leaveBalance;
  String? leaveType;
  String? leaveCredited;
  String? maxLeaveAllowedPerYear;

  LeaveBalanceData(
      {this.leaveTaken,
        this.openingBalance,
        this.leaveBalance,
        this.leaveType,
        this.leaveCredited,
        this.maxLeaveAllowedPerYear});

  factory LeaveBalanceData.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceDataFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveBalanceDataToJson(this);
}