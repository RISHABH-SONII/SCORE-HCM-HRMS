import 'package:json_annotation/json_annotation.dart';
part 'view_attendance_history_list_response.g.dart';

@JsonSerializable()
class AttendanceHistoryListResponse {
  List<AttendanceList>? attendanceList;
  bool? success;

  AttendanceHistoryListResponse({this.attendanceList, this.success});

  factory AttendanceHistoryListResponse.fromJson(Map<String, dynamic> json) =>
      _$AttendanceHistoryListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceHistoryListResponseToJson(this);
}

@JsonSerializable()
class AttendanceList {
  String? attendanceMode;
  String? employeeNo;
  String? status;
  String? inTime;
  String? name;
  String? outTime;
  int? date;

  AttendanceList(
      {this.attendanceMode,
        this.employeeNo,
        this.status,
        this.inTime,
        this.name,
        this.outTime,
        this.date});

  factory AttendanceList.fromJson(Map<String, dynamic> json) =>
      _$AttendanceListFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceListToJson(this);
}