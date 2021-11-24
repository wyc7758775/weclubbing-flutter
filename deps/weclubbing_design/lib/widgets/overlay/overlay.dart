// ignore_for_file: avoid_classes_with_only_static_members
import 'dart:async';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../theme/theme_2.dart';

import 'widget/widget.dart';

export 'widget/widget.dart';

part 'basis.dart';

part 'overlay_init.dart';

part 'overlay_manager.dart';

part 'keyboard_safe_area.dart';

part 'keyboard_visibility.dart';

part 'overlay_navigator_observer.dart';

/*
区域图
  _________________________________
|          MainContent            |
|      ___________________        |
|     |                   |       |
|     |      Content      |       |
|     |___________________|       |
|_________________________________|
 */

/// [DSOverlayBuilder]方法生成widget时,请确保生成的Widget背景不会吸收点击事件
///例如[Scaffold],[Material]都会默认占满整个父空间,
///并且会吸收事件(就算透明也是这种情况),具体例子可看[material.dart->_RenderInkFeatures class->hitTestSelf method]
///如果真的要生成,可以考虑使用[IgnorePointer].
///如果没有遵守规则,将会时某些功能失效例如[allowClick]功能就会失效
class DSOverlay {
  ///
  static const String notificationKey = '_notificationKey';

  ///
  static const String loadKey = '_loadKey';

  ///
  static const String attachedKey = '_attachedKey';

  ///
  static const String defaultKey = '_defaultKey';

  ///
  static final Map<String, List<DSOverlayFutureFunc>> cacheFutureFunc = {
    notificationKey: [],
    loadKey: [],
    attachedKey: [],
    defaultKey: [],
  };

  ///
  static int get getOverlayCount => dsOverlayManager.overlayCount;

