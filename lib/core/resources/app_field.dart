import 'package:chat_app/core/resources/app_color.dart';
import 'package:flutter/material.dart';

class AppField extends StatelessWidget {
  const AppField({
    super.key,
    required this.title,
    required this.hint,
     this.icon = const SizedBox.shrink(),
    this.isObsecure = false,
    this.controller
  });
  final String title;
  final String hint;
  final bool isObsecure;
  final Widget icon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Readex',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColor.primeryTextColor
          ),
        ),
        SizedBox(height: 10,),
        TextFormField(
          controller: controller,
          obscureText: isObsecure,
          decoration: InputDecoration(
            suffixIcon: icon,
            suffixIconColor: AppColor.primeryTextFormFieldColor,
            hint: Text(hint,style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColor.primeryTextFormFieldColor
            ),),
            filled: true,
            fillColor: AppColor.primeryTextFormFieldBackgroundColor,
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: const Color.fromARGB(45, 0, 0, 0),width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: const Color.fromARGB(45, 0, 0, 0),width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color:  Colors.red,width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color:  Colors.red,width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          validator: (value) {
            if(value == null || value.isEmpty){
              return "Please Enter Requested Info";
            }
            return null;
          },
        ),
      ],
    );
  }
}
