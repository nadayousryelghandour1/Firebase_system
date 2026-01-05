import 'package:flutter/material.dart';

class AppTextStyle extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final bool isHeadings;
  final Color color;
  const AppTextStyle({
    super.key,
    required this.text,
    required this.fontSize,
    required this.fontWeight,
    this.isHeadings = false,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: isHeadings ? 'DMSans' : 'Readex',
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}

class AppStyle {
  static final kTextStyle18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );

  static final kTextStyle14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );
}
