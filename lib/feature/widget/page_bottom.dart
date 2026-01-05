
import 'package:chat_app/core/resources/app_color.dart';
import 'package:chat_app/core/resources/app_text_style.dart';
import 'package:flutter/material.dart';

class PageBottom extends StatelessWidget {
  final String question;
  final String answer;
  final GestureTapCallback navigator;
  const PageBottom({
    super.key,
    required this.question,
    required this.answer,
    required this.navigator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 5,
        children: [
          AppTextStyle(
            text: question,
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          GestureDetector(
            onTap: navigator,
            child: AppTextStyle(
              text: answer,
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: AppColor.primeryColor,
            ),
          ),
        ],
      ),
    );
  }
}
