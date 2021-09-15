import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/live_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: DSList<GetChatroomListResponseData>.grid(
          primary: true,
          refreshable: false,
          gridCrossAxisCount: 2,
          gridCrossAxisSpacing: 6,
          gridMainAxisSpacing: 10,
          firstRefreshWidget: const SizedBox.shrink(),
          dataToJson: (item) => item.toJson(),
          dataFromJson: (item) => GetChatroomListResponseData().fromJson(item),
          requestNetworkData: _controller.getChatroomListByPageIndex,
          frameRenderingPlaceholderBuilder: _placeholderBuilder,
          itemBuilder: _itemBuilder,
        ),
      ),
    );
  }

  Widget _placeholderBuilder(GetChatroomListResponseData item, int index) {
    return const SizedBox.shrink();
  }

  Widget _itemBuilder(GetChatroomListResponseData item, int index) {
    return LiveGoodsView(
      liveTitle: item.description ?? "",
      name: item.name ?? "",
      headImg: item.userHeadimg ?? "",
      bg: item.bgUrl ?? "",
      live: item.status ?? 0,
      isPrivate: item.isPrivate ?? 0,
      hot: item.affiliationsCount ?? 0,
    );
  }
}
