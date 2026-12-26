import 'package:evently_app/core/recourcese/assets_manager.dart';
import 'package:evently_app/core/recourcese/colors_manager.dart';
import 'package:evently_app/core/widgets/custom_elveted_button.dart';
import 'package:evently_app/core/widgets/custom_tab_bar.dart';
import 'package:evently_app/core/widgets/custom_text_button.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:evently_app/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../l10n/app_localizations.dart';

class CreateEvent extends StatelessWidget {
   CreateEvent({super.key});

 final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.create_event),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(ImageAssets.meeting)),
                SizedBox(height: 16.h,),
                CustomTabBar(categories:CategoryModel.getCategories(context) ,
                    selectedBgColor:ColorsManager.blue ,
                    selectedFgColor: ColorsManager.white,
                    unselectedBgColor: Colors.transparent,
                    unselectedFgColor: ColorsManager.blue),
                SizedBox(height: 16.h,),
                Text(AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.labelLarge,),
                SizedBox(height: 8.h,),
                CustomTextFormField(
                  labelText: AppLocalizations.of(context)!.event_title,
                 prefixIcon: Icons.edit_note_rounded,
                 validator: ( input){
                   if(input == null || input.trim().isEmpty){
                     return " title is required";
                   }
                   return null;
                 },
                ),
                SizedBox(height: 16.h,),
                Text(AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.labelLarge,),
                SizedBox(height: 8.h,),
                CustomTextFormField(
                    labelText: AppLocalizations.of(context)!.event_description,
                  lines: 4,
                  validator: ( input){
                    if(input == null || input.trim().isEmpty){
                      return " description is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h,),
                Row(
                  children: [
                    Icon(Icons.date_range_outlined,color: Theme.of(context).textTheme.labelLarge?.color,),
                   SizedBox(width: 4,),
                    Text(AppLocalizations.of(context)!.event_date,
                      style: Theme.of(context).textTheme.labelLarge,),
                    Spacer(),
                  CustomTextButton(onPress:(){
                    showDatePicker(context: context,
                        firstDate:DateTime.now() ,
                        lastDate: DateTime.now().add(Duration(days: 365)));
                  } , text: AppLocalizations.of(context)!.choose_date)
                  ],
                ),
                SizedBox(height: 16.h,),
                Row(
                  children: [
                    Icon(Icons.access_time_outlined,color: Theme.of(context).textTheme.labelLarge?.color,),
                    SizedBox(width: 4,),
                    Text(AppLocalizations.of(context)!.event_time,
                      style: Theme.of(context).textTheme.labelLarge,),
                    Spacer(),
                    CustomTextButton(text: AppLocalizations.of(context)!.choose_time,
                      onPress:(){
                      showTimePicker(context: context, initialTime: TimeOfDay.now());
                    })
                  ],
                ),
                SizedBox(height: 24.h,),
                CustomElevatedButton(
                    onPress: _addEvent,
                    text: AppLocalizations.of(context)!.add_event)
              ],
            ),
          ),
        ),
      ),
    );
  }


   void _addEvent() {
    if(_formKey.currentState?.validate() == false)
      return;


   }

}