  // ///显示简单的通知Overlay
  // ///
  // /// [title] 标题
  // /// [subTitle] 副标题
  // /// [closeIcon] 关闭按钮的图标
  // /// [enableSlideOff] 是否能滑动删除
  // /// [hideCloseButton] 是否隐藏关闭按钮
  // /// [align] OverlayContent区域在MainContent区域的对齐
  // /// [dismissDirections] 能进行滑动关闭的方向
  // /// [onTap] 点击通知Overlay的回调
  // /// [onLongPress] 长按通知Overlay的回调
  // /// [maskAnimation] 请看[showAnimationWidget.maskAnimation],默认值为null
  // /// [contentAnimation] 请看[showAnimationWidget.contentAnimation],默认值为[DSOverlayNotificationAnimation]
  // /// [animationDuration] 请看[showAnimationWidget.animationDuration]
  // /// [animationReverseDuration] 请看[showAnimationWidget.animationReverseDuration]
  // /// [duration] 请看[showEnhancedWidget.duration]
  // /// [crossPage] 请看[showEnhancedWidget.crossPage]
  // /// [onlyOne] 请看[showEnhancedWidget.onlyOne]
  // /// [onClose] 请看[showEnhancedWidget.onClose]
  // /// [backButtonBehavior] 请看[showEnhancedWidget.backButtonBehavior]
  // /// [backgroundColor] defaults to Theme.of(context).cardColor
  // /// [borderRadius] defaults to ThemeData.cardTheme.shape
  // /// [enableKeyboardSafeArea] 请看[showEnhancedWidget.enableKeyboardSafeArea]
  // static DSOverlayFutureFunc showSimpleNotification({
  //   required String title,
  //   String? subTitle,
  //   TextStyle? titleStyle,
  //   TextStyle? subTitleStyle,
  //   DSOverlayWrapAnimation? maskAnimation,
  //   DSOverlayWrapAnimation? contentAnimation =
  //       DSOverlayNotificationAnimation,
  //   GestureTapCallback? onTap,
  //   GestureLongPressCallback? onLongPress,
  //   Color? backgroundColor,
  //   double? borderRadius,
  //   Alignment? align = const Alignment(0, -0.99),
  //   List<DismissDirection> dismissDirections = const [
  //     DismissDirection.horizontal,
  //     DismissDirection.up
  //   ],
  //   Icon? closeIcon,
  //   Duration? duration = const Duration(seconds: 2),
  //   Duration? animationDuration,
  //   Duration? animationReverseDuration,
  //   DSOverlayBackButtonBehavior backButtonBehavior = DSOverlayBackButtonBehavior.close,
  //   DSOverlayFutureFunc? onCloseStart,
  //   DSOverlayFutureFunc? onClose,
  //   DSOverlayFutureFunc? onCloseEnd,
  //   bool enableKeyboardSafeArea = true,
  //   bool enableSlideOff = true,
  //   bool hideCloseButton = false,
  //   bool crossPage = true,
  //   bool onlyOne = true,
  // }) {
  //   return showNotification(
  //     maskAnimation: maskAnimation,
  //     contentAnimation: contentAnimation,
  //     align: align,
  //     dismissDirections: dismissDirections,
  //     duration: duration,
  //     enableKeyboardSafeArea: enableKeyboardSafeArea,
  //     backgroundColor: backgroundColor,
  //     borderRadius: borderRadius,
  //     animationDuration: animationDuration,
  //     backButtonBehavior: backButtonBehavior,
  //     animationReverseDuration: animationReverseDuration,
  //     enableSlideOff: enableSlideOff,
  //     onTap: onTap,
  //     onLongPress: onLongPress,
  //     onCloseStart: onCloseStart,
  //     onClose: onClose,
  //     onCloseEnd: onCloseEnd,
  //     onlyOne: onlyOne,
  //     crossPage: crossPage,
  //     title: (_) => Text(title, style: titleStyle),
  //     subtitle:
  //         subTitle == null ? null : (_) => Text(subTitle, style: subTitleStyle),
  //     trailing: hideCloseButton
  //         ? null
  //         : (cancel) => IconButton(
  //               icon: closeIcon ?? const Icon(Icons.cancel),
  //               onPressed: cancel,
  //             ),
  //   );
  // }
  //
  // ///显示一个标准的通知Overlay
  // ///
  // /// [leading]_[title]_[subtitle]_[trailing]_[contentPadding] 请看[ListTile]
  // /// [enableSlideOff] 是否能滑动删除
  // /// [align] OverlayContent区域在MainContent区域的对齐
  // /// [dismissDirections] 能进行滑动关闭的方向
  // /// [onTap] 点击通知Overlay的回调
  // /// [onLongPress] 长按通知Overlay的回调
  // /// [maskAnimation] 请看[showAnimationWidget.maskAnimation],默认值为null
  // /// [contentAnimation] 请看[showAnimationWidget.contentAnimation],默认值为[DSOverlayNotificationAnimation]
  // /// [animationDuration] 请看[showAnimationWidget.animationDuration]
  // /// [animationReverseDuration] 请看[showAnimationWidget.animationReverseDuration]
  // /// [duration] 请看[showEnhancedWidget.duration]
  // /// [onlyOne] 请看[showEnhancedWidget.onlyOne]
  // /// [crossPage] 请看[showEnhancedWidget.crossPage]
  // /// [onClose] 请看[showEnhancedWidget.onClose]
  // /// [backButtonBehavior] 请看[showEnhancedWidget.backButtonBehavior]
  // /// [backgroundColor] defaults to Theme.of(context).cardColor
  // /// [borderRadius] defaults to ThemeData.cardTheme.shape
  // /// [enableKeyboardSafeArea] 请看[showEnhancedWidget.enableKeyboardSafeArea]
  // static DSOverlayFutureFunc showNotification({
  //   DSOverlayBuilder? leading,
  //   DSOverlayBuilder? title,
  //   DSOverlayBuilder? subtitle,
  //   DSOverlayBuilder? trailing,
  //   DSOverlayWrapAnimation? maskAnimation,
  //   DSOverlayWrapAnimation? contentAnimation =
  //       DSOverlayNotificationAnimation,
  //   GestureTapCallback? onTap,
  //   Color? backgroundColor,
  //   double? borderRadius,
  //   GestureLongPressCallback? onLongPress,
  //   Alignment? align = const Alignment(0, -0.99),
  //   List<DismissDirection> dismissDirections = const [
  //     DismissDirection.horizontal,
  //     DismissDirection.up
  //   ],
  //   DSOverlayBackButtonBehavior backButtonBehavior = DSOverlayBackButtonBehavior.close,
  //   Duration? duration = const Duration(seconds: 2),
  //   Duration? animationDuration,
  //   Duration? animationReverseDuration,
  //   EdgeInsetsGeometry? contentPadding,
  //   DSOverlayFutureFunc? onCloseStart,
  //   DSOverlayFutureFunc? onClose,
  //   DSOverlayFutureFunc? onCloseEnd,
  //   bool enableKeyboardSafeArea = true,
  //   bool enableSlideOff = true,
  //   bool crossPage = true,
  //   bool onlyOne = true,
  // }) {
  //   return showCustomNotification(
  //     maskAnimation: maskAnimation,
  //     contentAnimation: contentAnimation,
  //     align: align,
  //     dismissDirections: dismissDirections,
  //     enableSlideOff: enableSlideOff,
  //     enableKeyboardSafeArea: enableKeyboardSafeArea,
  //     onlyOne: onlyOne,
  //     backButtonBehavior: backButtonBehavior,
  //     crossPage: crossPage,
  //     onCloseStart: onCloseStart,
  //     onClose: onClose,
  //     onCloseEnd: onCloseEnd,
  //     duration: duration,
  //     animationDuration: animationDuration,
  //     animationReverseDuration: animationReverseDuration,
  //     builder: (cancel) {
  //       return Card(
  //         color: backgroundColor,
  //         shape: borderRadius == null
  //             ? null
  //             : RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(borderRadius),
  //               ),
  //         child: ListTile(
  //           onTap: onTap,
  //           onLongPress: onLongPress,
  //           contentPadding: contentPadding,
  //           leading: leading?.call(cancel),
  //           title: title?.call(cancel),
  //           subtitle: subtitle?.call(cancel),
  //           trailing: trailing?.call(cancel),
  //         ),
  //       );
  //     },
  //   );
  // }
  //
  // ///显示一个自定义的通知Overlay
  // ///
  // /// [builder] 生成需要显示的Widget的builder函数
  // /// [enableSlideOff] 是否能滑动删除
  // /// [align] OverlayContent区域在MainContent区域的对齐
  // /// [dismissDirections] 能进行滑动关闭的方向
  // /// [maskAnimation] 请看[showAnimationWidget.maskAnimation],默认值为null
  // /// [contentAnimation] 请看[showAnimationWidget.contentAnimation],默认值为[DSOverlayNotificationAnimation]
  // /// [animationDuration] 请看[showAnimationWidget.animationDuration]
  // /// [animationReverseDuration] 请看[showAnimationWidget.animationReverseDuration]
  // /// [duration] 请看[showEnhancedWidget.duration]
  // /// [onlyOne] 请看[showEnhancedWidget.onlyOne]
  // /// [crossPage] 请看[showEnhancedWidget.crossPage]
  // /// [onClose] 请看[showEnhancedWidget.onClose]
  // /// [backButtonBehavior] 请看[showEnhancedWidget.backButtonBehavior]
  // /// [enableKeyboardSafeArea] 请看[showEnhancedWidget.enableKeyboardSafeArea]
  // static DSOverlayFutureFunc showCustomNotification({
  //   required DSOverlayBuilder builder,
  //   DSOverlayWrapAnimation? maskAnimation,
  //   DSOverlayWrapAnimation? contentAnimation =
  //       DSOverlayNotificationAnimation,
  //   Alignment? align = const Alignment(0, -0.99),
  //   List<DismissDirection> dismissDirections = const [
  //     DismissDirection.horizontal,
  //     DismissDirection.up
  //   ],
  //   Duration? duration = const Duration(seconds: 2),
  //   Duration? animationDuration,
  //   Duration? animationReverseDuration,
  //   DSOverlayFutureFunc? onCloseStart,
  //   DSOverlayFutureFunc? onClose,
  //   DSOverlayFutureFunc? onCloseEnd,
  //   DSOverlayBackButtonBehavior backButtonBehavior = DSOverlayBackButtonBehavior.close,
  //   bool enableKeyboardSafeArea = true,
  //   bool enableSlideOff = true,
  //   bool crossPage = true,
  //   bool onlyOne = true,
  //   bool clickClose = false,
  //   bool allowClick = true,
  //   Color backgroundColor = Colors.transparent,
  // }) {
  //   return showAnimationWidget(
  //     backgroundColor: backgroundColor,
  //     allowClick: allowClick,
  //     clickClose: clickClose,
  //     crossPage: crossPage,
  //     enableKeyboardSafeArea: enableKeyboardSafeArea,
  //     onlyOne: onlyOne,
  //     onCloseStart: onCloseStart,
  //     onClose: onClose,
  //     onCloseEnd: onCloseEnd,
  //     duration: duration,
  //     backButtonBehavior: backButtonBehavior,
  //     animationDuration: animationDuration ?? DSThemeAnimationDuration,
  //     animationReverseDuration: animationReverseDuration,
  //     maskAnimation: maskAnimation,
  //     contentAnimation: (controller, cancel, child) {
  //       if (contentAnimation != null) {
  //         child = contentAnimation(controller, cancel, child);
  //       }
  //       if (align != null) {
  //         child = Align(alignment: align, child: child);
  //       }
  //       return SafeArea(child: child);
  //     },
  //     builder: (cancel) => DSOverlayNotification(
  //       dismissDirections: dismissDirections,
  //       slideOffFunc: enableSlideOff ? cancel : null,
  //       child: builder(cancel),
  //     ),
  //     groupKey: notificationKey,
  //   );
  // }

