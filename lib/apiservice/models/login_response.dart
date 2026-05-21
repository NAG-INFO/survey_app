class loginResponseModel {
  int? success;
  String? msg;
  String? token;
  dynamic otp;
  User? user;

  loginResponseModel({this.success, this.msg, this.token, this.otp, this.user});

  loginResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    token = json['token'];
    otp = json['otp'];
    user = json['user'] != null && !(json['user'] is List)? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    data['token'] = this.token;
    data['otp'] = this.otp;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? name;
  // Null? email;
  String? phone;
  String? address;
  String? district;
  // Null? otpCode;
  // Null? otpExpiresAt;
  int? draft;
  int? status;
  String? createdAt;
  String? updatedAt;
  // Null? latitude;
  // Null? longitude;
  // Null? androidDeviceId;
  // Null? iosDeviceId;

  User(
      {this.id,
        this.name,
        // this.email,
        this.phone,
        this.address,
        this.district,
        // this.otpCode,
        // this.otpExpiresAt,
        this.draft,
        this.status,
        this.createdAt,
        this.updatedAt,
        // this.latitude,
        // this.longitude,
        // this.androidDeviceId,
        // this.iosDeviceId
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    // email = json['email'];
    phone = json['phone'];
    address = json['address'];
    district = json['district'];
    // otpCode = json['otp_code'];
    // otpExpiresAt = json['otp_expires_at'];
    draft = json['draft'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    // latitude = json['latitude'];
    // longitude = json['longitude'];
    // androidDeviceId = json['android_device_id'];
    // iosDeviceId = json['ios_device_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    // data['email'] = this.email;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['district'] = this.district;
    // data['otp_code'] = this.otpCode;
    // data['otp_expires_at'] = this.otpExpiresAt;
    data['draft'] = this.draft;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    // data['latitude'] = this.latitude;
    // data['longitude'] = this.longitude;
    // data['android_device_id'] = this.androidDeviceId;
    // data['ios_device_id'] = this.iosDeviceId;
    return data;
  }
}

