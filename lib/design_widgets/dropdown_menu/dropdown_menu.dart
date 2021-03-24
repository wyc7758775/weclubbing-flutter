import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';

class DSDropdownMenu extends StatefulWidget {
  ///
  DSDropdownMenu({
    Key? key,
    this.menu,
    this.controller,
  }) : super(key: key);

  ///菜单组件
  Widget? menu;

  ///控制器
  DSDropdownMenuController? controller;

  @override
  State<StatefulWidget> createState() {
    return _DSDropdownMenuState();
  }
}

class _DSDropdownMenuState extends State<DSDropdownMenu>
    with SingleTickerProviderStateMixin {
  DSDropdownMenuController? _controller;

  AnimationController? animationController;
  Animation<double>? animation;
  Animation<double>? curve;

  bool isShowMenu = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    animationController = AnimationController(
        duration: const Duration(milliseconds: 200), vsync: this);

    curve = CurvedAnimation(
        parent: animationController!, curve: Curves.ease);

//    animation = Tween(begin: 0.0, end: 1.0).animate(curve!)
//      ..addListener(() {
//        setState(() {});
//      });

  }

  double _dropDownHeight = 0;
  void _showDropDownItemWidget() {

    _dropDownHeight = 300;

    animation?.removeListener(_animationListener);
    animation?.removeStatusListener(_animationStatusListener);

    animation = Tween(begin: 0.0, end: _dropDownHeight).animate(animationController!)
      ..addListener(_animationListener)
      ..addStatusListener(_animationStatusListener);

    if (!isShowMenu) {
      isShowMenu = true;
      animationController!.forward();
    } else {
      isShowMenu = false;
      animationController!.reverse();
    }
  }

  void _animationStatusListener(AnimationStatus status) {
    switch (status) {
      case AnimationStatus.dismissed:

        if(!isShowMenu){
          _controller!.change();
        }

        break;
      case AnimationStatus.forward:
        break;
      case AnimationStatus.reverse:
        break;
      case AnimationStatus.completed:

        break;
    }
  }

  void _animationListener() {
//    var heightScale = _animation.value / _dropDownHeight;
//    _maskColorOpacity = widget.maskColor.opacity * heightScale;
//    print('$_maskColorOpacity');
    //这行如果不写，没有动画效果
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DSDropdownMenuController>(
        init: DSDropdownMenuController(),
        builder: (ctl) {
          if (_controller == null) {
            _controller = ctl;
            _controller!.addListener(() {
              if(_controller!.isShow){
                _showDropDownItemWidget();
              }
            });
          }

          return Positioned(
            left: 0,
            right: 0,
            top: ctl.showHeight,
            child: ctl.isShow
                ? Container(
                    color: Color(0x90000000),
                    child: Column(
                      children: [
                        Container(height: animation == null ? 0 : animation!.value,child: widget.menu ?? Container()),
                        _mask(),
                      ],
                    ),
                  )
                : Container(),
          );
        });
  }

  dispose() {
    animation?.removeListener(_animationListener);
    animation?.removeStatusListener(_animationStatusListener);
//    widget.controller?.removeListener(_onController);
    animationController?.dispose();
//    _isControllerDisposed = true;
    super.dispose();
  }

  Widget _mask() {
    return GestureDetector(
      onTap: () {
        _showDropDownItemWidget();
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: Color(0x10000000),
      ),
    );
  }
}
