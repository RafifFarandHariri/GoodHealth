import 'dart:convert' ;

//import 'package:good_health/util/config.dart';
import 'package:http/http.dart' as http;

class Pasien {
  final String idPasien, nama, hp, email;

  Pasien({required this.idPasien, required this.nama, required this.hp, required this.email});

  factory Pasien.fromJson(Map<String, dynamic> json) {
    return Pasien(
      idPasien: json['id_pasien'] != null ? json['id_pasien'].toString() : '',
      nama: json['nama'] != null ? json['nama'].toString() : '',
      hp: json['hp'] != null ? json['hp'].toString() : '',
      email: json['email'] != null ? json['email'].toString() : '');
  }
}

List<Pasien> pasienFromJson(jsonData) {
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
    return <Pasien>[];
  }

  return items.map<Pasien>((item) => Pasien.fromJson(item)).toList();
}

// register pasien (POST)
Future pasienCreate(Pasien pasien) async {
  //String route = AppConfig.API_ENDPOINT + "/pasien/create.php";
  try {
    final response = await http.post(Uri.parse('http://10.0.2.2/goodhealth/pasien/create.php'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(
            {'nama': pasien.nama, 'hp': pasien.hp, 'email': pasien.email}));

    return response;
  } catch (e) {
    print("Error : ${e.toString()}");
    return null;
  }
}
