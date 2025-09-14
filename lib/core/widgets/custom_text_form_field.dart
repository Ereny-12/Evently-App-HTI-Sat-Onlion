import 'dart:ui';

import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({super.key, required this.labelText,  this.prefixIcon, this.suffixIcon,
    this.keyboardType = TextInputType.text, this.secureText = false,  this.validator, this.controller,  this.lines = 1});
 final String labelText ;
 final IconData? prefixIcon;
 final Widget? suffixIcon;
 final TextInputType keyboardType;
final bool secureText;
final String? Function(String?)? validator;
final TextEditingController? controller;
final int lines ;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: lines,
      obscureText: secureText,
      controller: controller,
       validator: validator,
        keyboardType: keyboardType,
      decoration: InputDecoration(
          labelText: labelText,
          prefixIcon:prefixIcon == null ? null : Icon(prefixIcon),
        suffixIcon: suffixIcon == null? null : suffixIcon,
      ),
    );
  }
}
