import 'package:flutter/material.dart';

/// 加载状态
enum LoaderState {
  /// 加载中
  loading,

  /// 加载完成
  finish,

  /// 加载完成，没有更多
  completed,

  /// 空数据
  noData,

  /// 错误
  error,
}

/// 加载器
class Loader extends StatefulWidget {
  ///
  const Loader({
    Key? key,
    required this.child,
    required this.controller,
    this.header,
    this.footer,
    this.onRefresh,
    this.onLoad,
    this.onError,
    this.onNoData,
    this.refreshColor,
    this.preloadHeight = 100,
    this.enableLoadMore = true,
    this.enableRefresh = true,
    this.noDataMsg = "暂无数据，点击重试",
    this.errorMsg = "加载错误，点击重试",
  }) : super(key: key);

  /// 滚动组件
  final Widget child;

  /// 刷新回调
  final Future<void> Function()? onRefresh;

  /// 加载回调
  final Function? onLoad;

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

  /// 加载颜色
  final Color? refreshColor;

  /// 预加载高度
  final double preloadHeight;

  /// 是否可以加载更多
  final bool enableLoadMore;

  /// 是否可以下拉刷新
  final bool enableRefresh;

  /// 控制器
  final LoaderController controller;

  @override
  _LoaderState createState() => _LoaderState();
}

class _LoaderState extends State<Loader> {
  ScrollController scrollController = ScrollController();

  late LoaderController controller;

  @override
  void initState() {
    super.initState();

    controller = widget.controller;

    controller.addListener(() {
      setState(() {});
    });

    if (widget.child is ScrollView) {
      scrollController =
          (widget.child as ScrollView).controller ?? ScrollController();

      setState(() {});
    }

    scrollController.addListener(() {
      if (scrollController.position.maxScrollExtent - widget.preloadHeight <=
          scrollController.position.pixels) {
        if (widget.onLoad != null &&
            controller.state != LoaderState.completed &&
            !controller.isLoading) {
          controller.isLoading = true;
          widget.onLoad!();
        }
      }
    });

    if (widget.onRefresh != null) {
      widget.onRefresh!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        List<Widget> slivers = [];

        switch (controller.state) {
          case LoaderState.loading:
            slivers = getLoadingView(constraints);
            break;
          case LoaderState.finish:
            slivers = getContent();
            break;
          case LoaderState.completed:
            slivers = getContent();
            break;
          case LoaderState.error:
            slivers = getErrorView(constraints);
            break;
          case LoaderState.noData:
            slivers = getNoDataView(constraints);
            break;
        }

        Widget content = widget.child is NestedScrollView
            ? NestedScrollView(
                headerSliverBuilder:
                    (widget.child as NestedScrollView).headerSliverBuilder,
                body: (widget.child as NestedScrollView).body,
                key: (widget.child as NestedScrollView).key,
                controller: scrollController,
                scrollDirection:
                    (widget.child as NestedScrollView).scrollDirection,
                reverse: (widget.child as NestedScrollView).reverse,
                physics: (widget.child as NestedScrollView).physics,
                dragStartBehavior:
                    (widget.child as NestedScrollView).dragStartBehavior,
                floatHeaderSlivers:
                    (widget.child as NestedScrollView).floatHeaderSlivers,
                clipBehavior: (widget.child as NestedScrollView).clipBehavior,
                restorationId: (widget.child as NestedScrollView).restorationId,
                scrollBehavior:
                    (widget.child as NestedScrollView).scrollBehavior,
              )
            : CustomScrollView(
                controller: scrollController,
                slivers: slivers,
              );

        if (widget.enableRefresh) {
          return RefreshIndicator(
            notificationPredicate: (notification) {
              return true;
            },
            color: Theme.of(context).primaryColor,
            onRefresh: _refresh,
            child: content,
          );
        } else {
          return content;
        }
      },
    );
  }

  Future<void> _refresh() async {
    if (widget.onRefresh != null) {
      await widget.onRefresh!();
    }
  }

  /// 加载组件
  List<Widget> getLoadingView(BoxConstraints constraints) {
    return [
      SliverToBoxAdapter(
        child: SizedBox(
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          child: Center(
            child: Image.asset(
              "assets/images/loadings.gif",
              width: 100,
            ),
          ),
        ),
      )
    ];
  }

  /// 空数据组件
  List<Widget> getNoDataView(BoxConstraints constraints) {
    return [
      SliverToBoxAdapter(
        child: InkWell(
          onTap: () {
            if (widget.onNoData != null) {
              widget.onError!();
            }
          },
          child: SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/ic_load_no_data.gif",
                    width: 200,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "暂无数据，点击重新加载",
                    style: TextStyle(color: Colors.black),
                  )
                ],
              ),
            ),
          ),
        ),
      )
    ];
  }

  /// 错误组件
  List<Widget> getErrorView(BoxConstraints constraints) {
    return [
      SliverToBoxAdapter(
        child: InkWell(
          onTap: () {
            if (widget.onError != null) {
              widget.onError!();
            }
          },
          child: SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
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
                  const Text(
                    "加载错误，点击重试",
                    style: TextStyle(color: Colors.black),
                  )
                ],
              ),
            ),
          ),
        ),
      )
    ];
  }

  /// 内容
  List<Widget> getContent() {
    Widget? child = widget.child;

    List<Widget> slivers = [];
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
    } else {
      slivers = [
        SliverToBoxAdapter(
          child: child,
        )
      ];
    }

    if (widget.header != null) {
      slivers.insert(
          0,
          SliverToBoxAdapter(
            child: Column(
              children: widget.header!,
            ),
          ));
    }
    if (widget.footer != null) {
      slivers.add(SliverToBoxAdapter(
        child: Column(
          children: widget.footer!,
        ),
      ));
    }
    if (widget.enableLoadMore) {
      slivers.add(SliverToBoxAdapter(
        child: getLoadFooter(),
      ));
    }

    return slivers;
  }

  Widget getLoadFooter() {
    return SizedBox(
      height: 50,
      child: Center(
        child: ValueListenableBuilder(
          valueListenable: controller.loadEnd,
          builder: (BuildContext context, bool value, Widget? child) {
            return Text(
              value ? "我是有底线的-------" : "正在加载...",
              style: const TextStyle(color: Colors.black, fontSize: 14),
            );
          },
        ),
      ),
    );
  }
}

