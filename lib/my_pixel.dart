import 'package:flutter/material.dart';

class MyPixel extends StatelessWidget {

  String value;
  final innerColor;
  final outerColor;

  MyPixel({required this.value, required this.innerColor, required this.outerColor});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: EdgeInsets.all(2),
        padding: EdgeInsets.all(3),
        color: outerColor,
        child: ClipRRect(
      borderRadius: BorderRadius.circular(50),
      child: Container(
        //margin: EdgeInsets.all(1),
        color: innerColor,
        //child: Center(child: Text(value)),
      ),
    ),
      ),
    );
    ;
  }
}
