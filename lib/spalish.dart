import 'package:app_bur/core/constants/app_colors.dart';
import 'package:app_bur/features/auth/view/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:async';

class Spalishapp extends StatefulWidget {
  const Spalishapp({super.key});

  @override
  State<Spalishapp> createState() => _SpalishappState();
}

class _SpalishappState extends State<Spalishapp> {
  @override
    void initState() {
    super.initState();
  
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => loginpage()),
      );
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.primary,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
        
          children: [
            
          SizedBox(height: 250,),
            
            SvgPicture.asset('assets/Hungry_.svg'),
             Spacer(),
             Image.asset('assets/image 1.png')
          
            
          ],
        ),
      ),
    );
  }
}