// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveInfoResponse _$LeaveInfoResponseFromJson(Map<String, dynamic> json) =>
    LeaveInfoResponse(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : LeaveData.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$LeaveInfoResponseToJson(LeaveInfoResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
      'success': instance.success,
    };

LeaveData _$LeaveDataFromJson(Map<String, dynamic> json) => LeaveData(
      paymentType: json['paymentType'] as String?,
      leaveBalance: json['leaveBalance'] as String?,
      maximumLeaveYear: (json['maximumLeaveYear'] as num?)?.toInt(),
      numberOfLeaveDays: (json['numberOfLeaveDays'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LeaveDataToJson(LeaveData instance) => <String, dynamic>{
      'paymentType': instance.paymentType,
      'leaveBalance': instance.leaveBalance,
      'maximumLeaveYear': instance.maximumLeaveYear,
      'numberOfLeaveDays': instance.numberOfLeaveDays,
    };
