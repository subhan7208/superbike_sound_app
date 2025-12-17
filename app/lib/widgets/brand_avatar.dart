import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";

class BrandAvatar extends StatelessWidget {
  const BrandAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(left: 8.r,top: 16.r,right: 8.r),
      child: CircleAvatar(radius: 48.r, 
      backgroundImage: NetworkImage("https://mechatronicshub.wordpress.com/wp-content/uploads/2016/11/honda-logo-wallpaper-9.png"),
      ),
    );
  }
}