  /// 显示定位遮罩
  /// 该方法可以在某个Widget(一般是Button)或者给定一个offset周围显示
  ///
  /// 参数
  ///
  /// [attachedBuilder] 生成需要显示的Widget的builder函数
  ///
  /// [targetContext] 目标Widget(一般是一个按钮)，使用上一般会使用[Builder]包裹，来获取到BuildContext
  ///
  /// [target] 该偏移是以屏幕左上角为原点来计算的
  ///
  /// [target] 和 [targetContext] 只能二选一
  ///
  /// [verticalOffset] 垂直偏移跟 [preferDirection] 有关，根据不同的方向会作用在不用的方向上
  ///
  /// [horizontalOffset] 水平偏移跟 [preferDirection] 有关，根据不同的方向会作用在不用的方向上
  ///
  /// [preferDirection] 偏好方向,如果在空间允许的情况下，会偏向显示在那边
  ///
  /// [enableSafeArea] 如果为true，则Overlay确保不会显示在app状态栏上面(意味着是安全的)，false则反之
  ///
  /// 返回
  ///
  /// [DSOverlayFutureFunc] 关闭函数，主动调用将会关闭此Overlay
  ///
  static DSOverlayFutureFunc showAttachedWidget({
    required DSOverlayBuilder attachedBuilder,
    BuildContext? targetContext,
    Offset? target,
    double verticalOffset = 0.0,
    double horizontalOffset = 0.0,
    DSOverlayPreferDirection? preferDirection,
    bool forceDirection = false,
    bool enableSafeArea = true,

    /// 请看 [showAnimationWidget]
    Duration animationDuration = DSThemeAnimationDuration,
    Duration? animationReverseDuration,
    DSOverlayAnimation? maskAnimation,
    DSOverlayAnimation? contentAnimation,

    /// 请看[showEnhancedWidget]
    UniqueKey? key,
    String? groupKey,
    DSOverlayBackButtonBehavior? backButtonBehavior,
    Duration? duration,
    Color maskColor = const Color(0xB3000000),
    bool allowClick = true,
    bool clickClose = true,
    bool crossPage = false,
    bool onlyOne = true,
    bool enableKeyboardSafeArea = true,
    bool ignoreContentClick = false,
    DSOverlayFutureFunc? onShowStart,
    DSOverlayFutureFunc? onShow,
    DSOverlayFutureFunc? onShowEnd,
    DSOverlayFutureFunc? onCloseStart,
    DSOverlayFutureFunc? onClose,
    DSOverlayFutureFunc? onCloseEnd,
  }) {
    assert(verticalOffset >= 0.0, 'must be a positive number');
    assert(horizontalOffset >= 0.0, 'must be a positive number');
    assert(!(targetContext != null && target != null),
        'targetContext and target cannot coexist');
    assert(targetContext != null || target != null,
        'targetContext and target must exist one');

    Rect targetRect;
    if (target == null) {
      final RenderObject renderObject = targetContext!.findRenderObject()!;
      if (renderObject is RenderBox) {
        final position = renderObject.localToGlobal(Offset.zero);
        targetRect = Rect.fromLTWH(position.dx, position.dy,
            renderObject.size.width, renderObject.size.height);
      } else {
        throw Exception(
            'context.findRenderObject() return result must be RenderBox class');
      }
    } else {
      targetRect = Rect.fromLTWH(target.dx, target.dy, 0, 0); //点矩形
    }
    return showAnimationWidget(
      /// 请看 [showAnimationWidget]
      animationDuration: animationDuration,
      animationReverseDuration: animationReverseDuration,
      maskAnimation: maskAnimation,
      contentAnimation: (controller, cancel, child) =>
          DSOverlayKeyboardVisibility(
        onKeyboardVisibilityChanged: (open) {
          if (open) {
            cancel();
          }
        },
        child: CustomSingleChildLayout(
          delegate: DSOverlayPositionDelegate(
            target: targetRect,
            verticalOffset: verticalOffset,
            horizontalOffset: horizontalOffset,
            enableSafeArea: enableSafeArea,
            preferDirection: preferDirection,
            forceDirection: forceDirection,
          ),
          child: contentAnimation != null
              ? contentAnimation(controller, cancel, child)
              : child,
        ),
      ),
      builder: attachedBuilder,

      /// 请看[showEnhancedWidget]
      key: key,
      groupKey: groupKey ?? attachedKey,
      backButtonBehavior: backButtonBehavior,
      duration: duration,
      maskColor: maskColor,
      allowClick: allowClick,
      clickClose: clickClose,
      crossPage: crossPage,
      onlyOne: onlyOne,
      enableKeyboardSafeArea: enableKeyboardSafeArea,
      ignoreContentClick: ignoreContentClick,
      onShowStart: onShowStart,
      onShow: onShow,
      onShowEnd: onShowEnd,
      onCloseStart: onCloseStart,
      onClose: onClose,
      onCloseEnd: onCloseEnd,
    );
  }

