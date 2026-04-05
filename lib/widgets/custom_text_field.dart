import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  TextEditingController? controller = TextEditingController();
  TextInputType textInputType;
  Icon? prefixIcon;
  Icon? suffixIcon;
  String label;
  bool obscureText;
  CustomTextFormField(
      {super.key,
      required this.textInputType,
      required this.controller,
      required this.label,
       this.prefixIcon,
       this.suffixIcon,
      this.obscureText = false});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      controller: controller,
      obscureText: obscureText,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter This field';
        }
        return null;
      },
      decoration: InputDecoration(
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          label: Text(label),
          border: const OutlineInputBorder()),
    );
  }
}
