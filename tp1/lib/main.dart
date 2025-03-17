import 'package:flutter/material.dart';
import 'package:tp1/PeriodicTableJSON.json.dart';
import 'package:tp1/Widgets/tableauPer.dart';
import 'package:tp1/providers/provider.dart';
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tp1',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePageWithHamburger(title: 'CAL tableau périodique'),
    );
  }
}

class MyHomePageWithHamburger extends StatefulWidget {
  const MyHomePageWithHamburger({super.key, required this.title});

  final String title;

  @override
  State<MyHomePageWithHamburger> createState() =>
      _MyHomePageWithHamburgerState();
}

class _MyHomePageWithHamburgerState extends State<MyHomePageWithHamburger> {
  bool showSlider = false;
  double sliderValue = 0;
  double minValue = 0;
  double maxValue = 100;

  void toggleSlider(bool isVisible, double min, double max) {
    setState(() {
      showSlider = isVisible;
      minValue = min;
      maxValue = max;
      sliderValue = min;
    });
  }

  void updateSliderRange(String metric) {
    final jsonMap = json.decode(jsonTablePer);
    final elements = jsonMap['elements'] as List<dynamic>;
    final values = elements.map((e) => e[metric]).whereType<double>().toList();
    if (values.isNotEmpty) {
      toggleSlider(true, values.reduce((a, b) => a < b ? a : b),
          values.reduce((a, b) => a > b ? a : b));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: 10),
            Text(widget.title),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              height: 120,
              color: Colors.lightBlue,
              child: const Center(
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            ExpansionTile(
              title: const Text('Menu Déroulant'),
              children: [
                ListTile(
                  title: const Text('Élément'),
                  onTap: () {
                    toggleSlider(false, 0, 100);
                    ModeProvider().setNormal();
                  },
                ),
                ListTile(
                  title: const Text('Ébullition'),
                  onTap: () {
                    updateSliderRange('boil');
                    ModeProvider().setEbullition();
                  },
                ),
                ListTile(
                  title: const Text('Fusion'),
                  onTap: () {
                    updateSliderRange('melt');
                    ModeProvider().setFusion();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: TableView(
              jsonTablePer: jsonTablePer,
            ),
          ),
          if (showSlider)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Slider(
                    value: sliderValue,
                    min: minValue,
                    max: maxValue,
                    divisions: 100,
                    label: sliderValue.toStringAsFixed(2),
                    onChanged: (double value) {
                      setState(() {
                        sliderValue = value;
                      });
                    },
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
