import 'dart:convert';
import 'package:customer_app/models/customer.dart';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class CustomerService {
  static const String baseLink = "https://www.pqstec.com/InvoiceApps/Values/";

  static Future<List<Customer>> fetchCustomers(int page) async {
    final token = AuthService.getToken();
    if (token == null) throw Exception("Token not found");

    final uri = Uri.parse(baseLink + "GetCustomerList").replace(queryParameters: {
      'searchquery': '',
      'pageNo': page.toString(),
      'pageSize': '20',
      'SortyBy': 'Balance',
    });

    final response = await http.get(uri, headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });

    final data = json.decode(response.body);
    if (response.statusCode == 200 && data['Success'] == 1) {
      List customersJson = data['CustomerList'];
      return customersJson.map((e) => Customer.fromJson(e)).toList();
    } else {
      throw Exception(data['Message'] ?? "Failed to fetch customer");
    }
  }
}
