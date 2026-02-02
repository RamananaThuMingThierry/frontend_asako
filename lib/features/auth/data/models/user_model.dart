class UserModel {
  final int id;
  final String? avatar;
  final String name;
  final String email;
  final String contact;

  UserModel({
    required this.id,
    required this.avatar,
    required this.name,
    required this.email,
    required this.contact,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json["id"] as num).toInt(),
      avatar: json["avatar"],
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      contact: json["contact"] ?? "",
    );
  }
}
