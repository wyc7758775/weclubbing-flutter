import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// create by 韦斌 on 2021/8/20 16:07
/// 说明: 金额问题
@GetXRouteGetPage(
  name: UserPageKeys.amountQuestionPage,
)
class AmountQuestionPage extends StatefulWidget {
  /// 构造函数
  const AmountQuestionPage({Key? key}) : super(key: key);

  @override
  _AmountQuestionPageState createState() => _AmountQuestionPageState();
}

class _AmountQuestionPageState extends State<AmountQuestionPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "金额问题",
      leadingColor: Colors.black,
      appBarColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: Container(),
    );
  }
}
