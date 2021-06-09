import 'package:flutter/material.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';

import '../design_widgets.dart';

/// stepper 步进器
class DSStepper extends StatefulWidget {
  /// 当前值
  num value;

  /// 步长
  num step;

  /// 最大值
  double? max;

  /// 最小值
  double? min;

  /// 输入框长度
  double? inputBoxWidth;

  /// 占位提示文字
  String? placeholder;

  /// 是否只允许输入整数
  bool integer;

  /// 是否禁用
  bool disable;

  /// 是否禁用增加按钮
  bool disablePlus;

  /// 是否禁用减少按钮
  bool disableMinus;

  /// 是否禁用输入框
  bool disableInput;

  /// 是否显示增加按钮
  bool showPlus;

  /// 是否显示减少按钮
  bool showMinus;

  /// 是否显示输入框;
  bool showInput;

  ///最大值提示
  String? maxMsg;

  ///最小值提示
  String? minMsg;

  /// 样式
  DSStepperStyles? styles;

  /// 点击增加触发
  Function? plus;

  /// 点击减少触发
  Function? minus;

  /// 值改变触发
  Function? change;

  DSStepperStyles get _styles => styles ?? DSStepperStyles();

  /// 步进器
  DSStepper({
    Key? key,
    this.value = 1,
    this.max,
    this.min,
    this.placeholder,
    this.step = 1,
    this.integer = true,
    this.disable = true,
    this.disablePlus = true,
    this.disableInput = true,
    this.disableMinus = true,
    this.showMinus = true,
    this.showInput = true,
    this.showPlus = true,
    this.inputBoxWidth,
    this.plus,
    this.minus,
    this.change,
    this.styles,
    this.maxMsg,
    this.minMsg,
  }) : super(key: key) {
    if (min != null && min! == value) {
      disableMinus = false;
    }
    if (max != null && max == value) {
      disablePlus = false;
    }
  }

  @override
  DSStepperState createState() => DSStepperState();
}

class DSStepperState extends State<DSStepper> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _controller.text = widget.value.toString();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (widget.showMinus)
          DSTouchable(
            onPress: () {
              if (widget.minus != null) {
                widget.minus!();
              } else {
                minus();
              }
            },
            styles: widget._styles
                .getMinusContainer(widget.disable, widget.disableMinus),
            children: [
              DSTextView(
                text: "-",
                styles: widget._styles
                    .getMinusLableStyles(widget.disable, widget.disableMinus),
              )
            ],
          ),
        if (widget.showInput)
          Container(
            color: Colors.black12,
            // height: widget._styles.containerStyles?.height,
            width: widget.inputBoxWidth ?? 60,
            // padding:EdgeInsets.only(top: 3),
            margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
            alignment: Alignment.center,
            child: TextField(
              enabled: widget.disable && widget.disableInput,
              textAlign: TextAlign.center,
              controller: _controller,
              decoration: const InputDecoration(
                  isCollapsed: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  )),
              onChanged: (value) {
                try {
                  final num temp = num.parse(value);
                  widget.value = temp;
                  setValue(temp);
                } catch (e) {
                  setValue(widget.value);
                }
              },
            ),
          ),
        if (widget.showPlus)
          DSTouchable(
            onPress: () {
              if (widget.plus != null) {
                widget.plus!();
              } else {
                plus();
              }
            },
            styles: widget._styles
                .getPulsContainer(widget.disable, widget.disablePlus),
            children: [
              DSTextView(
                text: "+",
                styles: widget._styles
                    .getPlusLabelStyles(widget.disable, widget.disablePlus),
              ),
            ],
          ),
      ],
    );
  }

  void setValue(num value) {
    String res = widget.integer
        ? widget.value.toInt().toString()
        : widget.value.toStringAsFixed(2);

    _controller.text = res;
  }

  void plus() {
    if (widget.disable) {
      if (widget.disablePlus) {
        if (widget.max != null) {
          if (widget.value + widget.step <= widget.max!) {
            widget.value += widget.step;
          }
          if (widget.value >= widget.max!) {
            DSToast.showmessage(widget.maxMsg ?? '当前值已经是最大值',
                duration: DSToastTime.short);
            // widget.disablePlus = false;
          }
        } else {
          widget.value += widget.step;
        }
        setValue(widget.value);
        setState(() {});
      }
    }
  }

  void minus() {
    if (widget.disable) {
      if (widget.disableMinus) {
        if (widget.min != null) {
          if (widget.value - widget.step >= widget.min!) {
            widget.value -= widget.step;
          }
          if (widget.value <= widget.min!) {
            DSToast.showmessage(widget.minMsg ?? '当前值已经是最小值',
                duration: DSToastTime.short);
            // widget.disableMinus = false;
          }
        } else {
          widget.value -= widget.step;
        }
        setValue(widget.value);
        setState(() {});
      }
    }
  }
}
