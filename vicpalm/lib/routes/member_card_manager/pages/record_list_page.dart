import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/record_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/recore_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/balance_record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_list_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/record_list_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/pages/subbranch_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';

import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/datetime_picker/datetime_picker.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/record_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

@GetXRouteGetPage(
    name: MemberCardManagerKeys.recordListPage, binding: RecordListPageBinding)
class RecordListPage extends GetView<dynamic>
    with WidgetsBindingObserver, UserService {
  // const RecordListPage({Key? key}) : super(key: key);
  final startTime = (DateTime(2017, 1, 1).format(format: "yyyy-MM-dd") +
          " 00:00:00" as String)
      .obs;
  final open = false.obs;
  var ScreenList = ['全部', '预充值', '购买支付', '签到', "手动调整"];
  final ScreenItem = "全部".obs;
  final endtTime =
      (DateTime.now().format(format: "yyyy-MM-dd") + " 23:59:59" as String).obs;
  Map<String, dynamic> dic = Get.parameters;

  /// 设置控制器
  final _recordListController = Get.find<RecordListController>();
  int pageIndex = 1;

  @override
  Widget build(BuildContext context) {
    getDataFromService();
    // _recordListController.getRecordListAction(userCode: userInfo.code.toString(),index: 1,limit: 20,filter: "",storeCode: "",type: "growth",operation: "add",requestType: "client");

    return Container(
        // decoration: BoxDecoration(
        //   color: Colors.white,
        //   image: DecorationImage(
        //     alignment: Alignment.topCenter,
        //     image: AssetImage('assets/images/bg.png'),
        //     fit: BoxFit.fitWidth,
        //   ),
        // ),

        child: Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      // backgroundColor: Colors.transparent,
      appBar:
          // AppBar(
          //   elevation: 0,
          //   backgroundColor: Colors.white,
          //   centerTitle: true,
          //   title: Text(
          //     (dic["title"] as String)+"记录",
          //     style: TextStyle(
          //       color: Colors.black,
          //       fontSize: 16,
          //     ),
          //   ),
          DSNavBar(
              title: Text(
                  (dic["title"] as String) == "积分"
                      ? "积分查询"
                      : (dic["title"] as String) + "记录",
                  style: TextStyle(
                      color: CustomTheme.naviBarTitleColor, //设置字体颜色
                      fontSize: CustomTheme.fontSize18,
                      fontFamily: CustomTheme.fontFamily //设置字体大小ß
                      ))),

      body:
          // Expanded(
          //
          //   child:
          Column(
        children: [
          (dic["title"] as String) == "预充值"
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
                      Icon(
                        Icons.notifications,
                        size: 14.0,
                        color: Colors.white,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                          (dic["title"] as String) == "积分"
                              ? "当您购买商品或参与商家活动即可获得相应的积分"
                              : "当您进行预充值或消费即可获得相应的成长值",
                          style: TextStyle(
                              color: Colors.white, //设置字体颜色
                              fontSize: CustomTheme.fontSize11,
                              fontFamily: CustomTheme.fontFamily //设置字体大小ß
                              ))
                    ],
                  ),
                ),
          Container(
            decoration: BoxDecoration(
              color: Color(0xffF6F6F6),
              // 底色
              // border: Border.all(
              //   color: Color(0xffffffff), //边框颜色
              //   width: 0, //边框宽度
              // ),
              // 边色与边宽度
              // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
              // borderRadius: BorderRadius.only(
              //     topRight: Radius.circular(10),
              //     topLeft: Radius.circular(10)),
              // //单独加某一边圆角
              // boxShadow: const [
              //   BoxShadow(
              //     color: Color(0xfff6f6f6), //阴影颜色
              //     blurRadius: 0, //阴影范围
              //     spreadRadius: 0, //阴影浓度
              //   ),
              // ]
            ),
            height: 36,
            // color: Colors.white,
            child: Container(
              padding: EdgeInsets.only(left: 12, right: 12),
              height: 24,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      child: Obx(() {
                        return Container(
                          constraints: BoxConstraints(
                            maxWidth: 80,
                          ),
                          child: Row(
                            children: [
                              DSText(
                                data: startTime.substring(0, 7),
                                style: TextStyle(
                                    color: Color(0xff37424D), fontSize: 12),
                              ),
                              Icon(
                                Icons.arrow_drop_down,
                                color: Color(0xff37424D),
                                size: 20.0,
                              )
                            ],
                          ),
                        );
                      }),
                      onTap: () {
                        this.open(false);
                        DSDatetimePicker.show(
                            visibleItemCount: 6,
                            type: DSDatetimePickerType.date,
                            onConfirm: (str) {
                              // String dateString = DateFormat("yyyy-MM-dd").format(str).toString()+" 00:00:00";
                              String dateString =
                                  str.format(format: "yyyy-MM-dd") +
                                      " 00:00:00";
                              startTime(dateString);
                              print("startTime" + startTime.toString());
                            });
                      },
                    ),
                    GestureDetector(
                      onTap: () {
                        this.open(!this.open.value);
                      },
                      child: Container(
                        // color: Colors.red,
                        child: Row(
                          children: [
                            Obx(() {
                              return Text(this.ScreenItem.value,
                                  style: TextStyle(
                                      color: Color(0xff37424D), //设置字体颜色
                                      fontSize: CustomTheme.fontSize12,
                                      fontFamily:
                                          CustomTheme.fontFamily //设置字体大小ß
                                      ));
                            }),
                            Icon(
                              Icons.arrow_drop_down,
                              color: Color(0xff37424D),
                              size: 20.0,
                            )
                          ],
                        ),
                      ),
                    )
                  ]),
              decoration: BoxDecoration(
                color: Color(0xfff6f6f6), // 底色
              ),
            ),
          ),
          Obx(() {
            return this.open.value == false
                ? SizedBox()
                : Container(
                    padding: EdgeInsets.only(
                        left: (MediaQuery.of(context).size.width - 73 * 4) / 5,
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
                      spacing: (MediaQuery.of(context).size.width - 73 * 4) / 5,
                      direction: Axis.horizontal,
                      alignment: WrapAlignment.start,
                      runAlignment: WrapAlignment.start,
                      children: layoutItemList(context),
                    ),
                  );
          }),
          Expanded(child: Obx(() {
            int j = 0;
            return EasyRefresh(
              onRefresh: () async {
                pageIndex = 1;
                getDataFromService();
                _recordListController.recordListLength(
                    _recordListController.recordListLength.value + 1);
              },
              onLoad: () async {
                pageIndex = pageIndex + 1;
                getDataFromService();
              },
              child: CustomScrollView(
                // physics: const NeverScrollableScrollPhysics(),
                slivers: <Widget>[
                  for (int i = 0;
                      i <
                          ((dic["title"] as String) == "预充值"
                              ? _recordListController.balanceRecordList.length
                              : _recordListController.recordList.length);
                      i++)
                    SliverToBoxAdapter(
                      child: Container(
                        height: (i > 0 ||
                                (i == 0 && (dic["title"] as String) == "预充值"))
                            ? (36 +
                                (_recordListController
                                            .balanceRecordList.length >
                                        0
                                    ? _recordListController.balanceRecordList[i]
                                            .value!.length *
                                        57
                                    : 0))
                            : (_recordListController.recordList.length > 0
                                ? _recordListController
                                        .recordList[i].value!.length *
                                    57
                                : 0),
                        decoration: BoxDecoration(
                            color: Colors.yellow,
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
                                color: Color(0xfff0f0f0), //阴影颜色
                                blurRadius: 0, //阴影范围
                                spreadRadius: 0, //阴影浓度
                              ),
                            ]),

                        // color: Colors.white,
                        child: Column(
                          children: [
                            (i > 0 ||
                                    (i == 0 &&
                                        (dic["title"] as String) == "预充值"))
                                ? Container(
                                    height: 36,
                                    child: Container(
                                      padding:
                                          EdgeInsets.only(left: 12, right: 12),
                                      height: 24,
                                      child: Row(
                                          mainAxisAlignment:
                                              (dic["title"] as String) == "预充值"
                                                  ? MainAxisAlignment.start
                                                  : MainAxisAlignment
                                                      .spaceBetween,
                                          children: [
                                            (i == 0 &&
                                                    (dic["title"] as String) ==
                                                        "预充值")
                                                ? SizedBox()
                                                : Obx(() {
                                                    return Container(
                                                      constraints:
                                                          BoxConstraints(
                                                        maxWidth: 80,
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          DSText(
                                                            data: _recordListController
                                                                        .recordList
                                                                        .length >
                                                                    0
                                                                ? _recordListController
                                                                    .recordList[
                                                                        i]
                                                                    .keyName
                                                                : "",
                                                            style: TextStyle(
                                                                color: Color(
                                                                    0xff37424D),
                                                                fontSize: 12),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }),
                                            (dic["title"] as String) == "预充值"
                                                ? Obx(() {
                                                    return Container(
                                                      constraints:
                                                          BoxConstraints(
                                                        maxWidth: 80,
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          DSText(
                                                            data: _recordListController
                                                                        .balanceRecordList
                                                                        .length >
                                                                    0
                                                                ? _recordListController
                                                                    .balanceRecordList[
                                                                        i]
                                                                    .keyName
                                                                : "",
                                                            textAlign:
                                                                TextAlign.left,
                                                            style: TextStyle(
                                                                color: Color(
                                                                    0xffA0A0A0),
                                                                fontSize: 11),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  })
                                                : SizedBox(),
                                          ]),
                                      decoration: BoxDecoration(
                                        color: Color(0xfff6f6f6), // 底色
                                      ),
                                    ),
                                  )
                                : SizedBox(),
                            Expanded(
                              child: ListView.separated(
                                  physics: const NeverScrollableScrollPhysics(),
                                  // padding: const EdgeInsets.only(left: 12, right: 12,top: 10),
                                  itemCount: ((dic["title"] as String) == "预充值"
                                      ? (_recordListController
                                                  .balanceRecordList.length >
                                              0
                                          ? _recordListController
                                              .balanceRecordList[i]
                                              .value!
                                              .length
                                          : 0)
                                      : (_recordListController
                                                  .recordList.length >
                                              0
                                          ? _recordListController
                                              .recordList[i].value!.length
                                          : 0)),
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

                                    return GestureDetector(
                                      onTap: () {
                                        Get.toNamed<dynamic>(
                                            MemberCardManagerKeys
                                                .recordDetailsPage,
                                            parameters: {
                                              "title": (dic["title"] as String)
                                            });
                                      },
                                      child: MemberCardListCellTap(
                                          context, i, index),
                                    ); //layoutCell(context,index);
                                  }),
                            )
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
          }))
        ],
      ),
      // )
    ));
  }

  void getDataFromService() {
    (dic["title"] as String) == "预充值"
        ? _recordListController.getMerchantMemberBalanceAction(
            userCode: "180713115022", //userInfo.code.toString(),
            merchantCode: "6", //userInfo.merchantCode.toString(),
            index: pageIndex,
            limit: 20)
        : _recordListController.getRecordListAction(
            userCode: "180713115022", //userInfo.code.toString(),
            index: pageIndex,
            limit: 20,
            storeCode: "6",
            //(dic["storeCode"] as String),
            type: (dic["title"] as String) == "积分" ? "integral" : "growth",
            //"growth",//integral
            operation: "add",
            requestType: "client",
            startTime: "2021-01-01",
            endTime: "2021-09-02");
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
              width: 73,
              height: 28,
              alignment: Alignment.center,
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
  Widget MemberCardListCellTap(BuildContext context, int section, int index) {
    return GestureDetector(
      onTap: () {
        Get.toNamed<dynamic>(MemberCardManagerKeys.recordDetailsPage,
            parameters: {"title": (dic["title"] as String)},
            arguments: _recordListController.recordList.length >= section &&
                    _recordListController.recordList[section].value!.length > 0
                ? _recordListController.recordList[section].value![index]
                : RecordListHistoryPageForClientValue());
      },
      child: Obx(() {
        return RecordListCell(
          index: index,
          model: ((dic["title"] as String) == "预充值"
              ? (_recordListController.balanceRecordList.length >= section &&
                      _recordListController
                              .balanceRecordList[section].value!.length >
                          0
                  ? _recordListController
                      .balanceRecordList[section].value![index]
                  : BalanceRecordListListValue())
              : (_recordListController.recordList.length >= section &&
                      _recordListController.recordList[section].value!.length >
                          0
                  ? _recordListController.recordList[section].value![index]
                  : RecordListHistoryPageForClientValue())),
          balanceModel: (dic["title"] as String) == "预充值" ? true : false,
        );
      }),
    );
  }
}
