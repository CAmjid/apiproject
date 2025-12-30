class UserModel {
  final String? id;
  final String? name;
  final String? email;
  final String? password;
  final int? phone;
  final String? createdAt;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.password,
    this.phone,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString(),
      name: json['name'],
      email: json['email'],
      password: json['password'],
      phone: json['phone'] is int
          ? json['phone']
          : int.tryParse(json['phone'].toString()),
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"name": name, "email": email, "password": password, "phone": phone};
  }
}
