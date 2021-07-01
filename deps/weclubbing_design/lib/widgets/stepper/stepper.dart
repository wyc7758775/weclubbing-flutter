import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/stepper/stepper_theme.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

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

  /// 组件高
  double? height;

  /// 组件宽
  double? width;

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

  /// 是否显示鞥家按钮
  bool showPlus;

  /// 是否显示减少按钮
  bool showMinus;

  /// 是否显示输入框;
  bool showInput;

  /// 最大值提示;
  String? maxMsg;

  /// 最小值提示;
  String? minMsg;

  /// 点击增加触发
  Function? plus;

  /// 点击减少触发
  Function? minus;

  /// 值改变触发
  Function? change;

  /// +-号大小
  double? labelSize;

  /// +-号颜色
  Color? labelColor;

  /// +-号禁用颜色
  Color? unLabelColor;

  ///样式
  DSStepperTheme? theme;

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
    this.height = 50,
    this.width = 150,
    this.maxMsg = '已经到达最大值',
    this.minMsg = '已经到达最小值',
    this.plus,
    this.minus,
    this.change,
    this.labelSize = 23,
    this.labelColor = Colors.blue,
    this.unLabelColor = Colors.black26,
    this.theme,
  }) : super(key: key) {
    if (min != null && min! == value) {
      disableMinus = false;
    }
    if (max != null && max == value) {
      disablePlus = false;
    }
    if (!disable) {
      disablePlus = disableMinus = false;
    }
  }

  @override
  DSStepperState createState() => DSStepperState();
}

class DSStepperState extends State<DSStepper> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    // 自定义主题
    if (widget.theme != null) {
      widget.labelColor = widget.theme!.labelColor;
      widget.unLabelColor = widget.theme!.disableLabelColor;
      widget.labelSize = widget.theme!.fontSize;
      widget.height = widget.theme!.buttonHeight;
      widget.width = 150.0;
          // (widget.theme!.buttonWidth)! * 2 + widget.theme!.contentWidth;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _controller.text = widget.value.toString();
    // final stepperTheme = DSStepperTheme.of(context);
    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(widget.height! / 5)),
        color: const Color.fromARGB(255, 248, 248, 248),
      ),
      child: Row(
        children: [
          if (widget.showMinus)
            Container(
              width: widget.height,
              height: widget.height,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(widget.height! / 5),
                      bottomLeft: Radius.circular(widget.height! / 5)),
                  color: Colors.white),
              child: DSTouchable(
                onPress: () => widget.minus != null ? widget.minus!() : minus(),
                child: Text(
                  ' — ',
                  style: TextStyle(
                      fontSize: widget.labelSize! - 5,
                      color: widget.disableMinus
                          ? widget.labelColor ?? widget.theme?.labelColor
                          : widget.unLabelColor ??
                              widget.theme?.disableLabelColor),
                ),
              ),
            ),
          if (widget.showInput)
            Expanded(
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
            Container(
              width: widget.height,
              height: widget.height,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(widget.height! / 5),
                      bottomRight: Radius.circular(widget.height! / 5)),
                  color: Colors.white),
              child: DSTouchable(
                onPress: () => widget.plus != null ? widget.plus!() : plus(),
                child: Text(
                  ' + ',
                  style: TextStyle(
                    fontSize: widget.labelSize,
                    color: widget.disablePlus
                        ? widget.labelColor
                        : widget.unLabelColor,
                  ),
                ),
              ),
            ),
        ],
      ),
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
        widget.disableMinus = true;
        if (widget.max != null) {
          if (widget.value + widget.step <= widget.max!) {
            widget.value += widget.step;
          }
          if (widget.value >= widget.max!) {
            widget.disablePlus = false;
            DSToast.show(text: widget.maxMsg);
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
        widget.disablePlus = true;
        if (widget.min != null) {
          if (widget.value - widget.step >= widget.min!) {
            widget.value -= widget.step;
          }
          if (widget.value <= widget.min!) {
            widget.disableMinus = false;
            DSToast.show(text: widget.minMsg);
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
