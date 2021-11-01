import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/pay_success_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/pay_success_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/live_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/pay_success_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';

/// 支付成功页
@GetXRouteGetPage(name: GoodsPageKeys.paySuccess, binding: PaySuccessBindings)
class PaySuccess extends StatefulWidget {
  ///构造
  const PaySuccess({Key? key}) : super(key: key);

  @override
  _PaySuccessState createState() => _PaySuccessState();
}

class _PaySuccessState extends State<PaySuccess> {
  final controller = Get.find<PaySuccessController>();
  final _listController = DSListController<GetChatroomListResponseData>();

  /// 二层内容样式
  TextStyle get content2 => TextStyle(color: DSColors.black6, fontSize: 14);
  @override
  Widget build(BuildContext context) {
    controller.onInit();
    return PageWidget(
        showAppBar: false,
        backgroundColor: DSColors.color_F8,
        body: Column(
          children: [
            header(),
            Obx(() => merchant()),
            Obx(() => live(context)),
          ],
        ));
  }

  ///  头部支付成功
  Widget header() {
    return Container(
      color: DSColors.main_color_blue,
      height: 200,
      padding: const EdgeInsets.only(top: 50),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSTouchable(
            onPress: () {
              Get.back<dynamic>();
            },
            child: Icon(
              Icons.keyboard_arrow_left,
              color: DSColors.white,
              size: 30,
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: Text(
              '支付成功',
              style: TextStyle(
                  color: DSColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DSTouchable(
                onPress: () {
                  DSToast.show(text: '返回首页');
                },
                child: Container(
                  height: 25,
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(13.0)),
                    border: Border.all(width: 1, color: DSColors.white),
                  ),
                  child: Text(
                    '返回首页',
                    style: TextStyle(color: DSColors.white),
                  ),
                ),
              ),
              const SizedBox(width: 30),
              DSTouchable(
                onPress: () {
                  DSToast.show(text: '订单详情');
                },
                child: Container(
                  height: 25,
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(13.0)),
                    border: Border.all(width: 1, color: DSColors.white),
                  ),
                  child: Text(
                    '订单详情',
                    style: TextStyle(color: DSColors.white),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  ///  举荐企业
  Widget merchant() {
    if (controller.merchant.name == null) return Container();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Row(
          children: [
            const SizedBox(width: 12),
            Text(
              '推荐企业',
              style: TextStyle(color: DSColors.black3),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.fromLTRB(12, 5, 12, 20),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            color: DSColors.white,
          ),
          height: 120,
          child: Row(
            children: [
              const SizedBox(width: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: DSImage.network(
                  controller.merchant.bgUrls?[0] ?? '',
                  width: 100,
                  height: 100,
                  fit: BoxFit.fill,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Flexible(
                            child: Text(
                          controller.merchant.name ?? '',
                          overflow: TextOverflow.ellipsis,
                        )),
                        Container(
                          margin: const EdgeInsets.only(left: 12),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                          decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(4.0)),
                              color: DSColors.main_color_blue),
                          child: Text(
                            controller.merchant.tagName ?? '',
                            style:
                                TextStyle(color: DSColors.white, fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 24),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Icon(Icons.whatshot, size: 16),
                        const SizedBox(width: 5),
                        Text(
                          controller.merchant.hot.toString(),
                          style: content2,
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.local_library_outlined, size: 16),
                        const SizedBox(width: 5),
                        Text(
                          '未定位',
                          style: content2,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "本地排名${controller.merchant.hotRankLocal}  "
                      "本地行业排名${controller.merchant.tagRankLocal}",
                      style: content2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  ///  举荐直播
  Widget live(BuildContext context) {
    if (controller.life.isEmpty) return Container();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Row(
          children: [
            const SizedBox(width: 12),
            Text(
              '直播推荐',
              style: TextStyle(color: DSColors.black3),
            ),
          ],
        ),
        Container(
          height: MediaQuery.of(context).size.height / 2,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DSList<GetChatroomListResponseData>.grid(
            listController: _listController,
            primary: true,
            refreshable: false,
            gridCrossAxisCount: 2,
            gridCrossAxisSpacing: 6,
            gridMainAxisSpacing: 10,
            dataToJson: (item) => item.toJson(),
            dataFromJson: (item) =>
                GetChatroomListResponseData().fromJson(item),
            requestNetworkData: controller.getChatroomListByPageIndex,
            itemBuilder: _itemBuilder,
          ),
        )
      ],
    );
  }

  ///  直播列表模块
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
    );
  }
}
