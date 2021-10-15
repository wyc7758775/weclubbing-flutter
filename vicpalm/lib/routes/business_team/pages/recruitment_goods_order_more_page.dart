import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_partner_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/pages/recruitment_goods_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/pages/recruitment_order_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/pages/recruitment_order_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

export 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: BusinessTeamManagerPageKeys.recruitmentGoodsOrderMorePage)
class RecruitmentGoodsOrderMorePage extends GetView<dynamic> {

  /// 设置控制器
  final _businessTeamPartnerDetailsController = Get.find<BusinessTeamPartnerDetailsController>();
//membertype要查看的列表
  Map<String, dynamic> dic = Get.parameters;

  ///当前切换的身份
  MemberType memberType = MemberType.Merchant;



  void tapAction(int index, BuildContext context) {
    // Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
  }

  void getDataFromService() {

  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: const DSNavBar(
          title: Text("销售列表",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
              ))),

      body: Container(
        padding: EdgeInsets.only(left: 12, right: 12, top: 10),
        child: Column(
          children: [
            Obx((){return
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: (){
                    _businessTeamPartnerDetailsController.selectedIndex(0);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 70,
                    height: 40,
                    // margin: EdgeInsets.only(left: 15),
                    // color: Colors.grey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment:CrossAxisAlignment.center ,
                      children: [DSText(
                          data: "关联商品",
                          maxLines: 1,
                          style: TextStyle(color: _businessTeamPartnerDetailsController.selectedIndex.value==0?Colors.blue:Color(0xff333333), fontSize: 14),
                          textAlign: TextAlign.left),
                        SizedBox(height: 5,),
                        Container(width: 27,height: 3,color:_businessTeamPartnerDetailsController.selectedIndex.value==0?Colors.blue:Colors.white,)
                      ],
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: (){
                    _businessTeamPartnerDetailsController.selectedIndex(1);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 70,
                    height: 40,
                    // margin: EdgeInsets.only(left: 15),
                    // color: Colors.grey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment:CrossAxisAlignment.center ,
                      children: [DSText(
                          data: "销售订单",
                          maxLines: 1,
                          style: TextStyle(color:_businessTeamPartnerDetailsController.selectedIndex.value==1?Colors.blue:Color(0xff333333), fontSize: 14),
                          textAlign: TextAlign.left),
                        SizedBox(height: 5,),
                        Container(width: 27,height: 3,color: _businessTeamPartnerDetailsController.selectedIndex.value==1?Colors.blue:Colors.white,)
                      ],
                    ),
                  ),
                ),

              ],
            );}),
            Obx((){return
              _businessTeamPartnerDetailsController.selectedIndex.value==1?Column(
                children: [
                  SizedBox(height: 10,),
                  RecruitmentOrderHeader(),
                  SizedBox(height: 5,),
                ],
              ):Container();
            }),

Obx((){return _businessTeamPartnerDetailsController.selectedIndex.value==0?
Expanded(
  child: EasyRefresh(
    onRefresh: () async {
      getDataFromService();
    },
    onLoad: () async {
      getDataFromService();
    },
    // emptyWidget:Container(width: 50,height: 50,color: Colors.red,),
    child: GridView.builder(
      itemCount: 5,
      itemBuilder: this._buildGoodsCell,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount:2,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
        childAspectRatio: 0.8,
      ),
    ),
  ),
): Expanded(
  child: EasyRefresh(
    onRefresh: () async {
      getDataFromService();
    },
    onLoad: () async {
      getDataFromService();
    },
      // emptyWidget:Container(width: 50,height: 50,color: Colors.red,),
    child:

    CustomScrollView(
      slivers: <Widget>[

        Obx((){return SliverFixedExtentList(
    delegate: SliverChildBuilderDelegate(_buildGoodsCell,
    childCount:9),
    itemExtent: _businessTeamPartnerDetailsController.selectedIndex.value==1?60:(MediaQuery.of(context).size.width-24)/3+90);}),

      ],
    ),


  ),
);

})
          //   Expanded(
          //     child: EasyRefresh(
          //     onRefresh: () async {
          //       getDataFromService();
          //       },
          //       child: GridView.builder(
          //         itemCount: 5,
          //         itemBuilder: this._buildGoodsCell,
          //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //           crossAxisCount: _businessTeamPartnerDetailsController
          //                       .selectedIndex.value ==
          //                   1
          //               ? 1
          //               : 2,
          //           crossAxisSpacing: 20.0,
          //           mainAxisSpacing: 20.0,
          //           childAspectRatio: 0.7,
          //         ),
          //       ),
          //
          //       // CustomScrollView(
          //     //   slivers: <Widget>[
          //     //
          //     //     Obx((){return SliverFixedExtentList(
          //     // delegate: SliverChildBuilderDelegate(_buildGoodsCell,
          //     // childCount:_businessTeamPartnerDetailsController.selectedIndex.value==1?5:3),
          //     // itemExtent: _businessTeamPartnerDetailsController.selectedIndex.value==1?60:(MediaQuery.of(context).size.width-24)/3+90);}),
          //     //
          //     //   ],
          //     // ),
          //
          //
          // ),
          //   )



          ],
        ),
      ),

      // ),
    );
  }

  Widget layoutItem(BuildContext context,int index,String title,String subStr){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        DSText(
            data: title,
            maxLines: 1,
            style: TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.left),
        SizedBox(height: 5,),
        DSText(
            data: subStr,
            maxLines: 1,
            style: TextStyle(color: Colors.white, fontSize: 12),
            textAlign: TextAlign.left),
      ],);
  }



  Widget layoutItem2(BuildContext context,int index,String title,String subStr){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        DSText(
            data: title,
            maxLines: 1,
            style: TextStyle(color: Color(0xff999999), fontSize: 12),
            textAlign: TextAlign.left),
        SizedBox(height: 5,),
        DSText(
            data: subStr,
            maxLines: 1,
            style: TextStyle(color: Color(0xff333333), fontSize: 18),
            textAlign: TextAlign.left),
      ],);
  }

  // 列表项
  Widget _buildGoodsCell(BuildContext context, int index) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child:
      Obx((){return
        Container(color: Colors.white,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              _businessTeamPartnerDetailsController.selectedIndex.value==0?
              ///关联商品
              Row(children: [
                RecruitmentGoodsCell(),
              ],):
              ///销售订单
              Column(
                children: [

                  RecruitmentOrderCell(),

                ],
              ),

            ],
          ),
        );}),
    );
  }



}
