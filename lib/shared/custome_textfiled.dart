import 'package:flutter/material.dart';
class CustomeTextfiled extends StatelessWidget {
  const CustomeTextfiled({super.key, required this.hinttext,  });

final String hinttext;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
                  
                  obscureText: true,
                   decoration: InputDecoration( 
                    enabledBorder: OutlineInputBorder(
                      
                      borderSide: BorderSide(color: Colors.white)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white)
                    ),
                    hintText: hinttext,
                    
                    fillColor: Colors.white,
                    filled: true
                   ),
                   
                  );
  }
}