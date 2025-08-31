class UserManual {
  final int id;
  final String name;
  final String email;

  UserManual({required this.id, required this.name, required this.email});

  // JSON → Dart
  factory UserManual.fromJson(Map<String, dynamic> json) {
    return UserManual(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }

  // Dart → JSON
  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "email": email};
  }
}
