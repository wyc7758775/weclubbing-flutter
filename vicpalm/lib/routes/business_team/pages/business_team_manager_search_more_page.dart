import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_partner_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_partner_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/pages/business_team_manager_search_more_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
// import 'package:intl/intl.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_partner_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: BusinessTeamManagerPageKeys.businessTeamManagerSearchMore,
    binding: BusinessTeamPartnerListBindings)
class BusinessTeamManagerSearchMorePage extends GetView<dynamic> {
  /// 设置控制器
  final _businessTeamPartnerListController =
      Get.find<BusinessTeamPartnerListController>();
  int pageIndex = 1;
  final orderValue = "amount".obs;

  // final startTime = (DateFormat("yyyy-MM-dd").format(DateTime(2017, 1, 1)).toString()+" 00:00:00" as String).obs;
  // final endtTime = (DateFormat("yyyy-MM-dd").format(DateTime.now()).toString()+" 23:59:59" as String).obs;
  final startTime =
      (DateTime(2017, 1, 1).format(format: "yyyy-MM-dd").toString() +
              " 00:00:00" as String)
          .obs;
  final endtTime = (DateTime.now().format(format: "yyyy-MM-dd").toString() +
          " 23:59:59" as String)
      .obs;

// ///
//   List<String> list = [
//     '基本信息',
//     '密码修改',
//     '支付密码',
//     '认证中心',
//     '使用手册',
//     '隐私政策',
//     '清除缓存',
//     '版本说明',
//     '退出登录'
//   ];
  Map<String, dynamic> dic = Get.parameters;

