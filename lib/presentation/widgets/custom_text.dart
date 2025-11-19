import 'package:flutter/material.dart';
import '../../core/constants/app_text_styles.dart';

class CustomText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign align;

  const CustomText({
    super.key,
    required this.text,
    this.style,
    this.align = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: style ?? AppTextStyles.body,
    );
  }
}
