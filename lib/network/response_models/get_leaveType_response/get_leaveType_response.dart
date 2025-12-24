import 'package:json_annotation/json_annotation.dart';
part 'get_leaveType_response.g.dart';

@JsonSerializable()
class LeaveTypeResponse {
  List<LeaveMasterList>? leaveMasterList;
  List<ApproverList>? approverList;
  bool? success;

  LeaveTypeResponse({this.leaveMasterList, this.approverList, this.success});

  factory LeaveTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$LeaveTypeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveTypeResponseToJson(this);

}

@JsonSerializable()
class LeaveMasterList {
  List<LeaveReasonList>? leaveReasonList;
  String? leaveType;
  int? leaveId;

  LeaveMasterList({this.leaveReasonList, this.leaveType, this.leaveId});

  factory LeaveMasterList.fromJson(Map<String, dynamic> json) =>
      _$LeaveMasterListFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveMasterListToJson(this);

  @override
  String toString() {
    return 'LeaveMasterList(leaveType: $leaveType, leaveId: $leaveId, reasons: ${leaveReasonList?.length ?? 0})';
  }

}

@JsonSerializable()
class LeaveReasonList {
  int? id;
  String? reasonForLeave;
  bool? hpApplicable;

  LeaveReasonList({this.id, this.reasonForLeave, this.hpApplicable});

  factory LeaveReasonList.fromJson(Map<String, dynamic> json) =>
      _$LeaveReasonListFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveReasonListToJson(this);

}

@JsonSerializable()
class ApproverList {
  int? rank;
  int? approverId;
  String? approverName;

  ApproverList({this.rank, this.approverId, this.approverName});

  factory ApproverList.fromJson(Map<String, dynamic> json) =>
      _$ApproverListFromJson(json);

  Map<String, dynamic> toJson() => _$ApproverListToJson(this);

  @override
  String toString() {
    return 'ApproverList(rank: $rank ,approverId: $approverId, approverName: $approverName)';
  }
}
