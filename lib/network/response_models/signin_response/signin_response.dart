import 'package:json_annotation/json_annotation.dart';
part 'signin_response.g.dart';

@JsonSerializable()
class EmployeeData {
  int? id;
  String? employeeNo;
  dynamic? costCode;
  String? firstName;
  dynamic? fathersName;
  String? middleName;
  dynamic? gender;
  dynamic? dob;
  dynamic? company;
  dynamic? employeeGroupCompany;
  dynamic? salutationCompany;
  dynamic? nationalityCompany;
  dynamic? employmentType;
  dynamic? employmentStatus;
  dynamic? divisionParent;
  dynamic? departmentParent;
  dynamic? grade;
  dynamic? companyShift;
  dynamic? maritalStatusCompany;
  dynamic? bloodGroupCompany;
  dynamic? religionCompany;
  dynamic? reasonForHiringCompany;
  dynamic? actualLocationCompany;
  dynamic? baseLocationCompany;
  dynamic? statutaryLocationCompany;
  dynamic? mobileNo;
  dynamic? dateOfJoining;
  dynamic? placeOfBirth;
  dynamic? passportNo;
  dynamic? panNo;
  dynamic? aadharCardNo;
  dynamic? voterIdNo;
  dynamic? esiAccountNo;
  bool? isPFApplicable;
  dynamic? pfApplicableJoiningDate;
  dynamic? pfAccountNo;
  dynamic? pfUidNo;
  dynamic? officialEmail;
  dynamic? designation;
  dynamic? empCategory;
  dynamic? annualSalary;
  dynamic? image;
  dynamic? dateOfResigned;
  dynamic? dateOfLeaving;
  dynamic? medicalClaimNo;
  bool? isESINominee;
  dynamic? esicNoSatatus;
  dynamic? pfNoSatatus;
  dynamic? guardian;
  dynamic? drivingLicenceNo;
  dynamic? salaryMode;
  bool? isLogined;
  bool? isOfferLetter;
  bool? isDummy;
  bool? isCompanyAdmin;
  bool? isDelete;
  dynamic? createdDate;
  dynamic? createdBy;
  dynamic? payrollCycle;
  bool? isAcceptTracking;
  dynamic? attendenceMode;
  dynamic? position;
  bool? isFNF;
  dynamic? currentEmployeeNo;
  dynamic? oldPassword;
  dynamic? newPassword;
  bool? isAccount;
  bool? isNotAccount;
  dynamic? noAccountBranches;
  bool? isEmployeeNoCorrect;
  bool? isChecked;
  dynamic? payrollStatus;
  dynamic? annualFigureLabel;
  dynamic? contractEmployee;
  bool? relievingLetterExist;
  dynamic? qualification;
  dynamic? cource;
  dynamic? qualificationRemark;
  bool? isPrevSal;
  int? isCurrSal;
  bool? itSubmitFlag;
  bool? isDefault;
  int? noOFLateMark;
  bool? pFApplicableOnLimit;
  bool? seniorEmployee;
  bool? lwfApplicable;
  dynamic? lwfNumber;
  int? numberOne;
  dynamic? newcompCode;

