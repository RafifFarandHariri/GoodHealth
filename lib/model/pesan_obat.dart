import 'dart:convert' ;
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:good_health/util/config.dart';
import 'package:good_health/util/session.dart';
import 'pasien.dart';

class PesanObat {
  String idPesanObat,
      waktu,
      alamat,
      lat,
      lng,
      listPesanan,
      totalBiaya,
      ket;
  bool? isSelesai;

  Pasien? idPasien;

  PesanObat(
      {required this.idPesanObat,
      required this.idPasien,
      required this.waktu,
      required this.alamat,
      required this.lat,
      required this.lng,
      required this.listPesanan,
      required this.totalBiaya,
      required this.ket,
      this.isSelesai});

  factory PesanObat.fromJson(Map<String, dynamic> json) {
    return PesanObat(
      idPesanObat: json['id_pesan_obat'] != null ? json['id_pesan_obat'].toString() : '',
      idPasien: json['id_pasien'] != null ? Pasien.fromJson(json['id_pasien']) : null,
      waktu: json['waktu'] != null ? json['waktu'].toString() : '',
      alamat: json['alamat'] != null ? json['alamat'].toString() : '',
      lat: json['lat'] != null ? json['lat'].toString() : '0',
      lng: json['lng'] != null ? json['lng'].toString() : '0',
      listPesanan: json['list_pesanan'] != null ? json['list_pesanan'].toString() : '',
      totalBiaya: json['total_biaya'] != null ? json['total_biaya'].toString() : '0',
      ket: json['ket'] != null ? json['ket'].toString() : "",
      isSelesai: (json['is_selesai'] == "1" || json['is_selesai'] == 1) ? true : false);
  }
}

List<PesanObat> pesanObatFromJson(jsonData) {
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
    return <PesanObat>[];
  }

  return items.map<PesanObat>((item) => PesanObat.fromJson(item)).toList();
}

// index
// String route = AppConfig.API_ENDPOINT + "pesan_obat/index.php?id_pasien=$idPasien&is_selesai=$isSelesai";


Future<List<PesanObat>> fetchPesanObats({isSelesai}) async {
  isSelesai = isSelesai ?? "";
  final prefs = await SharedPreferences.getInstance();
  String idPasien = prefs.getString(ID_PASIEN) ?? "";
 

  final response = await http.get(Uri.parse('http://10.0.2.2/goodhealth/pesan_obat/index.php?id_pasien=$idPasien&is_selesai=$isSelesai')); 

  if (response.statusCode == 200) {
    var jsonResp = json.decode(response.body);
    return pesanObatFromJson(jsonResp);
  } else {
    throw Exception('Failed load, status : ${response.statusCode}');
  }
}

/*Future<List<PesanObat>> fetchPesanObats({isSelesai}) async {
  isSelesai = isSelesai ?? "";
  final prefs = await SharedPreferences.getInstance();
  String idPasien = prefs.getString(ID_PASIEN) ?? "";
 

  final response = await http.get(Uri.parse('http://10.0.2.2/goodhealth/pesan_obat/index.php?id_pasien=$idPasien')); 

  if (response.statusCode == 200) {
    var jsonResp = json.decode(response.body);
    return pesanObatFromJson(jsonResp);
  } else {
    throw Exception('Failed load, status : ${response.statusCode}');
  }
}*/

// create (POST)
Future pesanObatCreate(PesanObat pesanObat) async {
  final prefs = await SharedPreferences.getInstance();
  //String route = AppConfig.API_ENDPOINT + "pesan-obat/create.php";
  try {
    final response = await http.post(Uri.parse('http://10.0.2.2/goodhealth/pesan_obat/create.php'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          'id_pasien': prefs.getString(ID_PASIEN),
          'alamat': pesanObat.alamat,
          'lat': pesanObat.lat,
          'lng': pesanObat.lng,
          'list_pesanan': pesanObat.listPesanan,
          'total_biaya': pesanObat.totalBiaya,
          'ket': pesanObat.ket
        }));

    return response;
  } catch (e) {
    print("Error : ${e.toString()}");
    return null;
  }
}

// delete (GET)
Future deletePesanObat(id) async {
  //String route = AppConfig.API_ENDPOINT + "pesan-obat/delete.php?id=$id";
  final response = await http.get(Uri.parse('http://10.0.2.2/goodhealth/pesan_obat/delete.php?id=$id'));

  if (response.statusCode == 200) {
    var jsonResp = json.decode(response.body);
    return jsonResp['message'];
  } else {
    return response.body.toString();
  }
}

// update (GET)
Future updatePesanObat(id) async {
  //String route = AppConfig.API_ENDPOINT + "pesan-obat/update.php?id=$id";
  final response = await http.get(Uri.parse('http://10.0.2.2/goodhealth/pesan_obat/update.php?id=$id'));

  if (response.statusCode == 200) {
    var jsonResp = json.decode(response.body);
    return jsonResp['message'];
  } else {
    return response.body.toString();
  }
}