/// 加载控制器
class LoaderController extends ChangeNotifier {
  /// 状态
  LoaderState state = LoaderState.loading;

  /// 错误文案
  String errorMsg = "";

  /// 空数据文案
  String noDataMsg = "";

  /// 是否加载完毕
  final loadEnd = ValueNotifier<bool>(false);

  /// 是否正在加载
  bool isLoading = false;

  /// 设置listview状态
  void setLoadState(LoaderState state) {
    this.state = state;
  }

  /// 加载出错
  void loadError({String? msg}) {
    setLoadState(LoaderState.error);
    if (msg != null) {
      errorMsg = msg;
    }
    notifyListeners();
  }

  /// 加载完成
  void loadFinish({List<dynamic>? data, bool noMore = false}) {
    if ((data ?? <dynamic>[]).isEmpty) {
      setLoadState(LoaderState.noData);
    } else if (noMore) {
      loadEnd.value = true;
      setLoadState(LoaderState.completed);
    } else {
      loadEnd.value = false;
      setLoadState(LoaderState.finish);
    }
    isLoading = false;
    notifyListeners();
  }

  /// 加载无数据
  void loadNullData({String? msg}) {
    setLoadState(LoaderState.noData);
    if (msg != null) {
      noDataMsg = msg;
    }
    notifyListeners();
  }

  /// 正在加载
  void loading() {
    setLoadState(LoaderState.loading);
    notifyListeners();
  }
}

/*
class LoaderController {
  LoaderNotifier _notify = LoaderNotifier();

  ///
  LoaderNotifier get notify => _notify;

  ///
  void setNotifier(LoaderNotifier notifier) {
    _notify = notifier;
  }

  /// 加载出错
  void loadError({String? msg}) {
    notify.loadError(msg: msg);
  }

  /// 加载完成
  Future<void> loadFinish({List<dynamic>? data, bool noMore = false}) async {
    if ((data ?? []).isEmpty) {
      notify.loadNullData();
    } else {
      notify.loadFinish(noMore: noMore);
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

 */
