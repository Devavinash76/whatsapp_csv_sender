import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/contact_model.dart';
import '../services/api_service.dart';
import '../services/csv_parser.dart';
import '../widgets/csv_preview_table.dart';

class CsvUploadScreen extends StatefulWidget {
  const CsvUploadScreen({super.key});

  @override
  State<CsvUploadScreen> createState() => _CsvUploadScreenState();
}

class _CsvUploadScreenState extends State<CsvUploadScreen> {
  List<ContactModel> contacts = [];
  String? fileName;
  bool isLoading = false;
  bool apiSuccess = false;

  Future<bool> checkStoragePermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.storage.status;
      if (!status.isGranted) {
        status = await Permission.storage.request();
        return status.isGranted;
      }
      return true;
    }
    return true;
  }

  Future<void> pickCsvFile() async {
    final granted = await checkStoragePermission();
    if (!granted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Storage permission denied")));
      return;
    }

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );

    if (result != null) {
      File file = File(result.files.single.path!);
      setState(() {
        isLoading = true;
        fileName = file.path.split('/').last;
        apiSuccess = false;
      });

      final data = await CsvParserService.parseCsv(file);
      setState(() {
        contacts = data;
        isLoading = false;
      });
    }
  }

  Future<void> uploadToServer() async {
    if (contacts.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Please upload a CSV first")));
      return;
    }

    setState(() => isLoading = true);
    final success = await ApiService.uploadContacts(contacts);
    setState(() {
      isLoading = false;
      apiSuccess = success;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success ? "Uploaded successfully!" : "Upload failed!"),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );
  }

  void simulateMessageSend() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text("Simulating WhatsApp message send..."),
      backgroundColor: Colors.blueAccent,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CSV Upload & API Prototype')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: pickCsvFile,
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Select CSV File'),
                ),
                const SizedBox(width: 10),
                if (fileName != null)
                  Text('File: $fileName',
                      style: const TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 12),
            if (isLoading)
              const Center(child: CircularProgressIndicator())
            else if (contacts.isNotEmpty)
              Expanded(child: CsvPreviewTable(contacts: contacts))
            else
              const Expanded(
                child: Center(child: Text('No CSV file selected.')),
              ),
            const SizedBox(height: 20),
            if (contacts.isNotEmpty)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    icon: const Icon(Icons.cloud_upload),
                    onPressed: uploadToServer,
                    label: const Text('Upload to API'),
                  ),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.send),
                    onPressed: apiSuccess ? simulateMessageSend : null,
                    label: const Text('Send Message'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
