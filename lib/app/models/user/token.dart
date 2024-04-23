class TokenModel {
  String token;
  String refreshToken;

  TokenModel({required this.token, required this.refreshToken});

  factory TokenModel.fromJson(Map<String, dynamic> json) {
    return TokenModel(
      token: json["token"],
      refreshToken: json["refresh_token"],
    );
  }
}
