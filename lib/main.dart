import 'package:flutter/material.dart';
import 'screens/csv_upload_screen.dart';

void main() {
  runApp(const WhatsAppCsvApp());
}

class WhatsAppCsvApp extends StatelessWidget {
  const WhatsAppCsvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp CSV Sender',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const CsvUploadScreen(),
    );
  }
}
