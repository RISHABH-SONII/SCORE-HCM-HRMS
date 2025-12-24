// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approver_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApproverListResponse _$ApproverListResponseFromJson(
        Map<String, dynamic> json) =>
    ApproverListResponse(
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Data.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$ApproverListResponseToJson(
        ApproverListResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
      'success': instance.success,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      id: (json['id'] as num?)?.toInt(),
      lastName: json['lastName'] as String?,
      rank: (json['rank'] as num?)?.toInt(),
      firstName: json['firstName'] as String?,
      employeeNumber: json['employeeNumber'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'id': instance.id,
      'lastName': instance.lastName,
      'rank': instance.rank,
      'firstName': instance.firstName,
      'employeeNumber': instance.employeeNumber,
    };
