import 'dart:convert';

import 'package:http/http.dart';
//import 'package:good_health/model/pasien.dart';
//import 'package:good_health/util/config.dart';
import 'package:http/http.dart' as http;

class User {
  final String? idUser;
  final String username;
  final String password;
  final String? idPasien;

  User({this.idUser, required this.username, required this.password, this.idPasien});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      idUser: json['id_user'] != null ? json['id_user'].toString() : null,
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      idPasien: json['id_pasien'] != null
          ? (json['id_pasien'] is Map
              ? (json['id_pasien']['id_pasien'] != null
                  ? json['id_pasien']['id_pasien'].toString()
                  : null)
              : json['id_pasien'].toString())
          : null,
    );
  }
}

// login (POST)
Future<Response?> login(User user) async {
  //String route = AppConfig.API_ENDPOINT + "/login.php";
  try {
    final response = await http.post(Uri.parse('http://10.0.2.2/goodhealth/login.php'),
        headers: {"Content-Type": "application/json"},
        body:
            jsonEncode({'username': user.username, 'password': user.password, 'idPasien': user.idPasien}));

    print(response.body.toString());

    return response;
  } catch (e) {
    print("Error : ${e.toString()}");
    return null;
  }
}


