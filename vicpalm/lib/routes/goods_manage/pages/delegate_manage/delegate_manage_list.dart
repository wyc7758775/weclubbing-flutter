import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/delegate_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/delegate_manage_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 代理管理
@GetXRouteGetPage(
    name: GoodsManagePageKeys.delegateManageList,
    binding: DelegateManageBinding)
class DelegateManageList extends StatefulWidget {
  ///
  const DelegateManageList({Key? key}) : super(key: key);

  @override
  _DelegateManageListState createState() => _DelegateManageListState();
}

class _DelegateManageListState extends State<DelegateManageList>
    with SingleTickerProviderStateMixin {
  final tabs = const [Tab(text: "供应商"), Tab(text: "代理商")];

  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        leadingColor: DSColors.black,
        titleLabel: "代理管理",
        titleStyle: TextStyle(color: DSColors.black),
        body: Column(
          children: [
            getTabBar(),
            getTabView(),
          ],
        ));
  }

  Widget getTabBar() {
    return Container(
      color: DSColors.white,
      child: TabBar(
        tabs: tabs,
        controller: tabController,
        indicatorSize: TabBarIndicatorSize.label,
        labelColor: DSColors.primaryColor,
        unselectedLabelColor: DSColors.black9,
      ),
    );
  }

  Widget getTabView() {
    return Expanded(
      child: TabBarView(controller: tabController, children: const [
        SupplierPage(),
        AgentPage(),
      ]),
    );
  }
}

///
class SupplierPage extends StatefulWidget {
  ///
  const SupplierPage({Key? key}) : super(key: key);

  @override
  _SupplierPageState createState() => _SupplierPageState();
}

class _SupplierPageState extends State<SupplierPage>
    with AutomaticKeepAliveClientMixin {
  final controller = Get.find<DelegateManageController>();
  final supplierEasyController = EasyRefreshController();
  int supplierPageIndex = 1;

  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      supplierPageIndex = 1;
    } else {
      supplierPageIndex++;
    }
    controller.getSupplierList(pageIndex: supplierPageIndex);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 23),
      child: EasyRefresh(
        onRefresh: refresh,
        onLoad: getData,
        child: ListView.builder(
          // itemCount: controller.supplierList.length,
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            return DelegateItem(type: 0);
          },
        ),
      ),
    );
  }
}

///
class AgentPage extends StatefulWidget {
  ///
  const AgentPage({Key? key}) : super(key: key);

  @override
  _AgentPageState createState() => _AgentPageState();
}

class _AgentPageState extends State<AgentPage>
    with AutomaticKeepAliveClientMixin {
  final controller = Get.find<DelegateManageController>();
  final agentEasyController = EasyRefreshController();
  int agentPageIndex = 1;

  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      agentPageIndex = 1;
    } else {
      agentPageIndex++;
    }
    controller.getAgentList(pageIndex: agentPageIndex);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 23),
      child: EasyRefresh(
        onRefresh: refresh,
        onLoad: getData,
        child: ListView.builder(
          // itemCount: controller.agentList.length,
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            return DelegateItem(type: 1);
          },
        ),
      ),
    );
  }
}

///
class DelegateItem extends StatelessWidget {
  ///
  DelegateItem({Key? key, required this.type}) : super(key: key);

  ///
  final int type;

