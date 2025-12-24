// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_list_response_for_approver.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestListResponseForApprover
    _$LeaveRequestListResponseForApproverFromJson(Map<String, dynamic> json) =>
        LeaveRequestListResponseForApprover(
          success: json['success'] as bool?,
          leaveRequestList: (json['leaveRequestList'] as List<dynamic>?)
              ?.map((e) => LeaveRequestList.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$LeaveRequestListResponseForApproverToJson(
        LeaveRequestListResponseForApprover instance) =>
    <String, dynamic>{
      'success': instance.success,
      'leaveRequestList': instance.leaveRequestList,
    };

LeaveRequestList _$LeaveRequestListFromJson(Map<String, dynamic> json) =>
    LeaveRequestList(
      leaveFromDate: (json['leaveFromDate'] as num?)?.toInt(),
      reason: json['reason'] == null
          ? null
          : Reason.fromJson(json['reason'] as Map<String, dynamic>),
      contactPersonPhone: json['contactPersonPhone'] as String?,
      leaveType: json['leaveType'] as String?,
      numberOfDays: (json['numberOfDays'] as num?)?.toInt(),
      leaveApplydate: (json['leaveApplydate'] as num?)?.toInt(),
      leaveId: (json['leaveId'] as num?)?.toInt(),
      leaveToDate: (json['leaveToDate'] as num?)?.toInt(),
      compOffAgainstDate: (json['compOffAgainstDate'] as num?)?.toInt(),
      contactPersonAddress: json['contactPersonAddress'] as String?,
      leaveTypeId: (json['leaveTypeId'] as num?)?.toInt(),
      description: json['description'] as String?,
      employee: json['employee'] == null
          ? null
          : Employee.fromJson(json['employee'] as Map<String, dynamic>),
      contactPerson: json['contactPerson'] as String?,
    );

Map<String, dynamic> _$LeaveRequestListToJson(LeaveRequestList instance) =>
    <String, dynamic>{
      'leaveFromDate': instance.leaveFromDate,
      'reason': instance.reason,
      'contactPersonPhone': instance.contactPersonPhone,
      'leaveType': instance.leaveType,
      'numberOfDays': instance.numberOfDays,
      'leaveApplydate': instance.leaveApplydate,
      'leaveId': instance.leaveId,
      'leaveToDate': instance.leaveToDate,
      'compOffAgainstDate': instance.compOffAgainstDate,
      'contactPersonAddress': instance.contactPersonAddress,
      'leaveTypeId': instance.leaveTypeId,
      'description': instance.description,
      'employee': instance.employee,
      'contactPerson': instance.contactPerson,
    };

Reason _$ReasonFromJson(Map<String, dynamic> json) => Reason(
      id: (json['id'] as num?)?.toInt(),
      reasonForLeave: json['reasonForLeave'] as String?,
      hpApplicable: json['hpApplicable'] as bool?,
    );

Map<String, dynamic> _$ReasonToJson(Reason instance) => <String, dynamic>{
      'id': instance.id,
      'reasonForLeave': instance.reasonForLeave,
      'hpApplicable': instance.hpApplicable,
    };

Employee _$EmployeeFromJson(Map<String, dynamic> json) => Employee(
      id: (json['id'] as num?)?.toInt(),
      lastName: json['lastName'] as String?,
      employeeNo: json['employeeNo'] as String?,
      firstName: json['firstName'] as String?,
    );

Map<String, dynamic> _$EmployeeToJson(Employee instance) => <String, dynamic>{
      'id': instance.id,
      'lastName': instance.lastName,
      'employeeNo': instance.employeeNo,
      'firstName': instance.firstName,
    };
