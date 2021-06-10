// import 'dart:async';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter/widgets.dart';
//
//
//
// import 'swipe_cell_action.dart';
// import 'swipe_cell_content.dart';
// import 'swipe_cell_controller.dart';
// import 'swipe_cell_data.dart';
// import 'swipe_cell_events.dart';
// import 'swipe_cell_pull_align_button.dart';
// import 'swipe_cell_pull_button.dart';
// import 'swipe_cell_styles.dart';
// import 'swipe_cell_theme.dart';
//
// /// 滑动单元格
// class DSSwipeCell extends StatefulWidget {
//   /// 构造
//   /// key 使用[ValueKey]或[ObjectKey]，禁止使用[GlobalKey]或[UniqueKey]
//   const DSSwipeCell({
//     required Key key,
//     required this.index,
//     required this.controller,
//     this.rightActions,
//     this.leftActions,
//     this.draggable = true,
//     this.closeWhenScrolling = true,
//     this.performsFirstActionWithFullSwipe = false,
//     this.firstActionWillCoverAllSpaceOnDeleting = true,
//     this.selectedIcon = DSIcons.checked,
//     this.unselectedIcon = DSIcons.passed,
//     this.selectedIconWidget,
//     this.unselectedIconWidget,
//     this.fullSwipeFactor = 0.75,
//     this.theme,
//     this.styles,
//     required this.child,
//   }) : super(key: key);
//
//   /// 索引
//   final int index;
//
//   /// 控制器
//   final DSSwipeCellController controller;
//
//   /// 右侧按钮
//   final List<DSSwipeCellAction>? rightActions;
//
//   /// 左侧按钮
//   final List<DSSwipeCellAction>? leftActions;
//
//   /// 是否允许侧滑
//   final bool draggable;
//
//   /// 滚动时关闭
//   final bool closeWhenScrolling;
//
//   /// 类似iOS风格，往左拉满删除，即拉满后执行首个[DSSwipeCellAction]的onTap方法
//   final bool performsFirstActionWithFullSwipe;
//
//   /// 类似iOS风格，往左拉满删除，首个[DSSwipeCellAction]覆盖整个cell
//   final bool firstActionWillCoverAllSpaceOnDeleting;
//
//   /// 编辑选中图标
//   final IconData selectedIcon;
//
//   /// 编辑未选中图标
//   final IconData unselectedIcon;
//
//   /// 编辑选中图标组件
//   final Widget? selectedIconWidget;
//
//   /// 编辑未选中图标组件
//   final Widget? unselectedIconWidget;
//
//   /// 当拖动到cell 到 width * fullSwipeFactor 的距离时，将触发第一个按钮的事件
//   /// 注意：[performsFirstActionWithFullSwipe] 为true的时候此参数才有效
//   final double fullSwipeFactor;
//
//   /// 自定义主题
//   final DSSwipeCellTheme? theme;
//
//   /// 自定义样式
//   final DSSwipeCellStyles? styles;
//
//   /// 子元素
//   final Widget child;
//
//   /// 当前组件样式(Null Safety)
//   DSSwipeCellStyles get _styles => styles ?? DSSwipeCellStyles(theme: theme);
//
//   @override
//   DSSwipeCellState createState() => DSSwipeCellState();
// }
//
// /// 滑动单元格
// class DSSwipeCellState extends State<DSSwipeCell>
//     with TickerProviderStateMixin {
//   /// 宽度
//   double width = 0;
//
//   /// 高度
//   double height = 0;
//
//   /// 当前偏移
//   late Offset currentOffset;
//
//   /// 右侧可滑动最大宽度
//   late double rightMaxPullWidth;
//
//   /// 左侧可滑动最大宽度
//   late double leftMaxPullWidth;
//
//   /// 控制器
//   late AnimationController controller;
//
//   /// 删除控制器
//   late AnimationController deleteController;
//
//   /// 编辑控制器
//   late AnimationController editController;
//
//   /// 动画
//   late Animation<double> animation;
//
//   /// 动画
//   late Animation<double> curvedAnimation;
//
//   /// 动画
//   late Animation<double> deleteCurvedAnimation;
//
//   /// 动画
//   late Animation<double> editCurvedAnim;
//
//   /// 滚动偏移
//   ScrollPosition? scrollPosition;
//
//   /// 监听
//   StreamSubscription? otherCellSwipeEventSubscription;
//
//   /// 监听
//   StreamSubscription? ignorePointerSubscription;
//
//   /// 监听
//   StreamSubscription? editingModeSubscription;
//
//   /// 监听
//   StreamSubscription? selectedSubscription;
//
//   /// 动画是否锁定
//   bool lockAnimation = false;
//
//   /// 是否已删除
//   bool lastItemOut = false;
//
//   /// 是否忽略用户输入，按钮点击等
//   bool ignorePointer = false;
//
//   /// 是否编辑中
//   bool editing = false;
//
//   /// 是否编辑选中
//   bool selected = false;
//
//   /// 右侧按钮是否显示
//   bool whenRightActionsShowing = false;
//
//   /// 左侧按钮是否显示
//   bool whenLeftActionsShowing = false;
//
//   /// 是否允许侧滑
//   bool get draggable => widget.draggable;
//
//   /// 右侧按钮数量
//   int get rightActionsCount => widget.rightActions?.length ?? 0;
//
//   /// 左侧按钮数量
//   int get leftActionsCount => widget.leftActions?.length ?? 0;
//
//   /// 是否含有右侧按钮
//   bool get hasRightActions =>
//       widget.rightActions != null && rightActionsCount > 0;
//
//   /// 是否含有左侧按钮
//   bool get hasLeftActions => widget.leftActions != null && leftActionsCount > 0;
//
//   /// 初始化状态
//   @override
//   void initState() {
//     rightMaxPullWidth = _getRightMaxPullWidth();
//     leftMaxPullWidth = _getLeftMaxPullWidth();
//     currentOffset = Offset.zero;
//
//     controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 500),
//       value: 0.0,
//     );
//     deleteController = AnimationController(
//       vsync: this,
//       value: 1.0,
//       duration: const Duration(milliseconds: 400),
//     );
//     editController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 200),
//     );
//     curvedAnimation =
//         CurvedAnimation(parent: controller, curve: Curves.easeOutQuart);
//     deleteCurvedAnimation =
//         CurvedAnimation(parent: deleteController, curve: Curves.easeInToLinear);
//     editCurvedAnim =
//         CurvedAnimation(parent: editController, curve: Curves.linear);
//     _listenEvent();
//     super.initState();
//   }
//
//   @override
//   void didChangeDependencies() {
//     _removeScrollListener();
//     _addScrollListener();
//     super.didChangeDependencies();
//   }
//
//   @override
//   void didUpdateWidget(DSSwipeCell oldWidget) {
//     rightMaxPullWidth = _getRightMaxPullWidth();
//     leftMaxPullWidth = _getLeftMaxPullWidth();
//     if (widget.closeWhenScrolling != oldWidget.closeWhenScrolling) {
//       _removeScrollListener();
//       _addScrollListener();
//     }
//     _resetControllerWhenDidUpdate(oldWidget);
//     super.didUpdateWidget(oldWidget);
//   }
//
//   @override
//   void dispose() {
//     _removeScrollListener();
//     controller.dispose();
//     deleteController.dispose();
//     editController.dispose();
//     selectedSubscription?.cancel();
//     otherCellSwipeEventSubscription?.cancel();
//     ignorePointerSubscription?.cancel();
//     editingModeSubscription?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     editing = widget.controller.isEditing;
//     selected = widget.controller.selected.contains(widget.index);
//
//     whenRightActionsShowing = currentOffset.dx < 0;
//     whenLeftActionsShowing = currentOffset.dx > 0;
//
//     return IgnorePointer(
//       ignoring: ignorePointer,
//       child: SizeTransition(
//         sizeFactor: deleteCurvedAnimation,
//         child: GestureDetector(
//           behavior: HitTestBehavior.opaque,
//           onTap: _handleTap(),
//           onHorizontalDragUpdate: draggable ? _onHorizontalDragUpdate : null,
//           onHorizontalDragStart: draggable ? _onHorizontalDragStart : null,
//           onHorizontalDragEnd: draggable ? _onHorizontalDragEnd : null,
//           child: LayoutBuilder(
//             builder: (BuildContext context, BoxConstraints constraints) {
//               width = constraints.maxWidth;
//               return Stack(
//                 alignment: Alignment.centerLeft,
//                 children: <Widget>[
//                   if (widget.controller.isEditing || editController.isAnimating)
//                     _renderEditingAction(selected)
//                   else
//                     const SizedBox(),
//                   _renderContent(),
//                   if (currentOffset.dx == 0.0 ||
//                       editController.isAnimating ||
//                       editing)
//                     const SizedBox()
//                   else
//                     _renderRightActions(),
//                   if (currentOffset.dx == 0.0 ||
//                       editController.isAnimating ||
//                       editing)
//                     const SizedBox()
//                   else
//                     _renderLeftActions(),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// 渲染编辑按钮
//   Widget _renderEditingAction(bool selected) {
//     late Widget editingActionIcon;
//     if (selected) {
//       if (widget.selectedIconWidget != null) {
//         editingActionIcon = widget.selectedIconWidget!;
//       } else {
//         editingActionIcon = DSIcon(
//           widget.selectedIcon,
//           size: widget._styles.activeTheme.swipeCellEditingIconSize,
//           color: widget._styles.activeTheme.swipeCellEditingIconColor,
//         );
//       }
//     } else {
//       if (widget.unselectedIconWidget != null) {
//         editingActionIcon = widget.unselectedIconWidget!;
//       } else {
//         editingActionIcon = DSIcon(
//           widget.unselectedIcon,
//           size: widget._styles.activeTheme.swipeCellEditingIconSize,
//           color: widget._styles.activeTheme.swipeCellEditingIconColor,
//         );
//       }
//     }
//     return DSView(
//       styles: widget._styles.getEditingContainerStyles(height: height),
//       children: [editingActionIcon],
//     );
//   }
//
//   /// 渲染内容
//   Widget _renderContent() {
//     return DSSwipeCellContent(
//       onLayoutUpdate: (size) {
//         height = size.height;
//       },
//       child: Transform.translate(
//         offset: editing && !editController.isAnimating
//             ? Offset(widget._styles.activeTheme.swipeCellEditingContentWidth, 0)
//             : currentOffset,
//         transformHitTests: false,
//         child: SizedBox(
//           width: double.infinity,
//           child: DSView(
//             styles: widget._styles.getContainerStyles(),
//             children: [
//               IgnorePointer(
//                 ignoring: editController.isAnimating ||
//                     editing ||
//                     currentOffset.dx.abs() > 20,
//                 child: widget.child,
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// 渲染左侧按钮
//   Widget _renderLeftActions() {
//     if (currentOffset.dx < 0) {
//       return const SizedBox();
//     }
//     final List<Widget> actionButtons = List.generate(leftActionsCount, (index) {
//       final actualIndex = leftActionsCount - 1 - index;
//       if (widget.leftActions!.length == 1 &&
//           !widget.leftActions![0].forceAlignmentToBoundary &&
//           widget.performsFirstActionWithFullSwipe) {
//         return DSSwipeCellPullAlignButton(
//           controller: widget.controller,
//           actionIndex: actualIndex,
//           isRight: false,
//           theme: widget._styles.activeTheme,
//           styles: widget._styles,
//         );
//       } else {
//         return DSSwipeCellPullButton(
//           controller: widget.controller,
//           actionIndex: actualIndex,
//           isRight: false,
//           theme: widget._styles.activeTheme,
//           styles: widget._styles,
//         );
//       }
//     });
//
//     return DSSwipeCellData(
//       willPull: lastItemOut && widget.performsFirstActionWithFullSwipe,
//       firstActionWillCoverAllSpaceOnDeleting:
//           widget.firstActionWillCoverAllSpaceOnDeleting,
//       parentKey: widget.key!,
//       totalActionsWidth: leftMaxPullWidth,
//       actions: widget.leftActions!,
//       contentWidth: width,
//       contentHeight: height,
//       currentOffset: currentOffset.dx,
//       fullDraggable: widget.performsFirstActionWithFullSwipe,
//       parentState: this,
//       child: SizedBox(
//         width: double.infinity,
//         height: height,
//         child: Stack(
//           children: actionButtons,
//         ),
//       ),
//     );
//   }
//
//   /// 渲染右侧按钮
//   Widget _renderRightActions() {
//     if (currentOffset.dx > 0) {
//       return const SizedBox();
//     }
//     final List<Widget> actionButtons =
//         List.generate(rightActionsCount, (index) {
//       final actualIndex = rightActionsCount - 1 - index;
//       if (rightActionsCount == 1 &&
//           !widget.rightActions![0].forceAlignmentToBoundary &&
//           widget.performsFirstActionWithFullSwipe) {
//         return DSSwipeCellPullAlignButton(
//           controller: widget.controller,
//           actionIndex: actualIndex,
//           isRight: true,
//           theme: widget._styles.activeTheme,
//           styles: widget._styles,
//         );
//       } else {
//         return DSSwipeCellPullButton(
//           controller: widget.controller,
//           actionIndex: actualIndex,
//           isRight: true,
//           theme: widget._styles.activeTheme,
//           styles: widget._styles,
//         );
//       }
//     });
//
//     return DSSwipeCellData(
//       willPull: lastItemOut && widget.performsFirstActionWithFullSwipe,
//       firstActionWillCoverAllSpaceOnDeleting:
//           widget.firstActionWillCoverAllSpaceOnDeleting,
//       parentKey: widget.key!,
//       totalActionsWidth: rightMaxPullWidth,
//       actions: widget.rightActions!,
//       contentWidth: width,
//       contentHeight: height,
//       currentOffset: currentOffset.dx,
//       fullDraggable: widget.performsFirstActionWithFullSwipe,
//       parentState: this,
//       child: SizedBox(
//         width: double.infinity,
//         height: height,
//         child: Stack(
//           children: actionButtons,
//         ),
//       ),
//     );
//   }
//
//   /// 点击
//   GestureTapCallback? _handleTap() {
//     return !editController.isAnimating && (editing || currentOffset.dx != 0.0)
//         ? () {
//             if (editing && !editController.isAnimating) {
//               if (selected) {
//                 widget.controller.selected.remove(widget.index);
//                 _updateControllerSelectedIndexChangedCallback(selected: false);
//               } else {
//                 widget.controller.selected.add(widget.index);
//                 _updateControllerSelectedIndexChangedCallback(selected: true);
//               }
//               setState(() {});
//             } else if (currentOffset.dx != 0 && !controller.isAnimating) {
//               closeActions();
//               _closeNestedAction();
//             }
//           }
//         : null;
//   }
//
//   /// 开启编辑
//   void _enableEditing() {
//     lockAnimation = true;
//     editController.value = 0.0;
//     lockAnimation = false;
//     animation = Tween<double>(
//             begin: currentOffset.dx,
//             end: widget._styles.activeTheme.swipeCellEditingContentWidth)
//         .animate(editCurvedAnim)
//           ..addListener(() {
//             if (lockAnimation) return;
//             currentOffset = Offset(animation.value, 0);
//             setState(() {});
//           });
//     editController.forward();
//   }
//
//   /// 关闭编辑
//   void _disableEditing() {
//     lockAnimation = true;
//     editController.value = 0.0;
//     lockAnimation = false;
//     widget.controller.selected.remove(widget.index);
//     animation = Tween<double>(
//             begin: widget._styles.activeTheme.swipeCellEditingContentWidth,
//             end: 0)
//         .animate(editCurvedAnim)
//           ..addListener(() {
//             if (lockAnimation) return;
//             currentOffset = Offset(animation.value, 0);
//             setState(() {});
//           });
//     editController.forward();
//   }
//
//   /// 获取右侧最大滑动宽度
//   double _getRightMaxPullWidth() {
//     if (!hasRightActions) {
//       return 0.0;
//     }
//     double sum = 0.0;
//
//     for (final action in widget.rightActions!) {
//       sum += action.widthSpace;
//     }
//     return sum;
//   }
//
//   /// 获取左侧最大滑动宽度
//   double _getLeftMaxPullWidth() {
//     if (!hasLeftActions) {
//       return 0.0;
//     }
//     double sum = 0.0;
//     for (final action in widget.leftActions!) {
//       sum += action.widthSpace;
//     }
//     return sum;
//   }
//
//   /// 事件监听
//   void _listenEvent() {
//     /// 编辑下选中事件监听
//     selectedSubscription = widget.controller.eventBus
//         .on<DSSwiperCellSelectedEvent>()
//         .listen((event) {
//       if (event.selected && widget.controller.selected.contains(widget.index)) {
//         setState(() {});
//       } else if (!event.selected) {
//         if (selected) {
//           setState(() {});
//         }
//       }
//     });
//
//     /// 其它滑动单元格滑动监听
//     otherCellSwipeEventSubscription =
//         widget.controller.eventBus.on<DSSwipeCellOpenEvent>().listen((event) {
//       if (event.key != widget.key && currentOffset.dx != 0.0) {
//         closeActions();
//         _closeNestedAction();
//       }
//     });
//
//     /// 忽略用户输入，按钮点击等监听
//     ignorePointerSubscription = widget.controller.eventBus
//         .on<DSSwipeCellIgnorePointerEvent>()
//         .listen((event) {
//       ignorePointer = event.ignore;
//       if (mounted) setState(() {});
//     });
//
//     /// 编辑监听
//     editingModeSubscription = widget.controller.eventBus
//         .on<DSSwipeCellEditingEvent>()
//         .listen((event) {
//       event.editing ? _enableEditing() : _disableEditing();
//     });
//   }
//
//   /// 编辑选择回调
//   void _updateControllerSelectedIndexChangedCallback({required bool selected}) {
//     widget.controller.selectedIndexPathsChangeCallback
//         ?.call([widget.index], selected, widget.controller.selected.length);
//   }
//
//   /// 组件刷新
//   void _resetControllerWhenDidUpdate(DSSwipeCell oldWidget) {
//     /// 控制器变更
//     if (oldWidget.controller != widget.controller) {
//       editing = false;
//       selected = false;
//       editingModeSubscription = widget.controller.eventBus
//           .on<DSSwipeCellEditingEvent>()
//           .listen((event) {
//         event.editing ? _enableEditing() : _disableEditing();
//       });
//     }
//   }
//
//   /// 添加滚动监听
//   void _addScrollListener() {
//     if (widget.closeWhenScrolling) {
//       scrollPosition = Scrollable.of(context)?.position;
//       scrollPosition?.isScrollingNotifier.addListener(_scrollListener);
//     }
//   }
//
//   /// 移除滚动监听
//   void _removeScrollListener() {
//     scrollPosition?.isScrollingNotifier.removeListener(_scrollListener);
//   }
//
//   /// 滚动监听
//   void _scrollListener() {
//     if ((scrollPosition?.isScrollingNotifier.value ?? false) && !editing) {
//       closeActions();
//       _closeNestedAction();
//     }
//   }
//
//   /// 滑动开始
//   void _onHorizontalDragStart(DragStartDetails details) {
//     if (editing) return;
//     widget.controller.eventBus.fire(DSSwipeCellOpenEvent(key: widget.key!));
//     _closeNestedAction();
//   }
//
//   /// 滑动中
//   void _onHorizontalDragUpdate(DragUpdateDetails details) {
//     if (editing) return;
//     if (!hasLeftActions && details.delta.dx >= 0 && currentOffset.dx >= 0.0) {
//       return;
//     }
//     if (!hasRightActions && details.delta.dx <= 0 && currentOffset.dx <= 0.0) {
//       return;
//     }
//     if (widget.performsFirstActionWithFullSwipe) {
//       _updateWithFullDraggableEffect(details);
//     } else {
//       _updateWithNormalEffect(details);
//     }
//   }
//
//   /// 滑动拉满时
//   void _updateWithFullDraggableEffect(DragUpdateDetails details) {
//     currentOffset += Offset(details.delta.dx, 0);
//
//     /// set performsFirstActionWithFullSwipe
//     if (widget.performsFirstActionWithFullSwipe) {
//       if (currentOffset.dx.abs() > widget.fullSwipeFactor * width) {
//         if (!lastItemOut) {
//           widget.controller.eventBus.fire(DSSwipeCellPullLastButtonEvent(
//               key: widget.key!, isPullingOut: true));
//           lastItemOut = true;
//           HapticFeedback.heavyImpact();
//         }
//       } else {
//         if (lastItemOut) {
//           widget.controller.eventBus.fire(DSSwipeCellPullLastButtonEvent(
//               key: widget.key!, isPullingOut: false));
//           lastItemOut = false;
//           HapticFeedback.heavyImpact();
//         }
//       }
//     }
//
//     if (currentOffset.dx.abs() > width) {
//       if (currentOffset.dx < 0) {
//         currentOffset = Offset(-width, 0);
//       } else {
//         currentOffset = Offset(width, 0);
//       }
//     }
//
//     modifyOffsetIfOverScrolled();
//     setState(() {});
//   }
//
//   /// 正常滑动时
//   void _updateWithNormalEffect(DragUpdateDetails details) {
//     /// When currentOffset.dx == 0, need to exec this code to judge which direction
//     if (currentOffset.dx == 0.0) {
//       if (details.delta.dx < 0) {
//         whenRightActionsShowing = true;
//       } else if (details.delta.dx > 0) {
//         whenLeftActionsShowing = true;
//       }
//     }
//
//     if (whenRightActionsShowing) {
//       if (-currentOffset.dx > rightMaxPullWidth && details.delta.dx < 0) {
//         currentOffset += Offset(details.delta.dx / 9, 0);
//       } else {
//         currentOffset += Offset(details.delta.dx, 0);
//       }
//
//       if (currentOffset.dx < -rightMaxPullWidth - 100) {
//         currentOffset = Offset(-rightMaxPullWidth - 100, 0);
//       }
//     } else if (whenLeftActionsShowing) {
//       if (currentOffset.dx > leftMaxPullWidth && details.delta.dx > 0) {
//         currentOffset += Offset(details.delta.dx / 9, 0);
//       } else {
//         currentOffset += Offset(details.delta.dx, 0);
//       }
//
//       if (currentOffset.dx > leftMaxPullWidth + 100) {
//         currentOffset = Offset(leftMaxPullWidth + 100, 0);
//       }
//     }
//
//     modifyOffsetIfOverScrolled();
//     setState(() {});
//   }
//
//   /// 滑动超出
//   void modifyOffsetIfOverScrolled() {
//     if ((!hasLeftActions && currentOffset.dx > 0.0) ||
//         (!hasRightActions && currentOffset.dx < 0.0)) {
//       currentOffset = Offset.zero;
//     }
//   }
//
//   /// 滑动结束
//   Future<void> _onHorizontalDragEnd(DragEndDetails details) async {
//     if (editing) return;
//
//     if (lastItemOut && widget.performsFirstActionWithFullSwipe) {
//       Future<void> actionHandler({bool value = false}) async {
//         if (value) {
//           widget.controller.eventBus
//               .fire(DSSwipeCellIgnorePointerEvent(ignore: true));
//           if (widget.firstActionWillCoverAllSpaceOnDeleting) {
//             widget.controller.eventBus.fire(
//                 DSSwipeCellPullLastButtonToCoverCellEvent(key: widget.key!));
//           }
//           delete();
//
//           /// wait animation to complete
//           await Future<void>.delayed(const Duration(milliseconds: 500));
//         } else {
//           lastItemOut = false;
//           closeActions();
//         }
//       }
//
//       if (whenRightActionsShowing && widget.rightActions != null) {
//         await widget.rightActions?[0].onPress(actionHandler);
//       } else if (whenLeftActionsShowing && widget.leftActions != null) {
//         await widget.leftActions?[0].onPress(actionHandler);
//       }
//     } else {
//       /// normal dragging update
//       if (details.velocity.pixelsPerSecond.dx < 0) {
//         if (!whenLeftActionsShowing && hasRightActions) {
//           openActions(isRight: true);
//         } else {
//           closeActions();
//         }
//         return;
//       } else if (details.velocity.pixelsPerSecond.dx > 0) {
//         if (!whenRightActionsShowing && hasLeftActions) {
//           openActions(isRight: false);
//         } else {
//           closeActions();
//         }
//         return;
//       }
//
//       if (whenRightActionsShowing) {
//         if (-currentOffset.dx < rightMaxPullWidth / 4) {
//           closeActions();
//         } else {
//           openActions(isRight: true);
//         }
//       } else if (whenLeftActionsShowing) {
//         if (currentOffset.dx < leftMaxPullWidth / 4) {
//           closeActions();
//         } else {
//           openActions(isRight: false);
//         }
//       }
//
//       if (rightActionsCount == 1 || leftActionsCount == 1) {
//         widget.controller.eventBus.fire(DSSwipeCellPullLastButtonEvent(
//             key: widget.key!, isPullingOut: false));
//       }
//     }
//   }
//
//   /// When nestedAction is open, adjust currentOffset if nestedWidth > currentOffset
//   void adjustOffset(
//       {required double offsetX, required Curve curve, required bool isRight}) {
//     controller.stop();
//     final adjustOffsetAnimController = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 150));
//     final curveAnim =
//         CurvedAnimation(parent: adjustOffsetAnimController, curve: curve);
//
//     final endOffset = isRight ? -offsetX : offsetX;
//     animation = Tween<double>(begin: currentOffset.dx, end: endOffset)
//         .animate(curveAnim)
//           ..addListener(() {
//             if (lockAnimation) return;
//             currentOffset = Offset(animation.value, 0);
//             setState(() {});
//           });
//     adjustOffsetAnimController.forward().whenCompleteOrCancel(() {
//       adjustOffsetAnimController.dispose();
//     });
//   }
//
//   /// 打开
//   void openActions({required bool isRight}) {
//     _resetAnimationValue();
//     animation = Tween<double>(
//             begin: currentOffset.dx,
//             end: isRight ? -rightMaxPullWidth : leftMaxPullWidth)
//         .animate(curvedAnimation)
//           ..addListener(() {
//             if (lockAnimation) return;
//             currentOffset = Offset(animation.value, 0);
//             setState(() {});
//           });
//
//     controller.forward();
//   }
//
//   /// 关闭
//   Future<void> closeActions() async {
//     _resetAnimationValue();
//     if (mounted) {
//       animation = Tween<double>(begin: currentOffset.dx, end: 0.0)
//           .animate(curvedAnimation)
//             ..addListener(() {
//               if (lockAnimation) return;
//               currentOffset = Offset(animation.value, 0);
//               setState(() {});
//             });
//
//       controller.forward();
//     }
//   }
//
//   /// 关闭嵌套按钮
//   void _closeNestedAction() {
//     if (widget.rightActions?.first.nestedAction != null ||
//         widget.leftActions?.first.nestedAction != null) {
//       widget.controller.eventBus
//           .fire(DSSwipeCellCloseNestedActionEvent(key: widget.key!));
//     }
//   }
//
//   /// 重置动画值
//   void _resetAnimationValue() {
//     lockAnimation = true;
//     controller.value = 0.0;
//     lockAnimation = false;
//   }
//
//   /// 删除
//   Future<void> delete() async {
//     animation =
//         Tween<double>(begin: 1.0, end: 0.01).animate(deleteCurvedAnimation)
//           ..addListener(() {
//             ///When quickly click the delete button,the animation will not be seen
//             ///so the code below is to solve this problem....
//             if (whenRightActionsShowing) {
//               currentOffset = Offset(-rightMaxPullWidth, 0);
//             } else if (whenLeftActionsShowing) {
//               currentOffset = Offset(leftMaxPullWidth, 0);
//             }
//           });
//
//     deleteController.reverse().whenCompleteOrCancel(() {
//       widget.controller.eventBus
//           .fire(DSSwipeCellIgnorePointerEvent(ignore: false));
//     });
//   }
// }
