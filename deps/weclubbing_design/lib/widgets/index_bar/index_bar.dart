// import 'package:flutter/material.dart';
//
//
// class DSIndexBarItem {
//   /// 索引
//   String? index;
//
//   /// 索引显示
//   String? title;
//
//   /// 列表字符串
//   List<String>? items;
//
//   ///
//   DSIndexBarItem({
//     required this.index,
//     required this.title,
//     required this.items,
//   });
// }
//
// class DSIndexBar extends StatefulWidget {
//   List<DSIndexBarItem> items;
//
//   DSIndexBar({
//     required this.items,
//   });
//
//   @override
//   _DSIndexBarState createState() => _DSIndexBarState();
// }
//
// class _DSIndexBarState extends State<DSIndexBar> {
//   final ScrollController _controller = ScrollController();
//
//   int showIndex = 0;
//
//   double headTop = 0;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     _controller.addListener(() {
//       double pos = _controller.offset;
//       for (int i = 0; i < widget.items.length; i++) {
//         pos -= (widget.items[i].items ?? []).length * 60;
//         pos -= 50;
//         if (pos <= 0) {
//           showIndex = i;
//           break;
//         }
//       }
//
//       pos = _controller.offset;
//       double min = getTempHeight(showIndex + 1);
//       double max = getTempHeight(showIndex + 2);
//       if (pos < 0) {
//         headTop = -pos;
//       } else if (pos > min && pos < max) {
//         headTop = min - pos;
//         if (headTop < -50) {
//           headTop = 0;
//         }
//       } else {
//         headTop = 0;
//       }
//       setState(() {});
//     });
//   }
//
//   double getTempHeight(int index) {
//     double res = 0;
//     for (var i = 0; i < index; i++) {
//       res += (widget.items[i].items ?? []).length * 60 + (i == 0 ? 0 : 50);
//     }
//     return res;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRect(
//       child: DSView(
//         styles: DSViewStyles(display: DSViewStylesDisplay.stack),
//         children: [
//           ListView.builder(
//             controller: _controller,
//             itemCount: widget.items.length,
//             itemBuilder: (BuildContext context, int index) {
//               final DSIndexBarItem item = widget.items[index];
//               return DSView(
//                 styles: DSViewStyles(
//                   flexDirection: DSViewStylesFlexDirection.column,
//                 ),
//                 children: [
//                   DSView(
//                     styles: DSViewStyles(
//                         height: 50,
//                         alignItems: DSViewStylesAlignItems.center,
//                         backgroundColor: Colors.grey[200],
//                         paddingHorizontal: 20),
//                     children: [
//                       DSTextView(
//                         text: item.title,
//                       )
//                     ],
//                   ),
//                   DSView(
//                     styles: DSViewStyles(
//                       alignItems: DSViewStylesAlignItems.center,
//                       backgroundColor: Colors.white,
//                       flexDirection: DSViewStylesFlexDirection.column,
//                       paddingHorizontal: 20,
//                     ),
//                     children: item.items!.asMap().keys.map((i) {
//                       return DSView(
//                         styles: DSViewStyles(
//                           height: 60,
//                           borderBottomColor: Colors.grey[200],
//                           borderBottomWidth:
//                               (i != item.items!.length - 1) ? 1 : 0,
//                           alignItems: DSViewStylesAlignItems.center,
//                         ),
//                         children: [
//                           DSTextView(
//                             text: item.items![i],
//                           )
//                         ],
//                       );
//                     }).toList(),
//                   ),
//                 ],
//               );
//             },
//           ),
//           DSView(
//             styles: DSViewStyles(
//                 position: DSViewStylesPosition.absolute,
//                 top: headTop,
//                 left: 0,
//                 right: 0,
//                 height: 50,
//                 alignItems: DSViewStylesAlignItems.center,
//                 paddingHorizontal: 20,
//                 backgroundColor: Colors.grey[200]),
//             children: [
//               DSTextView(
//                 text: widget.items[showIndex].title,
//               ),
//             ],
//           ),
//           Positioned(
//             right: 10,
//             top: 0,
//             bottom: 0,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Column(
//                   mainAxisSize: MainAxisSize.min,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: widget.items.asMap().keys.map((i) {
//                     return DSTouchable(
//                       onPress: () {
//                         final double pixels = getPositionByIndex(i);
//                         _controller.animateTo(pixels,
//                             duration: const Duration(milliseconds: 500),
//                             curve: Curves.linear);
//                       },
//                       children: [
//                         DSTextView(
//                           text: widget.items[i].index,
//                           styles: DSTextViewStyles(
//                               color:
//                                   showIndex == i ? Colors.red : Colors.black),
//                         )
//                       ],
//                     );
//                   }).toList(),
//                 )
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   double getPositionByIndex(int index) {
//     double pixels = 0;
//     for (int m = 0; m < widget.items.length; m++) {
//       if (m >= index) {
//         break;
//       }
//       final DSIndexBarItem item = widget.items[m];
//       pixels += 50;
//       pixels += (item.items ?? []).length * 60;
//     }
//     return pixels;
//   }
// }
