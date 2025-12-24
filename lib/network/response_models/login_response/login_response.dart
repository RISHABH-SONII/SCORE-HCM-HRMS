import 'package:json_annotation/json_annotation.dart';
part 'login_response.g.dart';
//
// @JsonSerializable()
// class LoginResponse {
//   String? message;
//   Data? data;
//   bool? success;
//
//   LoginResponse({this.message, this.data, this.success});
//
//   factory LoginResponse.fromJson(Map<String, dynamic> json) =>
//       _$LoginResponseFromJson(json);
//
//   Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
// }
//
// @JsonSerializable()
// class Data {
//   bool? isFencingApplicable;
//   bool? attendanceMode;
//   int? employeeId;
//   bool? isAttendanceExist;
//   String? employeeEmailId;
//   bool? isLocationEnable;
//   String? workLocationLatitude;
//   String? companyName;
//   int? fencingRadius;
//   String? employeeName;
//   bool? trackingApplicable;
//   List<AuthenticationList>? authenticationList;
//   String? workLocationLongitude;
//   String? trackingEndTime;
//   String? employeeImage;
//   bool? isCompanyAdmin;
//   String? companyLogo;
//   String? trackingInterval;
//   List<Banners>? banners;
//
//   Data(
//       {this.isFencingApplicable,
//         this.attendanceMode,
//         this.employeeId,
//         this.isAttendanceExist,
//         this.employeeEmailId,
//         this.isLocationEnable,
//         this.workLocationLatitude,
//         this.companyName,
//         this.fencingRadius,
//         this.employeeName,
//         this.trackingApplicable,
//         this.authenticationList,
//         this.workLocationLongitude,
//         this.trackingEndTime,
//         this.employeeImage,
//         this.isCompanyAdmin,
//         this.companyLogo,
//         this.trackingInterval,
//         this.banners});
//
//   factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
//
//   Map<String, dynamic> toJson() => _$DataToJson(this);
// }
//
// @JsonSerializable()
// class AuthenticationList {
//   String? authority;
//
//   AuthenticationList({this.authority});
//
//   factory AuthenticationList.fromJson(Map<String, dynamic> json) =>
//       _$AuthenticationListFromJson(json);
//
//   Map<String, dynamic> toJson() => _$AuthenticationListToJson(this);
// }
//
// @JsonSerializable()
// class Banners {
//   String? title;
//   String? banner;
//
//   Banners({this.title, this.banner});
//
//   factory Banners.fromJson(Map<String, dynamic> json) =>
//       _$BannersFromJson(json);
//
//   Map<String, dynamic> toJson() => _$BannersToJson(this);
// }

@JsonSerializable()
class LoginResponse {
  String? message;
  Data? data;
  bool? success;

  LoginResponse({this.message, this.data, this.success});

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

@JsonSerializable()
class Data {
  bool? isFencingApplicable;
  bool? attendanceMode;
  int? employeeId;
  bool? isAttendanceExist;
  FaceId? faceId;
  String? employeeEmailId;
  bool? isLocationEnable;
  String? workLocationLatitude;
  String? companyName;
  int? fencingRadius;
  String? employeeName;
  bool? faceIdRegistered;
  bool? trackingApplicable;
  List<AuthenticationList>? authenticationList;
  String? workLocationLongitude;
  String? trackingEndTime;
  String? employeeImage;
  bool? isCompanyAdmin;
  bool? faceIdApplicable;
  String? companyLogo;
  String? trackingInterval;
  List<Banners>? banners;

  Data(
      {this.isFencingApplicable,
        this.attendanceMode,
        this.employeeId,
        this.isAttendanceExist,
        this.faceId,
        this.employeeEmailId,
        this.isLocationEnable,
        this.workLocationLatitude,
        this.companyName,
        this.fencingRadius,
        this.employeeName,
        this.faceIdRegistered,
        this.trackingApplicable,
        this.authenticationList,
        this.workLocationLongitude,
        this.trackingEndTime,
        this.employeeImage,
        this.isCompanyAdmin,
        this.faceIdApplicable,
        this.companyLogo,
        this.trackingInterval,
        this.banners});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class FaceId {
  String? content;
  String? filename;
  String? contentType;

  FaceId({this.content, this.filename, this.contentType});

  factory FaceId.fromJson(Map<String, dynamic> json) => _$FaceIdFromJson(json);

  Map<String, dynamic> toJson() => _$FaceIdToJson(this);
}

@JsonSerializable()
class AuthenticationList {
  String? authority;

  AuthenticationList({this.authority});

  factory AuthenticationList.fromJson(Map<String, dynamic> json) => _$AuthenticationListFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticationListToJson(this);
}

@JsonSerializable()
class Banners {
  String? title;
  String? banner;

  Banners({this.title, this.banner});

  factory Banners.fromJson(Map<String, dynamic> json) => _$BannersFromJson(json);

  Map<String, dynamic> toJson() => _$BannersToJson(this);
}