  /// 显示动画遮罩
  ///
  /// 参数
  ///
  /// [builder] 生成需要显示的Widget的builder函数
  ///
  /// [animationDuration] 正向动画的持续时间，其含义等同于[AnimationController.duration]，值得注意的是建议不要超过[duration]
  ///
  /// [animationReverseDuration] 反向动画的持续时间，其含义等同于[AnimationController.reverseDuration]
  ///
  /// [maskAnimation] 包装MainContent区域的动画，可用于自定义动画，如果为null则表示不需要动画
  /// 使用这个函数不意味着一定要使用动画，可以额外做一些包装widget的处理
  ///
  /// [contentAnimation] 包装OverlayContent区域的动画，可用于自定义动画，如果为null则表示不需要动画
  /// 使用这个函数不意味着一定要使用动画，可以额外做一些包装widget的处理
  ///
  /// 返回
  ///
  /// [DSOverlayFutureFunc] 关闭函数，主动调用将会关闭此Overlay
  ///
  static DSOverlayFutureFunc showAnimationWidget({
    required DSOverlayBuilder builder,
    Duration animationDuration = const Duration(milliseconds: 250),
    Duration? animationReverseDuration,
    DSOverlayAnimation? maskAnimation,
    DSOverlayAnimation? contentAnimation,

    /// 请看[showEnhancedWidget]
    UniqueKey? key,
    String? groupKey,
    DSOverlayBackButtonBehavior? backButtonBehavior,
    Duration? duration,
    Color maskColor = const Color(0xB3000000),
    bool allowClick = true,
    bool clickClose = false,
    bool crossPage = true,
    bool onlyOne = false,
    bool enableKeyboardSafeArea = true,
    bool ignoreContentClick = false,
    DSOverlayFutureFunc? onShowStart,
    DSOverlayFutureFunc? onShow,
    DSOverlayFutureFunc? onShowEnd,
    DSOverlayFutureFunc? onCloseStart,
    DSOverlayFutureFunc? onClose,
    DSOverlayFutureFunc? onCloseEnd,
  }) {
    if (onShowStart != null) {
      onShowStart();
    }
    final controller = _createAnimationController(
      animationDuration,
      reverseDuration: animationReverseDuration,
    );
    return showEnhancedWidget(
      key: key,
      groupKey: groupKey,
      backButtonBehavior: backButtonBehavior,
      duration: duration,
      maskColor: maskColor,
      allowClick: allowClick,
      clickClose: clickClose,
      crossPage: crossPage,
      onlyOne: onlyOne,
      enableKeyboardSafeArea: enableKeyboardSafeArea,
      ignoreContentClick: ignoreContentClick,
      onCloseStart: () async {
        onCloseStart?.call();
        await controller.reverse();
      },
      onClose: onClose,
      onCloseEnd: onCloseEnd,
      wrapBuilder: (cancel, child) => DSOverlayProxyInitState(
        initStateCallback: () async {
          if (onShow != null) {
            onShow();
          }
          await controller.forward();
          if (onShowEnd != null) {
            onShowEnd();
          }
        },
        disposeCallback: () {
          controller.dispose();
        },
        child: child,
      ),
      maskBuilder: (cancel, child) => maskAnimation != null
          ? maskAnimation(
              controller,
              cancel,
              child,
            )
          : child,
      builder: (cancel) => contentAnimation != null
          ? contentAnimation(
              controller,
              cancel,
              builder(cancel),
            )
          : builder(cancel),
    );
  }

