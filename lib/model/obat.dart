import 'dart:convert';
import 'package:http/http.dart' as http;
//import 'package:good_health/util/config.dart';

class Obat {
  final String idObat, nama, harga, satuan;
  bool isSelected;
  int jumlah;

  Obat(
      {required this.idObat,
      required this.nama,
      required this.harga,
      required this.satuan,
      this.isSelected = false,
      this.jumlah = 1});

  factory Obat.fromJson(Map<String, dynamic> json) {
    return Obat(
      idObat: json['id_obat'] != null ? json['id_obat'].toString() : '',
      nama: json['nama'] != null ? json['nama'].toString() : '',
      harga: json['harga'] != null ? json['harga'].toString() : '0',
      satuan: json['satuan'] != null ? json['satuan'].toString() : '');
  }
}

List<Obat> obatFromJson(jsonData) {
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
    return <Obat>[];
  }

  return items.map<Obat>((item) => Obat.fromJson(item)).toList();
}

// index
Future<List<Obat>> fetchObats() async {
 // String route = AppConfig.API_ENDPOINT + "obat/index.php";
  final response = await http.get(Uri.parse('http://10.0.2.2/goodhealth/obat/index.php'));

  if (response.statusCode == 200) {
    var jsonResp = json.decode(response.body);
    return obatFromJson(jsonResp);
  } else {
    throw Exception('Failed load , status : ${response.statusCode}');
  }
}
