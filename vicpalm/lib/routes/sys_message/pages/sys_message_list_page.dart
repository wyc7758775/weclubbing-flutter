import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/pages/member_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/controller/sys_message_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/pages/sys_message_list_cell.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';

import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/datetime_picker/datetime_picker.dart';
import 'package:weclubbing_design/widgets/loader/loader.dart';
import 'package:weclubbing_design/widgets/popover/popover.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';

export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

@GetXRouteGetPage(
    name: SysMessagePageKeys.sysMsglistPage, binding: SysMessageListPageBinding)
class SysMessageListPage extends GetView<dynamic>
    with WidgetsBindingObserver, UserService {
  final startTime = (DateTime(2017, 1, 1).format(format: "yyyy-MM-dd") +
          " 00:00:00" as String)
      .obs;
  final endtTime =
      (DateTime.now().format(format: "yyyy-MM-dd") + " 23:59:59" as String).obs;
  int pageIndex = 1;

  final typeList = <Map<String, Object>>[
    {"title": "全部消息"},
    {
      "title": "订单消息",
      "children": [
        {"title": "全部"},
        {"title": "收到的打赏"},
        {"title": "给TA打赏"}
      ]
    },
    {"title": "打赏消息"},
    {"title": "企业消息"},
    {
      "title": "名片消息",
      "children": [
        {"title": "全部"},
        {"title": "全民赚佣"},
        {"title": "合伙人提成"},
        {"title": "推广收益"}
      ]
    },
    {"title": "货源消息"},
    {"title": "商品消息"},
    {"title": "代理消息"},
    {"title": "其它消息"},
  ];

  /// 类型索引
  final typeIndex = 0.obs;

  /// 二级类型索引
  final secondTypeIndex = 0.obs;
  final typeList2 = <Map<String, Object>>[
    {"title": "不限身份"},
    {
      "title": "共享合伙人",
      "children": [
        {"title": "全部"},
        {"title": "收到的打赏"},
        {"title": "给TA打赏"}
      ]
    },
    {"title": "事业合伙人"},
    {"title": "企业商家"},
    {
      "title": "品牌旗舰店",
      "children": [
        {"title": "全部"},
        {"title": "全民赚佣"},
        {"title": "合伙人提成"},
        {"title": "推广收益"}
      ]
    },
    {"title": "旗舰智控店"},
    {"title": "智控分店"},
  ];

  /// 类型索引
  final typeIndex2 = 0.obs;

  /// 二级类型索引
  final secondTypeIndex2 = 0.obs;

  /// 设置控制器
  final _sysMessageListController = Get.find<SysMessageListController>();
  @override
  Widget build(BuildContext context) {
    // _sysMessageListController.msgListAction(index: "1", limit: "20", permission: "0");
    getDataFromService();
    return GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Container(
            // decoration: BoxDecoration(
            //   color: Colors.white,
            //   image: DecorationImage(
            //     alignment: Alignment.topCenter,
            //     image: AssetImage('assets/images/bg.png'),
            //     fit: BoxFit.fitWidth,
            //   ),
            // ),
            child: Scaffold(
                backgroundColor: Color(0xfff0f0f0),
                appBar: AppBar(
                  leading: new IconButton(
                    icon: new Icon(
                      Icons.arrow_back_ios,
                      color: Colors.black,
                    ),
                    onPressed: () => {Navigator.of(context).pop('刷新')},
                  ),
                  elevation: 0,
                  backgroundColor: Colors.white,
                  centerTitle: true,
                  title: const Text(
                    "系统通知",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  actions: [
                    GestureDetector(
                      onTap: () {
                        Get.toNamed<dynamic>(
                            SysMessagePageKeys.sysMsgSettinglistPage);
                      },
                      child: Container(
                          width: 40,
                          alignment: Alignment.center,
                          // color:Colors.red ,
                          child: Container(
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.settings,
                              size: 20,
                              color: Colors.grey,
                            ),
                            width: 40,
                            height: 40,
                            // padding: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                              color: Colors.white, // 底色
                              border: Border.all(
                                color: const Color(0xffffffff), //边框颜色
                                width: 0.5, //边框宽度
                              ), // 边色与边宽度
                              borderRadius:
                                  BorderRadius.circular(30), // 圆角也可控件一边圆角大小
                            ),
                          )),
                    ),
                    DSPopoverButton(
                      // maskColor: Colors.white,
                      buttonThemeData: DSButtonThemeData(
                          buttonNormalTypeBackgroundColor: Colors.white),
                      popoverBuilder: (context) {
                        void onPress() {}

                        return Container(
                          decoration: BoxDecoration(
                              color: Color(0xffffffff),
                              // 底色
                              border: Border.all(
                                color: const Color(0xfffffffff), //边框颜色
                                width: 0.5, //边框宽度
                              ),
                              // 边色与边宽度
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0xfffffffff), //阴影颜色
                                  blurRadius: 2, //阴影范围
                                  spreadRadius: 12, //阴影浓度
                                ),
                              ]),
                          child: DSPopoverActions(
                            children: <Widget>[
                              DSPopoverAction(
                                // icon: Icons.add,
                                buttonThemeData: DSButtonThemeData(
                                    buttonNormalTypeBackgroundColor:
                                        Colors.white),
                                text: '删除当前界面信息',
                                textStyle: TextStyle(
                                    fontSize: 11.0, color: Color(0xff37424D)),
                                onPress: () {
                                  // orderValue("amount");
                                  // pageIndex = 1;
                                  _sysMessageListController.deleteMsgAction(
                                      ids: _sysMessageListController
                                          .sysMsgArray[0].id
                                          .toString(),
                                      block: (dynamic v) {
                                        getDataFromService();
                                      });
                                },
                              ),
                              DSPopoverAction(
                                // icon: Icons.edit,
                                buttonThemeData: DSButtonThemeData(
                                    buttonNormalTypeBackgroundColor:
                                        Colors.white),
                                text: '一键删除全部页面',
                                textStyle: TextStyle(
                                    fontSize: 11.0, color: Color(0xff37424D)),
                                onPress: () {
                                  _sysMessageListController.deleteMsgAction(
                                      block: (dynamic v) {
                                    getDataFromService();
                                  });
                                },
                              )
                            ],
                          ),
                        );
                      },
                      child:
                          // Obx(() {
                          //   return
                          Text("删除")
                      //   ;
                      // })
                      ,
                      popoverBoxShadow: [
                        BoxShadow(
                          color: Color(0xfff0f0f0), //阴影颜色
                          blurRadius: 2, //阴影范围
                          spreadRadius: 2, //阴影浓度
                        )
                      ],
                      // builder: (context, v) {
                      //   return Container(
                      //     child: Text("删除"),
                      //   );
                      // },
                    ),
                  ],
                ),
                body: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 16, right: 16),
                      color: Colors.white,
                      height: 40,
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              color: Colors.white,
                              width: 90,
                              child: Stack(
                                alignment: AlignmentDirectional.centerStart,
                                children: [
                                  DSDropdownMenuTheme.merge(
                                    data: DSDropdownMenuThemeData(
                                        dropdownMenuBackgroundColor:
                                            Colors.transparent),
                                    child: DSDropdownMenuButton(
                                      dropdownMenuBuilder:
                                          (BuildContext context,
                                              Future<void> Function() action) {
                                        return Container(
                                          height: 413 - 15 - 30,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                const BorderRadius.only(
                                                    bottomRight:
                                                        Radius.circular(12),
                                                    bottomLeft:
                                                        Radius.circular(12)),
                                            color: Colors.white,
                                          ),
                                          // padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0,),
                                          // padding: const EdgeInsets.only(left: 12,right: 12),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(
                                                height: 11,
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 0,
                                                ),
                                                child: Text(
                                                  "消息分类",
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      color: Color(0xff27292B)),
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 16,
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 0,
                                                ),
                                                child: Obx(() {
                                                  return Wrap(
                                                    spacing: 16,
                                                    runSpacing: 16,
                                                    children: typeList
                                                        .asMap()
                                                        .keys
                                                        .map((index) {
                                                      return DSTagTheme(
                                                        data: DSTagThemeData(
                                                            minWidth: 72,
                                                            padding:
                                                                const EdgeInsets
                                                                        .symmetric(
                                                                    horizontal:
                                                                        12,
                                                                    vertical:
                                                                        6),
                                                            color: typeIndex
                                                                        .value ==
                                                                    index
                                                                ? DSColors
                                                                    .primaryColor
                                                                    .withOpacity(
                                                                        0.15)
                                                                : DSColors
                                                                    .color_F8,
                                                            titleStyle: TextStyle(
                                                                fontSize: 12,
                                                                color: typeIndex
                                                                            .value ==
                                                                        index
                                                                    ? DSColors
                                                                        .primaryColor
                                                                    : DSColors
                                                                        .black6)),
                                                        child: DSTag(
                                                          title: typeList[index]
                                                                  ["title"]!
                                                              .toString(),
                                                          click: () {
                                                            typeIndex(index);
                                                            secondTypeIndex(0);
                                                            // action();
                                                            // getData(isRefresh: true);
                                                            // listController.callRefresh();
                                                          },
                                                        ),
                                                      );
                                                    }).toList(),
                                                  );
                                                }),
                                              ),
                                              SizedBox(
                                                height: 24,
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 0,
                                                ),
                                                child: Text(
                                                  "权限身份",
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      color: Color(0xff27292B)),
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 16,
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 0,
                                                ),
                                                child: Obx(() {
                                                  return Wrap(
                                                    spacing: 10,
                                                    runSpacing: 16,
                                                    children: typeList2
                                                        .asMap()
                                                        .keys
                                                        .map((index) {
                                                      return DSTagTheme(
                                                        data: DSTagThemeData(
                                                            minWidth: 72,
                                                            padding:
                                                                const EdgeInsets
                                                                        .symmetric(
                                                                    horizontal:
                                                                        12,
                                                                    vertical:
                                                                        6),
                                                            color: typeIndex2
                                                                        .value ==
                                                                    index
                                                                ? DSColors
                                                                    .primaryColor
                                                                    .withOpacity(
                                                                        0.15)
                                                                : DSColors
                                                                    .color_F8,
                                                            titleStyle: TextStyle(
                                                                fontSize: 12,
                                                                color: typeIndex2
                                                                            .value ==
                                                                        index
                                                                    ? DSColors
                                                                        .primaryColor
                                                                    : DSColors
                                                                        .black6)),
                                                        child: DSTag(
                                                          title:
                                                              typeList2[index]
                                                                      ["title"]!
                                                                  .toString(),
                                                          click: () {
                                                            typeIndex2(index);
                                                            secondTypeIndex2(0);
                                                            // action();
                                                            // getData(isRefresh: true);
                                                            // listController.callRefresh();
                                                          },
                                                        ),
                                                      );
                                                    }).toList(),
                                                  );
                                                }),
                                              ),
                                              SizedBox(
                                                height: 24,
                                              ),
                                              Container(
                                                // color: Colors.white,
                                                height: 44,
                                                child: Row(
                                                  // mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        typeIndex(0);
                                                        secondTypeIndex(0);
                                                        typeIndex2(0);
                                                        secondTypeIndex2(0);
                                                        action();
                                                      },
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width /
                                                            2,
                                                        child: Text(
                                                          "重置",
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              color: Color(
                                                                  0xff27292B)),
                                                        ),
                                                      ),
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        getDataFromService();
                                                        action();
                                                      },
                                                      child: Container(
                                                          alignment:
                                                              Alignment.center,
                                                          width: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .width /
                                                              2,
                                                          child: Text(
                                                            "完成",
                                                            style: TextStyle(
                                                                fontSize: 14,
                                                                color: Color(
                                                                    0xff27292B)),
                                                          ),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xff2e6def),
                                                            borderRadius:
                                                                BorderRadius.only(
                                                                    bottomRight:
                                                                        Radius.circular(
                                                                            10.0)), //
                                                          )),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                      activeBuilder: (BuildContext context,
                                          DSOverlayFutureFunc action) {
                                        return DSTouchable(
                                          onPress: action,
                                          child: Container(
                                            // width: 150,

                                            height: 41,
                                            decoration: BoxDecoration(
                                              border: Border(
                                                  bottom: BorderSide(
                                                      color:
                                                          DSColors.color_EE)),
                                              // color: Colors.red,
                                            ),
                                            // padding: const EdgeInsets.symmetric(horizontal: 12),
                                            child: Row(
                                              children: [
                                                // Obx(() {
                                                //   return
                                                Container(
                                                  margin: const EdgeInsets.only(
                                                      right: 13),
                                                  child: Text(
                                                    "消息筛选",
                                                    //typeList[typeIndex.value]["title"].toString(),
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff27292B),
                                                        fontSize: 14),
                                                  ),
                                                )
                                                //   ;
                                                // })
                                                ,
                                                Icon(
                                                  Icons.arrow_drop_up,
                                                  size: 20,
                                                  color: Color(0xff27292B),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      builder: (BuildContext context,
                                          Future<void> Function() action) {
                                        return DSTouchable(
                                          onPress: action,
                                          child: Container(
                                            // width: 150,
                                            height: 41,
                                            decoration: BoxDecoration(
                                              border: Border(
                                                  bottom: BorderSide(
                                                      color:
                                                          DSColors.color_EE)),
                                              // color: Colors.red,
                                            ),
                                            // padding: const EdgeInsets.symmetric(horizontal: 12),
                                            child: Row(
                                              children: [
                                                // Obx(() {
                                                //   return
                                                Container(
                                                  margin: const EdgeInsets.only(
                                                      right: 13),
                                                  child: Text(
                                                    "消息筛选",
                                                    //typeList[typeIndex.value]["title"].toString(),
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff27292B),
                                                        fontSize: 14),
                                                  ),
                                                )
                                                //   ;
                                                // })
                                                ,
                                                Icon(
                                                  Icons.arrow_drop_down,
                                                  size: 20,
                                                  color: Color(0xff27292B),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  // Positioned(
                                  //     right: 10,
                                  //     child: Icon(
                                  //       Icons.arrow_drop_down,
                                  //       color: Colors.grey,
                                  //     )),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 10, right: 10),
                              height: 24,
                              child: Row(children: [
                                // Image.asset('assets/images/icon_search.png',
                                //     width: 12, height: 12),
                                // SizedBox(
                                //   width: 10,
                                // ),
                                GestureDetector(
                                  child: Obx(() {
                                    return Container(
                                      constraints: BoxConstraints(
                                        maxWidth: 80,
                                      ),
                                      child: Text(
                                        startTime.substring(0, 10),
                                        style: TextStyle(
                                            color: Color(0xff858C96),
                                            fontSize: 12),
                                      ),
                                    );
                                  }),
                                  onTap: () {
                                    DSDatetimePicker.show(
                                        visibleItemCount: 6,
                                        type: DSDatetimePickerType.date,
                                        onConfirm: (str) {
                                          // String dateString = DateFormat("yyyy-MM-dd").format(str).toString()+" 00:00:00";
                                          String dateString =
                                              str.format(format: "yyyy-MM-dd") +
                                                  " 00:00:00";
                                          startTime(dateString);
                                          print("startTime" +
                                              startTime.toString());
                                          pageIndex = 1;
                                          getDataFromService();
                                        });
                                  },
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                GestureDetector(
                                  child: Text(
                                    "至",
                                    style: TextStyle(
                                        color: Color(0xff858C96), fontSize: 12),
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                GestureDetector(
                                  child: Obx(() {
                                    return Container(
                                      constraints: BoxConstraints(
                                        maxWidth: 80,
                                      ),
                                      child: Text(
                                        endtTime.substring(0, 10),
                                        //"2021-01-01",
                                        style: TextStyle(
                                            color: Color(0xff858C96),
                                            fontSize: 12),
                                      ),
                                    );
                                  }),
                                  onTap: () {
                                    DSDatetimePicker.show(
                                        visibleItemCount: 6,
                                        type: DSDatetimePickerType.date,
                                        onConfirm: (str) {
                                          //

                                          //引入import 'package:intl/intl.dart';
                                          // DateTime date = DateTime(2020, 9, 1);
                                          // String dateString = DateFormat("yyyy-MM-dd").format(date).toString();
                                          // print(dateString);//2020-09-01
                                          //
                                          // DateTime date = DateTime.now();
                                          // String dateString = DateFormat("yyyy-MM-dd HH:mm:ss").format(date).toString();
                                          // print(dateString);

                                          // String _time = "2020-8-15  16:00:00.00000";//注意格式否则在DateTime.parse()时会报错
                                          // var _strtimes = DateTime.parse(_time );//首先先将字符串格式的时间转为DateTime类型，因为millisecondsSinceEpoch方法转换要求为该格式
                                          // var _intendtime = _strtimes .millisecondsSinceEpoch;//方法一
                                          // var _intendtime =  DateTime.fromMillisecondsSinceEpoch(_strtimes );//方法二

                                          // String dateString = DateFormat("yyyy-MM-dd").format(str).toString()+" 23:59:59";
                                          String dateString =
                                              str.format(format: "yyyy-MM-dd") +
                                                  " 23:59:59";
                                          endtTime(dateString);
                                          print("endtTime" +
                                              endtTime.toString());
                                          pageIndex = 1;
                                          getDataFromService();
                                        });
                                  },
                                ),
                              ]),
                              decoration: BoxDecoration(
                                color: Colors.white, // 底色
                                border: Border.all(
                                  color: const Color(0xfff0f0f0), //边框颜色
                                  width: 0.5, //边框宽度
                                ), // 边色与边宽度
                                borderRadius:
                                    BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                                //borderRadius: BorderRadius.only(
                                //  topRight: Radius.circular(10),
                                // bottomRight: Radius.circular(10)) //单独加某一边圆角
                                // boxShadow: const [
                                //   BoxShadow(
                                //     color: Color(0xfff0f0f0), //阴影颜色
                                //     blurRadius: 2, //阴影范围
                                //     spreadRadius: 12, //阴影浓度
                                //   ),
                                // ]
                              ),
                            ),
                            // Container(
                            //   width: 60,
                            //   child: GestureDetector(
                            //     onTap: () {
                            //       showDialog<Null>(
                            //         context: context,
                            //         builder: (BuildContext context) {
                            //           return new SimpleDialog(
                            //             title: Container(
                            //                 width:
                            //                     MediaQuery.of(context).size.width,
                            //                 alignment: Alignment.center,
                            //                 child: new Text('选择时间')),
                            //             children: <Widget>[
                            //               Container(
                            //                 height: 60,
                            //                 child: Row(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment.spaceAround,
                            //                   children: [
                            //                     new SimpleDialogOption(
                            //                       child: new Text('起始日期',
                            //                           style:
                            //                               TextStyle(fontSize: 14)),
                            //                       onPressed: () {
                            //                         Navigator.of(context).pop();
                            //                       },
                            //                     ),
                            //                     new Text(
                            //                       '至',
                            //                       style: TextStyle(fontSize: 12),
                            //                     ),
                            //                     new SimpleDialogOption(
                            //                       child: new Text('结束日期',
                            //                           style: TextStyle(
                            //                               fontSize: 14,
                            //                               color: Colors.blue)),
                            //                       onPressed: () {
                            //                         Navigator.of(context).pop();
                            //                       },
                            //                     ),
                            //                   ],
                            //                 ),
                            //               ),
                            //               Container(
                            //                 height: 1,
                            //                 color: Colors.grey,
                            //               ),
                            //               SizedBox(
                            //                 height: 10,
                            //               ),
                            //               Container(
                            //                 color: Colors.white,
                            //                 height: 40,
                            //                 child: Row(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment.spaceAround,
                            //                   children: [
                            //                     new SimpleDialogOption(
                            //                       child: new Text('取消',
                            //                           style:
                            //                               TextStyle(fontSize: 14)),
                            //                       onPressed: () {
                            //                         Navigator.of(context).pop();
                            //                       },
                            //                     ),
                            //                     Container(
                            //                       height: 40,
                            //                       width: 1,
                            //                       color: Colors.grey,
                            //                     ),
                            //                     new SimpleDialogOption(
                            //                       child: new Text('确定',
                            //                           style: TextStyle(
                            //                               fontSize: 14,
                            //                               color: Colors.blue)),
                            //                       onPressed: () {
                            //                         Navigator.of(context).pop();
                            //                       },
                            //                     ),
                            //                   ],
                            //                 ),
                            //               )
                            //             ],
                            //           );
                            //         },
                            //       ).then((val) {
                            //         print(val);
                            //       });
                            //     },
                            //     child: Container(
                            //       color: Colors.white,
                            //       child: new Text(
                            //         '|管理',
                            //         style: TextStyle(fontSize: 10),
                            //       ),
                            //     ),
                            //   ),
                            // )
                          ]),
                    ),
                    Obx(() {
                      return Expanded(
                        child: EasyRefresh(
                          onRefresh: () async {
                            pageIndex = 1;
                            getDataFromService();
                          },
                          onLoad: () async {
                            pageIndex = pageIndex + 1;
                            getDataFromService();
                          },
                          child: ListView.separated(
                              padding: const EdgeInsets.only(
                                  left: 12, right: 12, top: 10),
                              itemCount:
                                  _sysMessageListController.sysMsgArray.length,
                              separatorBuilder: (context, index) {
                                return Container(
                                  // color: const Color(0xfff5f5f5),
                                  height: 10,
                                );
                              },
                              itemBuilder: (context, index) {
                                // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                                // if (index == list.length - 1 && list.length < 100) {
                                //   _getMoreData(index);
                                // }

                                return GestureDetector(
                                  onTap: () {
//                        Get.toNamed<dynamic>(BusinessTeamManagerPageKeys.businessTeamManager);
//                             Get.toNamed<dynamic>(
                                    // MemberCardManagerKeys.memberCardDetailsManager,
                                    // arguments: _memberCardListController
                                    //     .memberCardList[index]);
                                  },
                                  child: SysMessageListCell(
                                    cell_index: index,
                                    model: _sysMessageListController
                                                .sysMsgArray.length >
                                            0
                                        ? _sysMessageListController
                                            .sysMsgArray[index]
                                        : null,
                                  ),
                                ); //layoutCell(context,index);
                              }),
                        ),
                      );
                    })
                  ],
                ))));
  }

  void getDataFromService() {
    String _time = startTime.value; //注意格式否则在DateTime.parse()时会报错
    var _strtimes = DateTime.parse(
        _time); //首先先将字符串格式的时间转为DateTime类型，因为millisecondsSinceEpoch方法转换要求为该格式
    var _intendtime = _strtimes.millisecondsSinceEpoch; //方法一
    String _time2 = endtTime.value; //注意格式否则在DateTime.parse()时会报错
    var _strtimes2 = DateTime.parse(
        _time2); //首先先将字符串格式的时间转为DateTime类型，因为millisecondsSinceEpoch方法转换要求为该格式
    var _intendtime2 = _strtimes2.millisecondsSinceEpoch;
    // var _intendtime =  DateTime.fromMillisecondsSinceEpoch(_strtimes );

    // _sysMessageListController.msgListAction(index: pageIndex.toString(), limit: "20", permission: "0",startDT: startTime.value,endDT: endtTime.value,types: "",roles: "",mainStoreCode: "");
    _sysMessageListController.msgListAction(
        index: pageIndex.toString(),
        limit: "20",
        permission: "0",
        startDT: _intendtime,
        endDT: _intendtime2);
  }
}
