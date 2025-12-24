// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_leaveType_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveTypeResponse _$LeaveTypeResponseFromJson(Map<String, dynamic> json) =>
    LeaveTypeResponse(
      leaveMasterList: (json['leaveMasterList'] as List<dynamic>?)
          ?.map((e) => LeaveMasterList.fromJson(e as Map<String, dynamic>))
          .toList(),
      approverList: (json['approverList'] as List<dynamic>?)
          ?.map((e) => ApproverList.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$LeaveTypeResponseToJson(LeaveTypeResponse instance) =>
    <String, dynamic>{
      'leaveMasterList': instance.leaveMasterList,
      'approverList': instance.approverList,
      'success': instance.success,
    };

LeaveMasterList _$LeaveMasterListFromJson(Map<String, dynamic> json) =>
    LeaveMasterList(
      leaveReasonList: (json['leaveReasonList'] as List<dynamic>?)
          ?.map((e) => LeaveReasonList.fromJson(e as Map<String, dynamic>))
          .toList(),
      leaveType: json['leaveType'] as String?,
      leaveId: (json['leaveId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LeaveMasterListToJson(LeaveMasterList instance) =>
    <String, dynamic>{
      'leaveReasonList': instance.leaveReasonList,
      'leaveType': instance.leaveType,
      'leaveId': instance.leaveId,
    };

LeaveReasonList _$LeaveReasonListFromJson(Map<String, dynamic> json) =>
    LeaveReasonList(
      id: (json['id'] as num?)?.toInt(),
      reasonForLeave: json['reasonForLeave'] as String?,
      hpApplicable: json['hpApplicable'] as bool?,
    );

Map<String, dynamic> _$LeaveReasonListToJson(LeaveReasonList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reasonForLeave': instance.reasonForLeave,
      'hpApplicable': instance.hpApplicable,
    };

ApproverList _$ApproverListFromJson(Map<String, dynamic> json) => ApproverList(
      rank: (json['rank'] as num?)?.toInt(),
      approverId: (json['approverId'] as num?)?.toInt(),
      approverName: json['approverName'] as String?,
    );

Map<String, dynamic> _$ApproverListToJson(ApproverList instance) =>
    <String, dynamic>{
      'rank': instance.rank,
      'approverId': instance.approverId,
      'approverName': instance.approverName,
    };
