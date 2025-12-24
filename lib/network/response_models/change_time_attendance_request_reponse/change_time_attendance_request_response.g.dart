// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_time_attendance_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeTimeAttendanceRequestList _$ChangeTimeAttendanceRequestListFromJson(
        Map<String, dynamic> json) =>
    ChangeTimeAttendanceRequestList(
      changeAttendanceRequestList: (json['changeAttendanceRequestList']
              as List<dynamic>?)
          ?.map((e) =>
              ChangeAttendanceRequestList.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$ChangeTimeAttendanceRequestListToJson(
        ChangeTimeAttendanceRequestList instance) =>
    <String, dynamic>{
      'changeAttendanceRequestList': instance.changeAttendanceRequestList,
      'success': instance.success,
    };

ChangeAttendanceRequestList _$ChangeAttendanceRequestListFromJson(
        Map<String, dynamic> json) =>
    ChangeAttendanceRequestList(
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

Map<String, dynamic> _$ChangeAttendanceRequestListToJson(
        ChangeAttendanceRequestList instance) =>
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
