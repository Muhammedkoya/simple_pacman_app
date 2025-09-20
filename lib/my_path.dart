import 'package:flutter/material.dart';

class MyPath extends StatelessWidget {

  final innerColor;
  final outerColor;

  MyPath({ required this.innerColor, required this.outerColor});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: EdgeInsets.all(1),
        padding: EdgeInsets.all(12),
        color: outerColor,
        child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        color: innerColor,
      ),
    ),
      ),
    );
    ;
  }
}
