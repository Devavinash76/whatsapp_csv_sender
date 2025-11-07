import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/contact_model.dart';

class ApiService {
  static const _baseUrl = 'https://jsonplaceholder.typicode.com/posts'; // demo endpoint

  static Future<bool> uploadContacts(List<ContactModel> contacts) async {
    try {
      final body = jsonEncode({
        "contacts": contacts.map((c) => c.toJson()).toList(),
      });

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      if (response.statusCode == 201) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
