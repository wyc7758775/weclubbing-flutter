// import 'package:flutter/material.dart';
// import 'time_util.dart';
//
//
// import 'calendar_styles.dart';
// import 'calendar_styles.dart';
//
// /// 选择类型
// enum DSCalendarType {
//   /// 单选
//   single,
//
//   /// 多选
//   multiple,
//
//   /// 区间
//   range,
// }
//
// /// 日历
// class DSCalendar extends StatefulWidget {
//   /// 开始时间
//   DateTime? startTime;
//
//   /// 结束时间
//   DateTime? endTime;
//
//   /// 选择类型
//   DSCalendarType type;
//
//   /// 展示月份总数
//   int total;
//
//   /// 日期行高
//   double? rowHeight;
//
//   /// 选中日期
//   List<DateTime>? valueList;
//
//   /// 是否显示月份背景水印
//   bool showMark;
//
//   /// 是否展示日历标题
//   bool showTitle;
//
//   /// 是否只读
//   bool readonly;
//
//   /// 自定义日期组件
//   Widget Function(BuildContext context, DayModel dayModel, bool isToday,
//       double cellWidth, double cellHeight)? builder;
//
//   /// 自定义起始日  日为0
//   int firstDayOfWeek;
//
//   /// 是否竖向
//   bool isVertical;
//
//   /// 日期最大选择数，为0时，无限选
//   int maxValueNum;
//
//   /// 超出最大选择数提示文案
//   String? maxValueNumPrompt;
//
//   /// 开始文案
//   String startStr;
//
//   /// 结束文案
//   String endStr;
//
//   /// 样式
//   DSCalendarStyles? styles;
//
//   DSCalendarStyles get _styles => styles ?? DSCalendarStyles();
//
//   ///
//   DSCalendar({
//     Key? key,
//     this.startTime,
//     this.endTime,
//     this.total = 6,
//     this.valueList,
//     this.rowHeight,
//     this.builder,
//     this.showMark = true,
//     this.showTitle = true,
//     this.readonly = false,
//     this.firstDayOfWeek = 0,
//     this.styles,
//     this.startStr = "开始",
//     this.endStr = "结束",
//     this.maxValueNum = 0,
//     this.maxValueNumPrompt,
//     this.isVertical = true,
//     this.type = DSCalendarType.single,
//   }) : //assert((type == DSCalendarType.single && valueList != null) ? valueList.length != 1 : (type == DSCalendarType.range && valueList != null) ? valueList.length != 2 : true ),
//         super(key: key) {
//     if (maxValueNum > 0 && maxValueNumPrompt == null) {
//       maxValueNumPrompt = "选择天数不能超过$maxValueNum天";
//     }
//   }
//
//   @override
//   _DSCalendarState createState() => _DSCalendarState();
// }
//
// class _DSCalendarState extends State<DSCalendar> {
//   /// 单元格宽
//   double cellWidth = 0;
//
//   /// 单元格高
//   double cellHeight = 0;
//
//   /// 传值起始日期
//   DateTime? startTime;
//
//   /// 传值结束日期
//   DateTime? endTime;
//
//   /// 滚动控制器
//   final ScrollController _controller = ScrollController();
//
//   /// 隐藏滚动组件key
//   List<GlobalKey> keyList = [];
//
//   /// 隐藏滚动组件
//   List<Widget> auxiliaryList = [];
//
//   /// 当前显示月的索引
//   int index = 0;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     /// 监听滚动判断当前显示月份
//     _controller.addListener(() {
//       double postHeight = _controller.position.pixels;
//
//       for (int i = 0; i < keyList.length; i++) {
//         RenderBox renderBox =
//             keyList[i].currentContext!.findRenderObject() as RenderBox;
//
//         postHeight -= renderBox.size.height;
//
//         if (postHeight < 0) {
//           index = i;
//           break;
//         }
//       }
//
//       setState(() {});
//     });
//
// //    initData();
//
// //    Future<dynamic>.delayed(Duration(milliseconds: 50), () {
// //      int temp = ((count - 1)/2).toInt();
// //      RenderBox renderBox =
// //          keyList[temp].currentContext!.findRenderObject() as RenderBox;
// //      _controller.jumpTo(renderBox.size.height);
// //    });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     /// 未给定起始日期，则是当前
//     startTime = widget.startTime ?? DateTime.now();
//
//     /// 未给定结束如期，则显示当前日期往后的total月份
//     endTime = widget.endTime ??
//         DateTime(
//             (startTime!.month + widget.total > 11)
//                 ? startTime!.year + 1
//                 : startTime!.year,
//             (startTime!.month + widget.total > 11)
//                 ? (startTime!.month + widget.total - 11)
//                 : startTime!.month + widget.total);
//
//     final int count = (endTime!.year - startTime!.year) * 12 +
//         (endTime!.month - startTime!.month);
//
//     return LayoutBuilder(
//       builder: (BuildContext context, BoxConstraints constraints) {
//         cellWidth = constraints.maxWidth / 7;
//         cellHeight = widget.rowHeight ?? cellWidth;
//         return DSView(styles: widget._styles.getContainerStyles(), children: [
//           if (widget.showTitle) dateMonth(),
//           weekBar(),
//           if (widget.isVertical)
//             Expanded(
//               child: Container(
//                 width: constraints.maxWidth,
//                 child: Stack(
//                   children: [
//                     Opacity(
//                       opacity: 0,
//                       child: SingleChildScrollView(
//                         child: Column(
//                           children: getChildren(count),
//                         ),
//                       ),
//                     ),
//                     ListView.builder(
//                       controller: _controller,
//                       itemCount: count,
//                       itemBuilder: (BuildContext context, int index) {
//                         return getMonth(index, null);
//                       },
//                     )
//                   ],
//                 ),
//               ),
//             )
//           else
//             Container(
//               width: constraints.maxWidth,
//               height: 7 * cellHeight +
//                   widget._styles.getTitleContainerStyles().height!,
//               child: PageView.builder(
//                 onPageChanged: (post) {
//                   index = post;
//                   setState(() {});
//                 },
//                 itemBuilder: (BuildContext context, int index) {
//                   return getMonth(index, null);
//                 },
//               ),
//             )
//         ]);
//       },
//     );
//   }
//
//   Widget dateMonth() {
//     int year = startTime!.year;
//     int month = startTime!.month + index;
//     if (month > 11) {
//       year += 1;
//       month -= 11;
//     }
//
//     return DSView(
//       styles: widget._styles.getTitleContainerStyles(),
//       children: [
//         DSTextView(
//           text: "$year年$month月",
//           styles: widget._styles.getTitleStyles(),
//         )
//       ],
//     );
//   }
//
//   Widget weekBar() {
//     final List<String> weekStr = ["日", "一", "二", "三", "四", "五", "六"];
//     for (int i = 0; i < widget.firstDayOfWeek; i++) {
//       String temp = weekStr[0];
//       weekStr.remove(temp);
//       weekStr.add(temp);
//     }
//     return DSView(
//       styles: widget._styles.getWeekBarContainerStyles(cellHeight),
//       children: weekStr.asMap().keys.map((e) {
//         return DSView(
//           styles: DSViewStyles(
//             width: cellWidth,
//             height: cellWidth,
//             display: DSViewStylesDisplay.flex,
//             justifyContent: DSViewStylesJustifyContent.center,
//             alignItems: DSViewStylesAlignItems.center,
//             backgroundColor: Colors.white,
//           ),
//           children: [
//             DSTextView(
//               text: weekStr[e],
//               styles: widget._styles.getWeekBarTitleStyles(),
//             )
//           ],
//         );
//       }).toList(),
//     );
//   }
//
//   List<Widget> getChildren(int count) {
//     if (auxiliaryList.isEmpty) {
//       for (int i = 0; i < count; i++) {
//         final GlobalKey key = GlobalKey();
//         keyList.add(key);
//         auxiliaryList.add(getMonth(i, key));
//       }
//     }
//
//     return auxiliaryList;
//   }
//
//   Widget getMonth(int index, GlobalKey? key) {
//     DateTime itemDate = DateTime(
//         (startTime!.month + index > 11) ? startTime!.year + 1 : startTime!.year,
//         (startTime!.month + index > 11)
//             ? (startTime!.month + index - 11)
//             : startTime!.month + index);
//
//     int before = TimeUtil.numberOfHeadPlaceholderForMonth(
//         itemDate.year, itemDate.month, MaterialLocalizations.of(context));
//     int temp = before;
//     before -= widget.firstDayOfWeek;
//     if (before < 0) {
//       before += 7;
//     }
//
//     int day = TimeUtil.getDaysInMonth(itemDate.year, itemDate.month) +
//         widget.firstDayOfWeek;
//
//     int last = TimeUtil.getLastRowDaysForMonthYear(
//           itemDate.year,
//           itemDate.month,
//           MaterialLocalizations.of(context),
//         ) +
//         widget.firstDayOfWeek;
//
//     int row = TimeUtil.getRowsForMonthYear(
//           itemDate.year,
//           itemDate.month,
//           MaterialLocalizations.of(context),
//         ) +
//         (widget.firstDayOfWeek > temp ? 1 : 0) -
//         (last ~/ 7);
//
//     if (key != null) {
//       return DSView(
//         key: key,
//         styles: DSViewStyles(
//             width: cellWidth * 7,
//             height: row * cellHeight + index == 0
//                 ? 0
//                 : widget._styles.getTitleContainerStyles().height!),
//       );
//     }
//
//     final List<Widget> columnList = [];
//
//     int start = before - widget.firstDayOfWeek;
//     int end = before + day - widget.firstDayOfWeek;
//
//     if (index != 0) {
//       columnList.add(DSView(
//         styles: widget._styles.getTitleContainerStyles(),
//         children: [
//           DSTextView(
//             text: "${itemDate.year}年${itemDate.month}月",
//             styles: widget._styles.getTitleStyles(),
//           )
//         ],
//       ));
//     }
//
//     for (int i = 0; i < row; i++) {
//       columnList.add(
//         DSView(
//           styles: DSViewStyles(
//             height: cellHeight,
//             display: DSViewStylesDisplay.flex,
//           ),
//           children: List.filled(7, null, growable: false).asMap().keys.map((e) {
//             final int count = i * 7 + e;
//
//             if (count < before) {
//               return DSView(
//                 styles: DSViewStyles(
//                   width: cellWidth,
//                   height: cellHeight,
//                 ),
//               );
//             } else if (count >= start && count < end) {
//               DateTime item = DateTime(itemDate.year, itemDate.month);
//
//               item = item.add(Duration(days: count - before));
//
//               final bool isOverdue =
//                   item.isBefore(DateTime.now().add(const Duration(days: -1)));
//
//               bool isSelect = false;
//
//               for (final DateTime dt in widget.valueList ?? []) {
//                 if (DateTime(dt.year, dt.month, dt.day)
//                     .isAtSameMomentAs(item)) {
//                   isSelect = true;
//                 }
//               }
//
//               bool isRange = false;
//
//               if (widget.valueList != null &&
//                   widget.valueList!.length > 1 &&
//                   item.isAfter(widget.valueList![0]) &&
//                   item.isBefore(widget.valueList![1])) {
//                 isRange = true;
//               }
//
//               final DayModel dayModel = DayModel(
//                   year: item.year,
//                   month: item.month,
//                   date: item,
//                   dayNum: item.day,
//                   dayStr: item.day.toString(),
//                   isOverdue: isOverdue,
//                   isSelect: isSelect,
//                   isRange: isRange);
//
//               final bool isToday = item.isAtSameMomentAs(DateTime(
//                   DateTime.now().year,
//                   DateTime.now().month,
//                   DateTime.now().day));
//
//               return DSTouchable(
//                 onPress: () {
//                   if (widget.maxValueNum > 0 &&
//                       (widget.valueList ?? []).length >= widget.maxValueNum) {
//                     DSToast.showmessage(widget.maxValueNumPrompt!);
//                     return;
//                   }
//
//                   if (dayModel.isOverdue!) {
//                     return;
//                   }
//
//                   if (widget.readonly) {
//                     return;
//                   }
//
//                   if (widget.type == DSCalendarType.single) {
//                     if (widget.valueList != null) {
//                       widget.valueList!.clear();
//                       widget.valueList!.add(item);
//                     }
//                   } else if (widget.type == DSCalendarType.multiple) {
//                     bool isSelect = false;
//
//                     for (final DateTime dt in widget.valueList ?? []) {
//                       if (DateTime(dt.year, dt.month, dt.day)
//                           .isAtSameMomentAs(item)) {
//                         isSelect = true;
//                       }
//                     }
//
//                     if (widget.valueList != null) {
//                       if (!isSelect) {
//                         widget.valueList!.add(item);
//                       } else {
//                         widget.valueList!.remove(item);
//                       }
//                     }
//                   } else {
//                     if (widget.valueList == null) {
//                       return;
//                     }
//
//                     if (widget.valueList!.length == 1) {
//                       if (item.isBefore(widget.valueList![0])) {
//                         widget.valueList!.clear();
//                         widget.valueList!.add(item);
//                       } else {
//                         widget.valueList!.add(item);
//                       }
//                     } else {
//                       widget.valueList!.clear();
//                       widget.valueList!.add(item);
//                     }
//                   }
//                   setState(() {});
//                 },
//                 children: [
//                   if (widget.builder != null)
//                     widget.builder!(
//                         context, dayModel, isToday, cellWidth, cellHeight)
//                   else
//                     DSView(
//                       styles: DSViewStyles(
//                         width: cellWidth,
//                         height: cellHeight,
//                         display: DSViewStylesDisplay.stack,
//                       ),
//                       children: [
//                         DSView(
//                           styles: widget._styles.getDayBackground(
//                               dayModel.isSelect!,
//                               dayModel.isRange! &&
//                                   widget.type == DSCalendarType.range,
//                               cellWidth,
//                               cellHeight),
//                           children: [
//                             if (count >= start && count < end)
//                               DSTextView(
//                                 text: dayModel.dayNum.toString(),
//                                 styles: widget._styles.getDayStyles(
//                                     dayModel.isSelect!,
//                                     dayModel.isRange!,
//                                     dayModel.isOverdue!),
//                               ),
//                           ],
//                         ),
//                         if (widget.type == DSCalendarType.range &&
//                             widget.valueList != null &&
//                             widget.valueList!.isNotEmpty &&
//                             widget.valueList![0].difference(item).inDays == 0)
//                           DSView(
//                             styles: DSViewStyles(
//                               width: cellWidth,
//                               position: DSViewStylesPosition.absolute,
//                               bottom: 5,
//                               paddingHorizontal: 5,
//                               justifyContent: DSViewStylesJustifyContent.center,
//                               alignItems: DSViewStylesAlignItems.center,
//                             ),
//                             children: [
//                               DSTextView(
//                                 text: widget.startStr,
//                                 styles: DSTextViewStyles(
//                                     fontSize: 10, color: Colors.white),
//                               )
//                             ],
//                           ),
//                         if (widget.type == DSCalendarType.range &&
//                             widget.valueList != null &&
//                             widget.valueList!.length > 1 &&
//                             widget.valueList![1].difference(item).inDays == 0)
//                           DSView(
//                             styles: DSViewStyles(
//                               width: cellWidth,
//                               position: DSViewStylesPosition.absolute,
//                               bottom: 5,
//                               paddingHorizontal: 5,
//                               justifyContent: DSViewStylesJustifyContent.center,
//                               alignItems: DSViewStylesAlignItems.center,
//                             ),
//                             children: [
//                               DSTextView(
//                                 text: widget.endStr,
//                                 styles: DSTextViewStyles(
//                                     fontSize: 10, color: Colors.white),
//                               )
//                             ],
//                           ),
// //                        if (isToday)
// //                          DSView(
// //                            styles: DSViewStyles(
// //                              position: DSViewStylesPosition.absolute,
// //                              right: 0,
// //                              top: 0,
// //                              width: 20,
// //                              height: 20,
// //                              justifyContent: DSViewStylesJustifyContent.center,
// //                              alignItems: DSViewStylesAlignItems.center,
// //                              borderRadius: 10,
// //                              borderColor: dayModel.isSelect!
// //                                  ? Colors.white
// //                                  : Colors.red,
// //                              borderWidth: 1,
// //                            ),
// //                            children: [
// //                              DSTextView(
// //                                text: "今",
// //                                styles: DSTextViewStyles(
// //                                  fontSize: 10,
// //                                  color: dayModel.isSelect!
// //                                      ? Colors.white
// //                                      : Colors.red,
// //                                ),
// //                              )
// //                            ],
// //                          )
//                       ],
//                     )
//                 ],
//               );
//             } else {
//               return DSView(
//                 styles: DSViewStyles(
//                   width: cellWidth,
//                   height: cellHeight,
//                 ),
//               );
//             }
//           }).toList(),
//         ),
//       );
//     }
//
//     return DSView(
//       styles: DSViewStyles(
//         display: DSViewStylesDisplay.stack,
//       ),
//       children: [
//         if (widget.showMark)
//           DSView(
//             styles: DSViewStyles(
//               width: cellWidth * 7,
//               height: row * cellHeight,
//               justifyContent: DSViewStylesJustifyContent.center,
//               alignItems: DSViewStylesAlignItems.center,
//             ),
//             children: [
//               DSTextView(
//                 text: (startTime!.month + index).toString(),
//                 styles: widget._styles.getMarkStyles(),
//               )
//             ],
//           ),
//         DSView(
//           styles: DSViewStyles(flexDirection: DSViewStylesFlexDirection.column),
//           children: columnList,
//         )
//       ],
//     );
//   }
// }
//
// /// 日期
// class DayModel {
//   /// 年
//   int? year;
//
//   /// 月
//   int? month;
//
//   /// 日
//   int? dayNum;
//
//   /// 年-月-日
//   DateTime? date;
//
//   /// 日-字符串
//   String? dayStr;
//
//   /// 是否选中
//   bool? isSelect;
//
//   /// 是否在区间内
//   bool? isRange;
//
//   /// 是否过期
//   bool? isOverdue;
//
//   ///
//   DayModel(
//       {this.year,
//       this.month,
//       this.dayNum,
//       this.dayStr,
//       this.date,
//       this.isSelect,
//       this.isRange,
//       this.isOverdue});
// }
