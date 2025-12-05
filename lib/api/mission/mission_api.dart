import 'dart:async';
import 'dart:convert';
import 'package:tracker/models/mission.dart';
import 'package:tracker/api/mission/missionapi_response.dart';
import 'package:http/http.dart' as http;
import 'package:tracker/models/tracking.dart';

import '../login/login_api.dart';

class MissionAPI {
  static List<Tracking> trackingList = [];

  static Future<MissionApiResponse<List<Mission>>> getMissions(
      String token) async {
    try {
      var url = 'https://fdm.api.sciencepub.com.br/api/v1/missions';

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

      var listaMissoesJson = json.decode(response.body);

      if (response.statusCode == 200) {
        List<Mission> listaMissoes = missionListFromJson(listaMissoesJson);
        return MissionApiResponse.ok(listaMissoes);
      }
      return MissionApiResponse.error(
          "Erro ao fazer o login" "${response.statusCode}");
    } catch (error, exception) {
      print("Erro : $error > $exception ");
      return MissionApiResponse.error(
          "Sem comunicação ... tente mais tarde... ");
    }
  }

  static Future<bool> setStatus(
      int idMission, String token, String status) async {
    try {
      var url = 'https://fdm.api.sciencepub.com.br/api/v1/missions/$idMission';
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

  static Future<void> batchLocation(int idMission, String token) async {
    try {
      var url =
          'https://fdm.api.sciencepub.com.br/api/v1/missions/$idMission/tracking/batch';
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
      int idMission, String token, Tracking tracking) async {
    if (trackingList.isNotEmpty) {
      await batchLocation(idMission, token);
    }
    try {
      var url =
          'https://fdm.api.sciencepub.com.br/api/v1/missions/$idMission/tracking';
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
