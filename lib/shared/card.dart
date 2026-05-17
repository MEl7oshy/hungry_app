
import 'package:flutter/material.dart';

class CardItem extends StatelessWidget {
  const CardItem({super.key, required this.image, required this.text});



final String image;
final String text;






  @override
  Widget build(BuildContext context) {
    final isNetwork = image.startsWith('http://') || image.startsWith('https://');
    return  Card(

          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                isNetwork
                    ? Image.network(
                        image,
                        width: 160,
                        height: 110,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 160,
                            height: 110,
                            color: Colors.black12,
                          );
                        },
                      )
                    : Image.asset(image, width: 160),
                Text(text),
               
                  RichText(
  text: TextSpan(
    children: [
      WidgetSpan(
        child: Icon(Icons.star, color: Colors.amber, size: 16),
      ),
      TextSpan(
        text: ' 4.9',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    ],
  ),
)

                    
                     
               
                  ]
                
                    )
                 
                )
          

              
            );
  }
}