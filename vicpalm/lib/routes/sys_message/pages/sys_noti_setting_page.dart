import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/pages/member_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_list_page_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_setting_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/pages/sys_message_list_cell.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/datetime_picker/datetime_picker.dart';
import 'package:weclubbing_design/widgets/loader/loader.dart';
import 'package:weclubbing_design/widgets/popover/popover.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
export 'package:com_weclubbing_vicpalm/routes/sys_message/bindings/sys_message_setting_list_binding.dart';

export 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

@GetXRouteGetPage(
    name: SysMessagePageKeys.sysMsgSettinglistPage, binding: SysMessageSettingListPageBinding)
class SysMessageSettingListPage extends GetView<dynamic>
    with WidgetsBindingObserver, UserService {
  final startTime = (DateTime(2017, 1, 1).format(format: "yyyy-MM-dd") +
      " 00:00:00" as String)
      .obs;
  final endtTime =
      (DateTime.now().format(format: "yyyy-MM-dd") + " 23:59:59" as String).obs;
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

  @override
  Widget build(BuildContext context) {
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

                  ],
                ),
                body: Column(
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 16, right: 16),
                      color: Color(0xffF8F8F8),
                      height: 40,
                      width: MediaQuery.of(context).size.width,
                      child: DSText(
                          data: "接受的消息类型",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(color: Color(0xff858C96), fontSize: 13),
                          textAlign: TextAlign.left)

                    ),
                    Expanded(
                        child: ListView.separated(
                            padding: const EdgeInsets.only(
                                left: 12, right: 12, top: 10),
                            itemCount: 10,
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
                                child: cell(index),
                              ); //layoutCell(context,index);
                            }))
                  ],
                ))));
  }


  Widget cell(int cell_index){
    return Container(height: 72,color: Colors.white,);
  }


}
