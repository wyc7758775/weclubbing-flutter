import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/models/check_in_fee_list_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

import 'package:com_weclubbing_vicpalm/routes/check_in/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/controllers/check_in_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart' as getx;

export 'package:com_weclubbing_vicpalm/routes/check_in/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/check_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 界面
@GetXRouteGetPage(
  name: CheckInPageKeys.checkInSelect,
  binding: CheckInBinding,
  middlewares: [
    MustSignIn,
  ],
)

/// 主页界面
class CheckInSelectPageState extends StatelessWidget {
  /// 宽度
  final screenWidth = MediaQuery.of(getx.Get.context!).size.width;

  /// 控制器
  final _checkInController = Get.put(CheckInController());

  /// 滚动控制
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        getTypeSelect(context),
        getWeb(context),
        getBottom(context),
      ],
    );
  }

  ///入驻类型卡片item
  void selectTypeItem(int index) {
    _checkInController.currentIndex = index;
    //返回到顶部时执行动画
    final double offset = index * (182 + 12);
    _scrollController.animateTo(offset,
        duration: const Duration(milliseconds: 200), curve: Curves.ease);
  }

  ///入驻按钮点击处理
  void checkInOnPress() {
    final CheckInFeeListEntity typeData =
        _checkInController.checkInFeeList[_checkInController.currentIndex];
    final Map<String, dynamic> params = <String, dynamic>{};
    params['checkInType'] = typeData.merchantType;
    params['servicesList'] = _checkInController.serviceCheckInSelectList;
    Get.toNamed<dynamic>(CheckInPageKeys.checkInEnter, arguments: params);
  }

  /// 导航
  Widget getNav(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: const Icon(
                Icons.keyboard_arrow_left,
                color: Colors.white,
                size: 19,
              ),
            ),
            const Text("入驻掌创人生",
                style: TextStyle(
                    color: Colors.white, fontSize: CustomTheme.fontSize18)),
            DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: const Text("公共事务",
                  style: TextStyle(
                      color: Colors.white, fontSize: CustomTheme.fontSize12)),
            ),
          ],
        ),
      ),
    );
  }

  /// 入驻类型选择
  Widget getTypeSelect(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: const Color(0xFF878787),
          height: 220,
          padding: const EdgeInsets.only(
            bottom: 32,
          ),
          width: screenWidth,
          alignment: Alignment.bottomLeft,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                controller: _scrollController,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: _checkInController.checkInFeeList
                      .asMap()
                      .keys
                      .map((index) {
                    final String? img =
                        _checkInController.checkInFeeList[index].img;
                    return Container(
                      alignment: Alignment.bottomCenter,
                      margin: const EdgeInsets.only(
                        left: 12,
                      ),
                      height: 88,
                      child: DSTouchable(
                        onPress: () {
                          selectTypeItem(index);
                        },
                        child: Obx(
                          () => Image.network(
                            img ?? "",
                            height: _checkInController.currentIndex == index
                                ? 88
                                : 80,
                            width: _checkInController.currentIndex == index
                                ? 200
                                : 182,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Container(
              color: const Color(0xFFFFFFFF),
              height: 44,
              width: screenWidth,
              child: Row(
                children:
                    _checkInController.checkInFeeList.asMap().keys.map((index) {
                  final String? roleName =
                      _checkInController.checkInFeeList[index].roleName;
                  return Expanded(
                    child: Obx(
                      () => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSTouchable(
                            onPress: () {
                              selectTypeItem(index);
                            },
                            child: Text(roleName!,
                                style: const TextStyle(
                                    color: Color(0xFF37424D),
                                    fontSize: CustomTheme.fontSize16)),
                          ),
                          if (_checkInController.currentIndex == index)
                            Container(
                              height: 2,
                              width: 16,
                              margin: const EdgeInsets.only(top: 6),
                              decoration: BoxDecoration(
                                color: DSColors.primaryColor,
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(2)),
                              ),
                            )
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        getNav(context),
      ],
    );
  }

  /// h5部分
  Widget getWeb(BuildContext context) {
    final int index = _checkInController.currentIndex;

    ///H5链接
    final String? url = _checkInController.checkInFeeList[index].url;
    return const Expanded(
        child: WebView(
      initialUrl:
          'https://h5.vicpalm.com/weclubbing/businessInchoosing?merchantType=merchant',
    )
        // child: Obx(
        //       () => const WebView(
        //         initialUrl: 'https://flutter.cn',
        //       )
        // ),
        );
  }

  ///增值服务列表
  List<Widget> getServiceList(BuildContext context) {
    final servicesList = _checkInController.serviceCheckInSelectList;
    final children = <Widget>[];
    for (var i = 0; i < servicesList.length; i++) {
      final String? name = servicesList[i].name;
      final String? timeText = servicesList[i].timeText;
      final String feeStr = (servicesList[i].fee! / 100).toString();
      children.add(
        Container(
          padding: const EdgeInsets.only(left: 16, right: 16),
          margin: const EdgeInsets.only(right: 12),
          child: Row(
            children: [
              const Text('增值服务',
                  style: TextStyle(
                      color: Color(0xFF37424D),
                      fontSize: CustomTheme.fontSize12)),
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      child: Image.asset(
                          'assets/images/check_in_service_bg.png',
                          width: 280,
                          height: 36),
                    ),
                    SizedBox(
                      width: 280,
                      height: 36,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: Row(
                          children: [
                            DSIcon(
                              icon: Iconfont.iconTick,
                              color: const Color(0xFF321503),
                              size: 11,
                              badge:
                                  (i + 1) % 5 == 0 ? (i + 1).toString() : null,
                              onPress: (i + 1) % 2 == 0 ? () {} : null,
                              onLongPress: (i + 1) % 2 == 0 ? () {} : null,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Text(name! + feeStr + timeText!,
                                  style: const TextStyle(
                                      color: Color(0xFF37424D),
                                      fontSize: CustomTheme.fontSize12)),
                            ),
                            const Spacer(),
                            // Expanded(
                            //   child: Container(),
                            // )
                            const Text('详情 >',
                                style: TextStyle(
                                    color: Color(0xFF37424D),
                                    fontSize: CustomTheme.fontSize12)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return children;
  }

  /// 底部操作部分
  Widget getBottom(BuildContext context) {
    return Container(
        color: const Color(0xFFFFFFFF),
        // decoration: BoxDecoration(
        //   border: Border(top: BorderSide(color: DSColors.color_F2)),
        // ),
        child: Obx(() => Column(children: [
              ...getServiceList(context),
              Container(
                  height: 71,
                  alignment: Alignment.center,
                  child: Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16),
                      child: DSButton(
                        size: DSButtonSize.large,
                        mainAxisSize: MainAxisSize.max,
                        type: DSButtonType.primary,
                        onPress: checkInOnPress,
                        child: const Text('立即成为商家'),
                      ))),
            ])));
  }
}
