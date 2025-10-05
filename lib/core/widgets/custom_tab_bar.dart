import 'package:flutter/material.dart';

import '../../features/main_layout/home/custom_tab_item.dart';
import '../../models/category_model.dart';
import '../recourcese/colors_manager.dart';

class CustomTabBar extends StatefulWidget {
   CustomTabBar({super.key, required this.categories,
     required this.selectedBgColor,
     required this.selectedFgColor,
     required this.unselectedBgColor,
     required this.unselectedFgColor});
  final List<CategoryModel> categories;
   final Color selectedBgColor;
   final Color selectedFgColor;
   final Color unselectedBgColor;
   final Color unselectedFgColor;
  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  int selectIndex = 0;
  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(
      length: widget.categories.length,
      child: TabBar(
          onTap: (index){
            setState(() {
              selectIndex = index;
            });
          },
          isScrollable: true,
          indicatorColor: Colors.transparent,
          tabs: widget.categories.map(
                  (category)=>CustomTabItem(category: category,
                selectedBgColor:widget.selectedBgColor ,
                selectedFgColor: widget.selectedFgColor,
                unselectedBgColor: widget.unselectedBgColor,
                unselectedFgColor: widget.unselectedFgColor,
                isSelected: selectIndex == CategoryModel.getCategoriesWithAll(context).indexOf(category) ,)
          ).toList()  ),
    );
  }
}
