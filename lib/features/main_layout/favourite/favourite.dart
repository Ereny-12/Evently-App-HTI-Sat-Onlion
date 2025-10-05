import 'package:evently_app/core/event_item.dart';
import 'package:evently_app/core/recourcese/colors_manager.dart';
import 'package:evently_app/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../l10n/app_localizations.dart';

class Favourite extends StatelessWidget {
  const Favourite({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
       child: SafeArea(
         child: Padding(
           padding: const EdgeInsets.all(8.0),
           child: Column(
             children: [
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  prefixIconColor: ColorsManager.blue,
                  hintText: AppLocalizations.of(context)!.search_for_event ,
                  hintStyle: GoogleFonts.inter(fontSize:14.sp ,
                      fontWeight:FontWeight.bold,
                      color: ColorsManager.blue )
                ),
              ),
               SizedBox(height: 16,),
               Expanded(
                 child: ListView.separated(
                   separatorBuilder: (context , index)=> SizedBox(height: 16,),
                            itemCount: 20,
                     itemBuilder: (context , index)=>EventItem(event: EventModel(
                   title: 'Meeting for Updating The Development Method ',
                 description: 'Meeting for Updating The Development Method ',
                 dateTime: DateTime.now(),
                     timeOfDay: TimeOfDay.now(),
                            categories: CategoryModel.getCategoriesWithAll(context)))
                 ),
               )],
           ),
         ),
       ),
    );
  }
}
