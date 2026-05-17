import 'package:app_bur/core/constants/app_colors.dart';
import 'package:app_bur/root.dart';
import 'package:app_bur/shared/custome_textfiled.dart';
import 'package:app_bur/shared/text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class loginpage extends StatelessWidget {
  const loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
      },
      child: GestureDetector
      (
        onTap: () => FocusScope.of(context
        ).unfocus(),
        child: Scaffold(
        
        
          backgroundColor: AppColors.primary,
        
        
          body: SingleChildScrollView(
            child: Center(
              
              child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
               children: [
                SizedBox(height: 150,),
              SvgPicture.asset("assets/Hungry_.svg"),
                       Gap(17),
                      CustomeText(text: 'Welcome back,DiscoverThe Fast food', color: null,),
              Padding(
                padding: const EdgeInsets.all(10),
                       child: CustomeTextfiled(hinttext: "Email")),
              Gap(10),
               Padding(
                
                 padding: const EdgeInsets.all(10),
                 
               child:
               
                 CustomeTextfiled(
                  hinttext: "Password",
                  
                 ),
                 
                 
               ),
               GestureDetector(
                onTap: () {
                 print('succ') ;
                },
                    
                 child: 
                 
                 Padding(
                   padding: const EdgeInsets.all(20),
                   child: 
                   InkWell(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const HomePage()));
            },
            child: 
                   Container(
                    height: 55,
                    
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      color: Colors.white
                    ),width: double.infinity,
                    child: Center(child: Text("Login",
                    style: TextStyle(fontSize: 20,),)
                    
                    ),
                    
                   ),
                 ),
               ),
               )
               ]
              ),
              
            ),
          ),
        ),
      ),
    );
  }
}