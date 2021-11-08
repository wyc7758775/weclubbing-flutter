import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/widgets/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// 列表状态
enum DSListViewState {
  /// 加载中
  loading,

  /// 无数据
  noData,

  /// 错误
  error,

  /// 加载完成
  normal,
}

///
class DSListView extends StatefulWidget {
  ///
  const DSListView({
    Key? key,
    required this.controller,
    required this.child,
    this.header,
    this.footer,
    this.onRefresh,
    this.onLoad,
    this.onError,
    this.onNoData,
    this.noDataMsg = "暂无数据，点击重试",
    this.errorMsg = "加载错误，点击重试",
  }) : super(key: key);

  /// 刷新控制器
  final EasyRefreshControllerEx controller;

  /// 滚动组件
  final Widget child;

  /// 刷新回调
  final OnRefreshCallback? onRefresh;

  /// 加载回调
  final OnLoadCallback? onLoad;

  /// 错误回调
  final VoidCallback? onError;

  /// 空数据回调
  final VoidCallback? onNoData;

  /// 空数据文案
  final String noDataMsg;

  /// 加载错误文案
  final String errorMsg;

  /// 头
  final List<Widget>? header;

  /// 脚
  final List<Widget>? footer;

  @override
  _DSListViewState createState() => _DSListViewState();
}

class _DSListViewState extends State<DSListView> {
  @override
  void initState() {
    super.initState();

    widget.controller.notify.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    late Widget child;
    if (widget.controller.notify.state == DSListViewState.loading.index) {
      child = getLoadingView();
    } else if (widget.controller.notify.state == DSListViewState.noData.index) {
      child = getNoDataView();
    } else if (widget.controller.notify.state == DSListViewState.error.index) {
      child = getErrorView();
    } else {
      child = getContent();
    }

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final height = constraints.maxHeight;

        return EasyRefresh(
          onRefresh: widget.onRefresh,
          onLoad: widget.onLoad,
          child: widget.controller.notify.state == DSListViewState.normal.index
              ? child
              : SizedBox(
                  height: height,
                  child: child,
                ),
        );
      },
    );
    // return child;
  }

  /// 加载组件
  Widget getLoadingView() {
    return Center(
      child: Image.asset(
        "assets/images/loadings.gif",
        width: 100,
      ),
    );
  }

  /// 空数据组件
  Widget getNoDataView() {
    return DSTouchable(
      onPress: () {
        if (widget.onNoData != null) {
          widget.onError!();
        }
      },
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/ic_load_no_data.gif",
              width: 200,
            ),
            const SizedBox(
              height: 20,
            ),
            DSText(
              data: "暂无数据，点击重新加载",
              style: TextStyle(color: DSColors.black3),
            )
          ],
        ),
      ),
    );
  }

  /// 错误组件
  Widget getErrorView() {
    return DSTouchable(
      onPress: () {
        if (widget.onError != null) {
          widget.onError!();
        }
      },
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/ic_load_error.gif",
              width: 200,
            ),
            const SizedBox(
              height: 20,
            ),
            DSText(
              data: "加载错误，点击重试",
              style: TextStyle(color: DSColors.black3),
            )
          ],
        ),
      ),
    );
  }

  /// 内容
  Widget getContent() {
    Widget? child = widget.child;

    List<Widget>? slivers;
    if (child is ScrollView) {
      if (child is BoxScrollView) {
        // ignore: invalid_use_of_protected_member
        Widget sliver = child.buildChildLayout(context);
        if (child.padding != null) {
          slivers = [SliverPadding(sliver: sliver, padding: child.padding!)];
        } else {
          slivers = [sliver];
        }
      } else {
        // ignore: invalid_use_of_protected_member
        slivers = List.from(child.buildSlivers(context), growable: true);
      }
    }

    if (widget.header != null) {
      slivers!.insert(
          0,
          SliverToBoxAdapter(
            child: Column(
              children: widget.header!,
            ),
          ));
    }
    if (widget.footer != null) {
      slivers!.add(SliverToBoxAdapter(
        child: Column(
          children: widget.footer!,
        ),
      ));
    }

    return CustomScrollView(
      slivers: slivers!,
    );

    // return widget.child;
    // return CustomScrollView(
    //   shrinkWrap: true,
    //   physics: const NeverScrollableScrollPhysics(),
    //   slivers: [
    //     SliverToBoxAdapter(
    //       child: Column(
    //         children: widget.header!,
    //       ),
    //     ),
    //     DSSliverWaterfallFlow(
    //       gridDelegate: (widget.child as DSWaterfallFlow).gridDelegate,
    //       delegate: (widget.child as DSWaterfallFlow).childrenDelegate,
    //     ),
    //     // SliverList(delegate: (widget.child as ListView).childrenDelegate),
    //     // SliverGrid(
    //     //     delegate: (widget.child as GridView).childrenDelegate,
    //     //     gridDelegate: (widget.child as GridView).gridDelegate),
    //     // SliverList(
    //     //     delegate: (widget.child as DSWaterfallFlow).childrenDelegate),
    //     // SliverGrid(delegate: (widget.child as DSWaterfallFlow).childrenDelegate, gridDelegate: (widget.child as DSWaterfallFlow).gridDelegate),
    //     SliverToBoxAdapter(
    //       child: Column(
    //         children: widget.footer!,
    //       ),
    //     ),
    //   ],
    // );
  }
}

///
class SliverWaterFall extends SliverMultiBoxAdaptorWidget {
  ///
  const SliverWaterFall({Key? key, required SliverChildDelegate delegate})
      : super(key: key, delegate: delegate);

  @override
  RenderSliverMultiBoxAdaptor createRenderObject(BuildContext context) {
    // TODO: implement createRenderObject
    throw UnimplementedError();
  }
}

///
class DSListViewNotifier extends ChangeNotifier {
  /// 状态
  int state = DSListViewState.loading.index;

  /// 错误文案
  String errorMsg = "";

  /// 空数据文案
  String noDataMsg = "";

  /// 设置listview状态
  void setLoadState(int state) {
    this.state = state;
  }

  /// 加载出错
  void loadError({String? msg}) {
    setLoadState(DSListViewState.error.index);
    if (msg != null) {
      errorMsg = msg;
    }
    notifyListeners();
  }

  /// 加载完成
  void loadFinish() {
    setLoadState(DSListViewState.normal.index);
    notifyListeners();
  }

  /// 加载无数据
  void loadNullData({String? msg}) {
    setLoadState(DSListViewState.noData.index);
    if (msg != null) {
      noDataMsg = msg;
    }
    notifyListeners();
  }

  /// 正在加载
  void loading() {
    setLoadState(DSListViewState.loading.index);
    notifyListeners();
  }
}

///
class EasyRefreshControllerEx extends EasyRefreshController {
  DSListViewNotifier _notify = DSListViewNotifier();

  ///
  DSListViewNotifier get notify => _notify;

  ///
  void setNotifier(DSListViewNotifier notifier) {
    _notify = notifier;
  }

  /// 加载出错
  void loadError({String? msg}) {
    notify.loadError(msg: msg);
  }

  /// 加载完成
  Future<void> loadFinish(List<dynamic> list) async {
    if (list.isEmpty) {
      notify.loadNullData();
    } else {
      notify.loadFinish();
    }
  }

  /// 加载无数据
  void loadNullData({String? msg}) {
    notify.loadNullData(msg: msg);
  }

  /// 正在加载
  void loading() {
    notify.loading();
  }
}
