import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';



class AuthService {
  static const String baseLink = "https://www.pqstec.com/InvoiceApps/Values/";

  static Future<bool> login(String username, String password, int comId) async {
    final uri = Uri.parse(baseLink + "LogIn").replace(queryParameters: {
      'UserName': username,
      'Password': password,
      'ComId': comId.toString(),
    });

    final response = await http.get(uri, headers: {
      "Accept": "application/json",
    });

    final data = json.decode(response.body);
    if (response.statusCode == 200 && data['Token'] != null) {
      // Save token in GetStorage
      final box = GetStorage();
      box.write('token', data['Token']);
      return true;
    } else {
      throw Exception(data['Message'] ?? "Login failed");
    }
  }

  static String? getToken() {
    final box = GetStorage();
    return box.read('token');
  }
}