  ///
  List<String> cellItemList = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',
  ];

  void _getMoreData(int index) {
    //   Future.delayed(Duration(milliseconds: 300)).then((e) {
    //     setState(() {
    //       /*往集合里添加10条数据*/
    //       indexs.addAll(List.generate(10, (i) {
    //         return index + i;
    //       }));
    //     });
    //   });
    // }
  }

  void tapAction(int index, BuildContext context) {
    // Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
    print(index);
    DSPopoverActions(
      children: <Widget>[
        DSPopoverAction(
          icon: Icons.add,
          text: '新增',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.edit,
          text: '修改',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.delete,
          text: '删除',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.add,
          text: '新增',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.edit,
          text: '修改',
          onPress: onPress,
        ),
        DSPopoverAction(
          icon: Icons.delete,
          text: '删除',
          onPress: onPress,
        ),
      ],
    );
    print(context);
  }

  void getDataFromService() {
    print("页面传值" + dic.toString());
    String merchantCode = "664726589724102245";
    if (dic.isNotEmpty && dic["merchantCode"] != null) {
      merchantCode = dic["merchantCode"] as String;
    }

    String userId = "20060";
    if (dic.isNotEmpty && dic["userId"] != null) {
      userId = dic["userId"] as String;
    }

    var startTimeData = DateTime.parse(startTime.value
        .toString()); //首先先将字符串格式的时间转为DateTime类型，因为millisecondsSinceEpoch方法转换要求为该格式
    var startTime_int = startTimeData.millisecondsSinceEpoch; //方法一

    var endTimeData = DateTime.parse(endtTime.value
        .toString()); //首先先将字符串格式的时间转为DateTime类型，因为millisecondsSinceEpoch方法转换要求为该格式
    var endTime_int = endTimeData.millisecondsSinceEpoch; //方法一
    // _subbranchController.getSubbranchListAction(
    //     merchantCode: merchantCode,
    //     index: pageIndex.toString(),
    //     limit: "10",
    //     orderBy: "desc",
    //     orderValue: orderValue.value,
    //     startTime: startTime_int,
    //     endTime: endTime_int
    // );

    _businessTeamPartnerListController.businseeTeamPartnerListAction(
        storeCode: "6",
        beginDate: startTime.value.toString(),
        endDate: endtTime.value.toString());
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    getDataFromService();

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
        title: Text(
          "旗下精英",
          style: TextStyle(
              color: CustomTheme.naviBarTitleColor, //设置字体颜色
              fontSize: CustomTheme.fontSize18,
              fontFamily: CustomTheme.fontFamily //设置字体大小ß
              ),
        ),
      ),

      body: Column(
        children: [
          GestureDetector(
            onTap: () {},
            child: DSSearch(
              placeholder: "请输入关键字",
              showIcon: true,
              showClear: false,
              onChange: (v) {},
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Container(
            height: 40,
            width: MediaQuery.of(context).size.width - 20,
            child: Row(children: [
              GestureDetector(
                onTap: () {},
                child: Container(
                  constraints: BoxConstraints(
                      maxWidth: (MediaQuery.of(context).size.width - 48) / 3,
                      minWidth: 70),
                  child: Stack(
                    alignment: AlignmentDirectional.centerStart,
                    children: [
                      Text("订单量"),
                      Positioned(
                          right: 10,
                          child: Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                          )),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Container(
                  constraints: BoxConstraints(
                      maxWidth: (MediaQuery.of(context).size.width - 48) / 3,
                      minWidth: 70),
                  child: Stack(
                    alignment: AlignmentDirectional.centerStart,
                    children: [
                      Text("销售额"),
                      Positioned(
                          right: 10,
                          child: Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                          )),
                    ],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: 10, right: 10),
                height: 24,
                child: Row(children: [
                  Image.asset('assets/images/icon_search.png',
                      width: 12, height: 12),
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
                          startTime.substring(0, 10),
                          style:
                              TextStyle(color: Color(0xff858C96), fontSize: 12),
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
                                str.format(format: "yyyy-MM-dd").toString() +
                                    " 00:00:00";

                            startTime(dateString);
                            print("startTime" + startTime.toString());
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
                      "~",
                      style: TextStyle(color: Color(0xff858C96), fontSize: 12),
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
                          endtTime.substring(0, 10), //"2021-01-01",
                          style:
                              TextStyle(color: Color(0xff858C96), fontSize: 12),
                        ),
                      );
                    }),
                    onTap: () {
                      DSDatetimePicker.show(
                          visibleItemCount: 6,
                          type: DSDatetimePickerType.date,
                          onConfirm: (str) {
                            //

                            // String dateString = DateFormat("yyyy-MM-dd").format(str).toString()+" 23:59:59";
                            String dateString =
                                str.format(format: "yyyy-MM-dd").toString() +
                                    " 23:59:59";
                            endtTime(dateString);
                            print("endtTime" + endtTime.toString());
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
                    borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
                    //borderRadius: BorderRadius.only(
                    //  topRight: Radius.circular(10),
                    // bottomRight: Radius.circular(10)) //单独加某一边圆角
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xfff0f0f0), //阴影颜色
                        blurRadius: 2, //阴影范围
                        spreadRadius: 12, //阴影浓度
                      ),
                    ]),
              ),
            ]),
          ),
          Obx(() {
            return Expanded(
                child: EasyRefresh(
              onRefresh: () async {
                pageIndex = 1;
                getDataFromService();
              },
              // onLoad: () async {
              //   pageIndex = pageIndex + 1;
              //   getDataFromService();
              // },
              child: ListView.separated(
                  padding: const EdgeInsets.only(left: 12, right: 12),
                  itemCount: _businessTeamPartnerListController
                              .businessTeamPartnerListList.length >
                          0
                      ? _businessTeamPartnerListController
                          .businessTeamPartnerListList.length
                      : 0,
                  separatorBuilder: (context, index) {
                    return Container(
                      color: const Color(0xfff5f5f5),
                      height: 10,
                    );
                  },
                  itemBuilder: (context, index) {
                    // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                    // if (index == list.length - 1 && list.length < 100) {
                    //   _getMoreData(index);
                    // }

                    return GestureDetector(
                      onTap: () {},
                      child: GestureDetector(onTap: () {
                        Get.toNamed<dynamic>(BusinessTeamManagerPageKeys
                            .businessTeamPartnerDetailsPage);
                      }, child: Obx(() {
                        return BusinessTeamManagerSearchMoreCell(
                          model: _businessTeamPartnerListController
                              .businessTeamPartnerListList[index],
                        );
                      })),
                    ); //layoutCell(context,index);
                  }),
            ));
          }),
        ],
      ),
      // ),
    );
  }

  void onPress() {}
}
