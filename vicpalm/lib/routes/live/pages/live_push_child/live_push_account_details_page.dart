import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_account_manage_entity.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 跳转账户详情界面路由参数
class LivePushAccountDetailsProps {
  /// 构造
  LivePushAccountDetailsProps({
    this.accountItem,
  });

  /// 账户详情
  final LivePushAccountManageList? accountItem;
}

/// 直播-主播端-账户管理详情
@GetXRouteGetPage(
    name: LivePageKeys.LivePushAccountDetails, binding: LivePushBinding)
class LivePushAccountDetailsPage extends StatefulWidget {
  ///
  const LivePushAccountDetailsPage({Key? key}) : super(key: key);

  @override
  _LivePushAccountDetailsPageState createState() =>
      _LivePushAccountDetailsPageState();
}

class _LivePushAccountDetailsPageState extends State<LivePushAccountDetailsPage>
    with WidgetsBindingObserver {
  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '详情',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      child: Column(
        children: [
          _headWidget(),
          const SizedBox(
            height: 10,
          ),
          _contentWidget(),
          const SizedBox(
            height: 10,
          ),
          _footerWidget(),
        ],
      ),
    );
  }

  Widget _headWidget() {
    final _props = Get.arguments as LivePushAccountDetailsProps;
    String statusName = '';
    int amount = 0;
    if (_props.accountItem != null) {
      statusName = _props.accountItem?.statusName ?? '';
      amount = _props.accountItem?.amount ?? 0;
    }
    return Container(
        color: Colors.white,
        height: 80,
        child: Expanded(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  statusName,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '¥${_livePushController.fen2Yuan(amount)}',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                )
              ],
            ),
          ],
        )));
  }

  Widget _contentWidget() {
    final _props = Get.arguments as LivePushAccountDetailsProps;
    String imageurl = '';
    String title = '';
    int amount = 0;
    int orTotalPrice = 0;
    if (_props.accountItem != null) {
      imageurl = _getGoodsImage(_props.accountItem!);
      title = _props.accountItem?.summary ?? '';
      amount = _props.accountItem?.amount ?? 0;
      // orTotalPrice = _props.accountItem?.orTotalPrice ?? 0;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: CustomTheme.gray_3,
                  borderRadius: BorderRadius.circular(
                    CustomTheme.borderWidthBase * 4,
                  ),
                ),
                clipBehavior: Clip.hardEdge,
                child: imageurl != ''
                    ? DSImage.network(
                        imageurl,
                        width: 60,
                        height: 60,
                      )
                    : null,
              ),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              fontSize: 16,
                              color: DSColors.black,
                            ),
                          ),
                        ),
                        Text(
                          '¥${amount.toString()}',
                          style: TextStyle(
                            fontSize: 14,
                            color: DSColors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text(
                      '时长',
                      style: TextStyle(
                        fontSize: 10,
                        color: DSColors.black6,
                      ),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      '2222',
                      style: TextStyle(
                        fontSize: 10,
                        color: DSColors.black6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              DSTouchable(
                child: Container(
                  width: 60,
                  height: 20,
                  decoration: BoxDecoration(
                    // color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.blue,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        '确定播放',
                        textAlign: TextAlign.center,
                        style:
                            CustomTheme.caption1.copyWith(color: Colors.blue),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(
                width: 16,
              ),
              SizedBox(
                width: 36,
                height: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/live/live_record_point.png",
                        width: 12, height: 12),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getGoodsImage(LivePushAccountManageList item) {
    String _image = '';
    try {
      if (item.relationType == "relation_type_customer_order") {
        if (item.picture != null) {
          final Map _goodsImages = json.decode(
            item.picture.toString(),
          ) as Map;
          final images = (_goodsImages["illustration"] ??
              _goodsImages["longPicture"]) as List?;
          _image =
              images != null && images.isNotEmpty ? images[0].toString() : "";
        }
      } else if (item.picture != null && item.picture!.isNotEmpty) {
        _image = item.picture.toString();
      }
    } catch (_) {}
    return _image;
  }

  Widget _footerWidget() {
    final _props = Get.arguments as LivePushAccountDetailsProps;
    int createdTime = 0;
    late Duration creationTime =
        DateTime.now().millisecondsSinceEpoch.microseconds;
    if (_props.accountItem != null) {
      createdTime = _props.accountItem?.createdTime ?? 0;
      int seconds = createdTime ~/ 1000;
      creationTime = Duration(seconds: seconds);
    }
    return Expanded(
        child: Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Expanded(
                child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "待审核",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '创建时间：${creationTime.dateTime.format(format: 'yyyy-MM-dd HH:mm:ss')}',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
              ],
            ))));
  }
}
