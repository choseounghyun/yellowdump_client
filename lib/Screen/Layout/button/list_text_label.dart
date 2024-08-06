import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ListTextLabel extends StatelessWidget {
  final String text;
  final Color color;
  final double padding;
  final double borderRadius;

  const ListTextLabel({
    Key? key,
    required this.text,
    this.color = Colors.black,
    this.padding = 1.0,
    this.borderRadius = 5.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: padding, horizontal: padding * 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 10),

      ),
    );
  }
}
