import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import '../widgets/admin_layout.dart';

class AdminSectionScreen extends StatelessWidget {
  final String title;
  final String selectedItem;
  final List<String> columns;
  final List<List<String>> rows;

  const AdminSectionScreen({
    super.key,
    required this.title,
    required this.selectedItem,
    required this.columns,
    required this.rows,
  });

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      selectedItem: selectedItem,
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  'Recent $title',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: WidgetStateProperty.all(
                      const Color(0xFFF1F4F8),
                    ),
                    columns: columns.map((column) {
                      return DataColumn(
                        label: LocalizedText(
                          column,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      );
                    }).toList(),

                    rows: rows.map((row) {
                      return DataRow(
                        cells: row.map((value) {
                          return DataCell(
                            LocalizedText(
                              value,
                              style: const TextStyle(fontSize: 12),
                            ),
                          );
                        }).toList(),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
