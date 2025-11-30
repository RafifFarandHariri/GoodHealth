import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:good_health/util/config.dart';
import 'package:http/http.dart' as http;
import 'package:good_health/util/session.dart';
import 'pasien.dart';
import 'dokter.dart';

class RegisPoli {
  final String idRegisPoli, tglBooking, poli;
  final Pasien idPasien;
  final Dokter idDokter;

  RegisPoli(
      {required this.idRegisPoli,
      required this.idPasien,
      required this.idDokter,
      required this.tglBooking,
      required this.poli});

  factory RegisPoli.fromJson(Map<String, dynamic> json) {
    return RegisPoli(
      idRegisPoli: json['id_regis_poli'] != null ? json['id_regis_poli'].toString() : '',
      idPasien: Pasien.fromJson(json['id_pasien'] ?? {}),
      idDokter: Dokter.fromJson(json['id_dokter'] ?? {}),
      tglBooking: json['tgl_booking'] != null ? json['tgl_booking'].toString() : '',
      poli: json['poli'] != null ? json['poli'].toString() : '');
  }
}

List<RegisPoli> regisPoliFromJson(jsonData) {
  Iterable items;
  if (jsonData is List) {
    items = jsonData;
  } else if (jsonData is Map) {
    if (jsonData['data'] is List) {
      items = jsonData['data'];
    } else if (jsonData.values.any((v) => v is List)) {
      items = jsonData.values.firstWhere((v) => v is List);
    } else {
      items = jsonData.values;
    }
  } else {
    return <RegisPoli>[];
  }

  return items.map<RegisPoli>((item) => RegisPoli.fromJson(item)).toList();
}

// index (GET)
Future<List<RegisPoli>> fetchRegisPolis() async {
  final prefs = await SharedPreferences.getInstance();
  String idPasien = prefs.getString(ID_PASIEN) ?? "";
  //String route = AppConfig.API_ENDPOINT + "regis_poli/index.php?id_pasien=$idPasien";
  final response = await http.get(Uri.parse('http://10.0.2.2/goodhealth/regis_poli/index.php?id_pasien=$idPasien'));

  if (response.statusCode == 200) {
    var jsonResp = json.decode(response.body);
    return regisPoliFromJson(jsonResp);
  } else {
    throw Exception('Failed load, status : ${response.statusCode}');
  }
}

// create (POST)
Future regisPoliCreate(RegisPoli regisPoli) async {
  final prefs = await SharedPreferences.getInstance();
  //String route = AppConfig.API_ENDPOINT + "regis_poli/create.php";
  try {
    final response = await http.post(Uri.parse('http://10.0.2.2/goodhealth/regis_poli/create.php'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          'id_pasien': prefs.getString(ID_PASIEN),
          'id_dokter': regisPoli.idDokter.idDokter,
          'tgl_booking': regisPoli.tglBooking,
          'poli': regisPoli.poli
        }));

    return response;
  } catch (e) {
    print("Error : ${e.toString()}");
    return null;
  }
}

// delete (GET)
Future deleteRegisPoli(id) async {
  //String route = AppConfig.API_ENDPOINT + "regis-poli/delete.php?id=$id";
  final response = await http.get(Uri.parse('http://10.0.2.2/goodhealth/regis_poli/delete.php?id=$id'));

  if (response.statusCode == 200) {
    var jsonResp = json.decode(response.body);
    return jsonResp['message'];
  } else {
    return response.body.toString();
  }
}
