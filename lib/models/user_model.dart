class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? dateOfBirth;
  final String? gender;
  final String? membership;
  final String? customerId;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.dateOfBirth,
    this.gender,
    this.membership,
    this.customerId,
  });

  // Convert User to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'membership': membership,
      'customerId': customerId,
    };
  }

  // Create User from Map
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'],
      dateOfBirth: map['dateOfBirth'],
      gender: map['gender'],
      membership: map['membership'],
      customerId: map['customerId'],
    );
  }

  // Copy with method for updating user data
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? dateOfBirth,
    String? gender,
    String? membership,
    String? customerId,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      membership: membership ?? this.membership,
      customerId: customerId ?? this.customerId,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is User &&
      other.id == id &&
      other.name == name &&
      other.email == email &&
      other.phone == phone &&
      other.dateOfBirth == dateOfBirth &&
      other.gender == gender &&
      other.membership == membership &&
      other.customerId == customerId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      name.hashCode ^
      email.hashCode ^
      phone.hashCode ^
      dateOfBirth.hashCode ^
      gender.hashCode ^
      membership.hashCode ^
      customerId.hashCode;
  }
}
