class SearchSurveyResponse {
  int? success;
  String? msg;
  List<States>? states;
  List<Zones>? zones;
  List<Constituencies>? constituencies;
  List<Divisions>? divisions;

  SearchSurveyResponse(
      {this.success,
        this.msg,
        this.states,
        this.zones,
        this.constituencies,
        this.divisions});

  SearchSurveyResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    if (json['states'] != null) {
      states = <States>[];
      json['states'].forEach((v) {
        states!.add(new States.fromJson(v));
      });
    }
    if (json['zones'] != null) {
      zones = <Zones>[];
      json['zones'].forEach((v) {
        zones!.add(new Zones.fromJson(v));
      });
    }
    if (json['constituencies'] != null) {
      constituencies = <Constituencies>[];
      json['constituencies'].forEach((v) {
        constituencies!.add(new Constituencies.fromJson(v));
      });
    }
    if (json['divisions'] != null) {
      divisions = <Divisions>[];
      json['divisions'].forEach((v) {
        divisions!.add(new Divisions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    if (this.states != null) {
      data['states'] = this.states!.map((v) => v.toJson()).toList();
    }
    if (this.zones != null) {
      data['zones'] = this.zones!.map((v) => v.toJson()).toList();
    }
    if (this.constituencies != null) {
      data['constituencies'] =
          this.constituencies!.map((v) => v.toJson()).toList();
    }
    if (this.divisions != null) {
      data['divisions'] = this.divisions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class States {
  int? id;
  String? name;
  int? status;
  String? createdAt;
  String? updatedAt;

  States({this.id, this.name, this.status, this.createdAt, this.updatedAt});

  States.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Zones {
  int? id;
  int? stateId;
  String? name;
  int? status;
  String? createdAt;
  String? updatedAt;

  Zones(
      {this.id,
        this.stateId,
        this.name,
        this.status,
        this.createdAt,
        this.updatedAt});

  Zones.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    stateId = json['state_id'];
    name = json['name'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['state_id'] = this.stateId;
    data['name'] = this.name;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Zones && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class Constituencies {
  int? id;
  int? zoneId;
  String? name;
  int? status;
  String? createdAt;
  String? updatedAt;

  Constituencies(
      {this.id,
        this.zoneId,
        this.name,
        this.status,
        this.createdAt,
        this.updatedAt});

  Constituencies.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    zoneId = json['zone_id'];
    name = json['name'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['zone_id'] = this.zoneId;
    data['name'] = this.name;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Constituencies && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class Divisions {
  int? id;
  int? constituencyId;
  String? name;
  int? status;
  String? createdAt;
  String? updatedAt;

  Divisions(
      {this.id,
        this.constituencyId,
        this.name,
        this.status,
        this.createdAt,
        this.updatedAt});

  Divisions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    constituencyId = json['constituency_id'];
    name = json['name'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['constituency_id'] = this.constituencyId;
    data['name'] = this.name;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Divisions && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
