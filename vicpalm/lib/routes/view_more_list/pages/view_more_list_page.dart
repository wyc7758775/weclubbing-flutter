
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';



///
@GetXRouteGetPage(name: ViewMoreListPageKeys.viewMoreList)
class ViewMoreListPage extends GetView<dynamic> {

  Map<String, dynamic> dic = Get.parameters;
///
  ViewMoreListPage(
      {Key? key})
      : super(key: key);

  ///
/// 设置控制器
// final _settingController = Get.find<SettingController>();

// void _getMoreData(int index) {
// //   Future.delayed(Duration(milliseconds: 300)).then((e) {
// //     setState(() {
// //       /*往集合里添加10条数据*/
// //       indexs.addAll(List.generate(10, (i) {
// //         return index + i;
// //       }));
// //     });
// //   });
// // }
// }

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
            padding: const EdgeInsets.only(left: 12,right: 12,top: 10),
            itemCount: 20,
            separatorBuilder: (context, index) {
              return Container(
                color: const Color(0xfff5f5f5),
                height: 10,
              );
            },
            itemBuilder: (context, index) {
              /*加载到底部时且集合数量小于100的话，获取更多数据*/
              // if (index == list.length - 1 && list.length < 100) {
              //   _getMoreData(index);
              // }

              var str = dic["memberType"] as String;
              var grade = str;
              switch(grade) {
                case "CareerPartner": {  return _buildListItemCareerPartner(context, index);
                }
                break;
                case "Agent": { return _buildListItemAgent(context, index);}
                break;
                case "Customer": {  return _buildListItemCustomer(context, index);}
                break;
                default: {return _buildListItemCareerPartner(context, index); }
                break;
              }
              // return memberType==MemberType.CareerPartner?_buildListItemCareerPartner(context, index):memberType==MemberType.SharesPartner?_buildListItemSharesPartner(context, index):memberType==MemberType.Agent?_buildListItemAgent(context, index):memberType==MemberType.Customer?_buildListItemCustomer(context, index):_buildListItemMerchant(context, index);
              
              
            })),

  ],
)







);
}


// 列表项1
Widget _buildListItemMerchant(BuildContext context, int index){
return MemberCell(cell_index: index,memberType: MemberType.Merchant,borderRadius: 0,);
}

// 列表项1
Widget _buildListItemCareerPartner(BuildContext context, int index){
return MemberCell(cell_index: index,memberType: MemberType.CareerPartner,borderRadius: 0,);
}

// 列表项1
Widget _buildListItemSharesPartner(BuildContext context, int index){
return MemberCell(cell_index: index,memberType: MemberType.SharesPartner,borderRadius: 0,);
}
// 列表项
Widget _buildListItemAgent(BuildContext context, int index){
return MemberCell(cell_index: index,memberType: MemberType.Agent,borderRadius: 0,);
}

// 列表项
Widget _buildListItemCustomer(BuildContext context, int index){
return GestureDetector(
    onTap: (){Get.toNamed<dynamic>(CustomerDataPageKeys.customerDetails,);},
    child: MemberCell(cell_index: index,memberType: MemberType.Customer,borderRadius: 0,));
}

}