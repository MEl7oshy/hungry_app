import 'package:app_bur/payment_page.dart';
import 'package:app_bur/spalish.dart';
import 'package:flutter/material.dart';
import 'payment_page.dart';

void main() {
  runApp(const Burapp());
}

class Burapp extends StatelessWidget {
  const Burapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Spalishapp());
  }
}
