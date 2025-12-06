import 'package:flutter/material.dart';

class Screensize {
  static late double width;
  static late double height;
  static intial(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
  }
}
