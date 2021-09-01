import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';

/// 城市选择框简单封装
class DSCityCheckBox extends StatefulWidget {
  /// 是否选择
  bool value;

  /// 点击事件
  Function(bool?)? onChanged;

  /// 构造
  DSCityCheckBox({Key? key, required this.value, required this.onChanged})
      : super(key: key);

  @override
  _DSCityCheckBoxState createState() => _DSCityCheckBoxState();
}

class _DSCityCheckBoxState extends State<DSCityCheckBox> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 30,
      decoration: BoxDecoration(
          //  背景颜色
          color: DSColors.color_F8,
          //  设置四周圆角 角度
          borderRadius: const BorderRadius.all(Radius.circular(4.0)),
          //  边框
          border: Border.all(
            color: widget.value ? DSColors.blue : DSColors.black9,
            width: widget.value ? 1 : 0.5,
          )),
      child: DSCheckbox(
        value: widget.value,
        padding: const EdgeInsets.all(5),
        onChanged: (val) {
          widget.onChanged!(val);
          setState(() {
            widget.value = !widget.value;
          });
        },
        title: DSText(
          data: '广西',
          style: TextStyle(color: DSColors.blue),
        ),
        activeView: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
              //  背景颜色
              color: DSColors.main_color_blue,
              //  设置四周圆角 角度
              borderRadius: const BorderRadius.all(Radius.circular(2.0)),
              //  边框
              border: Border.all(
                color: DSColors.main_color_blue,
              )),
          child: Icon(Icons.check, color: DSColors.white, size: 20),
        ),
        unActiveView: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
              //  背景颜色
              color: DSColors.white,
              //  设置四周圆角 角度
              borderRadius: const BorderRadius.all(Radius.circular(2.0)),
              //  边框
              border: Border.all(
                color: DSColors.blue,
              )),
        ),
      ),
    );
  }
}
