
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 常用工具类
class Commons{

  /// 常用文字
  static DSText getText({required String text,Color? color,double? size,FontWeight? weight}){
    return DSText(data: text,style: TextStyle(color: color,fontSize: size,fontWeight: weight),);
  }

}
