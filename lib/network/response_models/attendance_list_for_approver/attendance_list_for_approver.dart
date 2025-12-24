import 'package:json_annotation/json_annotation.dart';
part 'attendance_list_for_approver.g.dart';

@JsonSerializable()
class AttendanceListForApprover {
  List<AttendanceRequestList>? attendanceRequestList;
  bool? success;

  AttendanceListForApprover({this.attendanceRequestList, this.success});

  factory AttendanceListForApprover.fromJson(Map<String, dynamic> json) =>
      _$AttendanceListForApproverFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceListForApproverToJson(this);
}

@JsonSerializable()
class AttendanceRequestList {
  int? id;
  String? reason;
  String? inTime;
  String? description;
  String? outTime;
  Employee? employee;
  int? date;

  AttendanceRequestList(
      {this.id,
        this.reason,
        this.inTime,
        this.description,
        this.outTime,
        this.employee,
        this.date});

  factory AttendanceRequestList.fromJson(Map<String, dynamic> json) =>
      _$AttendanceRequestListFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceRequestListToJson(this);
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