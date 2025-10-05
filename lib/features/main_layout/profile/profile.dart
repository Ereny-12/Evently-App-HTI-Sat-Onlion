import 'package:evently_app/core/recourcese/assets_manager.dart';
import 'package:evently_app/core/recourcese/colors_manager.dart';
import 'package:evently_app/features/main_layout/profile/build_drop_down.dart';
import 'package:evently_app/providers/config_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
      var configProvider = Provider.of<ConfigProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(16),
          width: double.infinity,
          decoration: BoxDecoration(
            color: ColorsManager.blue,
            borderRadius: BorderRadius.only(bottomLeft:Radius.circular(44) ),

          ),
          child: SafeArea(
            top: true,
            bottom: false,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                  Image.asset(ImageAssets.profile),
                SizedBox(width:16.w ,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Ereny Gamel" ,
                      style: GoogleFonts.inter(fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          color: ColorsManager.white),),
                    Text("Erenyg52@gmail.com" ,
                      style: GoogleFonts.inter(fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: ColorsManager.white),),

                  ],
                )
              ],
            ),
          ),
        ),
        SizedBox(height: 24.h,),
         BuildDropDown(
           onChange: (newTheme){
             configProvider.changeAppTheme(newTheme ==AppLocalizations.of(context)!.light?
             ThemeMode.light : ThemeMode.dark);
           },
           label:AppLocalizations.of(context)!.theme  ,
           menuItems: [AppLocalizations.of(context)!.light,
             AppLocalizations.of(context)!.dark],
           selectedItem:configProvider.isDarkEnabled?AppLocalizations.of(context)!.dark :
           AppLocalizations.of(context)!.light,),
        SizedBox(height: 16.h,),
         BuildDropDown(
           onChange :(newLang){
            configProvider.changAppLang(newLang ==
                "English"? "en" : "ar");
           },
           label: "Language",
           menuItems: ["English","Arabic"],
           selectedItem: configProvider.isEnglishEnabled?
           "English" : "Arabic", ),
          SizedBox(height: 260,),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16,horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                backgroundColor: ColorsManager.red,
                foregroundColor: ColorsManager.white,
              ),
              onPressed: (){},
              child: Row(
                children: [
                  Icon(Icons.logout),
                  SizedBox(width: 8.h,),
                  Text(AppLocalizations.of(context)!.log_out)
                ],
              )),
        )




      ],
    );
  }
}
