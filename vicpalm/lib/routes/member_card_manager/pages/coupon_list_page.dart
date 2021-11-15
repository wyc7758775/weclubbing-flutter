import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/coupon_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/page1_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/page2_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/page3_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/coupon_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/page1_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/my_ticket_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/datetime_picker/datetime_picker.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/coupon_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/page1_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/page2_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/page3_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

@GetXRouteGetPage(name: MemberCardManagerKeys.page1, binding: Page1Binding)
class Page1 extends GetView<dynamic> with UserService {
  /// 设置控制器
  final _couponListController = Get.find<CouponListController>();
  int pageIndex = 1;

  final openIndex = 0.obs;
  Map<String, dynamic> dic = Get.parameters;
  @override
  Widget build(BuildContext context) {
    getDataFromService();
    return Expanded(
      child: Obx(() {
        return EasyRefresh(
          onRefresh: () async {
            pageIndex = 1;
            getDataFromService();
          },
          onLoad: () async {
            pageIndex = pageIndex + 1;
            getDataFromService();
          },
          child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              // padding: const EdgeInsets.only(left: 12, right: 12,top: 10),
              itemCount: _couponListController.couponList.length,
              separatorBuilder: (context, index) {
                return Container(
                  // color: const Color(0xfff5f5f5),
                  height: 0,
                );
              },
              itemBuilder: (context, index) {
                // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                // if (index == list.length - 1 && list.length < 100) {
                //   _getMoreData(index);
                // }

                return MemberCardListCellTap(
                    context, index); //layoutCell(context,index);
              }),
        );
      }),
    );
  }

  // 列表项
  Widget MemberCardListCellTap(BuildContext context, int index) {
    // dic["id"]==_couponListController.couponList[index].id?selectedModel(_couponListController.couponList[index]):selectedModel(CouponList());
    return GestureDetector(
      onTap: () {
        // Get.toNamed<dynamic>(MemberCardManagerKeys.recordDetailsPage,parameters:{"title":(dic["title"] as String)});
      },
      child: Obx(() {
        return MyTicketCell(
          cellStatus: 1,
          onTapItem: (dynamic v) {
            this.openIndex(v as int);
            if (_couponListController.couponListRulesShowOrNotArr.length > 0) {
              List<bool> temp = [];
              temp.addAll(
                  _couponListController.couponListRulesShowOrNotArr.value);
              temp.fillRange(v, v + 1,
                  !_couponListController.couponListRulesShowOrNotArr[v]);
              _couponListController.couponListRulesShowOrNotArr.clear();
              _couponListController.couponListRulesShowOrNotArr.addAll(temp);
            }
          },
          selected: dic["select"] != null && dic["select"] == "true"
              ? ((_couponListController.selectedModel.value == null ||
                      _couponListController.selectedModel.value.id == null)
                  ? false
                  : (_couponListController.selectedModel.value.id ==
                          _couponListController.couponList[index].id)
                      ? true
                      : false)
              : false,
          index: index,
          couponListModel: _couponListController.couponList[index],
          cellHeight:
              _couponListController.couponListRulesShowOrNotArr.value[index] ==
                      true
                  ? 248
                  : 148,
          selectType:
              dic["select"] != null && dic["select"] == "true" ? true : false,
          useCouponAction: (dynamic m) {
            _couponListController.selectedModel(m as CouponList);
          },
          selectCouponAction: (dynamic m) {
            _couponListController.selectedModel(m as CouponList);
          },
        );
      }),
    );
  }

  void getDataFromService() {
    _couponListController.getCouponListAction(
      userCode: userInfo.code.toString(),
      //userInfo.code.toString(),
      index: pageIndex,
      limit: 20,
      storeCode: (dic["storeCode"] as String),
      //(dic["storeCode"] as String),
      status: "1",
    );
  }
}

@GetXRouteGetPage(name: MemberCardManagerKeys.page2, binding: Page2Binding)
class Page2 extends GetView<dynamic> with UserService {
  /// 设置控制器
  final _couponListController = Get.find<CouponListController>();
  int pageIndex = 1;

