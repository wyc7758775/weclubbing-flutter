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
  Function(String value)? change;

  /// +-号大小
  double? labelSize;

  /// +-号颜色
  Color? labelColor;

  /// +-号禁用颜色
  Color? unLabelColor;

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
    this.height,
    this.width,
    this.maxMsg = '已经到达最大值',
    this.minMsg = '已经到达最小值',
    this.plus,
    this.minus,
    this.change,
    this.labelSize,
    this.labelColor,
    this.unLabelColor,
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

///
class DSStepperState extends State<DSStepper> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    _controller.text = widget.value.toString();
    final stepperTheme = DSStepperTheme.of(context);

    return Container(
      height: widget.height ?? stepperTheme.contentHeight,
      width: widget.width ??
          (stepperTheme.contentWidth! + stepperTheme.buttonWidth! * 2),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(5)),
        color: Color.fromARGB(255, 248, 248, 248),
      ),
      child: Row(
        children: [
          if (widget.showMinus)
            Container(
              width: widget.height ?? stepperTheme.buttonWidth,
              height: widget.height ?? stepperTheme.buttonHeight,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(stepperTheme.borderRadius!),
                      bottomLeft: Radius.circular(stepperTheme.borderRadius!)),
                  color: Colors.white),
              child: DSTouchable(
                onPress: () {
                  widget.minus != null ? widget.minus!() : minus();
                  if(widget.change != null){
                    widget.change!(_controller.text);
                  }
                },
                child: Text(
                  ' — ',
                  style: TextStyle(
                      fontSize: widget.labelSize ?? stepperTheme.fontSize,
                      color: widget.disableMinus
                          ? widget.labelColor ?? stepperTheme.labelColor
                          : widget.unLabelColor ?? stepperTheme.disableColor),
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
                  if(widget.change != null){
                    widget.change!(value);
                  }
                },
              ),
            ),
          if (widget.showPlus)
            Container(
              width: widget.height ?? stepperTheme.buttonWidth,
              height: widget.height ?? stepperTheme.buttonHeight,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(stepperTheme.borderRadius!),
                      bottomRight: Radius.circular(stepperTheme.borderRadius!)),
                  color: Colors.white),
              child: DSTouchable(
                onPress: (){
                  widget.plus != null ? widget.plus!() : plus();
        if(widget.change != null){
        widget.change!(_controller.text);
        }
    } ,
                child: Text(
                  ' + ',
                  style: TextStyle(
                    fontSize: widget.labelSize ?? stepperTheme.fontSize,
                    color: widget.disablePlus
                        ? widget.labelColor ?? stepperTheme.labelColor
                        : widget.unLabelColor ?? stepperTheme.disableColor,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  ///设置值
  void setValue(num value) {
    final String res = widget.integer
        ? widget.value.toInt().toString()
        : widget.value.toStringAsFixed(2);

    _controller.text = res;
  }

  ///+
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

  ///-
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