  /*
  区域图
    _________________________________
   |          MainContent            |
   |                      <----------------------allowClick
   |                      <----------------------clickClose
   |      ___________________        |
   |     |                   |       |
   |     |  OverlayContent   |       |
   |     |                <----------------------ignoreContentClick
   |     |___________________|       |
   |_________________________________|
   */

  /// 显示一个增强Overlay，该方法可以让Overlay自带很多特性
  /// 例如定时关闭，点击屏幕自动关闭，离开当前Route关闭等等
  /// 请看[DSOverlay.showAnimationWidget]
  ///
  /// 参数
  ///
  /// [key] 代表此Overlay的一个凭证，凭此key可以删除当前key所定义的Widget
  ///
  /// [groupKey] 代表分组的key，主要用于[removeAll]和[remove]
  ///
  /// [backButtonBehavior] 点击物理返回键的行为(在android上等同于物理的返回键)，注意不是导航条上的返回按钮
  ///
  /// [duration] 持续时间，如果为null则不会去定时关闭，如果不为null则在到达指定时间时自动关闭
  ///
  /// [maskColor]  MainContent区域的背景颜色
  ///
  /// [allowClick] 是否在该Overlay显示时,能否正常点击触发事件
  ///
  /// [clickClose] 是否在点击屏幕触发事件时自动关闭该Overlay
  ///
  /// [crossPage] 跨页面显示，如果为true，则该Overlay会跨越多个Route显示,
  /// 如果为false则在当前Route发生变化时，会自动关闭该Overlay，例如[Navigator.push]-[Navigator.pop]
  ///
  /// [onlyOne] 表示是否该分组内是否在同一时间里只存在一个Overlay，区分是哪一个组是按照[groupKey]来区分的
  ///
  /// [enableKeyboardSafeArea] 是否启用键盘安全区，防止键盘挡住Overlay
  ///
  /// [ignoreContentClick] 是否忽视OverlayContext区域
  /// 这个参数如果为true时，用户点击该OverlayContext区域时，用户可以的点击事件可以正常到达到Page上
  /// 换一句话说就是透明的(即便是Overlay背景颜色不是透明)，如果为false，则情况反之
  ///
  /// [onCloseStart] Overlay关闭前调用
  ///
  /// [onClose] Overlay关闭时调用
  ///
  /// [onCloseEnd] Overlay关闭后调用
  ///
  /// [wrapBuilder] 一个wrap函数，可以用来修改MainContent区域
  ///
  /// [maskBuilder] 生成需要显示的mask的builder函数
  ///
  /// [builder] 生成需要显示内容的builder函数
  ///
  /// 返回
  ///
  /// [DSOverlayFutureFunc] 关闭函数，主动调用将会关闭此Overlay
  ///
  static DSOverlayFutureFunc showEnhancedWidget({
    UniqueKey? key,
    String? groupKey,
    DSOverlayBackButtonBehavior? backButtonBehavior,
    Duration? duration,
    Color maskColor = const Color(0xB3000000),
    bool allowClick = true,
    bool clickClose = false,
    bool crossPage = true,
    bool onlyOne = false,
    bool enableKeyboardSafeArea = true,
    bool ignoreContentClick = false,
    DSOverlayFutureFunc? onCloseStart,
    DSOverlayFutureFunc? onClose,
    DSOverlayFutureFunc? onCloseEnd,
    DSOverlayWidgetBuilder? wrapBuilder,
    DSOverlayWidgetBuilder? maskBuilder,
    required DSOverlayBuilder builder,
  }) {
    // ignore: unnecessary_null_comparison
    assert(enableKeyboardSafeArea != null);

    // 由于cancel一开始是为空的,所以在赋值之前需要在闭包里使用
    late final DSOverlayFutureFunc cancel;
    // ignore: prefer_function_declarations_over_variables
    final DSOverlayFutureFunc dismissFunc = () async {
      await onCloseStart?.call();
      await cancel();
      onCloseEnd?.call();
    };

    // onlyOne 功能
    final List<DSOverlayFutureFunc> cache =
        cacheFutureFunc[groupKey ?? defaultKey] ??= [];
    if (onlyOne) {
      final clone = cache.toList();
      cache.clear();
      // ignore: avoid_function_literals_in_foreach_calls
      clone.forEach((cancel) {
        cancel();
      });
    }
    cache.add(dismissFunc);

    // 定时功能
    Timer? timer;
    if (duration != null) {
      timer = Timer(duration, () {
        dismissFunc();
        timer = null;
      });
    }

    // 跨页自动关闭
    DSOverlayNavigatorObserverProxy? observerProxy;
    if (!crossPage) {
      observerProxy = DSOverlayNavigatorObserverProxy.all(dismissFunc);
      DSOverlayNavigatorObserver.register(observerProxy);
    }

    // 拦截点击返回事件
    VoidCallback? unRegisterFunc;
    if (backButtonBehavior == DSOverlayBackButtonBehavior.ignore) {
      unRegisterFunc =
          DSOverlayWidgetsBindingObserver.singleton.registerPopListener(() {
        return true;
      });
    } else if (backButtonBehavior == DSOverlayBackButtonBehavior.close) {
      unRegisterFunc =
          DSOverlayWidgetsBindingObserver.singleton.registerPopListener(() {
        dismissFunc();
        unRegisterFunc?.call();
        unRegisterFunc = null;
        return true;
      });
    }

    cancel = showWidget(
      key: key,
      groupKey: groupKey,
      builder: (_) {
        final child = Builder(
          builder: (context) {
            final mediaQuery = MediaQuery.of(context);
            final themeData = DSTheme.of(context);
            final maskContainer = Container(
              width: mediaQuery.size.width,
              height: mediaQuery.size.height,
              color: maskColor,
            );
            return DefaultTextStyle(
              style: themeData.textThemeData.body ?? const TextStyle(),
              child: Stack(
                children: <Widget>[
                  Listener(
                    onPointerDown: clickClose ? (_) => dismissFunc() : null,
                    behavior: allowClick
                        ? HitTestBehavior.translucent
                        : HitTestBehavior.opaque,
                    child: const SizedBox.expand(),
                  ),
                  IgnorePointer(
                    child: maskBuilder != null
                        ? maskBuilder(dismissFunc, maskContainer)
                        : maskContainer,
                  ),
                  IgnorePointer(
                    ignoring: ignoreContentClick,
                    child: builder(dismissFunc),
                  ),
                ],
              ),
            );
          },
        );
        return DSOverlayKeyboardSafeArea(
          enable: enableKeyboardSafeArea,
          child: DSOverlayProxyInitState(
            initStateCallback: () {},
            disposeCallback: () {
              cache.remove(dismissFunc);
              if (observerProxy != null) {
                DSOverlayNavigatorObserver.unregister(observerProxy);
              }
              timer?.cancel();
              onClose?.call();
              unRegisterFunc?.call();
            },
            child:
                wrapBuilder != null ? wrapBuilder(dismissFunc, child) : child,
          ),
        );
      },
    );

    return dismissFunc;
  }

