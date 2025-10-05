import 'package:evently_app/core/recourcese/assets_manager.dart';
import 'package:evently_app/core/recourcese/colors_manager.dart';
import 'package:evently_app/core/widgets/custom_elveted_button.dart';
import 'package:evently_app/core/widgets/custom_text_button.dart';
import 'package:evently_app/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/routes_manager.dart';
import '../../../core/utiles.dart';
import '../../../l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var formKey =GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController passwordController;
  bool secure = true;
  void initState(){
    super.initState();
   emailController = TextEditingController();
   passwordController = TextEditingController();

  }
  void dispose(){
    emailController.dispose();
    passwordController.dispose();
    super.dispose();


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImageAssets.Logo,width: 136.w,height: 141.h,),
                SizedBox(height: 24.h,),
                CustomTextFormField(
                  validator: (value){
                    if(value == null || value.trim().isEmpty){
                      return "email is required";
                    }
                    if(!ValidationUtils.isValidEmail(value)){
                      return "Email bad format";
                    }
                    return null;
                  },
                  labelText: AppLocalizations.of(context)!.email,
                  controller: emailController,
                  prefixIcon: Icons.email,
                  keyboardType: TextInputType.emailAddress,),
                SizedBox(height: 16.h,),
                CustomTextFormField(
                  validator: (value){
                    if(value == null || value.trim().isEmpty ){
                      return "password is required";
                    }
                    if(value.length < 6){
                      return "password should be at least 6 chars";
                    }
                    return null;
                  },
                  labelText: AppLocalizations.of(context)!.password,
                  controller: passwordController,
                  prefixIcon: Icons.lock
                  ,suffixIcon :IconButton(onPressed: (){
                    secure =!secure;
                    setState(() {

                    });
                  }, icon: Icon(secure? Icons.visibility_off : Icons.visibility))
                  ,keyboardType: TextInputType.visiblePassword,
                secureText: secure,),
               SizedBox(height: 16,),
                CustomTextButton(onPress: (){},
                  text: AppLocalizations.of(context)!.forget_password,
                  textAlign: TextAlign.right,)
             ,SizedBox(height: 24.h,),
                CustomElevatedButton(onPress: _login,
                    text: AppLocalizations.of(context)!.login)
                ,SizedBox(height: 24.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                     " ${AppLocalizations.of(context)!.already_have_account}?",style:Theme.of(context).textTheme.titleSmall ,),
                    CustomTextButton(onPress: (){
                      Navigator.pushReplacementNamed(context, RoutesManager.register);
                    }, text: AppLocalizations.of(context)!.create_account)
                    ,SizedBox(height: 24.h,),
                  ],
                ),
                SizedBox(height: 24.h,),
                Row(
                  children: [
                    Expanded(child: Divider(thickness: 1,
                      color: ColorsManager.blue,indent: 42,endIndent: 16,)),
                    Text(AppLocalizations.of(context)!.or),
                    Expanded(child: Divider(thickness: 1, color: ColorsManager.blue,indent: 16,endIndent: 42,)),
                  ],
                ),
                SizedBox(height: 24.h,),
                OutlinedButton(
                  style:OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    side: BorderSide(color: ColorsManager.blue,width: 1),
                  ) ,
                    onPressed: (){}, child:
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(ImageAssets.googleIcon),
                    SizedBox(width: 10.w,),
                    Text(AppLocalizations.of(context)!.login_with_google,
                      style: GoogleFonts.inter(fontSize: 20.sp,color: ColorsManager.blue,fontWeight: FontWeight.w500),),
                  ],
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }
  void _login(){
  if(formKey.currentState!.validate() == false){
   Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
  }
  }
}


