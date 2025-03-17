import 'package:flutter/material.dart';
import 'package:tp1/PeriodicTableJSON.json.dart';
import 'package:tp1/Widgets/tableauPer.dart';
import 'package:tp1/providers/provider.dart';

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

  void toggleSlider(bool isVisible) {
    setState(() {
      showSlider = isVisible;
    });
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
                    toggleSlider(false);
                    ModeProvider().setNormal();
                  },
                ),
                ListTile(
                  title: const Text('Ébullition'),
                  onTap: () {
                    toggleSlider(true);
                    ModeProvider().setEbullition();
                  },
                ),
                ListTile(
                  title: const Text('Fusion'),
                  onTap: () {
                    toggleSlider(true);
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
                    min: 0,
                    max: 100,
                    divisions: 100,
                    label: sliderValue.round().toString(),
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
