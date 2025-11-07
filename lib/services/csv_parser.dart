import 'dart:io';
import 'package:csv/csv.dart';
import '../models/contact_model.dart';

class CsvParserService {
  static Future<List<ContactModel>> parseCsv(File file) async {
    final content = await file.readAsString();
    final rows = const CsvToListConverter().convert(content, eol: '\n');
    if (rows.isEmpty) return [];

    // Extract headers (ensure lowercased to avoid case mismatches)
    final headers = rows.first.map((e) => e.toString().trim().toLowerCase()).toList();
    final dataRows = rows.skip(1);

    final List<ContactModel> contacts = [];

    for (final row in dataRows) {
      final map = <String, String>{};
      for (int i = 0; i < headers.length && i < row.length; i++) {
        map[headers[i]] = row[i].toString().trim();
      }

      final phone = map['phone'] ?? '';
      final name = map['name'] ?? '';
      final custom1 = map['custom1'] ?? '';
      final language = map['language'] ?? 'en';

      // Basic phone validation: must start with + or be 8–15 digits
      final isValid = RegExp(r'^\+?\d{8,15}$').hasMatch(phone);

      contacts.add(ContactModel(
        phone: phone,
        name: name,
        custom1: custom1,
        language: language,
        valid: isValid,
      ));
    }

    return contacts;
  }
}
