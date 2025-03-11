import 'package:flutter/material.dart';

class TableView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          body: Container(
            height: constraints.maxHeight,
            width: constraints.maxWidth,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: List.generate(
                    10, (index) => DataColumn(label: Text('Col $index'))),
                rows: List.generate(
                    20,
                    (index) => DataRow(
                        cells: List.generate(
                            10, (index) => DataCell(Text('Cell $index'))))),
              ),
            ),
          ),
        );
      },
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: TableView(),
  ));
}
