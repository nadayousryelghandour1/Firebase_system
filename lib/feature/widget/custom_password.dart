import 'package:chat_app/core/resources/app_field.dart';
import 'package:flutter/material.dart';

class CustomPassword extends StatefulWidget {
  const CustomPassword({super.key, required this.title, required this.hint, this.controller});
  final String title;
  final String hint;
  final TextEditingController? controller;

  @override
  State<CustomPassword> createState() => _CustomPasswordState();
}

class _CustomPasswordState extends State<CustomPassword> {
  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    return AppField(
      title: widget.title,
      hint: widget.hint,
      icon: GestureDetector(
        onTap: () {
          setState(() {
            isObscure = !isObscure;
          });
        },
        child: isObscure
            ? Icon(Icons.remove_red_eye_outlined)
            : Icon(Icons.visibility_off_outlined),
      ),
      isObsecure: isObscure,
      controller:  widget.controller,
    );
  }
}
