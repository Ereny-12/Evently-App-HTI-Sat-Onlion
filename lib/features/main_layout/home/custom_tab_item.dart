import 'package:evently_app/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class  CustomTabItem extends StatelessWidget {
  const  CustomTabItem({super.key,
    required this.category,
    required this.selectedBgColor,
    required this.selectedFgColor,
    required this.unselectedBgColor, required this.unselectedFgColor, required this.isSelected});
   final  CategoryModel category;
   final Color selectedBgColor;
  final Color selectedFgColor;
  final Color unselectedBgColor;
  final Color unselectedFgColor;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 16,vertical: 10),
      decoration: BoxDecoration(
       color: isSelected ? selectedBgColor: unselectedBgColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: selectedBgColor,width: 1)
      ),
      child: Row(
        children: [
          Icon(category.iconData,color: isSelected ? selectedFgColor: unselectedFgColor,),
          SizedBox(width: 8.w,),
          Text(category.name,style: GoogleFonts.inter(color: isSelected? selectedFgColor :unselectedFgColor,fontSize: 14,fontWeight: FontWeight.w500),),
        ],
      ),
    );
  }
}
