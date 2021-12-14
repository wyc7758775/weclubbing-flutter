import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: MemberCardManagerKeys.memberCardDetailsManager,
    binding: MemberCardDetailsPageBinding)
class MemberCardDetailsPage extends GetView<MemberCardDetailsController> {
  /// 设置控制器
  MemberCardDetailsController get _memberCardDetailsController => controller;

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  MemberCardListItem model = Get.arguments as MemberCardListItem;
  var list = ['w', '我的券', '立即充值', '商家首页', ""];

  @override
  Widget build(BuildContext context) {
    MemberCardDetailsEntity memberCardDetailsEntity = MemberCardDetailsEntity();
    model.name = "";
    model.coverImg = "";
    model.mainImg = "";
    model.headImg = "";
    model.growthValue = 0;
    model.integral = 0;
    model.balanceYuan = "";
    // model.vipLevelInfo = vipLevelInfo;

    _memberCardDetailsController.getMemberCardDetailsAction(
        userCode: userInfo.code.toString(),
        vipStoreCode: model.vipStoreCode.toString());

    return Obx(() {
      return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              alignment: Alignment.topCenter,
              image: NetworkImage(
                (_memberCardDetailsController.memberCardDetailsEntity != null &&
                            _memberCardDetailsController
                                    .memberCardDetailsEntity.value !=
                                null) &&
                        _memberCardDetailsController
                                .memberCardDetailsEntity.value.coverImg !=
                            null
                    ? _memberCardDetailsController
                        .memberCardDetailsEntity.value.coverImg
                        .toString()
                    : "https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg.duoziwang.com%2F2016%2F12%2F22%2F21494914602.jpg&refer=http%3A%2F%2Fimg.duoziwang.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1634094635&t=fefcad063525a34a08be2ea3928dddbc",
              ),
              //AssetImage('assets/images/bg.png'),//
              fit: BoxFit.fitWidth,
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              leading: new IconButton(
                icon: new Icon(
                  Icons.arrow_back_ios,
                  color: model != null && model.remarks != null
                      ? (model.remarks == "blue"
                          ? Color(0xffffffff)
                          : model.remarks == "blackGold"
                              ? Color(0xffffffff)
                              : model.remarks == "lavender"
                                  ? Color(0xffffffff)
                                  : model.remarks == "golden"
                                      ? Color(0xff37424D)
                                      : model.remarks == "black"
                                          ? Color(0xffffffff)
                                          : Color(0xffffff))
                      : Color(0xffffff), //设置字体颜色
                  //设置字体颜色
                ),
                onPressed: () => {Navigator.of(context).pop('刷新')},
              ),
              elevation: 0,
              backgroundColor: Colors.transparent,
              centerTitle: true,
              title: Text(
                "会员卡详情",
                style: TextStyle(
                  fontSize: 16,
                  color: model != null && model.remarks != null
                      ? (model.remarks == "blue"
                          ? Color(0xffffffff)
                          : model.remarks == "blackGold"
                              ? Color(0xffffffff)
                              : model.remarks == "lavender"
                                  ? Color(0xffffffff)
                                  : model.remarks == "golden"
                                      ? Color(0xff37424D)
                                      : model.remarks == "black"
                                          ? Color(0xffffffff)
                                          : Color(0xffffff))
                      : Color(0xffffff), //设置字体颜色
                  //设置字体颜色
                ),
              ),
            ),
            body:
                // Expanded(
                //
                //   child:
                Column(
              children: [
                MemberCardDetailsHeader(
                  index: 0,
                  onTapItem: (dynamic v) {
                    print(v);
                    Get.toNamed<dynamic>(MemberCardManagerKeys.recordListPage,
                        parameters: {
                          "title": v as String,
                          "storeCode": _memberCardDetailsController
                              .memberCardDetailsEntity.value.storeCode
                              .toString()
                        });
                  },
                  model: _memberCardDetailsController
                      .memberCardDetailsEntity.value,
                ),
                Expanded(
                  child: EasyRefresh(
                    // onRefresh: () async {
                    //   _memberCardDetailsController.getMemberCardDetailsAction(userCode: userInfo.code.toString(),vipStoreCode: model.vipStoreCode.toString());
                    // },
                    // onLoad: () async {
                    //   // pageIndex = pageIndex + 1;
                    //   // getDataFromService();
                    // },
                    child: ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        padding:
                            const EdgeInsets.only(left: 12, right: 12, top: 2),
                        itemCount: 5,
                        separatorBuilder: (context, index) {
                          return Container(
                            color: index == 0
                                ? Colors.transparent
                                : const Color(0xffeeeeee),
                            height: index == 0 ? 50 : 1,
                          );
                        },
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              index == 0 || index == 3
                                  ? (index == 3
                                      ? Get.toNamed<dynamic>(
                                          CompanyPageKeys.companyDetailsPage,
                                          arguments:
                                              userInfo.merchantCode.toString())
                                      : print(""))
                                  : index == 1
                                      ? Get.toNamed<dynamic>(
                                          MemberCardManagerKeys.ticketListPage,
                                          parameters: {
                                            "title": list[index] as String,
                                            "storeCode":
                                                _memberCardDetailsController
                                                    .memberCardDetailsEntity
                                                    .value
                                                    .storeCode
                                                    .toString(),
                                            "select": "false"
                                          },
                                          arguments: (dynamic v) {})
                                      : Get.toNamed<dynamic>(
                                          MemberCardManagerKeys.rechargePage,
                                          parameters: {
                                              "title": list[index] as String,
                                              "storeCode":
                                                  _memberCardDetailsController
                                                      .memberCardDetailsEntity
                                                      .value
                                                      .storeCode
                                                      .toString()
                                            });
                            },
                            child: index > 3
                                ? SizedBox()
                                : index == 0
                                    ? SizedBox()
                                    : MemberCardDetailsCell(
                                        index: index,
                                        title: list[index],
                                        onTapItem: (dynamic v) {
                                          print(v);
                                          // index == 1 ?
                                          //  Get.toNamed<dynamic>(
                                          //      MemberCardManagerKeys.ticketListPage,
                                          //      parameters: {"title": v as String,"storeCode":_memberCardDetailsController.memberCardDetailsEntity.value.storeCode.toString(),"select":"false"},arguments: (dynamic v) {})
                                          // : Get.toNamed<dynamic>(
                                          //      MemberCardManagerKeys.rechargePage,
                                          //      parameters: {"title": v as String,"storeCode":_memberCardDetailsController.memberCardDetailsEntity.value.storeCode.toString()});
                                        },
                                      ),
                          ); //layoutCell(context,index);
                        }),
                  ),
                )
              ],
            ),
            // )
          ));
    });

    //   ],
    //
    //
    //
    // ),

    // );
  }
}
