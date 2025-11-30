import 'dart:convert';
import 'package:http/http.dart' as http;
//import 'package:good_health/util/config.dart';

class Dokter {
  final String idDokter, nama, hp;

  Dokter({required this.idDokter, required this.nama, required this.hp});

  factory Dokter.fromJson(Map<String, dynamic> json) {
    return Dokter(
      idDokter: json['id_dokter'] != null ? json['id_dokter'].toString() : '',
      nama: json['nama'] != null ? json['nama'].toString() : '',
      hp: json['hp'] != null ? json['hp'].toString() : '');
  }
}

List<Dokter> dokterFromJson(jsonData) {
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
    return <Dokter>[];
  }

  return items.map<Dokter>((item) => Dokter.fromJson(item)).toList();
}

// index
Future<List<Dokter>> fetchDokters() async {
  //String route = AppConfig.API_ENDPOINT + "dokter/index.php";
  final response = await http.get(Uri.parse('http://10.0.2.2/goodhealth/dokter/index.php'));

  if (response.statusCode == 200) {
    var jsonResp = json.decode(response.body);
    return dokterFromJson(jsonResp);
  } else {
    //throw Exception('Failed load $route, status : ${response.statusCode}');
    throw Exception('Failed load, status : ${response.statusCode}');
  }
}