  EmployeeData(
      {this.id,
      this.employeeNo,
      this.costCode,
      this.firstName,
      this.fathersName,
      this.middleName,
      this.gender,
      this.dob,
      this.company,
      this.employeeGroupCompany,
      this.salutationCompany,
      this.nationalityCompany,
      this.employmentType,
      this.employmentStatus,
      this.divisionParent,
      this.departmentParent,
      this.grade,
      this.companyShift,
      this.maritalStatusCompany,
      this.bloodGroupCompany,
      this.religionCompany,
      this.reasonForHiringCompany,
      this.actualLocationCompany,
      this.baseLocationCompany,
      this.statutaryLocationCompany,
      this.mobileNo,
      this.dateOfJoining,
      this.placeOfBirth,
      this.passportNo,
      this.panNo,
      this.aadharCardNo,
      this.voterIdNo,
      this.esiAccountNo,
      this.isPFApplicable,
      this.pfApplicableJoiningDate,
      this.pfAccountNo,
      this.pfUidNo,
      this.officialEmail,
      this.designation,
      this.empCategory,
      this.annualSalary,
      this.image,
      this.dateOfResigned,
      this.dateOfLeaving,
      this.medicalClaimNo,
      this.isESINominee,
      this.esicNoSatatus,
      this.pfNoSatatus,
      this.guardian,
      this.drivingLicenceNo,
      this.salaryMode,
      this.isLogined,
      this.isOfferLetter,
      this.isDummy,
      this.isCompanyAdmin,
      this.isDelete,
      this.createdDate,
      this.createdBy,
      this.payrollCycle,
      this.isAcceptTracking,
      this.attendenceMode,
      this.position,
      this.isFNF,
      this.currentEmployeeNo,
      this.oldPassword,
      this.newPassword,
      this.isAccount,
      this.isNotAccount,
      this.noAccountBranches,
      this.isEmployeeNoCorrect,
      this.isChecked,
      this.payrollStatus,
      this.annualFigureLabel,
      this.contractEmployee,
      this.relievingLetterExist,
      this.qualification,
      this.cource,
      this.qualificationRemark,
      this.isPrevSal,
      this.isCurrSal,
      this.itSubmitFlag,
      this.isDefault,
      this.noOFLateMark,
      this.pFApplicableOnLimit,
      this.seniorEmployee,
      this.lwfApplicable,
      this.lwfNumber,
      this.numberOne,
      this.newcompCode});

  factory EmployeeData.fromJson(Map<String, dynamic> json) =>
      _$EmployeeDataFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeDataToJson(this);

