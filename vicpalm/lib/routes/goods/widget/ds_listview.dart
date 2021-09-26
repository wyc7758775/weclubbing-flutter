import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 列表状态
enum DSListViewState {
  loading,
  noData,
  error,
  normal,
}

///
class DSListView extends StatelessWidget {
  ///
  const DSListView({
    Key? key,
    required this.controller,
    required this.child,
    required this.state,
    this.onRefresh,
    this.onLoad,
    this.onError,
  }) : super(key: key);

  final EasyRefreshController controller;

  final Widget child;

  final DSListViewState state;

  final OnRefreshCallback? onRefresh;

  final OnLoadCallback? onLoad;

  final VoidCallback? onError;

  @override
  Widget build(BuildContext context) {
    if (state == DSListViewState.loading) {
      return Center(
        child: Image.asset(
          "assets/images/loadings.gif",
          width: 100,
        ),
      );
    } else if (state == DSListViewState.error) {
      return DSTouchable(
        onPress: onError,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/loadings.gif",
                width: 100,
              ),
              const SizedBox(
                height: 20,
              ),
              DSText(
                data: "加载失败，点击重试",
              )
            ],
          ),
        ),
      );
    } else if (state == DSListViewState.noData) {
      return DSTouchable(
        onPress: onRefresh,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/loadings.gif",
                width: 100,
              ),
              const SizedBox(
                height: 20,
              ),
              DSText(
                data: "暂无数据，点击重新加载",
              )
            ],
          ),
        ),
      );
    } else {
      return EasyRefresh(onRefresh: onRefresh, onLoad: onLoad, child: child);
    }
  }
}
