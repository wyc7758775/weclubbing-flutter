// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// class Model {
//   String id = UniqueKey().toString();
//   int index = 0;
//
//   @override
//   String toString() {
//     return index.toString();
//   }
// }
//
// ///
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetSwipeCellExample)
// class SwipeCellExample extends StatefulWidget {
//   @override
//   _SwipeCellExampleState createState() => _SwipeCellExampleState();
// }
//
// class _SwipeCellExampleState extends State<SwipeCellExample> {
//   List<Model> list = List.generate(30, (index) {
//     return Model()..index = index;
//   });
//
//   late DSSwipeCellController controller;
//
//   @override
//   void initState() {
//     super.initState();
//     controller = DSSwipeCellController(
//       selectedIndexPathsChangeCallback: (
//         changedIndexPaths,
//         selected,
//         currentCount,
//       ) {},
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       floatingActionButton: CupertinoButton.filled(
//           child: Text('switch'),
//           onPressed: () {
//             controller.toggleEditing();
//           }),
//       appBar: CupertinoNavigationBar(
//         middle: CupertinoButton.filled(
//             padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//             minSize: 0,
//             child: Text('deselect all', style: TextStyle(fontSize: 22)),
//             onPressed: () {
//               controller.deselectAll();
//             }),
//         leading: CupertinoButton.filled(
//             padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
//             minSize: 0,
//             child: Text(
//                 'delete cells (${controller.getSelectedIndexPaths().length})',
//                 style: TextStyle(color: Colors.white)),
//             onPressed: () {
//               ///获取选取的索引集合
//               List<int> selectedIndexes = controller.getSelectedIndexPaths();
//
//               List<String> idList = [];
//               selectedIndexes.forEach((element) {
//                 idList.add(list[element].id);
//               });
//
//               ///遍历id集合，并且在原来的list中删除这些id所对应的数据
//               idList.forEach((itemId) {
//                 list.removeWhere((element) {
//                   return element.id == itemId;
//                 });
//               });
//
//               ///更新内部数据，这句话一定要写哦
//               controller.deleteCellAt(indexPaths: selectedIndexes);
//               setState(() {});
//             }),
//         trailing: CupertinoButton.filled(
//           minSize: 0,
//           padding: const EdgeInsets.all(10),
//           onPressed: () {
//             controller.selectAll(dataLength: list.length);
//           },
//           child: const Text('select all'),
//         ),
//       ),
//       body: ListView.builder(
//         itemCount: list.length,
//         itemBuilder: (context, index) {
//           return _item(index);
//         },
//       ),
//     );
//   }
//
//   Widget _item(int index) {
//     return DSSwipeCell(
//       key: ValueKey(list[index]),
//       index: index,
//       controller: controller,
//       performsFirstActionWithFullSwipe: true,
//       rightActions: [
//         DSSwipeCellAction(
//             text: "delete delete",
//             nestedAction: DSSwipeCellNestedAction(text: "confirm delete"),
//             onPress: (handler) async {
//               await handler(value: true);
//               list.removeAt(index);
//               setState(() {});
//             }),
//         DSSwipeCellAction(
//             text: "action2 action2",
//             nestedAction: DSSwipeCellNestedAction(text: "action2 delete"),
//             onPress: (handler) {}),
//       ],
//       leftActions: [
//         DSSwipeCellAction(
//             text: "delete delete",
//             nestedAction: DSSwipeCellNestedAction(text: "confirm delete"),
//             onPress: (handler) async {
//               await handler(value: true);
//               list.removeAt(index);
//               setState(() {});
//             }),
//         DSSwipeCellAction(
//             text: "action3 action3",
//             nestedAction: DSSwipeCellNestedAction(text: "action3 delete"),
//             onPress: (handler) {}),
//       ],
//       child: Padding(
//         padding: const EdgeInsets.all(15.0),
//         child: Text("This is index of ${list[index]}",
//             style: TextStyle(fontSize: 25)),
//       ),
//     );
//   }
// }
