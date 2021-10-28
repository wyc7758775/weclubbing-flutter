import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/video_plaza/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/widgets/video_plaza_list_item.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/index.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/video_plaza/constants/page_keys.dart';

/// 视频广场列表页面参数
class VideoPlazaListPageProps {
  ///
  VideoPlazaListPageProps({
    required this.data,
    required this.index,
  });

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
    with WidgetsBindingObserver {
  final _controller = Get.find<VideoPlazaController>();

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

  /// 长度
  int get itemCount => _listController.itemCount;

  /// 是否最后一个
  bool get isLast => currentIndex >= _listController.itemCount - 1;

  @override
  void initState() {
    ///
    _listController.addAll(_controller.listController.list);
    _listController.pageCount = _controller.listController.pageCount;

    super.initState();
    WidgetsBinding.instance!.addObserver(this);
    final _args = Get.arguments as VideoPlazaListPageProps;

    ///
    currentIndex = _args.index;
    _pageController = PageController(initialPage: _args.index);
    final configMap = {'mClearFrameWhenStop': true};
    _controller.aliPlayerListController =
        AliPlayerListController(url: _args.data.url!);
    _controller.aliPlayerListController!.aliPlayer.setConfig(configMap);
    _controller.aliPlayerListController!.aliPlayer.setAutoPlay(true);
    _controller.aliPlayerListController!.aliPlayer.setLoop(true);
    _controller.aliPlayerListController!.aliPlayer.setPreloadCount(10);
    _controller.aliPlayerListController!.aliPlayer.setOnRenderingStart((_) {
      Future.delayed(const Duration(milliseconds: 50), () {
        isFirstRenderShow = true;
        setState(() {});
      });
    });
    _controller.aliPlayerListController!.aliPlayer
        .setOnInfo((infoCode, extraValue, extraMsg, playerId) {});
    for (final e in _controller.listController.list) {
      _controller.aliPlayerListController!.aliPlayer
          .addUrlSource(url: e.url!, uid: e.id!.toString());
    }
    _controller.aliPlayerListController!.aliPlayer
        .moveTo(uid: _args.data.id!.toString());
  }

  @override
  void dispose() {
    super.dispose();
    WidgetsBinding.instance!.removeObserver(this);
    _pageController.dispose();
    _listController.dispose();
    _controller.aliPlayerListController!.aliPlayer.clear();
    _controller.aliPlayerListController!.dispose();
    _controller.aliPlayerListController = null;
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
              moveTo();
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
                      controller: _controller.aliPlayerListController!,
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
              requestNetworkData: _controller.getVideoPlazaListByPageIndex,
              itemBuilder: _buildItem,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(GetVideoPlazaListItem item, int index) {
    return VideoPlazaListItem(
      aliPlayerListController: _controller.aliPlayerListController!,
      item: item,
      index: index,
      active: currentIndex == index,
      isFirstRenderShow: isFirstRenderShow,
    );
  }

  ///
  void moveTo() async {
    isFirstRenderShow = false;
    setState(() {});
    _controller.aliPlayerListController!.pause();
    _controller.aliPlayerListController!.aliPlayer
        .moveTo(uid: _listController.dataAt(currentIndex)!.id!.toString());
  }
}
