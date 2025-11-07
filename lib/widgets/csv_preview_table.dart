import 'package:flutter/material.dart';
import '../models/contact_model.dart';

class CsvPreviewTable extends StatelessWidget {
  final List<ContactModel> contacts;
  const CsvPreviewTable({super.key, required this.contacts});

  @override
  Widget build(BuildContext context) {
    if (contacts.isEmpty) return const Text('No data found in CSV');

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        border: TableBorder.all(color: Colors.grey.shade300),
        columns: const [
          DataColumn(label: Text('NAME')),
          DataColumn(label: Text('PHONE')),
          DataColumn(label: Text('VALID')),
        ],
        rows: contacts.map((c) {
          return DataRow(
            color: WidgetStatePropertyAll(
                c.valid ? Colors.green.shade50 : Colors.red.shade50),
            cells: [
              DataCell(Text(c.name)),
              DataCell(Text(c.phone)),
              DataCell(Icon(
                c.valid ? Icons.check_circle : Icons.cancel,
                color: c.valid ? Colors.green : Colors.red,
              )),
            ],
          );
        }).toList(),
      ),
    );
  }
}
