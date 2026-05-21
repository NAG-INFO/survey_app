import 'package:intl/intl.dart';

class GetDashboardDetails {
  int? success;
  String? msg;
  Data? data;


  GetDashboardDetails({this.success, this.msg, this.data});

  GetDashboardDetails.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  Map<dynamic,dynamic>? assignedConstituencies;
  int? totalSurveys;
  int? completedToday;
  Map<String, int>? dateWiseSurveys;
  int? i20250503;
  int? i20250504;
  int? i20250505;
  int? i20250506;
  int? i20250507;
  int? i20250508;
  int? i20250509;

  Data({
    this.assignedConstituencies,
    this.totalSurveys,
    this.completedToday,
    this.dateWiseSurveys,
    this.i20250503,
    this.i20250504,
    this.i20250505,
    this.i20250506,
    this.i20250507,
    this.i20250508,
    this.i20250509});

  Data.fromJson(Map<String, dynamic> json) {
    assignedConstituencies = json['assigned_constituencies'] != null
        ? Map<String, dynamic>.from(json['assigned_constituencies'])
        : null;
    totalSurveys = json['total_surveys'];
    completedToday = json['completed_today'];
    dateWiseSurveys = {}; // Initialize it first!
    json.forEach((key, value) {
      if (RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(key)) {
        dateWiseSurveys?[formatDate(key)] = value;
      }
    });
    i20250503 = json['2025-05-03'];
    i20250504 = json['2025-05-04'];
    i20250505 = json['2025-05-05'];
    i20250506 = json['2025-05-06'];
    i20250507 = json['2025-05-07'];
    i20250508 = json['2025-05-08'];
    i20250509 = json['2025-05-09'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['assigned_constituencies'] = this.assignedConstituencies;
    data['total_surveys'] = this.totalSurveys;
    data['completed_today'] = this.completedToday;
    data['2025-05-03'] = this.i20250503;
    data['2025-05-04'] = this.i20250504;
    data['2025-05-05'] = this.i20250505;
    data['2025-05-06'] = this.i20250506;
    data['2025-05-07'] = this.i20250507;
    data['2025-05-08'] = this.i20250508;
    data['2025-05-09'] = this.i20250509;
    return data;
  }
}
class AssignedConstituencies {
  String? one;
  String? two;

  AssignedConstituencies({this.one, this.two});

  factory AssignedConstituencies.fromJson(Map<String, dynamic> json) {
    return AssignedConstituencies(
      one: json['1'],
      two: json['2'],
    );
  }

  List<String> get values {
    return [one, two].whereType<String>().toList(); // filters out nulls
  }
}

String formatDate(String inputDate) {
  final parsedDate = DateTime.parse(inputDate); // Parses '2025-05-07'
  final formatter = DateFormat('MMM d'); // Outputs like 'May 7'
  return formatter.format(parsedDate);
}
/*class AssignedConstituencies {
  String? s1;
  String? s2;

  AssignedConstituencies({this.s1, this.s2});

  AssignedConstituencies.fromJson(Map<String, dynamic> json) {
    s1 = json['1'];
    s2 = json['2'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['1'] = this.s1;
    data['2'] = this.s2;
    return data;
  }
}*/
