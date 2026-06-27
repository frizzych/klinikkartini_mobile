import 'package:flutter/material.dart';
import 'package:klinikkartini_mobile/theme/app_theme.dart';

class AppTable extends StatelessWidget {
  final List<String> columns;
  final List<List<dynamic>> rows;
  final String? emptyMessage;
  final Map<String, Color>? statusMap;

  const AppTable({
    super.key,
    required this.columns,
    required this.rows,
    this.emptyMessage,
    this.statusMap,
  });

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        alignment: Alignment.center,
        child: Text(
          emptyMessage ?? 'Tidak ada data.',
          style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13.5),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(const Color(0xFFF9FAFB)),
        border: TableBorder(
          horizontalInside: BorderSide(color: AppColors.border.withOpacity(0.5)),
        ),
        columns: columns.map((c) => DataTableColumn(c)).toList(),
        rows: rows.map((cells) => DataRow(
          cells: cells.map((cell) => DataCell(_buildCell(cell))).toList(),
        )).toList(),
      ),
    );
  }

  Widget _buildCell(dynamic cell) {
    if (cell is Widget) return cell;
    final str = cell.toString();
    if (statusMap != null && statusMap!.containsKey(str.toLowerCase())) {
      final bg = statusMap![str.toLowerCase()]!;
      final textColor = bg == const Color(0xFFFEF3C7) || bg == const Color(0xFFD1FAE5)
          ? const Color(0xFF92400E)
          : const Color(0xFF1E40AF);
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(str, style: TextStyle(
          fontSize: 11, fontWeight: FontWeight.w700, color: textColor,
        )),
      );
    }
    return Text(str, style: const TextStyle(fontSize: 13, color: Color(0xFF374151)));
  }
}

class DataTableColumn extends DataColumn {
  DataTableColumn(String label) : super(
    label: Text(label, style: const TextStyle(
      fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF6B7280),
    )),
  );
}
