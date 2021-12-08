import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/my_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/apply/apply_request.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/card_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/live_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/radio/radio_group.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/my_card_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// 我的名片-item
@GetXRouteGetPage(
  name: CardPageKeys.myCard,
  binding: MyCardBinding,
)
class MyCartPage extends StatefulWidget {
  /// 构造函数
  const MyCartPage({Key? key}) : super(key: key);

  @override
  _MyCartPageState createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage>
    with AutomaticKeepAliveClientMixin {
  /// 控制器
  final _myCardController = Get.put(MyCardController());

  Future<void> Function()? cancels;

  /// 配置的分享视图
  final shareList = [
    {
      "text": "微信",
      "icon": CardCommon.wxIcon,
    },
    {
      "text": "朋友圈",
      "icon": CardCommon.pyqIcon,
    },
    {
      "text": "下载",
      "icon": CardCommon.hpIcon,
    },
  ];

  @override
  void initState() {
    super.initState();
  }

  /// 没有
  Widget noMineClerkView() {
    return DSTouchable(
      onPress: () {
        final merchantCode = _myCardController.userInfo.merchantCode;
        if ((merchantCode ?? "").isNotEmpty) {
          Get.toNamed<dynamic>(
            CardPageKeys.applyCard,
            arguments: {
              "item": ApplyRequest(
                merchantCode: merchantCode!,
                headimg: _myCardController.userInfo.headimg,
                nickname: _myCardController.userInfo.nickname,
                company: _myCardController.userInfo.merchants?[0].name ?? "",
                phone: _myCardController.userInfo.phone,
                wx: "",
                address: "",
                isManage: true,
              ),
            },
          )!
              .then((dynamic value) {
            if (value != null) {
              _myCardController.getMyCardDsListController.refresh();
            }
          });
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 56,
        margin: EdgeInsets.only(
          left: context.wbSize.s16,
          right: context.wbSize.s16,
          top: context.wbSize.s12,
        ),
        padding: EdgeInsets.only(
          left: context.wbSize.s12,
          right: context.wbSize.s12,
        ),
        decoration: BoxDecoration(
          // color: Colors.orange,
          // color: Colors.orange,
          color: context.color_ffffff,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            DSImage.asset(
              "assets/images/card/icon_manege_blue.png",
              width: 40,
              height: 40,
            ),
            SizedBox(
              width: context.wbSize.s12,
            ),
            Expanded(
              child: Text(
                '您有名片待领取',
                style: context.t14,
              ),
            ),
            Text(
              ' 1 张',
              style: context.t14,
            ),
          ],
        ),
      ),
    );
  }

  Widget mineClerkItemView() {
    final cardInfo = CardInfoResponseData();

    cardInfo.id = _myCardController.myCardInfoData.id;
    cardInfo.headimg = _myCardController.myCardInfoData.headimg;
    cardInfo.merchantBgUrls = _myCardController.myCardInfoData.merchantBgUrls;
    cardInfo.merchantName = _myCardController.myCardInfoData.merchantName;
    cardInfo.name = _myCardController.myCardInfoData.name;
    cardInfo.role = _myCardController.myCardInfoData.role;
    cardInfo.position = _myCardController.myCardInfoData.position;
    cardInfo.merchantType = _myCardController.myCardInfoData.merchantType;
    cardInfo.branchCount = _myCardController.myCardInfoData.branchCount;
    cardInfo.memberCount = _myCardController.myCardInfoData.memberCount;
    cardInfo.live = _myCardController.myCardInfoData.live;
    cardInfo.merchantStatus = _myCardController.myCardInfoData.merchantStatus;
    cardInfo.merchantHidden = _myCardController.myCardInfoData.merchantHidden;
    cardInfo.ultimate = _myCardController.myCardInfoData.ultimate;

    return _itemBuilder(cardInfo);
  }

  /// 获取直播列表
  Widget headerView() {
    return Column(
      children: [
        Obx(() {
          return _myCardController.cardLiveList.isEmpty
              ? Container()
              : Container(
                  // height: 105,
                  margin: EdgeInsets.only(
                    left: DSCommonStyles.spacingMd,
                    right: DSCommonStyles.spacingMd,
                    top: DSCommonStyles.spacingSm,
                  ),
                  padding: EdgeInsets.all(DSCommonStyles.spacingSm),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    // color: Colors.orange,
                    borderRadius:
                        BorderRadius.circular(context.wbSize.radius12),
                  ),
                  child: LiveItemPage(
                    itemList: _myCardController.cardLiveList,
                    onTap: (value) {
                      Get.toNamed<void>(
                        LivePageKeys.livePlay,
                        parameters: {
                          "userId": value?.merchantUserId ?? "",
                          "code": value?.liveId ?? ""
                        },
                      );
                    },
                  ),
                );
        }),
        Obx(() {
          return (_myCardController.myCardInfoData.id ?? "").isNotEmpty
              ? mineClerkItemView()
              : noMineClerkView();
        }),
      ],
    );
  }

