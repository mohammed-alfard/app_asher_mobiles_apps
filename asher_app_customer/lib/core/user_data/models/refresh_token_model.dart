class RefreshTokenModel {
  final String accessToken;
  final String refreshToken;

  RefreshTokenModel({required this.accessToken, required this.refreshToken});

    Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }
}
