// 数字卡片
import 'package:flutter/material.dart';

class Pannel extends StatelessWidget {
  final String title;
  Pannel(this.title);

  List<Widget> viewList = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 15,
      height: 25,
      color: Colors.black,
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 25,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
