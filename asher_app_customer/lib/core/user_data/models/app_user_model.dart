import 'dart:convert';

class AppUserModel {
  String id;
  String? name;
  String? email;
  bool confirmEmail;
  String phoneNumber;
  String role;
  String? governmentId;
  String? nationality;
  bool userAgreementTermsAndPolicies;

  AppUserModel({
    required this.id,
    this.name,
    this.email,
    required this.confirmEmail,
    required this.phoneNumber,
    required this.role,
    required this.userAgreementTermsAndPolicies,
    this.governmentId,
    this.nationality
  });

  // Factory constructor for creating an instance from a JSON map.
  factory AppUserModel.fromMap(Map<String, dynamic> json) {
    return AppUserModel(
      id: json['id'],
      nationality: json['nationality'],
      governmentId: json['governmentId'],
      name: json['name'],
      email: json['email'],
      confirmEmail: json['confirmEmail'],
      phoneNumber: json['phoneNumber'],
      role: json['role'],
      userAgreementTermsAndPolicies: json['userAgreementTermsAndPolicies'],
    );
  }

  // Method for converting an instance into a JSON map.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'governmentId':governmentId,
      'nationality':nationality,
      'confirmEmail': confirmEmail,
      'phoneNumber': phoneNumber,
      'role': role,
      'userAgreementTermsAndPolicies': userAgreementTermsAndPolicies,
    };
  }

  String toJson() => json.encode(toMap());

  factory AppUserModel.fromJson(String source) =>
      AppUserModel.fromMap(json.decode(source));
}
