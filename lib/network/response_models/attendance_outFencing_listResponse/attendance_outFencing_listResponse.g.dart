// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_outFencing_listResponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceOutFencingListResponse _$AttendanceOutFencingListResponseFromJson(
        Map<String, dynamic> json) =>
    AttendanceOutFencingListResponse(
      attendanceOutFencingList:
          (json['attendanceOutFencingList'] as List<dynamic>?)
              ?.map((e) =>
                  AttendanceOutFencingList.fromJson(e as Map<String, dynamic>))
              .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$AttendanceOutFencingListResponseToJson(
        AttendanceOutFencingListResponse instance) =>
    <String, dynamic>{
      'attendanceOutFencingList': instance.attendanceOutFencingList,
      'success': instance.success,
    };

AttendanceOutFencingList _$AttendanceOutFencingListFromJson(
        Map<String, dynamic> json) =>
    AttendanceOutFencingList(
      inTimeCoordinates: json['inTimeCoordinates'] as String?,
      id: (json['id'] as num?)?.toInt(),
      inTimeLocation: json['inTimeLocation'] as String?,
      inTime: json['inTime'] as String?,
      outTime: json['outTime'] as String?,
      outTimeLocation: json['outTimeLocation'] as String?,
      date: (json['date'] as num?)?.toInt(),
      outTimeCoordinates: json['outTimeCoordinates'] as String?,
    );

Map<String, dynamic> _$AttendanceOutFencingListToJson(
        AttendanceOutFencingList instance) =>
    <String, dynamic>{
      'inTimeCoordinates': instance.inTimeCoordinates,
      'id': instance.id,
      'inTimeLocation': instance.inTimeLocation,
      'inTime': instance.inTime,
      'outTime': instance.outTime,
      'outTimeLocation': instance.outTimeLocation,
      'date': instance.date,
      'outTimeCoordinates': instance.outTimeCoordinates,
    };