  final openIndex = 0.obs;
  Map<String, dynamic> dic = Get.parameters;
  @override
  Widget build(BuildContext context) {
    getDataFromService();
    return Expanded(
      child: Obx(() {
        return EasyRefresh(
          onRefresh: () async {
            pageIndex = 1;
            getDataFromService();
          },
          onLoad: () async {
            pageIndex = pageIndex + 1;
            getDataFromService();
          },
          child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              // padding: const EdgeInsets.only(left: 12, right: 12,top: 10),
              itemCount: _couponListController.couponList2.length,
              separatorBuilder: (context, index) {
                return Container(
                  // color: const Color(0xfff5f5f5),
                  height: 0,
                );
              },
              itemBuilder: (context, index) {
                // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                // if (index == list.length - 1 && list.length < 100) {
                //   _getMoreData(index);
                // }

                return MemberCardListCellTap(
                    context, index); //layoutCell(context,index);
              }),
        );
      }),
    );
  }

  // 列表项
  Widget MemberCardListCellTap(BuildContext context, int index) {
    // dic["id"]==_couponListController.couponList[index].id?selectedModel(_couponListController.couponList[index]):selectedModel(CouponList());
    return GestureDetector(
      onTap: () {
        // Get.toNamed<dynamic>(MemberCardManagerKeys.recordDetailsPage,parameters:{"title":(dic["title"] as String)});
      },
      child: Obx(() {
        return MyTicketCell(
          cellStatus: 2,
          onTapItem: (dynamic v) {
            this.openIndex(v as int);
            if (_couponListController.couponListRulesShowOrNotArr2.length > 0) {
              List<bool> temp = [];
              temp.addAll(
                  _couponListController.couponListRulesShowOrNotArr2.value);
              temp.fillRange(v, v + 1,
                  !_couponListController.couponListRulesShowOrNotArr2[v]);
              _couponListController.couponListRulesShowOrNotArr2.clear();
              _couponListController.couponListRulesShowOrNotArr2.addAll(temp);
            }
          },
          selected: dic["select"] != null && dic["select"] == "true"
              ? ((_couponListController.selectedModel.value == null ||
                      _couponListController.selectedModel.value.id == null)
                  ? false
                  : (_couponListController.selectedModel.value.id ==
                          _couponListController.couponList2[index].id)
                      ? true
                      : false)
              : false,
          index: index,
          couponListModel: _couponListController.couponList2[index],
          cellHeight:
              _couponListController.couponListRulesShowOrNotArr2.value[index] ==
                      true
                  ? 248
                  : 148,
          selectType:
              dic["select"] != null && dic["select"] == "true" ? true : false,
          useCouponAction: (dynamic m) {
            _couponListController.selectedModel(m as CouponList);
          },
          selectCouponAction: (dynamic m) {
            _couponListController.selectedModel(m as CouponList);
          },
        );
      }),
    );
  }

  void getDataFromService() {
    _couponListController.getCouponListAction2(
      userCode: userInfo.code.toString(),
      //userInfo.code.toString(),
      index: pageIndex,
      limit: 20,
      storeCode: (dic["storeCode"] as String),
      //(dic["storeCode"] as String),
      status: "2",
    );
  }
}

@GetXRouteGetPage(name: MemberCardManagerKeys.page3, binding: Page3Binding)
class Page3 extends GetView<dynamic> with UserService {
  /// 设置控制器
  final _couponListController = Get.find<CouponListController>();
  int pageIndex = 1;

