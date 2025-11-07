class ContactModel {
  final String phone;
  final String name;
  final String custom1;
  final String language;
  final bool valid;

  ContactModel({
    required this.phone,
    required this.name,
    required this.custom1,
    required this.language,
    required this.valid,
  });

  factory ContactModel.fromCsvRow(List<dynamic> row) {
    final phone = row.isNotEmpty ? row[0].toString().trim() : '';
    final name = row.length > 1 ? row[1].toString().trim() : '';
    final custom1 = row.length > 2 ? row[2].toString().trim() : '';
    final language = row.length > 3 ? row[3].toString().trim() : '';

    // ✅ Basic phone validation (8–15 digits, optional +)
    final isValid = RegExp(r'^\+?\d{8,15}$').hasMatch(phone);

    return ContactModel(
      phone: phone,
      name: name,
      custom1: custom1,
      language: language,
      valid: isValid,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'name': name,
      'custom1': custom1,
      'language': language,
      'valid': valid,
    };
  }
}
