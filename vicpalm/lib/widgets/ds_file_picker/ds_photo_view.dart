import 'dart:io';

import 'package:flutter/material.dart';

/// 图片查看
class DSPhotoView extends Dialog {
  ///
  final List<String> images;

  ///
  final int index;

  ///
  final control = PageController();

  ///
  DSPhotoView({Key? key, required this.images, required this.index})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      child: Material(
        //创建透明层
        type: MaterialType.transparency, //透明类型
        child: Center(
          child: Container(
            width: size.width - 20,
            constraints: BoxConstraints(maxHeight: size.height - 140),
            child: PageView.builder(
              itemBuilder: (BuildContext context, int index) {
                String temp = images[index];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    GestureDetector(
                      child: Container(
                          child: temp.startsWith("http")
                              ? Image.network(temp,
                                  width: size.width - 20, fit: BoxFit.contain)
                              : Image.file(File(temp),
                                  width: size.width - 20, fit: BoxFit.contain)),
                      onTap: () {},
                    )
                  ],
                );
              },
              itemCount: images.length,
            ),
          ),
        ),
      ),
      onTap: () {
        Navigator.pop(context);
      },
    );
  }
}
