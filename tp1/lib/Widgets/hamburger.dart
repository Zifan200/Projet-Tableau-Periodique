import 'package:flutter/material.dart';

class HamburgerMenu extends StatelessWidget {
  const HamburgerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu),
      onPressed: () {
        // Ouvre le tiroir (Drawer) depuis le Scaffold
        Scaffold.of(context).openDrawer();
      },
    );
  }
}
