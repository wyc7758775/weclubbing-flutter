import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/business_test_page.dart';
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
  /// 控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  ///  页面类型,card,名片详情,edit,编辑
  final type = CardJumpType.card.obs;

  /// 名片展示数据
  final _cardDetails = CardInfoResponseData().obs;

  /// 标题栏
  late AppBar appBar;

  @override
  void initState() {
    super.initState();

    type(Get.arguments["type"]! as CardJumpType);

    if (type.value == CardJumpType.card) {
      Future.delayed(Duration.zero, () {
        _otherCardDetailsController.getCardDetails().then((value) {
          if (value != null) {
            _cardDetails(value.cardDetails);
          }
        });
      });
    } else {
      _cardDetails(Get.arguments["params"] as CardInfoResponseData);
    }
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
              DSPopoverAction(
                icon: Icons.qr_code,
                text: '二维码',
                onPress: () {},
              ),
              DSPopoverAction(
                icon: Icons.star_border,
                text: '通讯录',
                onPress: () {
                  Get.toNamed<dynamic>(
                    CardPageKeys.addressBook,
                    arguments: {"type": "cardDetails", "params": ""},
                  );
                },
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
                onPress: () {
                  DSDialog.show(
                    titleText: '提示',
                    messageText: '是否要删除该名片',
                    onConfirm: () {
                      Navigator.of(context).pop();
                    },
                  );
                },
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

  /// 编辑和保存按钮
  Widget editAndSaveView() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingMd,
      ),
      child: Row(
        children: [
          DSTouchable(
            onPress: () {
              Navigator.pop(context);
            },
            child: Container(
              height: 45,
              padding: EdgeInsets.symmetric(
                horizontal: DSCommonStyles.spcingLg,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: DSColors.primaryColor,
                borderRadius: BorderRadius.circular(DSCommonStyles.borderLg),
              ),
              child: const DSText(
                data: "返回编辑",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(
            width: DSCommonStyles.spcingLg,
          ),
          Expanded(
            child: Container(
              height: 45,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: DSColors.primaryColor,
                borderRadius: BorderRadius.circular(DSCommonStyles.borderLg),
              ),
              child: const DSText(
                data: "保存",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("商务名片"),
      //   actions: [
      //     if (type.value == CardJumpType.card)
      //       buildDsPopoverButtonView()
      //     else
      //       const SizedBox(),
      //   ],
      // ),
      body: Stack(
        children: [
          BusinessTestPage(
            appBar: appBar = AppBar(
              backgroundColor: Colors.transparent,
              title: const Text("商务名片"),
              elevation: 0,
              actions: [
                if (type.value == CardJumpType.card)
                  buildDsPopoverButtonView()
                else
                  const SizedBox(),
              ],
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Center(
                          child: Container(
                            margin: EdgeInsets.only(
                              top: appBar.preferredSize.height + 12,
                            ),
                            width: MediaQuery.of(context).size.width - 12 * 2,
                            height: 200,
                            color: Colors.deepOrange,
                          ),
                        ),
                        // BusinessTestPage(),
                      ],
                    ),
                  ),
                ),
                if (type.value == CardJumpType.edit) editAndSaveView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
