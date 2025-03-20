import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp1/PeriodicTableJSON.json.dart';
import 'package:tp1/Widgets/tableauPer.dart';
import 'package:tp1/providers/provider.dart';
import 'dart:convert';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ModeProvider(),
      child: const MyApp(),
    ),
  );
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
  String sliderLabel = '';

  String orientation = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _detectOrientation();
    });
  }

  void _detectOrientation() {
    final currentOrientation = MediaQuery.of(context).orientation;
    setState(() {
      orientation =
          currentOrientation == Orientation.portrait ? 'Portrait' : 'Paysage';
      if (currentOrientation == Orientation.portrait) {
        Provider.of<ModeProvider>(context, listen: false).setPortrait();
      } else {
        Provider.of<ModeProvider>(context, listen: false).setLandscape();
      }
    });
  }

  Future<Map<String, dynamic>> _loadJsonData() async {
    return json.decode(jsonTablePer);
  }

  void toggleSlider(bool isVisible, double min, double max) {
    setState(() {
      showSlider = isVisible;
      minValue = min;
      maxValue = max;
      sliderValue = min;
      Provider.of<ModeProvider>(context, listen: false).setSliderValue(min);
    });
  }

  void updateSliderRange(String metric, String label, List<dynamic> elements) {
    final values = elements
        .map((e) => e[metric])
        .where((value) => value != null && value is num)
        .map((value) => value.toDouble())
        .toList();

    if (values.isNotEmpty) {
      double minValue = values.reduce((a, b) => a < b ? a : b);
      double maxValue = values.reduce((a, b) => a > b ? a : b);

      toggleSlider(true, minValue, maxValue);

      setState(() {
        sliderLabel = label;
      });
    } else {
      print('Aucune valeur valide trouvée pour "$metric".');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              height: 120,
              color: Colors.lightBlue,
              child: const Center(
                child: Text('Menu',
                    style: TextStyle(color: Colors.white, fontSize: 20)),
              ),
            ),
            FutureBuilder<Map<String, dynamic>>(
              future: _loadJsonData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Text('Erreur: ${snapshot.error}');
                } else {
                  final jsonMap = snapshot.data!;
                  final elements = jsonMap['elements'] as List<dynamic>;

                  return ExpansionTile(
                    title: const Text('Menu Déroulant'),
                    children: [
                      ListTile(
                        title: const Text('Élément'),
                        onTap: () {
                          toggleSlider(false, 0, 100);
                          Provider.of<ModeProvider>(context, listen: false)
                              .setNormal();
                        },
                      ),
                      ListTile(
                        title: const Text('Ébullition'),
                        onTap: () {
                          updateSliderRange('boil', 'Ébullition', elements);
                          Provider.of<ModeProvider>(context, listen: false)
                              .setEbullition();
                        },
                      ),
                      ListTile(
                        title: const Text('Fusion'),
                        onTap: () {
                          updateSliderRange('melt', 'Fusion', elements);
                          Provider.of<ModeProvider>(context, listen: false)
                              .setFusion();
                        },
                      ),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: TableView(jsonTablePer: jsonTablePer),
          ),
          if (showSlider)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    sliderLabel,
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Slider(
                      value: sliderValue,
                      min: minValue,
                      max: maxValue,
                      divisions: 100,
                      label: sliderValue.toStringAsFixed(2),
                      onChanged: (double value) {
                        setState(() {
                          sliderValue = value;
                          Provider.of<ModeProvider>(context, listen: false)
                              .setSliderValue(value);
                        });
                      },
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
