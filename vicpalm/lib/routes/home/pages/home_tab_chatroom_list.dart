import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/live_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart' show OssHelper;

/// 直播列表
class HomeTabChatroomList extends StatefulWidget {
  /// 构造
  const HomeTabChatroomList({Key? key}) : super(key: key);

  @override
  _HomeTabChatroomListState createState() => _HomeTabChatroomListState();
}

class _HomeTabChatroomListState extends State<HomeTabChatroomList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final _controller = Get.find<HomeController>();

  final _listController = DSListController<GetChatroomListResponseData>();

  late Worker _refreshWorker;

  @override
  void initState() {
    super.initState();
    _refreshWorker = ever(_controller.refreshHomeTabPageCount, (_) {
      if (mounted) {
        _listController.silentRefresh();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _refreshWorker.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final _safe = MediaQuery.of(context).padding.bottom;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DSList<GetChatroomListResponseData>.grid(
        listController: _listController,
        primary: true,
        refreshable: false,
        frameRendering: true,
        gridCrossAxisCount: 2,
        gridCrossAxisSpacing: 6,
        gridMainAxisSpacing: 10,
        dataToJson: (item) => item.toJson(),
        dataFromJson: (item) => GetChatroomListResponseData().fromJson(item),
        requestNetworkData: _controller.getChatroomListByPageIndex,
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        itemBuilder: _itemBuilder,
        refresherFooter: DSRefresherClassicalFooter(
          padding: EdgeInsets.only(bottom: _safe + 88),
        ),
      ),
    );
  }

  Widget _placeholderBuilder(GetChatroomListResponseData item, int index) {
    return LiveGoodsView(
      liveTitle: item.description ?? "",
      name: item.name ?? "",
      bg: item.bgUrl ?? "",
      live: item.status ?? 0,
      isPrivate: item.isPrivate ?? 0,
      hot: item.affiliationsCount ?? 0,
    );
  }

  Widget _itemBuilder(GetChatroomListResponseData item, int index) {
    return LiveGoodsView(
      liveTitle: item.description ?? "",
      name: item.name ?? "",
      headImg: OssHelper.resizeImage(item.userHeadimg ?? ""),
      bg: OssHelper.resizeImage(
        item.bgUrl ?? "",
        width: 500,
        height: 500,
      ),
      live: item.status ?? 0,
      isPrivate: item.isPrivate ?? 0,
      hot: item.affiliationsCount ?? 0,
      ps: item.password,
    );
  }
}
