import 'package:json_annotation/json_annotation.dart';
part 'attendance_outFencing_listResponse.g.dart';

@JsonSerializable()
class AttendanceOutFencingListResponse {
  List<AttendanceOutFencingList>? attendanceOutFencingList;
  bool? success;

  AttendanceOutFencingListResponse(
      {this.attendanceOutFencingList, this.success});

  factory AttendanceOutFencingListResponse.fromJson(Map<String, dynamic> json) =>
      _$AttendanceOutFencingListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceOutFencingListResponseToJson(this);
}

@JsonSerializable()
class AttendanceOutFencingList {
  String? inTimeCoordinates;
  int? id;
  String? inTimeLocation;
  String? inTime;
  String? outTime;
  String? outTimeLocation;
  int? date;
  String? outTimeCoordinates;

  AttendanceOutFencingList(
      {this.inTimeCoordinates,
        this.id,
        this.inTimeLocation,
        this.inTime,
        this.outTime,
        this.outTimeLocation,
        this.date,
        this.outTimeCoordinates});

  factory AttendanceOutFencingList.fromJson(Map<String, dynamic> json) =>
      _$AttendanceOutFencingListFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceOutFencingListToJson(this);
}