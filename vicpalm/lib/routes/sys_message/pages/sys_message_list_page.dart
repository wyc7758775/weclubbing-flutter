import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_list_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/pages/subbranch_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

export 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';

@GetXRouteGetPage(
    name: SysMessagePageKeys.sysMsglistPage, binding: SysMessageListPageBinding)
class SysMessageListPage extends GetView<dynamic>
    with WidgetsBindingObserver, UserService {
  // const MemberCardListPage({Key? key}) : super(key: key);
  /// 设置控制器
  final _memberCardListController = Get.find<MemberCardListController>();
  final searchStr = "".obs;

  int pageIndex = 1;
  int limit = 20;

  @override
  Widget build(BuildContext context) {
    getDataFromService();

    ///键盘监听
    WidgetsBinding.instance!.addObserver(this);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      if (MediaQuery.of(context).viewInsets.bottom == 0) {
        //关闭键盘
        print("关闭键盘");
        pageIndex = 1;
        // if (this.searchStr.value.length > 0) {
        getDataFromService();
        // }
      } else {
        //显示键盘
        print("显示键盘");
      }
    });
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              alignment: Alignment.topCenter,
              image: AssetImage('assets/images/bg.png'),
              fit: BoxFit.fitWidth,
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              elevation: 0,
              backgroundColor: Colors.transparent,
              centerTitle: false,
              title: const Text(
                "会员卡",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              actions: [
                Container(
                    padding: EdgeInsets.only(right: 12, top: 15, bottom: 4),
                    width: MediaQuery.of(context).size.width - 140,
                    height: 30,
                    // color:Colors.red ,
                    child: Container(
                      height: 24,
                      padding: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        color: Colors.white, // 底色
                        border: Border.all(
                          color: const Color(0xfff0f0f0), //边框颜色
                          width: 0.5, //边框宽度
                        ), // 边色与边宽度
                        borderRadius: BorderRadius.circular(30), // 圆角也可控件一边圆角大小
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
                      child: TextField(
                        onChanged: (String text) => {
                          this.searchStr(text),
                          print(text),
                        },
                        // key: tfKey ,
                        // maxLength:12,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: const InputDecoration(
                            hintText: "搜索公司名寻找会员卡",
                            counterText: "",
                            // border: OutlineInputBorder(
                            //     borderRadius:
                            //         BorderRadius.circular(5.0),
                            //     borderSide:  BorderSide()),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.transparent),
                            )),
                      ),
                    )),
              ],
            ),
            body: Obx(() {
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
                    padding:
                        const EdgeInsets.only(left: 12, right: 12, top: 10),
                    itemCount: _memberCardListController.memberCardList.length,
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
                          Get.toNamed<dynamic>(
                              MemberCardManagerKeys.memberCardDetailsManager,
                              arguments: _memberCardListController
                                  .memberCardList[index]);
                        },
                        child: MemberCardListCell(
                          index: index,
                          model:
                              _memberCardListController.memberCardList[index],
                        ),
                      ); //layoutCell(context,index);
                    }),
              );
            }),
          )),
    );

    // );
  }

  void getDataFromService() {
    _memberCardListController.getMemberCardListAction(
        userCode: userInfo.code.toString(),
        index: pageIndex,
        limit: 20,
        filter: this.searchStr.value);
  }
}
