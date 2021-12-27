import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_manager_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_manager_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/pages/business_team_mamager_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/controller/subbranch_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/pages/subbranch_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';

export 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_manager_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: BusinessTeamManagerPageKeys.businessTeamManager,
    binding: BusinessTeamManagerBinding)
class BusinessTeamManagerPage extends GetView<dynamic>
    with WidgetsBindingObserver, UserService {
  /// 设置控制器
  int pageIndex = 1;
  int into = 1;
  bool searchAction = false;

  final _subbranchController = SubbranchController();

  /// 设置控制器
  final _businessTeamManagerController =
      Get.find<BusinessTeamManagerController>();
  Map<String, dynamic> dic = Get.parameters;
  final searchStr = "".obs;
  final keyboardShow = false.obs;

  final dsSearch = DSSearch(
    placeholder: "请输入关键字",
    title: "654321",
    value: "123456",
    showIcon: true,
    showClear: true,
    onChange: (v) {},
  );

  ///
  List<String> list = [
    '基本信息',
    '密码修改',
    '支付密码',
    '认证中心',
    '使用手册',
    '隐私政策',
    '清除缓存',
    '版本说明',
    '退出登录'
  ];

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

  void tapAction(int index, BuildContext context) {}

  Future<void> getRegisterValidCaptcha(
      // 手机号码
      String phone,
      // 获取验证码之前要校验返回的值 captcha
      String captcha) async {
    final cancel = DSToast.show(
        type: DSToastType.loading, duration: Duration(seconds: 3), text: '加载中');
    await cancel();
  }

  void getDataFromService() {
    getRegisterValidCaptcha("phone", "captcha");

    print("页面传值" + dic.toString());
    String merchantCode = "664726589724102245";
    if (dic.isNotEmpty && dic["merchantCode"] != null) {
      merchantCode = dic["merchantCode"] as String;
    }

    String userId = "20060";
    if (dic.isNotEmpty && dic["userId"] != null) {
      userId = dic["userId"] as String;
    }

    _subbranchController.searchSubbranchListAction(
        merchantCode: merchantCode,
        index: pageIndex.toString(),
        limit: "10",
        orderBy: "desc",
        orderValue: "amount",
        searchValue: searchStr.value.toString());

    _businessTeamManagerController.businseeTeamSaleAction(storeCode: "6");
// _businessTeamManagerController.businseeTeamSaleAction(storeCode: userInfo.mainStoreCode.toString());

    _businessTeamManagerController.businseeTeamPartnerListAction(
        storeCode: "6");
// _businessTeamManagerController.businseeTeamPartnerListAction(storeCode: userInfo.mainStoreCode.toString());
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    getDataFromService();

    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      appBar: DSNavBar(
          title: const Text("团队管理",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  )),
          actions: <Widget>[
            Image.asset(
              "assets/images/ic_launcher_ios.jpg",
              scale: 1.0,
              width: 20,
              height: 20,
            ),
            InkWell(
              onFocusChange: (v) {},
              onTap: () {},
              child: Text("团队说明",
                  style: TextStyle(
                    color: Color(0xff27292B), //设置字体颜色
                    fontSize: 14, //设置字体大小
                  )),
            ),
            const SizedBox(
              width: 10,
            )
          ]),

      body:

          // Obx((){return
          Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: 230,
            color: Color(0xff2E6DFF),
            child: Stack(
              children: [
                Positioned(
                    left: 0,
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: 160,
                      color: Color(0xff2E6DFF),
                    )),

                ///搜索框
                Positioned(
                  left: 16,
                  top: 16,
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed<dynamic>(BusinessTeamManagerPageKeys
                          .businessTeamManagerSearchMore);
                    },
                    child: Container(
                      // color: Colors.white,
                      margin: EdgeInsets.only(top: 5),
                      padding: EdgeInsets.only(left: 10),
                      width: MediaQuery.of(context).size.width - 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white, // 底色
                        border: Border.all(
                          color: const Color(0xfff0f0f0), //边框颜色
                          width: 0.5, //边框宽度
                        ), // 边色与边宽度
                        borderRadius: BorderRadius.circular(16), // 圆角也可控件一边圆角大小
                      ),
                      child: Row(
                        children: [
                          Image.asset('assets/images/icon_search.png',
                              width: 16, height: 16),
                          SizedBox(
                            width: 10,
                          ),
                          const Text("搜索合伙人姓名",
                              style: TextStyle(
                                  color: Color(0xffabb1bb), //设置字体颜色
                                  fontSize: CustomTheme.fontSize12,
                                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                                  ))
                        ],
                      ),
                    ),
                  ),
                ),

                ///
                Positioned(
                    top: 45,
                    left: 12,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(6.0),
                        child: Container(
                          width: MediaQuery.of(context).size.width - 24,
                          height: 80,
                          child: Wrap(
                            children:
                                layoutItem(context, 0, ["累计销售(单)", "累计销售额(元)"]),
                          ),
                        ))),

                Positioned(
                    top: 130,
                    left: 12,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(6.0),
                        child: Container(
                          color: Colors.white,
                          width: MediaQuery.of(context).size.width - 24,
                          height: 80,
                          child: Wrap(
                            children: layoutItemIcon(
                                context, 0, ["事业合伙人", "共享合伙人", "邀请海报"]),
                          ),
                        ))),
              ],
            ),
          ),
          Container(
            height: 10,
          ),

          ///
          // Container(
          //   padding: EdgeInsets.only(left: 12, right: 12),
          //   height: 50 + 30 + 45 + 240+50,
          //   child:
          Expanded(
              child: EasyRefresh(
            onRefresh: () async {
              getDataFromService();
            },
            child: CustomScrollView(
              slivers: <Widget>[
                // Obx(() {
                // return
                SliverToBoxAdapter(
                  child: Container(
                    padding: EdgeInsets.only(left: 12, right: 12),
                    decoration: BoxDecoration(
                        // color: Colors.white,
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
                    height: 50,
                    // color: Colors.white,
                    child: ListTitleHeader(
                      title: "旗下精英",
                      subTitle: "查看更多",
                      rightCpnHidden: true,
                      tapAction: () {
                        // Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,
                        // parameters: {"memberType": memberType==MemberType.Merchant?"CareerPartner":"SharesPartner","merchantCode":dic["merchantCode"] as String,"userId":dic["userId"] as String});
                      },
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    padding: EdgeInsets.only(left: 12, right: 12),
                    child: Container(
                      padding: EdgeInsets.only(left: 12, right: 12),
                      height: 30,
                      color: Colors.white,
                      alignment: Alignment.topLeft,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() {
                            return Text(
                              _businessTeamManagerController
                                      .businessTeamPartnerListList.length
                                      .toString() +
                                  '人',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 12),
                            );
                          }),
                          SizedBox(
                            height: 5,
                          ),
                          Container(
                            height: 1,
                            width: MediaQuery.of(context).size.width - 48,
                            color: Color(0xfff0f0f0),
                          ),
                          // SizedBox(height: 10,),
                        ],
                      ),
                    ),
                  ),
                ),
                //
                Obx(() {
                  return SliverFixedExtentList(
                      delegate: SliverChildBuilderDelegate(
                          _buildListItemPartner,
                          childCount:
                              _subbranchController.searchSubbranchList.length >
                                      4
                                  ? 4
                                  : _subbranchController
                                      .searchSubbranchList.length),
                      itemExtent: 60.0);
                }),
                Obx(() {
                  return SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        // color: Colors.white,
                        // 边色与边宽度
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10)),
                      ),
                      height: _businessTeamManagerController
                                      .businessTeamPartnerListList.length *
                                  1.0 >
                              0
                          ? 45
                          : 0,
                      // color: Colors.white,
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTap: () {
                          Get.toNamed<dynamic>(BusinessTeamManagerPageKeys
                              .businessTeamManagerSearchMore);
                        },
                        child: Container(
                          padding: EdgeInsets.only(left: 12, right: 12),
                          child: Container(
                            // padding: EdgeInsets.only(left: 12, right: 12),
                            color: Colors.white,
                            child: Column(
                              children: [
                                Container(
                                  height: 1,
                                  width: MediaQuery.of(context).size.width - 24,
                                  color: Color(0xfff0f0f0),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  '查看更多',
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 12),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                SliverPadding(
                  padding: EdgeInsets.all(5),
                ),
                SliverFixedExtentList(
                    delegate:
                        SliverChildBuilderDelegate(_bottomView, childCount: 1),
                    itemExtent: 60.0),
                // Container(width: MediaQuery.of(context).size.width,height: 50,color: Colors.red,)
              ],
            ),
          )

              // EasyRefresh(
              //   onRefresh: () async {
              //     pageIndex = 1;
              //     getDataFromService();
              //   },
              //   onLoad: () async {
              //     pageIndex = pageIndex + 1;
              //     getDataFromService();
              //   },
              //   child: ListView.separated(
              //       padding: const EdgeInsets.only(left: 12,right: 12,top: 10),
              //       itemCount: _subbranchController.searchSubbranchList.length > 0
              //           ? _subbranchController.searchSubbranchList.length
              //           : 0,
              //       separatorBuilder: (context, index) {
              //         return Container(
              //           color: const Color(0xfff5f5f5),
              //           height: 0.5,
              //         );
              //       },
              //       itemBuilder: (context, index) {
              //         /*加载到底部时且集合数量小于100的话，获取更多数据*/
              //         // if (index == list.length - 1 && list.length < 100) {
              //         //   _getMoreData(index);
              //         // }
              //
              //         return BusinessTeamManagerCell();
              //       }),
              // )
              ),
          // ),
        ],
      ),
      // }),
      // ),
    );
  }

  Widget _bottomView(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        Get.toNamed<dynamic>(
            BusinessTeamManagerPageKeys.businessTeamRecruitmentManagementPage);
      },
      child: Container(
        padding: EdgeInsets.only(left: 12),
        width: MediaQuery.of(context).size.width,
        height: 50,
        child: Stack(
          children: [
            Image.asset(
              'assets/images/channel_check_in_process_bg.png',
              width: MediaQuery.of(context).size.width - 24,
              height: 60,
              fit: BoxFit.fill,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildListItemPartner(BuildContext context, int index) {
    return GestureDetector(onTap: () {
      Get.toNamed<dynamic>(
          BusinessTeamManagerPageKeys.businessTeamPartnerDetailsPage);
    }, child: Obx(() {
      return BusinessTeamManagerCell(
        model:
            _businessTeamManagerController.businessTeamPartnerListList[index],
        index: index,
      );
    }));
  }

  List<Widget> layoutItemList(BuildContext context) {
    List<Widget> l = [];
    for (int i = 0; i < 30; i++) {
      Widget c = ClipRRect(
          borderRadius: BorderRadius.circular(24.0), //弧度
          child: GestureDetector(
            onTap: () {
              searchAction = true;
              searchStr("666666");
              FocusManager.instance.primaryFocus!.unfocus();
            },
            child: Container(
              padding: EdgeInsets.only(top: 2),
              constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width / 3,
                  minWidth: 30,
                  minHeight: 20,
                  maxHeight: 20),
              color: Color(0xfff0f0f0),
              child: Text(
                  i > 10
                      ? "TMGBD" + i.toString()
                      : i % 2 == 0
                          ? "历史记录叽叽喳喳"
                          : i.toString(),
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

  void onPress() {}

  List<Widget> layoutItem(
      BuildContext context, int index, List<String> titleArr) {
    // var testList = List<Widget>();
    List<Widget> widgetList = [];
    for (int i = 0; i < titleArr.length; i++) {
      Widget c = Container(
        width: (MediaQuery.of(context).size.width - 24) / titleArr.length,
        // height: ,
        padding: EdgeInsets.only(top: 10),
        child: Column(
          children: [
            Container(
              height: 30,
              alignment: Alignment.center,
              child: Text(
                  i == 0
                      ? (_businessTeamManagerController.businessTeamSaleEntity != null &&
                              _businessTeamManagerController
                                      .businessTeamSaleEntity
                                      .value
                                      .orderCount !=
                                  null
                          ? _businessTeamManagerController
                              .businessTeamSaleEntity.value.orderCount
                              .toString()
                          : "0")
                      : (_businessTeamManagerController.businessTeamSaleEntity != null &&
                              _businessTeamManagerController
                                      .businessTeamSaleEntity
                                      .value
                                      .orderAmount !=
                                  null
                          ? (int.parse(_businessTeamManagerController
                                      .businessTeamSaleEntity.value.orderAmount
                                      .toString()) /
                                  100)
                              .toString()
                          : "0"),
                  maxLines: 1,
                  style: TextStyle(color: Color(0xffffffff), fontSize: 20),
                  textAlign: TextAlign.left),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              width: (MediaQuery.of(context).size.width - 24) / titleArr.length,
              height: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(titleArr[i],
                      maxLines: 1,
                      style: TextStyle(color: Color(0xffffffff), fontSize: 12),
                      textAlign: TextAlign.left)
                ],
              ),
            ),
          ],
        ),
      );
      widgetList.add(c);
    }
    return widgetList;
  }

  List<Widget> layoutItemIcon(
      BuildContext context, int index, List<String> titleArr) {
    // var testList = List<Widget>();
    List<Widget> widgetList = [];
    for (int i = 0; i < titleArr.length; i++) {
      Widget c = Container(
        color: Colors.white,
        width: (MediaQuery.of(context).size.width - 24) / titleArr.length,
        // height: ,
        padding: EdgeInsets.only(top: 10),
        child: Column(
          children: [
            Container(
              color: Colors.white,
              height: 30,
              alignment: Alignment.center,
              child: Image.asset(
                "assets/images/ic_launcher_ios.jpg",
                scale: 1.0,
                width: 30,
                height: 30,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              color: Colors.white,
              width: (MediaQuery.of(context).size.width - 24) / titleArr.length,
              height: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(titleArr[i],
                      maxLines: 1,
                      style: TextStyle(color: Color(0xff2E6DFF), fontSize: 12),
                      textAlign: TextAlign.left)
                ],
              ),
            ),
          ],
        ),
      );

      widgetList.add(GestureDetector(
        child: c,
        onTap: () {
          Get.toNamed<dynamic>(BusinessTeamManagerPageKeys.invitePosterPage);
        },
      ));
    }
    return widgetList;
  }
}
