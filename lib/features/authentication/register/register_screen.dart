import 'package:evently_app/core/recourcese/assets_manager.dart';
import 'package:evently_app/core/recourcese/colors_manager.dart';
import 'package:evently_app/core/routes_manager.dart';
import 'package:evently_app/core/utiles.dart';
import 'package:evently_app/core/widgets/custom_elveted_button.dart';
import 'package:evently_app/core/widgets/custom_text_button.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../l10n/app_localizations.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool securePassword = true;
  bool secureRePassword = true;
  var formKey =GlobalKey<FormState>();

  late TextEditingController nameController ;
  late TextEditingController emailController  ;
  late TextEditingController passwordController  ;
 late TextEditingController rePasswordController  ;

 void initState(){
   super.initState();
   nameController = TextEditingController();
   emailController =TextEditingController();
   passwordController = TextEditingController();
   rePasswordController = TextEditingController();
 }
 void dispose(){
   nameController.dispose();
   nameController.dispose();
   passwordController.dispose();
   rePasswordController.dispose();
   super.dispose();
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.register),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImageAssets.Logo,width: 136.w,height: 141.h,),
                SizedBox(height: 24.h),
                CustomTextFormField(
                  labelText: AppLocalizations.of(context)!.name,
                  controller:nameController ,
                  prefixIcon: Icons.person,keyboardType: TextInputType.name,
                validator: (value){
                    if(value == null || value.trim().isEmpty){
                      return "Name is required";
                    }
                    if(value.length < 5){
                      return "Name should be at least 6 chars";
                    }
                    return null;
                },
                ),
                SizedBox(
                  height: 16.h,
                ),
                CustomTextFormField(labelText: AppLocalizations.of(context)!.email,
                  controller: emailController,
                  prefixIcon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                validator: (value){
                  if(value == null || value.trim().isEmpty){
                    return "email is required";
                  }
                  if(!ValidationUtils.isValidEmail(value)){
                    return "Email bad format";
                  }
                },
                ),
                SizedBox(
                  height: 16.h,
                ),
                CustomTextFormField(labelText: AppLocalizations.of(context)!.password,
                  controller: passwordController,
                  validator: (value){
                  if(value == null || value.trim().isEmpty ){
                    return "password is required";
                  }
                  if(value.length < 6){
                    return "password should be at least 6 chars";
                  }
                  return null;
                  },
                  prefixIcon: Icons.lock,
                  secureText: securePassword,
                  suffixIcon: IconButton(
                      onPressed: (){
                        securePassword =!securePassword;
                        setState(() {
            
                        });
                      }, icon:Icon(securePassword? Icons.visibility_off : Icons.visibility)),keyboardType: TextInputType.visiblePassword,),
                SizedBox(
                  height: 16.h,
                ),
                CustomTextFormField(
                    labelText: AppLocalizations.of(context)!.re_password,
                  controller: rePasswordController,
                  validator: (value){
                    if(value == null || value.trim().isEmpty ){
                      return "confirm password";
                    }
                    if(value != passwordController.text){
                      return "password doesn't match";
                    }
                    return null;
                  },
                  prefixIcon: Icons.lock,
                  secureText: secureRePassword,
                  suffixIcon:IconButton(onPressed: (){
                    secureRePassword = !secureRePassword;
                    setState(() {
            
                    });
                  },
                      icon:Icon(secureRePassword? Icons.visibility_off :
                      Icons.visibility ,) ) ,keyboardType: TextInputType.visiblePassword,),
                SizedBox(
                  height: 16.h,
                ),
                CustomElevatedButton(onPress: _createAccount,
                    text: AppLocalizations.of(context)!.create_account),
                SizedBox(height: 12.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text( AppLocalizations.of(context)!.already_have_account
                      ,style:Theme.of(context).textTheme.titleSmall ,),
                    CustomTextButton(onPress: (){
                      Navigator.pushReplacementNamed(context, RoutesManager.login);
                    }, text: AppLocalizations.of(context)!.login)
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _createAccount(){
   if(formKey.currentState?.validate() == false){
     return;
   }
  }
}