  final openIndex = 0.obs;
  Map<String, dynamic> dic = Get.parameters;
  @override
  Widget build(BuildContext context) {
    getDataFromService();
    return Expanded(
      child: Obx(() {
        return EasyRefresh(
          onRefresh: () async {
            pageIndex = 1;
            getDataFromService();
          },
          onLoad: () async {
            pageIndex = pageIndex + 1;
            getDataFromService();
          },
          child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              // padding: const EdgeInsets.only(left: 12, right: 12,top: 10),
              itemCount: _couponListController.couponList3.length,
              separatorBuilder: (context, index) {
                return Container(
                  // color: const Color(0xfff5f5f5),
                  height: 0,
                );
              },
              itemBuilder: (context, index) {
                // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                // if (index == list.length - 1 && list.length < 100) {
                //   _getMoreData(index);
                // }

                return MemberCardListCellTap(
                    context, index); //layoutCell(context,index);
              }),
        );
      }),
    );
  }

  // 列表项
  Widget MemberCardListCellTap(BuildContext context, int index) {
    // dic["id"]==_couponListController.couponList[index].id?selectedModel(_couponListController.couponList[index]):selectedModel(CouponList());
    return GestureDetector(
      onTap: () {
        // Get.toNamed<dynamic>(MemberCardManagerKeys.recordDetailsPage,parameters:{"title":(dic["title"] as String)});
      },
      child: Obx(() {
        return MyTicketCell(
          cellStatus: 3,
          onTapItem: (dynamic v) {
            this.openIndex(v as int);
            if (_couponListController.couponListRulesShowOrNotArr3.length > 0) {
              List<bool> temp = [];
              temp.addAll(
                  _couponListController.couponListRulesShowOrNotArr3.value);
              temp.fillRange(v, v + 1,
                  !_couponListController.couponListRulesShowOrNotArr3[v]);
              _couponListController.couponListRulesShowOrNotArr3.clear();
              _couponListController.couponListRulesShowOrNotArr3.addAll(temp);
            }
          },
          selected: dic["select"] != null && dic["select"] == "true"
              ? ((_couponListController.selectedModel.value == null ||
                      _couponListController.selectedModel.value.id == null)
                  ? false
                  : (_couponListController.selectedModel.value.id ==
                          _couponListController.couponList3[index].id)
                      ? true
                      : false)
              : false,
          index: index,
          couponListModel: _couponListController.couponList3[index],
          cellHeight:
              _couponListController.couponListRulesShowOrNotArr3.value[index] ==
                      true
                  ? 248
                  : 148,
          selectType:
              dic["select"] != null && dic["select"] == "true" ? true : false,
          useCouponAction: (dynamic m) {
            _couponListController.selectedModel(m as CouponList);
          },
          selectCouponAction: (dynamic m) {
            _couponListController.selectedModel(m as CouponList);
          },
        );
      }),
    );
  }

  void getDataFromService() {
    _couponListController.getCouponListAction3(
      userCode: userInfo.code.toString(),
      //userInfo.code.toString(),
      index: pageIndex,
      limit: 20,
      storeCode: (dic["storeCode"] as String),
      //(dic["storeCode"] as String),
      status: "3",
    );
  }
}

class TabInfo {
  String label;
  Widget widget;
  TabInfo(this.label, this.widget);
}

@GetXRouteGetPage(
    name: MemberCardManagerKeys.ticketListPage, binding: CouponListPageBinding)
class CouponListPage extends GetView<dynamic> with UserService {
  // const RecordListPage({Key? key}) : super(key: key);
  final tabIndex = 0.obs;
  final startTime = (DateTime(2017, 1, 1).format(format: "yyyy-MM-dd") +
          " 00:00:00" as String)
      .obs;
  final open = false.obs;
  final openIndex = 0.obs;
  var ScreenList = ['全部', '预充值', '购买支付', '签到', "手动调整"];
  final ScreenItem = "全部".obs;
  final ticketPage = "可用券".obs;
  final endtTime =
      (DateTime.now().format(format: "yyyy-MM-dd") + " 23:59:59" as String).obs;
  Map<String, dynamic> dic = Get.parameters;
  final PublicCallback tapOnSureButton = Get.arguments as PublicCallback;
  // MemberCardListList model = Get.arguments as MemberCardListList;
  /// 设置控制器
  final _couponListController = Get.find<CouponListController>();

  final selectedModel = CouponList().obs;