  /// 筛选菜单栏
  List<Widget> filterMenuBarView({String? text}) {
    final List<Widget> listView = _myCardController.filterList.asMap().keys.map(
      (index) {
        return DSDropdownMenuButton(
          // allowClick: true,
          // clickClose: true,
          dropdownMenuBuilder: (_, cancel) {
            cancels = cancel;
            return getFilter();
          },
          builder: (_, show) {
            return Container(
              width: (MediaQuery.of(context).size.width - 32) / 3,
              // color: index.isOdd ? Colors.cyan : Colors.greenAccent,
              color: Colors.transparent,
              child: GestureDetector(
                onTap: () {
                  show();
                  _myCardController.currentFilterIndex = index;
                },
                child: Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          _myCardController.filterList[index]["dataList"]
                                  [_myCardController.filterList[index]["index"]]
                                  ["value"]
                              .toString(),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down_outlined,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
          activeBuilder: (_, show) {
            return SizedBox(
              width: (MediaQuery.of(context).size.width - 32) / 3,
              child: GestureDetector(
                onTap: () {
                  show();
                  _myCardController.currentFilterIndex = index;
                },
                child: Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          _myCardController.filterList[index]["dataList"]
                                  [_myCardController.filterList[index]["index"]]
                                  ["value"]
                              .toString(),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_up,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    ).toList();

    return listView;
  }

  /// 弹出菜单列表视图
  Widget getFilter() {
    return _myCardController.currentFilterIndex == 0
        ? getSort()
        : _myCardController.currentFilterIndex == 1
            ? getType()
            : getFilterView();
  }

  /// 排序弹出视图
  Widget getSort() {
    final List<Map<String, dynamic>> dataList = _myCardController.filterList[0]
        ["dataList"] as List<Map<String, dynamic>>;

    return Material(
      child: Container(
        // width: MediaQuery.of(context).size.width,
        // height: 200,
        color: DSColors.white,
        child: SingleChildScrollView(
          child: DSRadioGroup(
            direction: Axis.horizontal,
            onChange: (value) {
              _myCardController.changeFilterTitle(
                _myCardController.currentFilterIndex,
                value!,
              );
              _myCardController.getMyCardDsListController.refresh();
              if (cancels != null) {
                cancels!();
              }
            },
            labelDirection: CheckerLabelDirection.right,
            optionList: dataList.map((Map<String, dynamic> value) {
              return value["value"].toString();
            }).toList(),
            index: _myCardController.filterList[0]["index"] as int,
            activeView: const Icon(
              Icons.check,
              color: Colors.blue,
            ),
            unActiveView: const Icon(
              Icons.check,
              color: Colors.transparent,
            ),
            // isDisable: true,
          ),
        ),
      ),
    );
  }

  /// 分类弹出菜单
  Widget getType() {
    final List<Map<String, dynamic>> dataList = _myCardController.filterList[1]
        ["dataList"] as List<Map<String, dynamic>>;

    return Material(
      child: Container(
        color: DSColors.white,
        height: 200,
        child: SingleChildScrollView(
          child: DSRadioGroup(
            direction: Axis.horizontal,
            onChange: (value) {
              _myCardController.changeFilterTitle(
                _myCardController.currentFilterIndex,
                value!,
              );
              _myCardController.getMyCardDsListController.refresh();
              if (cancels != null) {
                cancels!();
              }
            },
            labelDirection: CheckerLabelDirection.right,
            optionList: dataList.map((Map<String, dynamic> value) {
              return value["value"].toString();
            }).toList(),
            index: _myCardController.filterList[1]["index"] as int,
            activeView: const Icon(
              Icons.check,
              color: Colors.blue,
            ),
            unActiveView: const Icon(
              Icons.check,
              color: Colors.transparent,
            ),
            // isDisable: true,
          ),
        ),
      ),
    );
  }

  /// 筛选弹出底部按钮视图
  Widget getFilterBottomBarView() {
    return Container(
      height: 48,
      decoration: const BoxDecoration(
          // color: Colors.orange,
          ),
      child: Row(
        children: [
          Expanded(
            child: DSTouchable(
              onPress: () {
                _myCardController.handleReset();
              },
              child: Container(
                alignment: Alignment.center,
                // color: DSColors.white,
                child: const Text("重置"),
              ),
            ),
          ),
          Expanded(
            child: DSTouchable(
              onPress: () {
                if (cancels != null) {
                  cancels!();
                  _myCardController.getMyCardDsListController.refresh();
                }
              },
              child: Container(
                alignment: Alignment.center,
                color: DSColors.blue,
                child: Text(
                  "完成",
                  style: TextStyle(
                    color: DSColors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 筛选弹出菜单
  Widget getFilterView() {
    final List<Widget> temp = [];

    for (int i = 0; i < _myCardController.filterLists.length; i++) {
      final List<Map<String, dynamic>> dataList = _myCardController
          .filterLists[i]["dataList"] as List<Map<String, dynamic>>;

      temp.add(
        Padding(
          padding: const EdgeInsets.all(8),
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _myCardController.filterLists[i]["title"].toString(),
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: dataList.asMap().keys.map((index) {
                    return DSTagTheme(
                      data: DSTagThemeData(
                          color:
                              index == _myCardController.filterLists[i]["index"]
                                  ? DSColors.primaryColor.withOpacity(0.2)
                                  : DSColors.color_F8,
                          titleStyle: TextStyle(
                              fontSize: 12,
                              color: index ==
                                      _myCardController.filterLists[i]["index"]
                                  ? DSColors.primaryColor
                                  : DSColors.black9)),
                      child: DSTag(
                        title: dataList[index]["value"].toString(),
                        click: () {
                          if (index ==
                              _myCardController.filterLists[i]["index"]) {
                            _myCardController.changeFilterTitle(i, -1);
                          } else {
                            _myCardController.changeFilterTitle(i, index);
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      height: 250,
      color: DSColors.white,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: temp,
                  ),
                ],
              ),
            ),
          ),
          getFilterBottomBarView(),
        ],
      ),
    );
  }

  Widget _itemBuilder(CardInfoResponseData? item) {
    final shareViewList = shareList.map((e) {
      return shareListType(
        icon: DSImage.asset(
          e["icon"] ?? "",
          width: 30,
          height: 30,
        ),
        text: e["text"] ?? "",
      );
    }).toList();

    return Container(
      margin: const EdgeInsets.only(
        top: 12,
        left: 16,
        right: 16,
      ),
      child: CardItemPage(
        item: item,
        shareList: shareViewList,
        isIntelligentControl: true,
        isVerify: item?.merchantCode != "temporary" && item?.status == 2,
        onShareItem: (index) {
          print('print 10:57:点击了第 $index分享名片');
        },
        onFail: () {
          DSDialog.show(
            titleText: '提示',
            messageText: '是否要删除该名片',
          );
          // print('print 10:57: 删除名片}');
        },
        onItem: (value) {
          // print('print 10:55: 点击了名片}');
          if (value != null) {
            _myCardController.jumpCardDetails(item: value);
          }
        },
        onDataAnalysis: (index) {
          _myCardController.jumpDataAnalysis();
        },
        onOperatingPoint: () {
          _myCardController.jumpOperatingPoint(item: item);
        },
        onLive: (value) {
          Get.toNamed<void>(
            LivePageKeys.livePlay,
            parameters: {
              "userId": value?.merchantUserId ?? "",
              "code": value?.liveId ?? ""
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              color: context.color_ffffff,
              padding: const EdgeInsets.symmetric(
                vertical: 8,
                // horizontal: 16,
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: filterMenuBarView(),
              ),
            ),
            Expanded(
              child: DSList<CardInfoResponseData>.list(
                listController: _myCardController.getMyCardDsListController,
                requestNetworkData: _myCardController.getMyCardNew,
                // header: Obx(() {
                //   return _myCardController.cardLiveList.isEmpty
                //       ? Container()
                //       : headerView();
                // }),
                emptyWidget: Container(),
                header: headerView(),
                itemBuilder: (CardInfoResponseData item, int index) {
                  return _itemBuilder(item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
