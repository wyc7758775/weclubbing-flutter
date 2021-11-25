import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/merchant_news_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 企业展示
@GetXRouteGetPage(
    name: UserPageKeys.merchantNewsList, binding: MerchantNewsBinding)
class MerchantNewsList extends StatefulWidget {
  ///
  const MerchantNewsList({Key? key}) : super(key: key);

  @override
  _MerchantNewsListState createState() => _MerchantNewsListState();
}

class _MerchantNewsListState extends State<MerchantNewsList> {
  /// 控制器
  final controller = Get.find<MerchantNewsController>();
  final _userController = Get.find<UserController>();

  /// 页码
  int pageIndex = 1;

  /// 刷新控制器
  final easyRefreshController = EasyRefreshController();

  /// 分类列表
  final tagList = <TagResponse>[].obs;

  /// 页码
  final tagIndex = 0.obs;

  @override
  void initState() {
    super.initState();

    controller.getMerchantNewTypeList(
        code: _userController.merchantInfo.code ?? "");
    refresh();
  }

  /// 刷新
  Future<bool> refresh() async {
    await getData();
    return true;
  }

  /// 读取数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 0;
    } else {
      pageIndex++;
    }
    controller.getMerchantNewsList(
        pageIndex: pageIndex, controller: easyRefreshController);
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "企业展示",
        action: [
          DSTouchable(
              onPress: addNews,
              child: Icon(
                Icons.add_circle_outline,
                size: 20,
                color: DSColors.primaryColor,
              ))
        ],
        body: SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            color: DSColors.color_F5,
            child: Column(
              children: [getTag(), Expanded(child: getNewsList())],
            ),
          ),
        ));
  }

  /// 列表
  Widget getNewsList() {
    return MediaQuery.removePadding(
        context: context,
        child: EasyRefresh(
          onLoad: getData,
          onRefresh: refresh,
          controller: easyRefreshController,
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (BuildContext context, int index) {
              return MerchantNewsItem();
            },
          ),
        ));
  }

  /// 获取分类
  Widget getTag() {
    return SizedBox(
      height: 60,
      child: Row(
        children: [
          Expanded(
              child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Obx(() {
              return Row(
                  children: tagList.asMap().keys.map((index) {
                return DSTouchable(
                    child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: tagIndex.value == index
                        ? DSColors.color_EE
                        : DSColors.white,
                  ),
                  constraints: const BoxConstraints(minWidth: 65),
                  child: Center(
                    child: DSText(
                      data: "全部",
                      style: TextStyle(
                          color: tagIndex.value == index
                              ? DSColors.primaryColor
                              : DSColors.black9,
                          fontSize: 14),
                    ),
                  ),
                ));
              }).toList());
            }),
          )),
          DSTouchable(
              onPress: tagEdit,
              child: Container(
                height: 14,
                alignment: Alignment.centerRight,
                decoration: BoxDecoration(
                    border: Border(left: BorderSide(color: DSColors.color_D8))),
                child: DSText(
                  data: "编辑",
                  style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
                ),
              ))
        ],
      ),
    );
  }

  /// 编辑分类
  void tagEdit() {
    Get.toNamed<dynamic>(UserPageKeys.merchantNewsType)!.then((dynamic value) {
      if (value != null) {
        controller.getMerchantNewTypeList(
            code: _userController.merchantInfo.code ?? "");
      }
    });
  }

  /// 新增
  Future<void> addNews() async {
    Get.toNamed<dynamic>(UserPageKeys.merchantNewsEdit)!.then((dynamic value) {
      if (value != null) {}
    });
  }
}

/// 企业展示item
class MerchantNewsItem extends StatelessWidget {
  ///
  const MerchantNewsItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 8,
          ),
          getHead(),
          getMsg(),
          getContent(context),
          getGoods(),
          getBottom(),
        ],
      ),
    );
  }

  /// 头
  Widget getHead() {
    return IntrinsicHeight(
      child: Row(
        children: [
          Image.network(
            CardCommon.squareImage,
            width: 35,
            height: 35,
            fit: BoxFit.cover,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  DSText(
                    data: "小米",
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                  ),
                  const SizedBox(
                    width: 2,
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                    decoration: BoxDecoration(
                      color: DSColors.yellow_600,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: DSText(
                      data: "智控",
                      style: TextStyle(fontSize: 10, color: DSColors.black3),
                    ),
                  ),
                  Expanded(child: Container()),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: DSColors.color_E5),
                    ),
                    child: DSText(
                      data: "看不见",
                      style: TextStyle(fontSize: 12, color: DSColors.color_E5),
                    ),
                  )
                ],
              ),
              DSText(
                data: "15：41",
                style: TextStyle(fontSize: 12, color: DSColors.black9),
              ),
            ],
          )),
        ],
      ),
    );
  }

  /// 描述
  Widget getMsg() {
    return Container(
      padding: const EdgeInsets.only(top: 15),
      child: DSText(
        data: "我是描述",
        style: TextStyle(color: DSColors.black3, fontSize: 16),
      ),
    );
  }

  /// 内容
  Widget getContent(BuildContext context) {
    // return Container(
    //   margin: const EdgeInsets.only(top: 15),
    //   child: Stack(
    //     alignment: Alignment.center,
    //     children: [
    //       Image.network(
    //         CardCommon.squareImage,
    //         height: 210,
    //         fit: BoxFit.fitHeight,
    //       ),
    //       Icon(
    //         Icons.play_circle_outline,
    //         size: 50,
    //         color: DSColors.white,
    //       ),
    //     ],
    //   ),
    // );

    final cell = (MediaQuery.of(context).size.width - 80) / 3;
    return Container(
      margin: const EdgeInsets.only(top: 15),
      child: Wrap(
        spacing: 5,
        runSpacing: 5,
        children: List.generate(5, (index) => 1)
            .map((dynamic e) => Image.network(
                  CardCommon.squareImage,
                  width: cell,
                  height: cell,
                  fit: BoxFit.cover,
                ))
            .toList(),
      ),
    );
  }

  /// 商品
  Widget getGoods() {
    return Container(
      margin: const EdgeInsets.only(top: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: DSColors.color_F8,
        borderRadius: BorderRadius.circular(10),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Image.network(
              CardCommon.squareImage,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSText(
                    data: "商品名儿",
                    style: TextStyle(color: DSColors.black3, fontSize: 14),
                  ),
                  Row(
                    children: [
                      DSText(
                        data: "￥ 100",
                        style: TextStyle(
                            color: DSColors.color_FFB74D, fontSize: 12),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      DSText(
                        data: "已售：4",
                        style: TextStyle(color: DSColors.black9, fontSize: 12),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 底
  Widget getBottom() {
    return Container(
      margin: const EdgeInsets.only(top: 15),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: DSColors.color_E5)),
      ),
      height: 40,
      child: Row(
        children: [
          DSTouchable(
              child: Row(
            children: [
              Icon(
                Icons.share,
                size: 20,
                color: DSColors.black9,
              ),
              const SizedBox(
                width: 5,
              ),
              DSText(
                data: "分享",
                style: TextStyle(color: DSColors.black9, fontSize: 12),
              )
            ],
          )),
          DSTouchable(
              child: Icon(
            Icons.more_horiz,
            size: 20,
            color: DSColors.black9,
          )),
        ],
      ),
    );
  }
}
