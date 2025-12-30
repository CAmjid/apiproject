import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final String name;
  final double? fontsize;
  final Color? color;
  final FontWeight? fontWeight;
  final TextOverflow? textoverflow;
  final int? maxLines;
  final TextAlign? textAlign;

  const AppText({
    super.key,
    required this.name,
    this.fontsize,
    this.color,
    this.fontWeight,
    this.textoverflow,
    this.maxLines,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      name,
      overflow: textoverflow ?? TextOverflow.visible,
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.start,
      style: TextStyle(
        fontSize: fontsize,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      ),
    );
  }
}
