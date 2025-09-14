import 'package:evently_app/core/recourcese/assets_manager.dart';
import 'package:evently_app/core/recourcese/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/category_model.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key, required this.event});
 final EventModel event ;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(horizontal: 24),
      width: double.infinity,
      height: 204.h,
      decoration: BoxDecoration(
        border: Border.all(color: ColorsManager.blue),
        borderRadius: BorderRadius.circular(16.r),
        image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(ImageAssets.meeting))
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Card(
           child: Padding(
             padding: const EdgeInsets.all(8.0),
             child: Column(
               children: [
                 Text("21",
                   style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 20)),
                 Text("Nov",
                   style:Theme.of(context).textTheme.labelSmall ),
               ],
             ),
           ),
         ),
          Spacer(),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(event.title,
                      style:Theme.of(context).textTheme.titleMedium,)
                  ),
                 IconButton(onPressed: (){},
                     icon:  Icon(Icons.favorite_border_outlined,
                       color: ColorsManager.blue,))
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class EventModel{
  final String title;
 final String description ;
 final DateTime dateTime;
 final TimeOfDay timeOfDay;
  final List<CategoryModel> categories;


  EventModel(  {required this.title,
    required this.categories,
    required this.description,
    required this.dateTime,
    required this.timeOfDay});
}
