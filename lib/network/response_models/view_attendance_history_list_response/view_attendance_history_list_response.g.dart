// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_attendance_history_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceHistoryListResponse _$AttendanceHistoryListResponseFromJson(
        Map<String, dynamic> json) =>
    AttendanceHistoryListResponse(
      attendanceList: (json['attendanceList'] as List<dynamic>?)
          ?.map((e) => AttendanceList.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$AttendanceHistoryListResponseToJson(
        AttendanceHistoryListResponse instance) =>
    <String, dynamic>{
      'attendanceList': instance.attendanceList,
      'success': instance.success,
    };

AttendanceList _$AttendanceListFromJson(Map<String, dynamic> json) =>
    AttendanceList(
      attendanceMode: json['attendanceMode'] as String?,
      employeeNo: json['employeeNo'] as String?,
      status: json['status'] as String?,
      inTime: json['inTime'] as String?,
      name: json['name'] as String?,
      outTime: json['outTime'] as String?,
      date: (json['date'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AttendanceListToJson(AttendanceList instance) =>
    <String, dynamic>{
      'attendanceMode': instance.attendanceMode,
      'employeeNo': instance.employeeNo,
      'status': instance.status,
      'inTime': instance.inTime,
      'name': instance.name,
      'outTime': instance.outTime,
      'date': instance.date,
    };
