import 'dart:async';
import 'dart:convert';
import 'package:tracker/models/aircraft.dart';
import 'package:tracker/api/aircraft/aircraftapi_response.dart';
import 'package:http/http.dart' as http;
import 'package:tracker/models/tracking.dart';

import '../login/login_api.dart';

class AircraftAPI {
  static List<Tracking> trackingList = [];

  static Future<AircraftApiResponse<List<Aircraft>>> getAircrafts(
      String token) async {
    try {
      var url = 'https://fdm.api.sciencepub.com.br/api/v1/aircrafts';

      var response = await http.get(Uri.parse(url), headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer " + token
      });

      if (response.statusCode == 401) {
        String? newToken = await LoginApi.tokenRenew();
        if (newToken != '') {
          token = newToken;
        }
        response = await http.get(Uri.parse(url), headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer " + token
        });
      }

      var aircraftListJson = json.decode(response.body);

      if (response.statusCode == 200) {
        List<Aircraft> aircraftList = aircraftListFromJson(aircraftListJson);
        return AircraftApiResponse.ok(aircraftList);
      }
      return AircraftApiResponse.error(
          "Erro ao fazer o login" "${response.statusCode}");
    } catch (error, exception) {
      print("Erro : $error > $exception ");
      return AircraftApiResponse.error(
          "Sem comunicação ... tente mais tarde... ");
    }
  }

  static Future<bool> setStatus(
      int idAircraft, String token, String status) async {
    try {
      var url = 'https://fdm.api.sciencepub.com.br/api/v1/aircrafts/$idAircraft';
      print(url);

      final statusJson = jsonEncode({"status": status});

      var response = await http.patch(Uri.parse(url),
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer " + token
          },
          body: statusJson);

      //Pendente de mudança para 204
      if (response.statusCode == 200) {
        return true;
      }

      // Pendente de verificar se o erro é por conta de ter expirado o token

      return false;
    } catch (error, exception) {
      print("Erro : $error > $exception ");
      return false;
    }
  }

  static Future<void> batchLocation(int idAircraft, String token) async {
    try {
      var url =
          'https://fdm.api.sciencepub.com.br/api/v1/aircrafts/$idAircraft/tracking/batch';
      final trackingJson = jsonEncode(trackingList);
      var response = await http.post(Uri.parse(url),
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer " + token
          },
          body: trackingJson);
      print(trackingJson);
      print('Batch ' + response.statusCode.toString());
      if (response.statusCode == 200) {
        trackingList.clear();
        return;
      }
      return;
    } catch (error) {
      return;
    }
  }

  static Future<bool> sendLocation(
      int idAircraft, String token, Tracking tracking) async {
    if (trackingList.isNotEmpty) {
      await batchLocation(idAircraft, token);
    }
    try {
      var url =
          'https://fdm.api.sciencepub.com.br/api/v1/aircrafts/$idAircraft/tracking';
      var params = tracking.toJson();
      final trackingJson = jsonEncode(params);
      var response = await http.post(Uri.parse(url),
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer " + token
          },
          body: trackingJson);
      //Pendente de mudança para 204
      if (response.statusCode == 201) {
        return false;
      } else if (response.statusCode == 401) {
        return true;
      }
      trackingList.add(tracking);
      return false;
    } catch (error) {
      trackingList.add(tracking);
      return false;
    }
  }
}
