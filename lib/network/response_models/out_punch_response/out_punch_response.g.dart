// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'out_punch_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OutPunchResponse _$OutPunchResponseFromJson(Map<String, dynamic> json) =>
    OutPunchResponse(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : PunchOutData.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$OutPunchResponseToJson(OutPunchResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
      'success': instance.success,
    };

PunchOutData _$PunchOutDataFromJson(Map<String, dynamic> json) => PunchOutData(
      location: json['location'] as String?,
      outTime: json['outTime'] as String?,
    );

Map<String, dynamic> _$PunchOutDataToJson(PunchOutData instance) =>
    <String, dynamic>{
      'location': instance.location,
      'outTime': instance.outTime,
    };