  List<TabInfo> _tabs = [
    TabInfo("可用券", Page1()),
    TabInfo("已使用", Page2()),
    TabInfo("失效券", Page3()),
  ];
  int pageIndex = 1;

  void getDataFromService() {
    if (dic["select"] != null && dic["select"] == "true") {
      _couponListController.selectedModelID(dic["id"] as String);
    }
    print(userInfo.id);
    dic["select"] != null && dic["select"] == "true"
        ? dic["sku"] != null && dic["sku"] == "true"
            ? _couponListController.getcheckPreChangeReturnCouponListSKUAction(
                userCode: userInfo.code.toString(),
                storeCode: dic["storeCode"] != null
                    ? (dic["storeCode"] as String)
                    : "",
                eventCode: dic["eventCode"] != null
                    ? (dic["eventCode"] as String)
                    : "",
                onshelfCode: dic["onshelfCode"] != null
                    ? (dic["onshelfCode"] as String)
                    : "",
                properties: dic["properties"] != null
                    ? (dic["properties"] as String)
                    : "",
                provinceCode: dic["provinceCode"] != null
                    ? (dic["provinceCode"] as String)
                    : "",
                number: dic["number"] != null ? (dic["number"] as String) : "",
                productCode: dic["productCode"] != null
                    ? (dic["productCode"] as String)
                    : "",
              )
            : _couponListController.getcheckPreChangeReturnCouponListAction(
                userCode: userInfo.code.toString(),
                storeCode: (dic["storeCode"] as String),
                price: (dic["price"] as String),
              )
        : print(userInfo.id);
    // _couponListController.getCouponListAction(
    //         userCode: userInfo.code.toString(),
    //         //userInfo.code.toString(),
    //         index: pageIndex,
    //         limit: 20,
    //         storeCode: (dic["storeCode"] as String),
    //         //(dic["storeCode"] as String),
    //         status: ticketPage == "可用券"
    //             ? "1"
    //             : ticketPage == "已使用"
    //                 ? "2"
    //                 : "3",
    //       );
  }

