class LoginResponse {
  final bool success;
  final String message;
  final LoginData? data;

  LoginResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json["success"],
      message: json["message"],
      data: json["data"] == null
          ? null
          : LoginData.fromJson(json["data"]),
    );
  }
}

class LoginData {
  final String token;
  final UserModel user;

  LoginData({
    required this.token,
    required this.user,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      token: json["token"],
      user: UserModel.fromJson(json["user"]),
    );
  }
}

class UserModel {
  final String id;
  final String fullName;
  final String accountNumber;
  final String phone;
  final String email;

  UserModel({
    required this.id,
    required this.fullName,
    required this.accountNumber,
    required this.phone,
    required this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["_id"],
      fullName: json["fullName"],
      accountNumber: json["accountNumber"],
      phone: json["phone"],
      email: json["email"],
    );
  }
}