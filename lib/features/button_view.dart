
import 'package:app_bur/core/constants/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ButtonView extends StatelessWidget {
  const ButtonView({super.key, 
  required this.image,
   required this.text,
  required this.desc, 
  this.onadd,
   this.onmin,
    this.onremove, required this.number});

    
  final String image;
  final String text;
  final String desc;
  final int number;

  final Function()?onadd;
  final Function()?onmin;
  final Function()?onremove;



  @override
  Widget build(BuildContext context) {
    return Card(
          color: Colors.white,
           child: Padding(
             padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
             child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(image,height: 100,width: 100,),
                    Text(text,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                    Text(desc,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)

                    
                    
                  ],
                ),
                 Column(
                  children: [
                    Row(
                      
                      children: [
                        GestureDetector(
                          
                          onTap: onadd,
                          
                          child: CircleAvatar(
                            backgroundColor: AppColors.primary,
                            child: Icon(CupertinoIcons.add,color: Colors.white,),
                             
                          ),
                          
                        ),
                        Gap(15),
                        Text(number.toString(),style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,
                        fontSize: 18
                        ),
                        
                        ),
                        Gap(15),
                         GestureDetector(
                          onTap: onmin,
                          child: CircleAvatar(
                            backgroundColor: AppColors.primary,
                            child: Icon(CupertinoIcons.minus,color: Colors.white,),
                             
                          ),
                        ),

                      ],
                    ),
                    Gap(12),
                   GestureDetector(
                  onTap: onremove,
                  child: Container(
                    height: 50,
                    width: 130,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        "Remove",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                )
                  ],
                  
                )
              ],
             ),
             
           ),
                 
         );
  }
}