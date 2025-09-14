import 'package:flutter/material.dart';

class CategoryModel {
  String id;
  String name;
  IconData iconData;
  String imagePath;

  CategoryModel({required this.id,required this.name,required this.iconData,required this.imagePath});

  static List<CategoryModel> categoriesWithAll = [
  CategoryModel(id: "0", name: "All", iconData:Icons.all_inclusive_rounded, imagePath: "imagePath"),
    CategoryModel(id: "1", name: "Sports", iconData:Icons.sports_football_rounded, imagePath: "imagePath"),
    CategoryModel(id: "2", name: "BirthDay", iconData:Icons.cake_rounded, imagePath: "imagePath"),
    CategoryModel(id: "3", name: "Meeting", iconData:Icons.laptop, imagePath: "imagePath"),
    CategoryModel(id: "4", name: "Gaming", iconData:Icons.games, imagePath: "imagePath"),
    CategoryModel(id: "5", name: "eating", iconData:Icons.local_pizza, imagePath: "imagePath"),
    CategoryModel(id: "6", name: "Holiday", iconData:Icons.holiday_village, imagePath: "imagePath"),
    CategoryModel(id: "7", name: "Exhibition", iconData:Icons.water_drop_outlined, imagePath: "imagePath"),
    CategoryModel(id: "8", name: "workShop", iconData:Icons.workspace_premium_rounded, imagePath: "imagePath"),
    CategoryModel(id: "9", name: "BookClub", iconData:Icons.bookmark, imagePath: "imagePath"),


  ];

  static List<CategoryModel> categories = [
    CategoryModel(id: "1", name: "Sports", iconData:Icons.sports_football_rounded, imagePath: "imagePath"),
    CategoryModel(id: "2", name: "BirthDay", iconData:Icons.cake_rounded, imagePath: "imagePath"),
    CategoryModel(id: "3", name: "Meeting", iconData:Icons.laptop, imagePath: "imagePath"),
    CategoryModel(id: "4", name: "Gaming", iconData:Icons.games, imagePath: "imagePath"),
    CategoryModel(id: "5", name: "eating", iconData:Icons.local_pizza, imagePath: "imagePath"),
    CategoryModel(id: "6", name: "Holiday", iconData:Icons.holiday_village, imagePath: "imagePath"),
    CategoryModel(id: "7", name: "Exhibition", iconData:Icons.water_drop_outlined, imagePath: "imagePath"),
    CategoryModel(id: "8", name: "workShop", iconData:Icons.workspace_premium_rounded, imagePath: "imagePath"),
    CategoryModel(id: "9", name: "BookClub", iconData:Icons.bookmark, imagePath: "imagePath"),




  ];
}