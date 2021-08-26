import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/8/18 15:05
/// 说明: 委托收款授权书
@GetXRouteGetPage(
  name: UserPageKeys.powerAttorneyPage,
)
class PowerAttorneyPage extends StatefulWidget {
  const PowerAttorneyPage({Key? key}) : super(key: key);

  @override
  _PowerAttorneyPageState createState() => _PowerAttorneyPageState();
}

class _PowerAttorneyPageState extends State<PowerAttorneyPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "委托收款授权书",
      leadingColor: Colors.black,
      appBarColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(),
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 50,
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: DSColors.color_E5),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.ios_share),
                DSText(
                  data: "转发文档",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
