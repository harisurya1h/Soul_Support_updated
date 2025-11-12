class UserProfile {
  final String firstName;
  final String? middleName;
  final String lastName;
  final String? email;
  final String? phone;
  final int? age;
  final String? gender;

  UserProfile({
    required this.firstName,
    this.middleName,
    required this.lastName,
    this.email,
    this.phone,
    this.age,
    this.gender,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        firstName: json['firstName'] as String,
        middleName: json['middleName'] as String?,
        lastName: json['lastName'] as String,
        email: json['email'] as String?,
        phone: json['phone'] as String?,
        age: json['age'] as int?,
        gender: json['gender'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'firstName': firstName,
        'middleName': middleName,
        'lastName': lastName,
        'email': email,
        'phone': phone,
        'age': age,
        'gender': gender,
      };
}
