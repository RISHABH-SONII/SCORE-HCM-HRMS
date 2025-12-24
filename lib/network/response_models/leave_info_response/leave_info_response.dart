import 'package:json_annotation/json_annotation.dart';
part 'leave_info_response.g.dart';
@JsonSerializable()
class LeaveInfoResponse {
  String? message;
  LeaveData? data;
  bool? success;

  LeaveInfoResponse({this.message, this.data, this.success});
  factory LeaveInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$LeaveInfoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveInfoResponseToJson(this);
}
@JsonSerializable()
class LeaveData {
  String? paymentType;
  String? leaveBalance;
  int? maximumLeaveYear;
  int? numberOfLeaveDays;

  LeaveData(
      {this.paymentType,
        this.leaveBalance,
        this.maximumLeaveYear,
        this.numberOfLeaveDays});
  factory LeaveData.fromJson(Map<String, dynamic> json) =>
      _$LeaveDataFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveDataToJson(this);

}