import 'package:flutter/material.dart';

class ButtonScreen extends StatelessWidget {

  static const name = 'buttons_screen';
  const ButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Buttons Screen'),),
      body: Placeholder(),
    );
  }
}