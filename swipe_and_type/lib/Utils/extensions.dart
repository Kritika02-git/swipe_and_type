import 'package:flutter/cupertino.dart';

extension WidgetPadding on Widget {
  Widget applyPadding(
          {double left = 0,
          double right = 0,
          double top = 0,
          double bottom = 0}) =>
      Padding(padding: EdgeInsets.only(
        left: left,
        right: right,
        top: top,
        bottom: bottom
      ), child: this,);
}