  /// 显示一个Widget在屏幕上，该Widget可以跨多个页面存在
  ///
  /// 参数
  ///
  /// [key] 代表此Overlay的一个凭证，凭此key可以删除当前key所定义的Widget
  ///
  /// [groupKey] 代表分组的key，主要用于[removeAll]和[remove]
  ///
  /// [builder] 生成需要显示的Widget的builder函数
  ///
  /// 返回
  ///
  /// [DSOverlayFutureFunc] 关闭函数，主动调用将会关闭此Overlay
  ///
  static DSOverlayFutureFunc showWidget({
    UniqueKey? key,
    String? groupKey,
    required DSOverlayBuilder builder,
  }) {
    final gk = groupKey ?? defaultKey;
    final uniqueKey = key ?? UniqueKey();
    // ignore: prefer_function_declarations_over_variables
    final DSOverlayFutureFunc cancel = () async {
      return remove(uniqueKey, gk);
    };

    dsOverlayManager.insert(gk, uniqueKey, builder(cancel));
    return cancel;
  }

  /// 移除
  static Future<void> remove(UniqueKey key, [String? groupKey]) async {
    dsOverlayManager.remove(groupKey ?? defaultKey, key);
  }

  /// 移除所有
  static void removeAll([String? groupKey]) {
    dsOverlayManager.removeAll(groupKey ?? defaultKey);
  }

  /// 清除所有
  static void cleanAll() {
    dsOverlayManager.cleanAll();
  }

  /// 创建动画控制器
  static AnimationController _createAnimationController(
    Duration duration, {
    Duration? reverseDuration,
  }) {
    return AnimationController(
      vsync: DSOverlayTickerProviderImpl(),
      duration: duration,
      reverseDuration: reverseDuration,
    );
  }
}
