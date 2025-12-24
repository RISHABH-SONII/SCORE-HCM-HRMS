import 'package:json_annotation/json_annotation.dart';

part 'approver_list_response.g.dart';

@JsonSerializable()
class ApproverListResponse {
  String? message;
  List<Data>? data;
  bool? success;

  ApproverListResponse({this.message, this.data, this.success});

  factory ApproverListResponse.fromJson(Map<String, dynamic> json) =>
      _$ApproverListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApproverListResponseToJson(this);
}

@JsonSerializable()
class Data {
  int? id;
  String? lastName;
  int? rank;
  String? firstName;
  String? employeeNumber;

  Data(
      {this.id, this.lastName, this.rank, this.firstName, this.employeeNumber});

  factory Data.fromJson(Map<String, dynamic> json) =>
      _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}