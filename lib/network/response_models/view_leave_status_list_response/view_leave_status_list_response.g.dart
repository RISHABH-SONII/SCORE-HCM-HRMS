// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_leave_status_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveStatusListResponse _$LeaveStatusListResponseFromJson(
        Map<String, dynamic> json) =>
    LeaveStatusListResponse(
      success: json['success'] as bool?,
      leaveRequestList: (json['leaveRequestList'] as List<dynamic>?)
          ?.map((e) => LeaveRequestList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LeaveStatusListResponseToJson(
        LeaveStatusListResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'leaveRequestList': instance.leaveRequestList,
    };

LeaveRequestList _$LeaveRequestListFromJson(Map<String, dynamic> json) =>
    LeaveRequestList(
      leaveToDate: (json['leaveToDate'] as num?)?.toInt(),
      leaveAppliedDate: (json['leaveAppliedDate'] as num?)?.toInt(),
      leaveApproveReason: json['leaveApproveReason'] as String?,
      leaveFromDate: (json['leaveFromDate'] as num?)?.toInt(),
      status: json['status'] as String?,
      leaveType: json['LeaveType'] as String?,
      leaveRejectReason: json['leaveRejectReason'] as String?,
    );

Map<String, dynamic> _$LeaveRequestListToJson(LeaveRequestList instance) =>
    <String, dynamic>{
      'leaveToDate': instance.leaveToDate,
      'leaveAppliedDate': instance.leaveAppliedDate,
      'leaveApproveReason': instance.leaveApproveReason,
      'leaveFromDate': instance.leaveFromDate,
      'status': instance.status,
      'LeaveType': instance.leaveType,
      'leaveRejectReason': instance.leaveRejectReason,
    };