  // EmployeeData.fromJson(Map<String, dynamic> json) {
  //   id = json['id'];
  //   employeeNo = json['employeeNo'];
  //   costCode = json['costCode'];
  //   firstName = json['firstName'];
  //   fathersName = json['fathersName'];
  //   middleName = json['middleName'];
  //   gender = json['gender'];
  //   dob = json['dob'];
  //   company = json['company'];
  //   employeeGroupCompany = json['employeeGroupCompany'];
  //   salutationCompany = json['salutationCompany'];
  //   nationalityCompany = json['nationalityCompany'];
  //   employmentType = json['employmentType'];
  //   employmentStatus = json['employmentStatus'];
  //   divisionParent = json['divisionParent'];
  //   departmentParent = json['departmentParent'];
  //   grade = json['grade'];
  //   companyShift = json['companyShift'];
  //   maritalStatusCompany = json['maritalStatusCompany'];
  //   bloodGroupCompany = json['bloodGroupCompany'];
  //   religionCompany = json['religionCompany'];
  //   reasonForHiringCompany = json['reasonForHiringCompany'];
  //   actualLocationCompany = json['actualLocationCompany'];
  //   baseLocationCompany = json['baseLocationCompany'];
  //   statutaryLocationCompany = json['statutaryLocationCompany'];
  //   mobileNo = json['mobileNo'];
  //   dateOfJoining = json['dateOfJoining'];
  //   placeOfBirth = json['placeOfBirth'];
  //   passportNo = json['passportNo'];
  //   panNo = json['panNo'];
  //   aadharCardNo = json['aadharCardNo'];
  //   voterIdNo = json['voterIdNo'];
  //   esiAccountNo = json['esiAccountNo'];
  //   isPFApplicable = json['isPFApplicable'];
  //   pfApplicableJoiningDate = json['pfApplicableJoiningDate'];
  //   pfAccountNo = json['pfAccountNo'];
  //   pfUidNo = json['pfUidNo'];
  //   officialEmail = json['officialEmail'];
  //   designation = json['designation'];
  //   empCategory = json['empCategory'];
  //   annualSalary = json['annualSalary'];
  //   image = json['image'];
  //   dateOfResigned = json['dateOfResigned'];
  //   dateOfLeaving = json['dateOfLeaving'];
  //   medicalClaimNo = json['medicalClaimNo'];
  //   isESINominee = json['isESINominee'];
  //   esicNoSatatus = json['esicNoSatatus'];
  //   pfNoSatatus = json['pfNoSatatus'];
  //   guardian = json['guardian'];
  //   drivingLicenceNo = json['drivingLicenceNo'];
  //   salaryMode = json['salaryMode'];
  //   isLogined = json['isLogined'];
  //   isOfferLetter = json['isOfferLetter'];
  //   isDummy = json['isDummy'];
  //   isCompanyAdmin = json['isCompanyAdmin'];
  //   isDelete = json['isDelete'];
  //   createdDate = json['createdDate'];
  //   createdBy = json['createdBy'];
  //   payrollCycle = json['payrollCycle'];
  //   isAcceptTracking = json['isAcceptTracking'];
  //   attendenceMode = json['attendenceMode'];
  //   position = json['position'];
  //   isFNF = json['isFNF'];
  //   currentEmployeeNo = json['currentEmployeeNo'];
  //   oldPassword = json['oldPassword'];
  //   newPassword = json['newPassword'];
  //   isAccount = json['isAccount'];
  //   isNotAccount = json['isNotAccount'];
  //   noAccountBranches = json['noAccountBranches'];
  //   isEmployeeNoCorrect = json['isEmployeeNoCorrect'];
  //   isChecked = json['isChecked'];
  //   payrollStatus = json['payrollStatus'];
  //   annualFigureLabel = json['annualFigureLabel'];
  //   contractEmployee = json['contractEmployee'];
  //   relievingLetterExist = json['relievingLetterExist'];
  //   qualification = json['qualification'];
  //   cource = json['cource'];
  //   qualificationRemark = json['qualificationRemark'];
  //   isPrevSal = json['isPrevSal'];
  //   isCurrSal = json['isCurrSal'];
  //   itSubmitFlag = json['itSubmitFlag'];
  //   isDefault = json['isDefault'];
  //   noOFLateMark = json['noOFLateMark'];
  //   pFApplicableOnLimit = json['pFApplicableOnLimit'];
  //   seniorEmployee = json['seniorEmployee'];
  //   lwfApplicable = json['lwfApplicable'];
  //   lwfNumber = json['lwfNumber'];
  //   numberOne = json['numberOne'];
  //   newcompCode = json['newcompCode'];
  // }
  //
  // Map<String, dynamic> toJson() {
  //   final Map<String, dynamic> data = new Map<String, dynamic>();
  //   data['id'] = this.id;
  //   data['employeeNo'] = this.employeeNo;
  //   data['costCode'] = this.costCode;
  //   data['firstName'] = this.firstName;
  //   data['fathersName'] = this.fathersName;
  //   data['middleName'] = this.middleName;
  //   data['gender'] = this.gender;
  //   data['dob'] = this.dob;
  //   data['company'] = this.company;
  //   data['employeeGroupCompany'] = this.employeeGroupCompany;
  //   data['salutationCompany'] = this.salutationCompany;
  //   data['nationalityCompany'] = this.nationalityCompany;
  //   data['employmentType'] = this.employmentType;
  //   data['employmentStatus'] = this.employmentStatus;
  //   data['divisionParent'] = this.divisionParent;
  //   data['departmentParent'] = this.departmentParent;
  //   data['grade'] = this.grade;
  //   data['companyShift'] = this.companyShift;
  //   data['maritalStatusCompany'] = this.maritalStatusCompany;
  //   data['bloodGroupCompany'] = this.bloodGroupCompany;
  //   data['religionCompany'] = this.religionCompany;
  //   data['reasonForHiringCompany'] = this.reasonForHiringCompany;
  //   data['actualLocationCompany'] = this.actualLocationCompany;
  //   data['baseLocationCompany'] = this.baseLocationCompany;
  //   data['statutaryLocationCompany'] = this.statutaryLocationCompany;
  //   data['mobileNo'] = this.mobileNo;
  //   data['dateOfJoining'] = this.dateOfJoining;
  //   data['placeOfBirth'] = this.placeOfBirth;
  //   data['passportNo'] = this.passportNo;
  //   data['panNo'] = this.panNo;
  //   data['aadharCardNo'] = this.aadharCardNo;
  //   data['voterIdNo'] = this.voterIdNo;
  //   data['esiAccountNo'] = this.esiAccountNo;
  //   data['isPFApplicable'] = this.isPFApplicable;
  //   data['pfApplicableJoiningDate'] = this.pfApplicableJoiningDate;
  //   data['pfAccountNo'] = this.pfAccountNo;
  //   data['pfUidNo'] = this.pfUidNo;
  //   data['officialEmail'] = this.officialEmail;
  //   data['designation'] = this.designation;
  //   data['empCategory'] = this.empCategory;
  //   data['annualSalary'] = this.annualSalary;
  //   data['image'] = this.image;
  //   data['dateOfResigned'] = this.dateOfResigned;
  //   data['dateOfLeaving'] = this.dateOfLeaving;
  //   data['medicalClaimNo'] = this.medicalClaimNo;
  //   data['isESINominee'] = this.isESINominee;
  //   data['esicNoSatatus'] = this.esicNoSatatus;
  //   data['pfNoSatatus'] = this.pfNoSatatus;
  //   data['guardian'] = this.guardian;
  //   data['drivingLicenceNo'] = this.drivingLicenceNo;
  //   data['salaryMode'] = this.salaryMode;
  //   data['isLogined'] = this.isLogined;
  //   data['isOfferLetter'] = this.isOfferLetter;
  //   data['isDummy'] = this.isDummy;
  //   data['isCompanyAdmin'] = this.isCompanyAdmin;
  //   data['isDelete'] = this.isDelete;
  //   data['createdDate'] = this.createdDate;
  //   data['createdBy'] = this.createdBy;
  //   data['payrollCycle'] = this.payrollCycle;
  //   data['isAcceptTracking'] = this.isAcceptTracking;
  //   data['attendenceMode'] = this.attendenceMode;
  //   data['position'] = this.position;
  //   data['isFNF'] = this.isFNF;
  //   data['currentEmployeeNo'] = this.currentEmployeeNo;
  //   data['oldPassword'] = this.oldPassword;
  //   data['newPassword'] = this.newPassword;
  //   data['isAccount'] = this.isAccount;
  //   data['isNotAccount'] = this.isNotAccount;
  //   data['noAccountBranches'] = this.noAccountBranches;
  //   data['isEmployeeNoCorrect'] = this.isEmployeeNoCorrect;
  //   data['isChecked'] = this.isChecked;
  //   data['payrollStatus'] = this.payrollStatus;
  //   data['annualFigureLabel'] = this.annualFigureLabel;
  //   data['contractEmployee'] = this.contractEmployee;
  //   data['relievingLetterExist'] = this.relievingLetterExist;
  //   data['qualification'] = this.qualification;
  //   data['cource'] = this.cource;
  //   data['qualificationRemark'] = this.qualificationRemark;
  //   data['isPrevSal'] = this.isPrevSal;
  //   data['isCurrSal'] = this.isCurrSal;
  //   data['itSubmitFlag'] = this.itSubmitFlag;
  //   data['isDefault'] = this.isDefault;
  //   data['noOFLateMark'] = this.noOFLateMark;
  //   data['pFApplicableOnLimit'] = this.pFApplicableOnLimit;
  //   data['seniorEmployee'] = this.seniorEmployee;
  //   data['lwfApplicable'] = this.lwfApplicable;
  //   data['lwfNumber'] = this.lwfNumber;
  //   data['numberOne'] = this.numberOne;
  //   data['newcompCode'] = this.newcompCode;
  //   return data;
  // }
}
