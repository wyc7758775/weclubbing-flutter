import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

///
@GetXRouteGetPage(name: MemberManagerPageKeys.memberListFirst)
class MemberManagerPage extends GetView<dynamic> {
  /// 设置控制器
  // final _settingController = Get.find<SettingController>();

  var list = [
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

  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("人员管理",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
              ))),

      body:

      Column(
        children: [
          Expanded(
              child: ListView.separated(
                  padding: const EdgeInsets.only(top: 10,left: 12,right: 12),
                  itemCount: list.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      color: const Color(0xfff5f5f5),
                      height:10,
                    );
                  },
                  itemBuilder: (context, index) {
                    /*加载到底部时且集合数量小于100的话，获取更多数据*/
                    if (index == list.length - 1 && list.length < 100) {
                      _getMoreData(index);
                    }

                    return MemberCell(cell_index: index,memberType: MemberType.Customer,);
                    //Text("${index}");
                  })),

        ],
      ),
      // ),
    );
  }
}