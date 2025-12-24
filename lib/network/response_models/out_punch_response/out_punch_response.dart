import 'package:json_annotation/json_annotation.dart';
part 'out_punch_response.g.dart';

@JsonSerializable()
class OutPunchResponse {
  String? message;
  PunchOutData? data;
  bool? success;

  OutPunchResponse({this.message, this.data, this.success});

  factory OutPunchResponse.fromJson(Map<String,dynamic> json) => _$OutPunchResponseFromJson(json);
  Map<String,dynamic> toJson() => _$OutPunchResponseToJson(this);
}

@JsonSerializable()
class PunchOutData {
  String? location;
  String? outTime;

  PunchOutData({this.location, this.outTime});

  factory PunchOutData.fromJson(Map<String,dynamic> json) => _$PunchOutDataFromJson(json);
  Map<String,dynamic> toJson() => _$PunchOutDataToJson(this);

}