  ///
  final controller = Get.find<DelegateManageController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                // height: 85,
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                    border:
                        Border(bottom: BorderSide(color: DSColors.color_E5))),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(
                        CardCommon.squareImage,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: DSText(
                                  data: "二心果蔬店二心果蔬店二心果蔬店二心果蔬店",
                                  style: TextStyle(
                                      color: DSColors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(
                                width: 55,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.fireplace,
                                size: 10,
                                color: DSColors.black9,
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              DSText(
                                data: "70",
                                style: TextStyle(
                                    color: DSColors.black9, fontSize: 8),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Icon(
                                Icons.add_location_outlined,
                                size: 10,
                                color: DSColors.black9,
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              DSText(
                                data: "70",
                                style: TextStyle(
                                    color: DSColors.black9, fontSize: 8),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          DSText(
                            data: "本地排名234 本地行业排名5  在售货员0",
                            style:
                                TextStyle(fontSize: 10, color: DSColors.black9),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Positioned(
                  right: 8,
                  top: 0,
                  child: Container(
                    height: 15,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8)),
                      color: DSColors.color_3970f7,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 50,
                    ),
                    child: Center(
                      child: DSText(
                        data: "家具软装",
                        style: TextStyle(fontSize: 10, color: DSColors.white),
                      ),
                    ),
                  ))
            ],
          ),
          if (type == 0) getSupplierAction() else getAgentAction()
        ],
      ),
    );
  }

  /// 供应商操作
  Widget getSupplierAction() {
    return SizedBox(
      height: 50,
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          supplierMore(),
          DSTouchable(
            onPress: supplierDelegateRecords,
            child: Container(
              width: 75,
              height: 26,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: DSColors.black9)),
              child: Center(
                child: DSText(
                  data: "代理记录",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          DSTouchable(
            onPress: supplierSendMsg,
            child: Container(
              width: 75,
              height: 26,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: DSColors.black9)),
              child: Center(
                child: DSText(
                  data: "发消息",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                ),
              ),
            ),
          ),
          Expanded(
              child: Row(
            children: [
              DSTouchable(
                onPress: supplierDelegate,
                child: DSText(
                  data: "一键代理",
                  style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
                ),
              ),
            ],
          )),
        ],
      ),
    );
  }

  /// 供应商更多
  Widget supplierMore() {
    return DSButtonTheme.merge(
      data: const DSButtonThemeData(
        buttonNormalTypeBackgroundColor: Colors.transparent,
        buttonMediumSizePaddingVertical: 0,
        buttonMediumSizePaddingHorizontal: 0,
      ),
      child: DSPopoverButton(
        popoverBoxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5.0,
          )
        ],
        popoverBuilder: (context) {
          return DSPopoverActions(
            children: <Widget>[
              DSPopoverAction(
                text: '取消一键代理',
                onPress: () => showTips(0),
              ),
              DSPopoverAction(
                text: '退出代理',
                onPress: () => showTips(2),
              ),
            ],
          );
        },
        child: Container(
          width: 60,
          alignment: Alignment.centerRight,
          child: DSText(
            data: "更多",
            style: TextStyle(fontSize: 12, color: DSColors.black3),
          ),
        ),
      ),
    );
  }

  /// 提示
  void showTips(int type) {
    ///  type 0,开启，1，关闭，2，退出代理

    final msg = type == 0 ? "开启一键代理后供应商上架新货源时将由系统自动发起代理申请" : "是否退出该品牌厂商的所有代理";

    DSDialog.show(
        titleText: type == 0
            ? "开启一键代理"
            : type == 1
                ? "取消一键代理"
                : "提示",
        messageText: msg,
        confirmText: type == 0
            ? "确定开启"
            : type == 1
                ? "确定取消"
                : "确认",
        onConfirm: () {
          if (type == 0) {
            controller.delegateAll(0);
          }
          if (type == 1) {
            controller.cancelSupplierDelegate(0);
          } else {
            controller.quitSupplierDelegate(0);
          }
        });
  }

  /// 供应商代理记录
  void supplierDelegateRecords() {
    Get.toNamed<dynamic>(GoodsManagePageKeys.goodsSourceEdit);
  }

  /// 供应商发送信息
  void supplierSendMsg() {}

  /// 一键代理
  void supplierDelegate() {}

  /// 代理商操作
  Widget getAgentAction() {
    return SizedBox(
      height: 50,
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          DSTouchable(
            onPress: cancelDelegate,
            child: Container(
              width: 75,
              height: 26,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: DSColors.black9)),
              child: Center(
                child: DSText(
                  data: "取消代理",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          DSTouchable(
            onPress: agentDelegateRecords,
            child: Container(
              width: 75,
              height: 26,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: DSColors.black9)),
              child: Center(
                child: DSText(
                  data: "代理记录",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          DSTouchable(
            onPress: agentSendMsg,
            child: Container(
              width: 75,
              height: 26,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: DSColors.black9)),
              child: Center(
                child: DSText(
                  data: "发消息",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 取消代理
  void cancelDelegate() {}

  /// 代理商代理记录
  void agentDelegateRecords() {}

  /// 代理商发消息
  void agentSendMsg() {}
}
