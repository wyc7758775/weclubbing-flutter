import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/30 15:12
/// 说明: 商务名片
@GetXRouteGetPage(
  name: CardPageKeys.business,
  binding: AllDetailsBinding,
)
class BusinessPage extends StatefulWidget {
  ///
  const BusinessPage({Key? key}) : super(key: key);

  @override
  _BusinessPageState createState() => _BusinessPageState();
}

class _BusinessPageState extends State<BusinessPage> {
  ///
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  @override
  void initState() {
    super.initState();

    /// 获取名片详情
    _otherCardDetailsController.getCardDetails();
  }

  /// 弹出窗口
  Widget buildDsPopoverButtonView() {
    return DSButtonTheme.merge(
      data: const DSButtonThemeData(
        buttonNormalTypeBackgroundColor: Colors.transparent,
        buttonNormalTypeHighlightColor: Colors.transparent,
      ),
      child: DSPopoverButton(
        popoverBoxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5.0,
          )
        ],
        popoverBuilder: (context) {
          return DSPopoverActions(
            children: <Widget>[
              // DSPopoverAction(
              //   icon: Icons.add,
              //   text: '我的二维码',
              //   onPress: () {},
              // ),
              DSPopoverAction(
                icon: Icons.add,
                text: '通讯录',
                onPress: () {},
              ),
              DSPopoverAction(
                icon: Icons.edit_road,
                text: '编辑名片',
                onPress: () {
                  Get.toNamed<dynamic>(CardPageKeys.chooseCardTemplate);
                },
              ),
              DSPopoverAction(
                icon: Icons.delete_outline,
                text: '删除名片',
                onPress: () {},
              ),
            ],
          );
        },
        child: Icon(
          Icons.menu,
          color: DSColors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("商务名片"),
        actions: [
          buildDsPopoverButtonView(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
