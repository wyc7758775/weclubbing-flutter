import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 聊天详情发送组件
class IMChatSendWidget extends StatefulWidget {
  ///
  const IMChatSendWidget({Key? key}) : super(key: key);

  @override
  _IMChatSendWidgetState createState() => _IMChatSendWidgetState();
}

class _IMChatSendWidgetState extends State<IMChatSendWidget>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late AnimationController _animationController;

  late Tween<double> _animationTween;

  late Animation<double> _animation;

  /// 焦点管理
  final _focusNode = FocusNode();
  bool _keyboardVisible = false;
  double _keyboardHeight = 0;

  @override
  void initState() {
    _animationController = AnimationController(
        duration: const Duration(milliseconds: 150), vsync: this);
    _animationTween = Tween<double>(begin: 0.0, end: 0.0);
    _animation = _animationTween.animate(_animationController);
    // 创建一个界面变化的观察者
    WidgetsBinding.instance!.addObserver(this);
    // 焦点监听
    _focusNode.addListener(() {
      // 获取焦点
      if (_focusNode.hasFocus) {
        print('focus');
      } else {
        print('unFocus');
      }
    });
    super.initState();
  }

  @override
  void didChangeMetrics() {
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      // if (_keyboardHeight != MediaQuery.of(context).viewInsets.bottom) {
      //   _keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
      // }
      // print(MediaQuery.of(context).viewInsets.bottom);
      // 当前是安卓系统并且在焦点聚焦的情况下
      final _newKeyboardHeight = MediaQuery.of(context).viewInsets.bottom;
      _keyboardVisible = _newKeyboardHeight != 0;
      if (_keyboardVisible) {
        if (_keyboardHeight != _newKeyboardHeight) {
          _keyboardHeight = _newKeyboardHeight;
          _animationTween = Tween(begin: 0.0, end: _keyboardHeight);
          _animation = _animationTween.animate(_animationController);
        }
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
    super.didChangeMetrics();
  }

  @override
  void dispose() {
    _animationController.dispose();
    WidgetsBinding.instance!.removeObserver(this);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print(_animation.value);
    // final _width = MediaQuery.of(context).size.width;
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: 48),
      decoration: BoxDecoration(
        color: Colors.red,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 48,
                height: 48,
                child: DSIcon(
                  icon: DSIcons.add,
                ),
              ),
              Expanded(
                child: TextField(
                  focusNode: _focusNode,
                ),
              ),
              SizedBox(
                width: 48,
                height: 48,
                child: DSIcon(
                  icon: DSIcons.add,
                ),
              ),
            ],
          ),
          AnimatedBuilder(
            animation: _animation,
            builder: (BuildContext context, Widget? child) {
              // print(_animation.value);
              return Container(
                width: double.infinity,
                height: _animation.value,
                color: Colors.blue,
                child: child,
              );
            },
            child: SizedBox(
              width: 48,
              height: 48,
              child: DSIcon(
                icon: DSIcons.add,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
