class User {
  final String email;
  final String name;
  final String? avatar;

  User({required this.email, required this.name, this.avatar});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      avatar: json['avatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'email': email, 'name': name, 'avatar': avatar};
  }

  User copyWith({String? email, String? name, String? avatar}) {
    return User(
      email: email ?? this.email,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
    );
  }

  @override
  String toString() => 'User(email: $email, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is User &&
        other.email == email &&
        other.name == name &&
        other.avatar == avatar;
  }

  @override
  int get hashCode => email.hashCode ^ name.hashCode ^ avatar.hashCode;
}
