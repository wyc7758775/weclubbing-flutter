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

export 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';

///
@GetXRouteGetPage(name: BusinessTeamManagerPageKeys.invitePosterPage)
class InvitePosterPage extends GetView<dynamic> {
  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xffffffff),
        appBar: const DSNavBar(
            title: Text("邀请海报",
                style: TextStyle(
                    color: CustomTheme.naviBarTitleColor, //设置字体颜色
                    fontSize: CustomTheme.fontSize18,
                    fontFamily: CustomTheme.fontFamily //设置字体大小ß
                    ))),
        body: Column(
          children: [
            Expanded(
              child: Container(
                // color: Colors.blue,
                child: Image.network(
                    "https://img2.baidu.com/it/u=1713317741,1743437697&fm=26&fmt=auto&gp=0.jpg"),
              ),
            ),
            GestureDetector(
              onTap: () {
                showModalBottomSheet<void>(
                    context: context,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    builder: (BuildContext context) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        height: (MediaQuery.of(context).size.width - 30) / 3 +
                            30 +
                            50 +
                            30,
                        child: Column(
                          children: [
                            SizedBox(
                              height: 25,
                            ),
                            Expanded(
                              child: GridView.builder(
                                itemCount: 3,
                                itemBuilder: this._buildGoodsCell,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 10.0,
                                  mainAxisSpacing: 10.0,
                                  childAspectRatio: 0.8,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 25,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).pop();
                              },
                              child: Container(
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Container(
                                      color: Colors.green,
                                      alignment: Alignment.center,
                                      child: Text("取消",
                                          style: TextStyle(
                                              color: Colors.white, //设置字体颜色
                                              fontSize: CustomTheme.fontSize16,
                                              fontFamily: CustomTheme
                                                  .fontFamily //设置字体大小ß
                                              )),
                                    )),
                                padding: EdgeInsets.only(left: 12, right: 12),
                                width: MediaQuery.of(context).size.width,
                                height: 40,
                                // color: Colors.red,
                              ),
                            ),
                            SizedBox(
                              height: 25,
                            ),
                          ],
                        ),
                      );
                    });
              },
              child: Container(
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Container(
                      color: Colors.green,
                      alignment: Alignment.center,
                      child: Text("分享",
                          style: TextStyle(
                              color: Colors.white, //设置字体颜色
                              fontSize: CustomTheme.fontSize16,
                              fontFamily: CustomTheme.fontFamily //设置字体大小ß
                              )),
                    )),
                padding: EdgeInsets.only(left: 12, right: 12),
                width: MediaQuery.of(context).size.width,
                height: 40,
                // color: Colors.red,
              ),
            ),
            SizedBox(
              height: 17,
            )
          ],
        ));
  }

  // 列表项
  Widget _buildGoodsCell(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
        print("666666999999" + index.toString());
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Container(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ///关联商品
              Column(
                children: [
                  SizedBox(
                    height: 15,
                  ),
                  Image.network(
                    "https://img2.baidu.com/it/u=1713317741,1743437697&fm=26&fmt=auto&gp=0.jpg",
                    width: (MediaQuery.of(context).size.width - 30) / 3,
                    height: 50,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text("分享",
                      style: TextStyle(
                          color: Colors.grey, //设置字体颜色
                          fontSize: CustomTheme.fontSize16,
                          fontFamily: CustomTheme.fontFamily //设置字体大小ß
                          ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
