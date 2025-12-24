import 'package:json_annotation/json_annotation.dart';
part 'leave_request_list_response_for_approver.g.dart';

@JsonSerializable()
class LeaveRequestListResponseForApprover {
  bool? success;
  List<LeaveRequestList>? leaveRequestList;

  LeaveRequestListResponseForApprover({this.success, this.leaveRequestList});

  factory LeaveRequestListResponseForApprover.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestListResponseForApproverFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveRequestListResponseForApproverToJson(this);

}

@JsonSerializable()
class LeaveRequestList {
  int? leaveFromDate;
  Reason? reason;
  String? contactPersonPhone;
  String? leaveType;
  int? numberOfDays;
  int? leaveApplydate;
  int? leaveId;
  int? leaveToDate;
  int? compOffAgainstDate;
  String? contactPersonAddress;
  int? leaveTypeId;
  String? description;
  Employee? employee;
  String? contactPerson;

  LeaveRequestList(
      {this.leaveFromDate,
        this.reason,
        this.contactPersonPhone,
        this.leaveType,
        this.numberOfDays,
        this.leaveApplydate,
        this.leaveId,
        this.leaveToDate,
        this.compOffAgainstDate,
        this.contactPersonAddress,
        this.leaveTypeId,
        this.description,
        this.employee,
        this.contactPerson});

  factory LeaveRequestList.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestListFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveRequestListToJson(this);

}

@JsonSerializable()
class Reason {
  int? id;
  String? reasonForLeave;
  bool? hpApplicable;

  Reason({this.id, this.reasonForLeave, this.hpApplicable});

  factory Reason.fromJson(Map<String, dynamic> json) =>
      _$ReasonFromJson(json);

  Map<String, dynamic> toJson() => _$ReasonToJson(this);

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