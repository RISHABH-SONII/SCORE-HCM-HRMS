import 'package:json_annotation/json_annotation.dart';
part 'change_time_attendance_request_response.g.dart';

@JsonSerializable()
class ChangeTimeAttendanceRequestList {
  List<ChangeAttendanceRequestList>? changeAttendanceRequestList;
  bool? success;

  ChangeTimeAttendanceRequestList(
      {this.changeAttendanceRequestList, this.success});

  factory ChangeTimeAttendanceRequestList.fromJson(Map<String, dynamic> json) =>
      _$ChangeTimeAttendanceRequestListFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeTimeAttendanceRequestListToJson(this);

}

@JsonSerializable()
class ChangeAttendanceRequestList {
  int? id;
  String? reason;
  String? inTime;
  String? description;
  String? outTime;
  Employee? employee;
  int? date;

  ChangeAttendanceRequestList(
      {this.id,
        this.reason,
        this.inTime,
        this.description,
        this.outTime,
        this.employee,
        this.date});

  factory ChangeAttendanceRequestList.fromJson(Map<String, dynamic> json) =>
      _$ChangeAttendanceRequestListFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeAttendanceRequestListToJson(this);

}

@JsonSerializable()
class Employee {
  int? id;
  String? lastName;
  String? employeeNo;
  String? firstName;

  Employee({this.id, this.lastName, this.employeeNo, this.firstName});

  factory Employee.fromJson(Map<String, dynamic> json) =>
      _$EmployeeFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeToJson(this);

}