class User {
  final String userId;
  final String role;
  final String fullName;
  final String phoneNumber;
  final String email;
  double walletBalance;
  String status;

  User({
    required this.userId,
    required this.role,
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.walletBalance,
    required this.status,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['id'].toString(),
      role: json['role'],
      fullName: json['full_name'],
      phoneNumber: json['phone_number'],
      email: json['email'],
      walletBalance: (json['wallet_balance'] as num).toDouble(),
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': userId,
      'role': role,
      'full_name': fullName,
      'phone_number': phoneNumber,
      'email': email,
      'wallet_balance': walletBalance,
      'status': status,
    };
  }
}
