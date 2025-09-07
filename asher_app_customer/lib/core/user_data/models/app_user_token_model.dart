import 'dart:convert';


class AppUserTokenModel {
  String id;
  String accessToken;
  String refreshToken;
  DateTime? expiration;

  AppUserTokenModel({
    required this.id,
    required this.accessToken,
    required this.refreshToken,
 
    this.expiration,
  });

  // Factory constructor for creating an instance from a JSON map.
  factory AppUserTokenModel.fromJson(Map<String, dynamic> json) {
    return AppUserTokenModel(
      id: json['id'],
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],

      expiration: json['expiration'] != null
          ? DateTime.parse(json['expiration'])
          : null,
    );
  }

  // Method for converting an instance into a JSON map.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'expiration': expiration?.toIso8601String(),
    };
  }

    String toJson() => json.encode(toMap());
}