  @override
  Widget build(BuildContext context) {
    getDataFromService();
    return dic["select"] == "false"
        ? DefaultTabController(
            length: _tabs.length,
            child: Scaffold(
              appBar: AppBar(
                centerTitle: true,
                title: Text('我的券'),
                bottom: PreferredSize(
                  child: TabBar(
                    isScrollable: true,
                    tabs: _tabs.map((TabInfo tab) {
                      return Tab(text: tab.label);
                    }).toList(),
                    onTap: (i) {
                      print(i);
                      this.tabIndex(i);
                    },
                  ),
                  preferredSize: Size.fromHeight(30.0),
                ),
                actions: <Widget>[
                  Obx(() {
                    return this.tabIndex.value == 0
                        ? SizedBox()
                        : GestureDetector(
                            onTap: () {
                              DSDialog.show(
                                  titleText: "预充值说明",
                                  labelText: "是否全部删除已使用/已失效记录？",
                                  confirmText: "确认删除");
                            },
                            child: Container(
                                alignment: Alignment.center,
                                width: 40,
                                height: 40,
                                child: Image.asset(
                                  'assets/images/membercard/icon_delete.png',
                                  width: 16,
                                  height: 16,
                                )
                                // Icon(
                                //   Icons.delete,
                                //   color: Colors.black,
                                // ),
                                ),
                          );
                  }),
                  const SizedBox(
                    width: 10,
                  )
                ],
              ),
              body:
                  TabBarView(children: _tabs.map((tab) => tab.widget).toList()),
            ),
          )
        : Container(
            child: Scaffold(
            backgroundColor: const Color(0xffF5F5F5),
            appBar: DSNavBar(
              title: Text("我的券",
                  style: TextStyle(
                      color: CustomTheme.naviBarTitleColor, //设置字体颜色
                      fontSize: CustomTheme.fontSize18,
                      fontFamily: CustomTheme.fontFamily //设置字体大小ß
                      )),
              actions: <Widget>[
                Obx(() {
                  return this.ticketPage.value == "可用券"
                      ? SizedBox()
                      : InkWell(
                          onTap: () {
                            // Get.toNamed<dynamic>(SettingPageKeys.pswRetrieve);
                          },
                          child: Container(
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                        );
                }),
                const SizedBox(
                  width: 10,
                )
              ],
            ),
            body: dic["select"] != null && dic["select"] == "false"
                ? TabBarView(
                    children: <Widget>[Page1(), Page1()],
                  )
                : Column(
                    children: [
                      dic["select"] != null && dic["select"] == "true"
                          ? SizedBox()
                          : Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  // 底色
                                  border: Border.all(
                                    color: Color(0xffffffff), //边框颜色
                                    width: 0, //边框宽度
                                  ),
                                  // 边色与边宽度
                                  // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(10),
                                      topLeft: Radius.circular(10)),
                                  //单独加某一边圆角
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0xfff6f6f6), //阴影颜色
                                      blurRadius: 0, //阴影范围
                                      spreadRadius: 0, //阴影浓度
                                    ),
                                  ]),
                              height: 36,
                              // color: Colors.white,
                              child: Container(
                                padding: EdgeInsets.only(left: 35, right: 35),
                                height: 24,
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          // this.open(!this.open.value);
                                          this.ticketPage("可用券");
                                        },
                                        child: Obx(() {
                                          return Container(
                                            // color: Colors.red,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text("可用券",
                                                    style: TextStyle(
                                                        color: this
                                                                    .ticketPage
                                                                    .value ==
                                                                "可用券"
                                                            ? Color(0xff2F95FB)
                                                            : Color(
                                                                0xff000000), //设置字体颜色
                                                        fontSize: CustomTheme
                                                            .fontSize14,
                                                        fontFamily: CustomTheme
                                                            .fontFamily //设置字体大小ß
                                                        )),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Container(
                                                  width: 16,
                                                  height: 2,
                                                  color:
                                                      this.ticketPage.value ==
                                                              "可用券"
                                                          ? Color(0xff2F95FB)
                                                          : Colors.white,
                                                )
                                              ],
                                            ),
                                          );
                                        }),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          // this.open(!this.open.value);
                                          this.ticketPage("已使用");
                                        },
                                        child: Obx(() {
                                          return Container(
                                            // color: Colors.red,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text("已使用",
                                                    style: TextStyle(
                                                        color: this
                                                                    .ticketPage
                                                                    .value ==
                                                                "已使用"
                                                            ? Color(0xff2F95FB)
                                                            : Color(
                                                                0xff000000), //设置字体颜色
                                                        fontSize: CustomTheme
                                                            .fontSize14,
                                                        fontFamily: CustomTheme
                                                            .fontFamily //设置字体大小ß
                                                        )),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Container(
                                                  width: 16,
                                                  height: 2,
                                                  color:
                                                      this.ticketPage.value ==
                                                              "已使用"
                                                          ? Color(0xff2F95FB)
                                                          : Colors.white,
                                                )
                                              ],
                                            ),
                                          );
                                        }),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          // this.open(!this.open.value);
                                          this.ticketPage("失效券");
                                        },
                                        child: Obx(() {
                                          return Container(
                                            // color: Colors.red,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text("失效券",
                                                    style: TextStyle(
                                                        color: this
                                                                    .ticketPage
                                                                    .value ==
                                                                "失效券"
                                                            ? Color(0xff2F95FB)
                                                            : Color(
                                                                0xff000000), //设置字体颜色
                                                        fontSize: CustomTheme
                                                            .fontSize14,
                                                        fontFamily: CustomTheme
                                                            .fontFamily //设置字体大小ß
                                                        )),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Container(
                                                  width: 16,
                                                  height: 2,
                                                  color:
                                                      this.ticketPage.value ==
                                                              "失效券"
                                                          ? Color(0xff2F95FB)
                                                          : Colors.white,
                                                )
                                              ],
                                            ),
                                          );
                                        }),
                                      )
                                    ]),
                                decoration: BoxDecoration(
                                  color: Colors.white, // 底色
                                  border: Border.all(
                                    color: const Color(0xfff0f0f0), //边框颜色
                                    width: 0.5, //边框宽度
                                  ), // 边色与边宽度
                                  borderRadius:
                                      BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                                ),
                              ),
                            ),
                      Obx(() {
                        return this.open.value == false
                            ? SizedBox()
                            : Container(
                                padding: EdgeInsets.only(
                                    left: (MediaQuery.of(context).size.width -
                                            73 * 4) /
                                        5,
                                    top: 10),
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                  color: Color(0xffffffff),
                                  // 底色
                                  border: Border.all(
                                    color: Color(0xffffffff), //边框颜色
                                    width: 0, //边框宽度
                                  ),
                                ),
                                height: this.open.value == true ? 104 : 0,
                                // color: Colors.white,
                                child: Wrap(
                                  runSpacing: 20,
                                  spacing: (MediaQuery.of(context).size.width -
                                          73 * 4) /
                                      5,
                                  direction: Axis.horizontal,
                                  alignment: WrapAlignment.start,
                                  runAlignment: WrapAlignment.start,
                                  children: layoutItemList(context),
                                ),
                              );
                      }),
                      dic["select"] != null && dic["select"] == "true"
                          ? SizedBox()
                          : Container(
                              decoration: BoxDecoration(
                                color: Color(0xff2F95FB),
                                // 底色
                                border: Border.all(
                                  color: Color(0xffffffff), //边框颜色
                                  width: 0, //边框宽度
                                ),
                              ),
                              height: 24,
                              // color: Colors.white,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("优惠顺序为优先满减券后再折扣券最后现金券",
                                      style: TextStyle(
                                          color: Colors.white, //设置字体颜色
                                          fontSize: CustomTheme.fontSize11,
                                          fontFamily:
                                              CustomTheme.fontFamily //设置字体大小ß
                                          ))
                                ],
                              ),
                            ),
                      Expanded(
                        child: Obx(() {
                          return EasyRefresh(
                            onRefresh: () async {
                              pageIndex = 1;
                              getDataFromService();
                            },
                            onLoad: () async {
                              pageIndex = pageIndex + 1;
                              getDataFromService();
                            },
                            child: ListView.separated(
                                physics: const NeverScrollableScrollPhysics(),
                                // padding: const EdgeInsets.only(left: 12, right: 12,top: 10),
                                itemCount:
                                    _couponListController.couponList.length,
                                separatorBuilder: (context, index) {
                                  return Container(
                                    // color: const Color(0xfff5f5f5),
                                    height: 0,
                                  );
                                },
                                itemBuilder: (context, index) {
                                  // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                                  // if (index == list.length - 1 && list.length < 100) {
                                  //   _getMoreData(index);
                                  // }

                                  return MemberCardListCellTap(context,
                                      index); //layoutCell(context,index);
                                }),
                          );
                        }),
                      ),
                      dic["select"] != null && dic["select"] == "true"
                          ? Container(
                              width: MediaQuery.of(context).size.width,
                              height: 48,
                              color: Colors.white,
                              padding: EdgeInsets.only(left: 16, right: 16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        '赠送',
                                        style: TextStyle(
                                            color: Color(0xff999999),
                                            fontSize: 12),
                                      ),
                                      Text(
                                        '¥',
                                        style: TextStyle(
                                            color: Color(0xff2F95FB),
                                            fontSize: 12),
                                      ),
                                      Obx(() {
                                        return Text(
                                          dic["select"] != null &&
                                                  dic["select"] == "true" &&
                                                  _couponListController
                                                          .selectedModel
                                                          .value !=
                                                      null &&
                                                  _couponListController
                                                          .selectedModel
                                                          .value
                                                          .rebatePriceYuan !=
                                                      null
                                              ? _couponListController
                                                  .selectedModel
                                                  .value
                                                  .rebatePriceYuan
                                                  .toString()
                                              : "0",
                                          style: TextStyle(
                                              color: Color(0xff2F95FB),
                                              fontSize: 16),
                                        );
                                      })
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Obx(() {
                                        return Text(
                                          (dic["select"] != null &&
                                                  dic["select"] == "true" &&
                                                  _couponListController
                                                          .selectedModel
                                                          .value !=
                                                      null &&
                                                  (_couponListController
                                                                  .selectedModel
                                                                  .value
                                                              as CouponList)
                                                          .id !=
                                                      null
                                              ? '已选1张券'
                                              : '已选0张券'),
                                          style: TextStyle(
                                              color: Color(0xffA0A0A0),
                                              fontSize: 11),
                                        );
                                      }),
                                      SizedBox(
                                        width: 8,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          if (tapOnSureButton != null) {
                                            tapOnSureButton(
                                                _couponListController
                                                    .selectedModel.value);
                                            Get.back<dynamic>();
                                          }
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: 100,
                                          height: 36,
                                          decoration: BoxDecoration(
                                            color: Color(0xff2F95FB),
                                            // 边色与边宽度
                                            borderRadius: BorderRadius.circular(
                                                18), // 圆角也可控件一边圆角大小
                                          ),
                                          child: Text(
                                            '确定',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12),
                                          ),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            )
                          : SizedBox()
                    ],
                  ),
          ));
  }

  List<Widget> layoutItemList(BuildContext context) {
    List<Widget> l = [];
    for (int i = 0; i < ScreenList.length; i++) {
      Widget c = ClipRRect(
          borderRadius: BorderRadius.circular(24.0), //弧度
          child: GestureDetector(
            onTap: () {
              // searchAction=true;
              // searchStr("666666");
              this.open(false);
              this.ScreenItem(ScreenList[i]);
            },
            child: Container(
              // padding: EdgeInsets.only(top: 2),
              width: 73, height: 28, alignment: Alignment.center,
              color: Color(0xfff0f0f0),
              child: DSText(
                  data: ScreenList[i],
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(color: Color(0xff27292B), fontSize: 12),
                  textAlign: TextAlign.center),
            ),
          ));
      l.add(c);
    }
    return l;
  }

  // 列表项
  Widget MemberCardListCellTap(BuildContext context, int index) {
    // dic["id"]==_couponListController.couponList[index].id?selectedModel(_couponListController.couponList[index]):selectedModel(CouponList());
    return GestureDetector(
      onTap: () {
        // Get.toNamed<dynamic>(MemberCardManagerKeys.recordDetailsPage,parameters:{"title":(dic["title"] as String)});
      },
      child: Obx(() {
        return MyTicketCell(
          cellStatus: 1,
          onTapItem: (dynamic v) {
            this.openIndex(v as int);
            if (_couponListController.couponListRulesShowOrNotArr.length > 0) {
              List<bool> temp = [];
              temp.addAll(
                  _couponListController.couponListRulesShowOrNotArr.value);
              temp.fillRange(v, v + 1,
                  !_couponListController.couponListRulesShowOrNotArr[v]);
              _couponListController.couponListRulesShowOrNotArr.clear();
              _couponListController.couponListRulesShowOrNotArr.addAll(temp);
            }
          },
          selected: dic["select"] != null && dic["select"] == "true"
              ? ((_couponListController.selectedModel.value == null ||
                      _couponListController.selectedModel.value.id == null)
                  ? false
                  : (_couponListController.selectedModel.value.id ==
                          _couponListController.couponList[index].id)
                      ? true
                      : false)
              : false,
          index: index,
          couponListModel: _couponListController.couponList[index],
          cellHeight:
              _couponListController.couponListRulesShowOrNotArr.value[index] ==
                      true
                  ? 248
                  : 148,
          selectType:
              dic["select"] != null && dic["select"] == "true" ? true : false,
          useCouponAction: (dynamic m) {
            _couponListController.selectedModel(m as CouponList);
          },
          selectCouponAction: (dynamic m) {
            _couponListController.selectedModel(m as CouponList);
          },
        );
      }),
    );
  }
}
