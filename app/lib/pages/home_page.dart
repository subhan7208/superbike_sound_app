import 'package:app/widgets/brand_avatar.dart';
import 'package:app/widgets/search_bar_delegate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
       body: SafeArea(
         child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:  EdgeInsets.all(16.r),
                    child: Icon(Icons.menu),
                  ),
                
                ],
              ),
            ),


            SliverPersistentHeader(
                    pinned: true,
                    delegate: SearchBarDelegate(),
                    ),
     

            SliverToBoxAdapter(
              child: Row(
                children: [
                  BrandAvatar(),
                  BrandAvatar()
                ],
              )
            ),
            SliverToBoxAdapter(
              child: Text("Our Collection"),
            ),
            SliverGrid(
             delegate: SliverChildBuilderDelegate(
               childCount: 20,
               (context, index) {
                 
                 return Padding(
                   padding:  EdgeInsets.all(8.r),
                   child: Container(
                     decoration: BoxDecoration(
                       color: Colors.red,
                       image: DecorationImage(image: NetworkImage("https://cdn.bikedekho.com/processedimages/kawasaki/ninja-zx-6r/source/ninja-zx-6r68b55b945809c.jpg?imwidth=412&impolicy=resize")),
                       borderRadius: BorderRadius.circular(16.r)
                     ),
                     child: Text("Kawasaki ZX6r"),
                   ),
                 );
               },
             ), 
             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              )
             ),
          ],
         )
       ),
    );
  }
}

