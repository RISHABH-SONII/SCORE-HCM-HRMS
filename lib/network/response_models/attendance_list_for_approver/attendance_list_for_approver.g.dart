// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_list_for_approver.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceListForApprover _$AttendanceListForApproverFromJson(
        Map<String, dynamic> json) =>
    AttendanceListForApprover(
      attendanceRequestList: (json['attendanceRequestList'] as List<dynamic>?)
          ?.map(
              (e) => AttendanceRequestList.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$AttendanceListForApproverToJson(
        AttendanceListForApprover instance) =>
    <String, dynamic>{
      'attendanceRequestList': instance.attendanceRequestList,
      'success': instance.success,
    };

AttendanceRequestList _$AttendanceRequestListFromJson(
        Map<String, dynamic> json) =>
    AttendanceRequestList(
      id: (json['id'] as num?)?.toInt(),
      reason: json['reason'] as String?,
      inTime: json['inTime'] as String?,
      description: json['description'] as String?,
      outTime: json['outTime'] as String?,
      employee: json['employee'] == null
          ? null
          : Employee.fromJson(json['employee'] as Map<String, dynamic>),
      date: (json['date'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AttendanceRequestListToJson(
        AttendanceRequestList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reason': instance.reason,
      'inTime': instance.inTime,
      'description': instance.description,
      'outTime': instance.outTime,
      'employee': instance.employee,
      'date': instance.date,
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
