import 'package:flutter/widgets.dart' hide ViewportBuilder;

import '../list/list_types.dart';
import '../rendering/sliver_waterfall_flow.dart';

///
/// ```dart
/// DSSliverWaterfallFlow(
///   gridDelegate: DSSliverWaterfallFlowDelegate(
///     crossAxisCount: 2,
///     mainAxisSpacing: 10.0,
///     crossAxisSpacing: 10.0,
///   ),
///   delegate: SliverChildBuilderDelegate(
///     (BuildContext context, int index) {
///       return Container(
///         alignment: Alignment.center,
///         color: Colors.teal[100 * (index % 9)],
///         child: Text('grid item $index'),
///         height: 50.0 + 100.0 * (index % 9)
///       );
///     },
///     childCount: 20,
///   ),
/// )
/// ```
class DSSliverWaterfallFlow extends SliverMultiBoxAdaptorWidget {
  /// 构造
  const DSSliverWaterfallFlow({
    Key? key,
    required SliverChildDelegate delegate,
    required this.gridDelegate,
  }) : super(key: key, delegate: delegate);

  ///
  DSSliverWaterfallFlow.count({
    Key? key,
    required int crossAxisCount,
    double mainAxisSpacing = 0.0,
    double crossAxisSpacing = 0.0,
    List<Widget> children = const <Widget>[],
    DSListLastChildLayoutTypeBuilder? lastChildLayoutTypeBuilder,
    DSListOnRecycle? collectGarbage,
    DSListOnExposure? viewportBuilder,
    bool closeToTrailing = false,
  })  : gridDelegate = DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: mainAxisSpacing,
          crossAxisSpacing: crossAxisSpacing,
          lastChildLayoutTypeBuilder: lastChildLayoutTypeBuilder,
          onRecycle: collectGarbage,
          onExposure: viewportBuilder,
          closeToTrailing: closeToTrailing,
        ),
        super(key: key, delegate: SliverChildListDelegate(children));

  ///
  DSSliverWaterfallFlow.extent({
    Key? key,
    required double maxCrossAxisExtent,
    double mainAxisSpacing = 0.0,
    double crossAxisSpacing = 0.0,
    List<Widget> children = const <Widget>[],
    DSListLastChildLayoutTypeBuilder? lastChildLayoutTypeBuilder,
    DSListOnRecycle? collectGarbage,
    DSListOnExposure? viewportBuilder,
    bool closeToTrailing = false,
  })  : gridDelegate = DSSliverWaterfallFlowDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: maxCrossAxisExtent,
          mainAxisSpacing: mainAxisSpacing,
          crossAxisSpacing: crossAxisSpacing,
          lastChildLayoutTypeBuilder: lastChildLayoutTypeBuilder,
          onRecycle: collectGarbage,
          onExposure: viewportBuilder,
          closeToTrailing: closeToTrailing,
        ),
        super(key: key, delegate: SliverChildListDelegate(children));

  ///
  final DSSliverWaterfallFlowDelegate gridDelegate;

  @override
  DSRenderSliverWaterfallFlow createRenderObject(BuildContext context) {
    final SliverMultiBoxAdaptorElement element =
        context as SliverMultiBoxAdaptorElement;
    return DSRenderSliverWaterfallFlow(
        childManager: element, gridDelegate: gridDelegate);
  }

  @override
  void updateRenderObject(
      BuildContext context, DSRenderSliverWaterfallFlow renderObject) {
    renderObject.gridDelegate = gridDelegate;
  }
}
