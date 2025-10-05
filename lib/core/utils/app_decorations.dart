import 'package:flutter/rendering.dart';

abstract class AppDecorations {
  static var greyBoxDecoration = ShapeDecoration(
    color: Color(0x7FF2F3F3),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(4),
    ),
  );
}
