import 'package:flutter/cupertino.dart';

class DSToast {



}

class DSToastView{

  static OverlayState? overlayState;
  static OverlayEntry? _overlayEntry;

  static void build() async{

  }

}

class DSToastWidget extends StatelessWidget {
  DSToastWidget({
    Key? key,
    required this.widget,
    required this.gravity,
  }) : super(key: key);

  final Widget widget;
  final int? gravity;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: gravity == 2 ? MediaQuery.of(context).viewInsets.top + 50 : null,
      bottom: gravity == 0 ? MediaQuery.of(context).viewInsets.bottom + 50 : null,
      child: widget,
    );
  }
}
