// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_leave_balance_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveBalanceListResponse _$LeaveBalanceListResponseFromJson(
        Map<String, dynamic> json) =>
    LeaveBalanceListResponse(
      leaveBalanceData: (json['leaveBalanceData'] as List<dynamic>?)
          ?.map((e) => LeaveBalanceData.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$LeaveBalanceListResponseToJson(
        LeaveBalanceListResponse instance) =>
    <String, dynamic>{
      'leaveBalanceData': instance.leaveBalanceData,
      'success': instance.success,
    };

LeaveBalanceData _$LeaveBalanceDataFromJson(Map<String, dynamic> json) =>
    LeaveBalanceData(
      leaveTaken: json['leaveTaken'] as String?,
      openingBalance: json['openingBalance'] as String?,
      leaveBalance: json['leaveBalance'] as String?,
      leaveType: json['leaveType'] as String?,
      leaveCredited: json['leaveCredited'] as String?,
      maxLeaveAllowedPerYear: json['maxLeaveAllowedPerYear'] as String?,
    );

Map<String, dynamic> _$LeaveBalanceDataToJson(LeaveBalanceData instance) =>
    <String, dynamic>{
      'leaveTaken': instance.leaveTaken,
      'openingBalance': instance.openingBalance,
      'leaveBalance': instance.leaveBalance,
      'leaveType': instance.leaveType,
      'leaveCredited': instance.leaveCredited,
      'maxLeaveAllowedPerYear': instance.maxLeaveAllowedPerYear,
    };
