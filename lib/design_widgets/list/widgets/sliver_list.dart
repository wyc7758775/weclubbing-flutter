import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import '../list/list_library.dart';
import '../rendering/sliver_fixed_extend_list.dart';
import '../rendering/sliver_grid.dart';
import '../rendering/sliver_list.dart';

///
class DSSliverList extends SliverMultiBoxAdaptorWidget {
  /// 构造
  const DSSliverList({
    Key? key,
    required SliverChildDelegate delegate,
    required this.listDelegate,
  }) : super(key: key, delegate: delegate);

  ///
  final DSListDelegate listDelegate;

  @override
  DSRenderSliverList createRenderObject(BuildContext context) {
    final SliverMultiBoxAdaptorElement element =
        context as SliverMultiBoxAdaptorElement;
    return DSRenderSliverList(
      childManager: element,
      listDelegate: listDelegate,
    );
  }

  @override
  void updateRenderObject(
      BuildContext context, DSRenderSliverList renderObject) {
    renderObject.listDelegate = listDelegate;
  }
}

///
/// ```dart
/// SliverFixedExtentList(
///   itemExtent: 50.0,
///   delegate: SliverChildBuilderDelegate(
///     (BuildContext context, int index) {
///       return Container(
///         alignment: Alignment.center,
///         color: Colors.lightBlue[100 * (index % 9)],
///         child: Text('list item $index'),
///       );
///     },
///   ),
/// )
/// ```
class DSSliverFixedExtentList extends SliverMultiBoxAdaptorWidget {
  /// 构造
  const DSSliverFixedExtentList({
    Key? key,
    required SliverChildDelegate delegate,
    required this.itemExtent,
    required this.listDelegate,
  }) : super(key: key, delegate: delegate);

  ///
  final double itemExtent;

  ///
  final DSListDelegate listDelegate;

  @override
  DSRenderSliverFixedExtentList createRenderObject(BuildContext context) {
    final SliverMultiBoxAdaptorElement element =
        context as SliverMultiBoxAdaptorElement;
    return DSRenderSliverFixedExtentList(
      childManager: element,
      itemExtent: itemExtent,
      listDelegate: listDelegate,
    );
  }

  @override
  void updateRenderObject(
      BuildContext context, DSRenderSliverFixedExtentList renderObject) {
    renderObject.itemExtent = itemExtent;
    renderObject.listDelegate = listDelegate;
  }
}

///
/// ```dart
/// SliverGrid(
///   gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
///     maxCrossAxisExtent: 200.0,
///     mainAxisSpacing: 10.0,
///     crossAxisSpacing: 10.0,
///     childAspectRatio: 4.0,
///   ),
///   delegate: SliverChildBuilderDelegate(
///     (BuildContext context, int index) {
///       return Container(
///         alignment: Alignment.center,
///         color: Colors.teal[100 * (index % 9)],
///         child: Text('grid item $index'),
///       );
///     },
///     childCount: 20,
///   ),
/// )
/// ```
class DSSliverGrid extends SliverMultiBoxAdaptorWidget {
  /// 构造
  const DSSliverGrid({
    Key? key,
    required SliverChildDelegate delegate,
    required this.gridDelegate,
    required this.listDelegate,
  }) : super(key: key, delegate: delegate);

  ///
  DSSliverGrid.count({
    Key? key,
    required int crossAxisCount,
    double mainAxisSpacing = 0.0,
    double crossAxisSpacing = 0.0,
    double childAspectRatio = 1.0,
    List<Widget> children = const <Widget>[],
    required this.listDelegate,
  })   : gridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: mainAxisSpacing,
          crossAxisSpacing: crossAxisSpacing,
          childAspectRatio: childAspectRatio,
        ),
        super(key: key, delegate: SliverChildListDelegate(children));

  ///
  DSSliverGrid.extent({
    Key? key,
    required double maxCrossAxisExtent,
    double mainAxisSpacing = 0.0,
    double crossAxisSpacing = 0.0,
    double childAspectRatio = 1.0,
    List<Widget> children = const <Widget>[],
    required this.listDelegate,
  })   : gridDelegate = SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: maxCrossAxisExtent,
          mainAxisSpacing: mainAxisSpacing,
          crossAxisSpacing: crossAxisSpacing,
          childAspectRatio: childAspectRatio,
        ),
        super(key: key, delegate: SliverChildListDelegate(children));

  ///
  final SliverGridDelegate gridDelegate;

  ///
  final DSListDelegate listDelegate;

  @override
  DSRenderSliverGrid createRenderObject(BuildContext context) {
    final SliverMultiBoxAdaptorElement element =
        context as SliverMultiBoxAdaptorElement;
    return DSRenderSliverGrid(
      childManager: element,
      gridDelegate: gridDelegate,
      listDelegate: listDelegate,
    );
  }

  @override
  void updateRenderObject(
      BuildContext context, DSRenderSliverGrid renderObject) {
    renderObject.gridDelegate = gridDelegate;
    renderObject.listDelegate = listDelegate;
  }

  @override
  double estimateMaxScrollOffset(
    SliverConstraints? constraints,
    int firstIndex,
    int lastIndex,
    double leadingScrollOffset,
    double trailingScrollOffset,
  ) {
    return super.estimateMaxScrollOffset(
          constraints,
          firstIndex,
          lastIndex,
          leadingScrollOffset,
          trailingScrollOffset,
        ) ??
        gridDelegate
            .getLayout(constraints!)
            .computeMaxScrollOffset(delegate.estimatedChildCount!);
  }
}
