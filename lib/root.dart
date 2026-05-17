
import 'package:app_bur/card.dart';
import 'package:app_bur/core/constants/app_colors.dart';
import 'package:app_bur/data/models/product.dart';
import 'package:app_bur/data/repositories/products_repo.dart';
import 'package:app_bur/shared/card.dart';
import 'package:app_bur/shared/search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = ProductsRepo();
    return GestureDetector(
    onTap: () => FocusScope.of(context
    
    ).unfocus(),
      child: Scaffold(
      
      backgroundColor: Colors.white,
      
      body: 
      
      
      SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        
        
        Gap(50),
        
        Padding(
          padding: const EdgeInsets.all(17),
          child: SvgPicture.asset("assets/Hungry_.svg",color: AppColors.primary,),
          
        ),
        Gap(20),
            
         TextSearch(),
         FutureBuilder<List<Product>>(
          future: repo.fetchProducts(limit: 20),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (snapshot.hasError) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Failed to load products',
                  style: TextStyle(color: Colors.red.shade700),
                ),
              );
            }

            final products = snapshot.data ?? const <Product>[];

            return GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: products.length,
              gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,

                      childAspectRatio: 0.7,
                      mainAxisSpacing: 10

                  ),
              itemBuilder: (context, index) {
                final p = products[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CardPage()),
                    );
                  },
                  child: CardItem(image: p.imageUrl, text: p.title),
                );
              },
            );
          },
         ),
        
        
        
           
          
            
           
          
             
             
          ]
        ),
      ),
      )
    );
  }
}