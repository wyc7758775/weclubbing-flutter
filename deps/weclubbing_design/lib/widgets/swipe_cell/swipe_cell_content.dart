// import 'package:flutter/material.dart';
//
// ///
// class DSSwipeCellContent extends StatefulWidget {
//   ///
//   const DSSwipeCellContent({
//     Key? key,
//     required this.onLayoutUpdate,
//     required this.child,
//   }) : super(key: key);
//
//   ///
//   final Function(Size) onLayoutUpdate;
//
//   ///
//   final Widget child;
//
//   @override
//   DSSwipeCellContentState createState() => DSSwipeCellContentState();
// }
//
// ///
// class DSSwipeCellContentState extends State<DSSwipeCellContent> {
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
//       if (mounted) widget.onLayoutUpdate(context.size!);
//     });
//   }
//
//   @override
//   void didUpdateWidget(DSSwipeCellContent oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
//       if (mounted) widget.onLayoutUpdate(context.size!);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return widget.child;
//   }
// }
