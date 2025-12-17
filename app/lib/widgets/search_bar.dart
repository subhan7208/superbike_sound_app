import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";

class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 8.w, right: 8.w),
      child: Container(
        height: 64,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search....",
              icon: Icon(Icons.search),
              enabledBorder: InputBorder.none,
            ),
          ),
        ),
      ),
    );
  }
}
