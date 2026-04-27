class UserResponse {
  final bool success;
  final String? message;
  final User data;

  UserResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      success: json['success'],
      message: json['message'],
      data: User.fromJson(json['data']),
    );
  }
}

class User {
  final String id;
  final String name;
  final String email;
  final String avatar;
  final bool emailVerified;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
    required this.emailVerified,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      avatar: json['avatar'],
      emailVerified: json['email_verified'],
    );
  }
}
