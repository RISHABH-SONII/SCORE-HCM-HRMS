import 'package:json_annotation/json_annotation.dart';
part 'logout_response.g.dart';

@JsonSerializable()
class LogOutResponse {
  String? message;
  dynamic? data;
  bool? success;

  LogOutResponse({this.message, this.data, this.success});

  factory LogOutResponse.fromJson(Map<String, dynamic> json) =>
      _$LogOutResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LogOutResponseToJson(this);
}
