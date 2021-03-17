import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/toast/toast_styles.dart';
import 'package:weclubbing/design_widgets/view/view_styles_types.dart';

///toast对齐方式
enum DSToastAlign {
  ///上
  top,

  ///中
  center,

  ///下
  bottom
}

enum DSToastTime {
  ///短
  short,

  ///长
  long
}

class DSToast {
  static void show(String message,
      {DSToastTime? duration,
      DSToastAlign? gravity,
      Widget? widget,
      IconData? icon,
      bool? showLoading,
      DSToastStyles? styles}) {
//        DSToastView.dismiss();
    DSToastView.createView(message, duration ?? DSToastTime.short, gravity,
        widget, icon, showLoading ?? false, styles);
  }

  static void showmessage(String message,
      {DSToastTime? duration, DSToastAlign? gravity, DSToastStyles? styles}) {
    show(message, gravity: gravity, duration: duration, styles: styles);
  }

  static void showLoading(
      {String? message,
      DSToastTime? duration,
      DSToastAlign? gravity,
      DSToastStyles? styles}) {
    show(message ?? "加载中...",
        duration: duration, gravity: gravity, showLoading: true);
  }

  static void showSuccess(
      {String? message,
      DSToastTime? duration,
      DSToastAlign? gravity,
      DSToastStyles? styles}) {
    show(message ?? "",
        duration: duration,
        gravity: gravity,
        icon: DSIcons.success,
        styles: styles);
  }

  static void showFail(
      {String? message,
      DSToastTime? duration,
      DSToastAlign? gravity,
      DSToastStyles? styles}) {
    show(message ?? "",
        duration: duration,
        gravity: gravity,
        icon: DSIcons.fail,
        styles: styles);
  }

  static void showImage(Image image,
      {String? message,
      DSToastTime? duration,
      DSToastAlign? gravity,
      DSToastStyles? styles}) {
    show(message ?? "",
        duration: duration, gravity: gravity, widget: image, styles: styles);
  }

  static void showIcon(IconData icon,
      {String? message,
      DSToastTime? duration,
      DSToastAlign? gravity,
      DSToastStyles? styles}) {
    show(message ?? "",
        duration: duration, gravity: gravity, icon: icon, styles: styles);
  }

  static void showWidget(Widget widget,
      {String? message,
      DSToastTime? duration,
      DSToastAlign? gravity,
      DSToastStyles? styles}) {
    show(message ?? "",
        duration: duration, gravity: gravity, widget: widget, styles: styles);
  }
}

class DSToastView {
  static final DSToastView _singleton = new DSToastView._internal();

  factory DSToastView() {
    return _singleton;
  }

  DSToastView._internal();

  static OverlayState? overlayState;
  static OverlayEntry? _overlayEntry;
  static bool _showing = false;

  static void createView(
      String message,
      DSToastTime duration,
      DSToastAlign? gravity,
      Widget? widget,
      IconData? icon,
      bool showLoading,
      DSToastStyles? styles) async {
    final GlobalKey<NavigatorState> key = getx.Get.key!;

    final NavigatorState state = key.currentState!;

    overlayState = state.overlay;

    final DSToastStyles _styles = styles ?? DSToastStyles();

    final bool showIcon = icon != null || widget != null || showLoading;

    _showing = true;
    _overlayEntry = OverlayEntry(
      builder: (BuildContext context) => DSToastWidget(
          widget: Container(
            width: MediaQuery.of(context).size.width,
            child: Container(
                alignment: Alignment.center,
                width: MediaQuery.of(context).size.width,
                child: AnimatedOpacity(
                  opacity: _showing ? 1.0 : 0.0,
                  duration: _showing
                      ? const Duration(milliseconds: 100)
                      : const Duration(milliseconds: 400),
                  onEnd: () {
                    dismiss();
                  },
                  child: DSView(
                    styles: _styles.getContainerStyles(showIcon),
                    children: [
                      DSView(
                        styles: DSViewStyles(marginBottom: showIcon ? 20 : 0),
                        children: [
                          if (showLoading)
                            CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  _styles.activeTheme.progressColor!),
                              strokeWidth: _styles.activeTheme.progressWidth!,
                            )
                          else
                            DSView(),
                          if (icon != null)
                            DSIcon(
                              icon,
                              size: _styles.activeTheme.iconSize,
                              color: _styles.activeTheme.iconColor,
                            )
                          else
                            DSView(),
                          if (widget != null) widget else DSView()
                        ],
                      ),
                      if (message.length > 0)
                        DSTextView(
                          text: message,
                          styles: _styles.getLabelStyles(),
                        )
                      else
                        DSView(),
                    ],
                  ),
                )),
          ),
          gravity: gravity ?? DSToastAlign.center),
    );

    overlayState!.insert(_overlayEntry!);
    await Future.delayed(
        Duration(seconds: duration == DSToastTime.short ? 2 : 5), () {
      _showing = false;
      _overlayEntry!.markNeedsBuild();
    });
  }

  static Future<Null> dismiss() async {
    if (_overlayEntry != null && overlayState != null) {
      _overlayEntry!.remove();
    }
  }
}

///
class DSToastWidget extends StatelessWidget {
  ///
  DSToastWidget({
    Key? key,
    required this.widget,
    required this.gravity,
  }) : super(key: key);

  final Widget widget;
  final DSToastAlign gravity;

  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: gravity == DSToastAlign.top
            ? MediaQuery.of(context).viewInsets.top + 50
            : null,
        bottom: gravity == DSToastAlign.bottom
            ? MediaQuery.of(context).viewInsets.bottom + 50
            : null,
        child: Material(
          color: Colors.transparent,
          child: widget,
        ));
  }
}
