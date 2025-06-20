// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    LoginResponse(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$LoginResponseToJson(LoginResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
      'success': instance.success,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      isFencingApplicable: json['isFencingApplicable'] as bool?,
      attendanceMode: json['attendanceMode'] as bool?,
      employeeId: (json['employeeId'] as num?)?.toInt(),
      isAttendanceExist: json['isAttendanceExist'] as bool?,
      employeeEmailId: json['employeeEmailId'] as String?,
      isLocationEnable: json['isLocationEnable'] as bool?,
      workLocationLatitude: json['workLocationLatitude'] as String?,
      companyName: json['companyName'] as String?,
      fencingRadius: (json['fencingRadius'] as num?)?.toInt(),
      employeeName: json['employeeName'] as String?,
      trackingApplicable: json['trackingApplicable'] as bool?,
      authenticationList: (json['authenticationList'] as List<dynamic>?)
          ?.map((e) => AuthenticationList.fromJson(e as Map<String, dynamic>))
          .toList(),
      workLocationLongitude: json['workLocationLongitude'] as String?,
      trackingEndTime: json['trackingEndTime'] as String?,
      employeeImage: json['employeeImage'] as String?,
      isCompanyAdmin: json['isCompanyAdmin'] as bool?,
      companyLogo: json['companyLogo'] as String?,
      trackingInterval: json['trackingInterval'] as String?,
      banners: (json['banners'] as List<dynamic>?)
          ?.map((e) => Banners.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'isFencingApplicable': instance.isFencingApplicable,
      'attendanceMode': instance.attendanceMode,
      'employeeId': instance.employeeId,
      'isAttendanceExist': instance.isAttendanceExist,
      'employeeEmailId': instance.employeeEmailId,
      'isLocationEnable': instance.isLocationEnable,
      'workLocationLatitude': instance.workLocationLatitude,
      'companyName': instance.companyName,
      'fencingRadius': instance.fencingRadius,
      'employeeName': instance.employeeName,
      'trackingApplicable': instance.trackingApplicable,
      'authenticationList': instance.authenticationList,
      'workLocationLongitude': instance.workLocationLongitude,
      'trackingEndTime': instance.trackingEndTime,
      'employeeImage': instance.employeeImage,
      'isCompanyAdmin': instance.isCompanyAdmin,
      'companyLogo': instance.companyLogo,
      'trackingInterval': instance.trackingInterval,
      'banners': instance.banners,
    };

AuthenticationList _$AuthenticationListFromJson(Map<String, dynamic> json) =>
    AuthenticationList(
      authority: json['authority'] as String?,
    );

Map<String, dynamic> _$AuthenticationListToJson(AuthenticationList instance) =>
    <String, dynamic>{
      'authority': instance.authority,
    };

Banners _$BannersFromJson(Map<String, dynamic> json) => Banners(
      title: json['title'] as String?,
      banner: json['banner'] as String?,
    );

Map<String, dynamic> _$BannersToJson(Banners instance) => <String, dynamic>{
      'title': instance.title,
      'banner': instance.banner,
    };
