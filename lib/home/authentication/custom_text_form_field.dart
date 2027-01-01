import 'package:flutter/material.dart';
import 'package:to_do/home/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  String label;
  TextEditingController controller;
  String? Function(String?)? validator;
  TextInputType keybordType;
  bool obscureText;
  CustomTextFormField({required this.label, required this.controller, required this.validator,
  this.keybordType = TextInputType.text, this.obscureText = false});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: AppColors.primaryLightColor, ///*** 12:45
              width: 2,
            )
          ),
          /// To save the same decoration in diff status
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: AppColors.primaryLightColor, ///*** 12:45
                width: 2,
              )
          ),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: AppColors.redColor,
                width: 2,
              )
          ),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: AppColors.redColor,
                width: 2,
              )
          ),
          labelText: label,
          errorMaxLines: 2,
        ),
        controller: controller,
        validator: validator,
        keyboardType: keybordType,
        obscureText: obscureText,
      ),
    );
  }
}
