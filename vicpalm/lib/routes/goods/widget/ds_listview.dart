import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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
    if (widget.controller.notify.state == DSListViewState.loading.index) {
      return getLoadingView();
    } else if (widget.controller.notify.state == DSListViewState.noData.index) {
      return getNoDataView();
    } else if (widget.controller.notify.state == DSListViewState.error.index) {
      return getErrorView();
    } else {
      return EasyRefresh(
        onRefresh: widget.onRefresh,
        onLoad: widget.onLoad,
        child: widget.child,
      );
    }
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
}

///
/*
class DSListViewController {
  //} on EasyRefreshController {

  ///
  DSListViewController(this.notifier);

  ///
  DSListViewNotifier notifier;

  /// 设置listview状态
  void setLoadState(int state) {}

  /// 加载出错
  void loadError({String? msg}) {
    setLoadState(DSListViewState.error.index);
    if (msg != null) {}
  }

  /// 加载完成
  void loadFinish() {
    setLoadState(DSListViewState.normal.index);
  }

  /// 加载无数据
  void loadNullData({String? msg}) {
    setLoadState(DSListViewState.noData.index);
    if (msg != null) {}
  }

  /// 正在加载
  void loading() {
    setLoadState(DSListViewState.loading.index);
  }
}

 */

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
  void loadFinish() {
    notify.loadFinish();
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

/*
///
class MyListView extends StatefulWidget {
  ///
  const MyListView(
      {Key? key,
      required this.child,
      this.onRefresh,
      this.onLoad,
      this.header,
      this.footer})
      : super(key: key);

  ///
  final Widget child;

  ///
  final RefreshCallback? onRefresh;

  ///
  final VoidCallback? onLoad;

  ///
  final List<Widget>? header;

  ///
  final List<Widget>? footer;

  @override
  _MyListViewState createState() => _MyListViewState();
}

 */
/*
class _MyListViewState extends State<MyListView> {
  final scrollController = ScrollController();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (scrollController.position.maxScrollExtent >
          MediaQuery.of(context).size.height) {
        if (scrollController.position.pixels ==
                (scrollController.position.maxScrollExtent -
                    MediaQuery.of(context).size.height) &&
            !isLoading) {
          if (widget.onLoad != null) {
            widget.onLoad!();
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(child: widget.child, onRefresh: widget.onRefresh);
  }
}

 */
