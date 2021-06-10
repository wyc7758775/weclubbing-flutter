// import 'dart:async';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
//
//
// import 'swipe_cell_action.dart';
// import 'swipe_cell_controller.dart';
// import 'swipe_cell_data.dart';
// import 'swipe_cell_events.dart';
// import 'swipe_cell_styles.dart';
// import 'swipe_cell_theme.dart';
// import 'swipe_cell_types.dart';
//
// ///
// class DSSwipeCellPullButton extends StatefulWidget {
//   ///
//   const DSSwipeCellPullButton({
//     Key? key,
//     required this.controller,
//     required this.actionIndex,
//     required this.isRight,
//     required this.theme,
//     required this.styles,
//   }) : super(key: key);
//
//   ///
//   final DSSwipeCellController controller;
//
//   ///
//   final int actionIndex;
//
//   ///
//   final bool isRight;
//
//   /// 自定义主题
//   final DSSwipeCellTheme theme;
//
//   /// 自定义样式
//   final DSSwipeCellStyles styles;
//
//   @override
//   _DSSwipeCellPullButtonState createState() {
//     return _DSSwipeCellPullButtonState();
//   }
// }
//
// class _DSSwipeCellPullButtonState extends State<DSSwipeCellPullButton>
//     with TickerProviderStateMixin {
//   /// The cell's total offset,not button's
//   late double offsetX;
//
//   late DSSwipeCellActionHandler handler;
//
//   StreamSubscription? pullLastButtonSubscription;
//   StreamSubscription? pullLastButtonToCoverCellEventSubscription;
//   StreamSubscription? closeNestedActionEventSubscription;
//
//   bool whenActiveToOffset = true;
//   bool whenNestedActionShowing = false;
//   bool whenFirstAction = false;
//   bool whenPullingOut = false;
//   bool whenDeleting = false;
//
//   late DSSwipeCellData data;
//   late DSSwipeCellAction action;
//
//   AnimationController? offsetController;
//   AnimationController? offsetFillActionContentController;
//   late Animation<double> widthPullCurve;
//   late Animation<double> offsetFillActionContentCurve;
//
//   late Animation<double> animation;
//
//   bool lockAnim = false;
//
//   bool get isRight => widget.isRight;
//
//   @override
//   void initState() {
//     super.initState();
//     lockAnim = false;
//     whenNestedActionShowing = false;
//     whenFirstAction = widget.actionIndex == 0;
//     WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
//       _initAnimation();
//       _initActionHandler();
//     });
//
//     _listenEvent();
//   }
//
//   @override
//   void dispose() {
//     offsetController?.dispose();
//     offsetFillActionContentController?.dispose();
//     pullLastButtonSubscription?.cancel();
//     pullLastButtonToCoverCellEventSubscription?.cancel();
//     closeNestedActionEventSubscription?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     data = DSSwipeCellData.of(context);
//     action = data.actions[widget.actionIndex];
//     final bool willPull = data.willPull && whenFirstAction;
//
//     final bool shouldShowNestedActionInfo = widget.actionIndex == 0 &&
//         action.nestedAction != null &&
//         whenNestedActionShowing;
//
//     if (whenActiveToOffset && !whenNestedActionShowing) {
//       ///compute offset
//       final currentPullOffset = data.currentOffset;
//       if (willPull) {
//         offsetX = data.currentOffset;
//       } else {
//         final factor = currentPullOffset / data.totalActionsWidth;
//         double sumWidth = 0.0;
//         for (int i = 0; i <= widget.actionIndex; i++) {
//           sumWidth += data.actions[i].widthSpace;
//         }
//         offsetX = sumWidth * factor;
//       }
//     }
//
//     return GestureDetector(
//       onTap: () {
//         if (whenFirstAction &&
//             action.nestedAction != null &&
//             !whenNestedActionShowing) {
//           if (action.nestedAction!.impactWhenShowing) {
//             HapticFeedback.mediumImpact();
//           }
//           _animToCoverPullActionContent();
//           return;
//         }
//         action.onPress(handler);
//       },
//       child: Transform.translate(
//         offset: Offset((isRight ? 1 : -1) * data.contentWidth + offsetX, 0),
//         child: DSView(
//           styles: widget.styles
//               .getActionContainerStyles(isRight: widget.isRight)
//               .merge(action.containerStyles),
//           // .copyWith(width: offsetX.abs()),
//           children: [
//             _buildButtonContent(shouldShowNestedActionInfo),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildButtonContent(bool shouldShowNestedActionInfo) {
//     if (whenDeleting) {
//       return const SizedBox();
//     }
//     if (shouldShowNestedActionInfo && action.nestedAction?.child != null) {
//       return action.nestedAction!.child!;
//     }
//
//     if (action.child != null) {
//       return action.child!;
//     }
//
//     return DSView(
//       styles: widget.styles
//           .getActionContentStyles(isRight: widget.isRight)
//           .merge(action.containerStyles),
//       children: [
//         _buildIcon(action, shouldShowNestedActionInfo),
//         _buildText(action, shouldShowNestedActionInfo),
//       ],
//     );
//   }
//
//   Widget _buildIcon(DSSwipeCellAction action, bool shouldShowNestedActionInfo) {
//     if (shouldShowNestedActionInfo) {
//       if (action.nestedAction?.iconWidget != null) {
//         return action.nestedAction!.iconWidget!;
//       } else if (action.nestedAction?.icon != null) {
//         return DSIcon(
//           action.nestedAction!.icon!,
//           color: widget.styles.activeTheme.swipeCellActionIconColor,
//           size: widget.styles.activeTheme.swipeCellActionIconSize,
//         );
//       }
//     } else {
//       if (action.iconWidget != null) {
//         return action.iconWidget!;
//       } else if (action.icon != null) {
//         return DSIcon(
//           action.icon!,
//           color: widget.styles.activeTheme.swipeCellActionIconColor,
//           size: widget.styles.activeTheme.swipeCellActionIconSize,
//         );
//       }
//     }
//     return const SizedBox();
//   }
//
//   Widget _buildText(DSSwipeCellAction action, bool shouldShowNestedActionInfo) {
//     if (shouldShowNestedActionInfo) {
//       if (action.nestedAction?.text != null) {
//         return DSTextView(
//           text: action.nestedAction!.text,
//           styles: widget.styles.getActionTextStyles().merge(action.textStyles),
//         );
//       }
//     } else {
//       if (action.text != null) {
//         return DSTextView(
//           text: action.text,
//           styles: widget.styles.getActionTextStyles().merge(action.textStyles),
//         );
//       }
//     }
//     return const SizedBox();
//   }
//
//   void _pullActionButton(bool isPullingOut) {
//     _resetAnimationController(offsetController);
//     whenActiveToOffset = false;
//     if (isPullingOut) {
//       animation = Tween<double>(begin: offsetX, end: data.currentOffset)
//           .animate(widthPullCurve)
//             ..addListener(() {
//               if (lockAnim) return;
//               offsetX = animation.value;
//               setState(() {});
//             });
//       offsetController?.forward().whenComplete(() {
//         whenActiveToOffset = true;
//         whenPullingOut = true;
//       });
//     } else {
//       final factor = data.currentOffset / data.totalActionsWidth;
//       double sumWidth = 0.0;
//       for (int i = 0; i <= widget.actionIndex; i++) {
//         sumWidth += data.actions[i].widthSpace;
//       }
//       final currentOffset = sumWidth * factor;
//       animation = Tween<double>(begin: data.currentOffset, end: currentOffset)
//           .animate(widthPullCurve)
//             ..addListener(() {
//               if (lockAnim) return;
//               offsetX = animation.value;
//               setState(() {});
//             });
//       offsetController?.forward().whenComplete(() {
//         whenActiveToOffset = true;
//         whenPullingOut = false;
//       });
//     }
//   }
//
//   void _listenEvent() {
//     /// Cell layer has judged the value of performsFirstActionWithFullSwipe
//     pullLastButtonSubscription = widget.controller.eventBus
//         .on<DSSwipeCellPullLastButtonEvent>()
//         .listen((event) async {
//       if (event.key == data.parentKey && whenFirstAction) {
//         _pullActionButton(event.isPullingOut);
//       }
//     });
//
//     pullLastButtonToCoverCellEventSubscription = widget.controller.eventBus
//         .on<DSSwipeCellPullLastButtonToCoverCellEvent>()
//         .listen((event) {
//       if (event.key == data.parentKey) {
//         _animToCoverCell();
//       }
//     });
//
//     closeNestedActionEventSubscription = widget.controller.eventBus
//         .on<DSSwipeCellCloseNestedActionEvent>()
//         .listen((event) {
//       if (event.key == data.parentKey &&
//           action.nestedAction != null &&
//           whenNestedActionShowing) {
//         _resetNestedAction();
//       }
//       if (event.key != data.parentKey && whenNestedActionShowing) {
//         _resetNestedAction();
//       }
//     });
//   }
//
//   void _resetNestedAction() {
//     whenActiveToOffset = true;
//     whenNestedActionShowing = false;
//     setState(() {});
//   }
//
//   void _initActionHandler() {
//     handler = ({bool value = false}) async {
//       if (value) {
//         widget.controller.eventBus
//             .fire(DSSwipeCellIgnorePointerEvent(ignore: true));
//
//         if (data.firstActionWillCoverAllSpaceOnDeleting) {
//           _animToCoverCell();
//
//           /// and avoid layout jumping because of fast animation
//           await Future<void>.delayed(const Duration(milliseconds: 50));
//         }
//         data.parentState.delete();
//
//         /// wait the animation to complete
//         await Future<void>.delayed(const Duration(milliseconds: 401));
//       } else {
//         if (action.closeOnTap) {
//           data.parentState.closeActions();
//         }
//       }
//     };
//   }
//
//   void _animToCoverCell() {
//     whenDeleting = true;
//     _resetAnimationController(offsetController);
//     whenActiveToOffset = false;
//     animation = Tween<double>(
//             begin: offsetX,
//             end: widget.isRight ? -data.contentWidth : data.contentWidth)
//         .animate(widthPullCurve)
//           ..addListener(() {
//             if (lockAnim) return;
//             offsetX = animation.value;
//             setState(() {});
//           });
//     offsetController?.forward();
//   }
//
//   Future<void> _animToCoverPullActionContent() async {
//     if (action.nestedAction?.nestedWidth != null) {
//       assert(
//           action.nestedAction!.nestedWidth! >= data.totalActionsWidth,
//           "Your nested width must be larger than the width of all action buttons"
//           "\n 你的nestedWidth必须要大于或者等于所有按钮的总长度，否则下面的按钮会显现出来");
//     }
//
//     _resetAnimationController(offsetFillActionContentController);
//     whenNestedActionShowing = true;
//
//     if (action.nestedAction?.nestedWidth != null &&
//         action.nestedAction!.nestedWidth! > data.totalActionsWidth) {
//       data.parentState.adjustOffset(
//           offsetX: action.nestedAction!.nestedWidth!,
//           curve: action.nestedAction!.curve,
//           isRight: widget.isRight);
//     }
//
//     double endOffset;
//     if (action.nestedAction?.nestedWidth != null) {
//       endOffset = isRight
//           ? -action.nestedAction!.nestedWidth!
//           : action.nestedAction!.nestedWidth!;
//     } else {
//       endOffset = isRight ? -data.totalActionsWidth : data.totalActionsWidth;
//     }
//
//     animation = Tween<double>(begin: offsetX, end: endOffset)
//         .animate(offsetFillActionContentCurve)
//           ..addListener(() {
//             if (lockAnim) return;
//             offsetX = animation.value;
//             setState(() {});
//           });
//     offsetFillActionContentController?.forward();
//   }
//
//   void _initAnimation() {
//     offsetController = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 60));
//
//     widthPullCurve = CurvedAnimation(
//         parent: offsetController!, curve: Curves.easeInToLinear);
//
//     if (widget.actionIndex == 0 && action.nestedAction != null) {
//       offsetFillActionContentController = AnimationController(
//           vsync: this, duration: const Duration(milliseconds: 350));
//       offsetFillActionContentCurve = CurvedAnimation(
//           parent: offsetFillActionContentController!,
//           curve: action.nestedAction!.curve);
//     }
//   }
//
//   void _resetAnimationController(AnimationController? controller) {
//     lockAnim = true;
//     controller?.value = 0;
//     lockAnim = false;
//   }
// }
