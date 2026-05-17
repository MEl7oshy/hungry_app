import 'package:flutter/material.dart';

class CustomeText extends StatelessWidget {
    CustomeText({super.key, required this.text,  required this.color});
final String text;
final Color? color;
  @override
  Widget build(BuildContext context) {
    return Text(text,
            
            style: TextStyle(
              fontSize: 16,
              color: color ??Colors.white
            ),
            );
  }
}