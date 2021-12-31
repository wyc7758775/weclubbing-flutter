import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/widgets/video_plaza_list_item.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/video_plaza/constants/page_keys.dart';

/// 视频广场列表页面参数
class VideoPlazaListPageProps {
  ///
  VideoPlazaListPageProps({
    this.fromEnterprise = false,
    this.list = const <GetVideoPlazaListItem>[],
    this.pageCount = 1,
    required this.data,
    required this.index,
    this.onLike,
  });

  /// 关注回调
  final Function(GetVideoPlazaListItem item, int index, bool isLike)? onLike;

  ///
  final bool fromEnterprise;

  ///
  final List<GetVideoPlazaListItem> list;

  ///
  final int pageCount;

  /// 当前已请求数据列表
  final GetVideoPlazaListItem data;

  /// 当前数据项下标
  final int index;
}

/// 视频广场列表页面
@GetXRouteGetPage(name: VideoPlazaPageKeys.videoPlazaList)
class VideoPlazaListPage extends StatefulWidget {
  /// 构造
  const VideoPlazaListPage({Key? key}) : super(key: key);

  @override
  _HomeTagRecommendProductListState createState() =>
      _HomeTagRecommendProductListState();
}

class _HomeTagRecommendProductListState extends State<VideoPlazaListPage>
    with WidgetsBindingObserver, RouteAware {
  final _controller = Get.find<VideoPlazaController>();

  /// 列表播放控制器
  late AliPlayerListController _aliPlayerListController;

  /// 列表控制器
  final _listController = DSListController<GetVideoPlazaListItem>();

  /// 分页控制器
  late PageController _pageController;

  /// 获取视频广场列表的第几页
  int pageIndex = 1;

  /// 当前下标
  int currentIndex = 0;

  /// 播放器偏移
  ValueNotifier<double> playerY = ValueNotifier<double>(0);

  /// 第一帧是否显示
  bool isFirstRenderShow = false;

  /// 是否当前路由
  bool get _isCurrentRoute => ModalRoute.of(context)!.isCurrent;

  /// 长度
  int get itemCount => _listController.itemCount;

  /// 是否最后一个
  bool get isLast => currentIndex >= _listController.itemCount - 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance!.addObserver(this);
    final _args = Get.arguments as VideoPlazaListPageProps;

    ///
    _listController.addAll(_args.list);
    _listController.pageCount = _args.pageCount;

    ///
    currentIndex = _args.index;
    _pageController = PageController(initialPage: _args.index);
    final configMap = {'mClearFrameWhenStop': true};
    _aliPlayerListController = AliPlayerListController(
      url: _args.data.url!,
      enableMobileNetworkRemind: false,
    );
    _aliPlayerListController.aliPlayer.setConfig(configMap);
    _aliPlayerListController.aliPlayer.setAutoPlay(true);
    _aliPlayerListController.aliPlayer.setLoop(true);
    _aliPlayerListController.aliPlayer.setPreloadCount(10);
    _aliPlayerListController.aliPlayer.setOnRenderingStart((_) {
      Future.delayed(const Duration(milliseconds: 50), () {
        setState(() {
          isFirstRenderShow = true;
        });
      });
    });
    _aliPlayerListController.aliPlayer
        .setOnInfo((infoCode, extraValue, extraMsg, playerId) {});
    for (final e in _args.list) {
      _aliPlayerListController.aliPlayer
          .addUrlSource(url: e.url!, uid: e.id!.toString());
    }
    _aliPlayerListController.aliPlayer.moveTo(uid: _args.data.id!.toString());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routerObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.inactive: // 处于这种状态的应用程序应该假设它们可能在任何时候暂停。

      case AppLifecycleState.paused: // 界面不可见，后台

      case AppLifecycleState.detached: // APP结束时调用
        if (_isCurrentRoute) {
          _aliPlayerListController.pause();
        }
        break;
      case AppLifecycleState.resumed: // 从后台切换前台，界面可见
        SchedulerBinding.instance!.addPostFrameCallback((timeStamp) {
          if (_isCurrentRoute) {
            _aliPlayerListController.play();
          }
        });
        break;
    }
  }

  /// 跳转到下一页
  @override
  void didPushNext() {
    _aliPlayerListController.pause();
  }

  /// 跳转当前页
  @override
  void didPopNext() {
    _aliPlayerListController.play();
  }

  @override
  void dispose() {
    routerObserver.unsubscribe(this);
    super.dispose();
    WidgetsBinding.instance!.removeObserver(this);
    _pageController.dispose();
    _listController.dispose();
    _aliPlayerListController.aliPlayer.clear();
    _aliPlayerListController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const physics = PageScrollPhysics();
    final _w = MediaQuery.of(context).size.width;
    final _h = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.black,
      body: NotificationListener(
        onNotification: (ScrollNotification notification) {
          if (notification.depth == 0 &&
              notification is ScrollUpdateNotification) {
            final PageMetrics metrics = notification.metrics as PageMetrics;
            playerY.value = metrics.pixels -
                currentIndex * MediaQuery.of(context).size.height;
          } else if (notification is ScrollEndNotification) {
            playerY.value = 0.0;
            PageMetrics metrics = notification.metrics as PageMetrics;
            final _nextIndex = metrics.page!.round();
            if (currentIndex != _nextIndex && _nextIndex < itemCount) {
              currentIndex = _nextIndex;
              _moveTo();
            }
          }
          return false;
        },
        child: Stack(
          children: [
            ValueListenableBuilder(
              builder: (context, value, child) {
                return Positioned(
                  left: 0,
                  bottom: playerY.value,
                  width: _w,
                  height: _h,
                  child: Container(
                    color: Colors.black,
                    width: _w,
                    height: _h,
                    child: AliPlayer(
                      controller: _aliPlayerListController,
                      x: 0,
                      y: playerY.value,
                      showControlsOnInitialize: false,
                      controls: const SizedBox.shrink(),
                    ),
                  ),
                );
              },
              valueListenable: playerY,
            ),
            DSList<GetVideoPlazaListItem>.list(
              listController: _listController,
              scrollController: _pageController,
              physics: physics,
              refreshable: false,
              firstRefresh: false,
              enableCheckConnect: false,
              requestNetworkData: _requestNetworkData,
              itemBuilder: _buildItem,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(GetVideoPlazaListItem item, int index) {
    return VideoPlazaListItem(
      aliPlayerListController: _aliPlayerListController,
      item: item,
      index: index,
      active: currentIndex == index,
      isFirstRenderShow: isFirstRenderShow,
      onLike: _handleLike,
    );
  }

  Future<DSListRequestNetworkResult<GetVideoPlazaListItem>> _requestNetworkData(
      int index) async {
    final _data = await _controller.getVideoPlazaListByPageIndex(index);
    final _list = _data.data ?? <GetVideoPlazaListItem>[];
    for (final e in _list) {
      _aliPlayerListController.aliPlayer
          .addUrlSource(url: e.url!, uid: e.id!.toString());
    }
    return _data;
  }

  ///
  void _moveTo() async {
    setState(() {
      isFirstRenderShow = false;
    });
    _aliPlayerListController.pause();
    _aliPlayerListController.aliPlayer
        .moveTo(uid: _listController.dataAt(currentIndex)!.id!.toString());
  }

  void _handleLike(GetVideoPlazaListItem item, int index, bool isLike) {
    bool _shouldUpdate = true;
    for (final _item in _listController.list) {
      if (item.merchantCode != null &&
          _item.merchantCode! != null &&
          _item.merchantCode == item.merchantCode) {
        _item.collect = isLike ? 1 : 0;
        _listController.updateAt(index, _item);
        _shouldUpdate = true;
      }
    }
    if (_shouldUpdate) {
      setState(() {});
    }
  }
}
