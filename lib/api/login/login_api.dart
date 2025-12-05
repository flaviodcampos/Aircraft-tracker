import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:tracker/models/user.dart';
import 'package:http/http.dart' as http;

import 'loginapi_response.dart';

class LoginApi {
  static Future<LoginApiResponse<User>> login(
      String email, String password) async {
    try {
      var url = 'https://fdm.api.sciencepub.com.br/api/v1/auth/login';
      Map params = {'email': email, 'password': password};
      //encode Map para JSON(string)
      var body = json.encode(params);
      var response = await http.post(Uri.parse(url),
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json"
          },
          body: body);

      if (response.statusCode == 308) {
        response = await http.post(
            Uri.parse(response.headers["location"].toString()),
            headers: {
              "Content-Type": "application/json",
              "Accept": "application/json"
            },
            body: body);
      }

      Map<String, dynamic> mapResponse = json.decode(response.body);

      if (response.statusCode == 200) {
        final usuario = User.fromJson(mapResponse);
        return LoginApiResponse.ok(usuario);
      }
      return LoginApiResponse.error(
          "Erro ao fazer o login" "${response.statusCode}");
    } catch (error, exception) {
      print("Erro : $error > $exception ");
      return LoginApiResponse.error("Sem comunicação ... tente mais tarde... ");
    }
  }

  static Future<String> tokenRenew () async {
    const _storage = FlutterSecureStorage();

    String? email = await _storage.read(key: 'email');
    String? password = await _storage.read(key: 'password');

    LoginApiResponse response = await LoginApi.login(email!, password!);
    if (response.ok) {
      User user = response.getUserAPI();
      return user.accessToken;
    } else {
      return '';
    }
  }

}
