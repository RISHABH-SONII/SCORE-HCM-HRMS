import 'package:json_annotation/json_annotation.dart';
part 'view_leave_status_list_response.g.dart';

@JsonSerializable()
class LeaveStatusListResponse {
  bool? success;
  List<LeaveRequestList>? leaveRequestList;

  LeaveStatusListResponse({this.success, this.leaveRequestList});

  factory LeaveStatusListResponse.fromJson(Map<String, dynamic> json) =>
      _$LeaveStatusListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveStatusListResponseToJson(this);
}

@JsonSerializable()
class LeaveRequestList {
  int? leaveToDate;
  int? leaveAppliedDate;
  String? leaveApproveReason;
  int? leaveFromDate;
  String? status;

  @JsonKey(name: 'LeaveType')
  String? leaveType;
  String? leaveRejectReason;

  LeaveRequestList(
      {this.leaveToDate,
      this.leaveAppliedDate,
      this.leaveApproveReason,
      this.leaveFromDate,
      this.status,
      this.leaveType,
      this.leaveRejectReason});

  factory LeaveRequestList.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestListFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveRequestListToJson(this);
}
