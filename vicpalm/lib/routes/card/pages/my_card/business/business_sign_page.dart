import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_cover_share.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(name: CardPageKeys.signContext)

/// 名片签名
class BusinessSignPage extends StatefulWidget {
  ///
  const BusinessSignPage({Key? key}) : super(key: key);

  @override
  _BusinessSignPageState createState() => _BusinessSignPageState();
}

class _BusinessSignPageState extends State<BusinessSignPage> {
  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '名片签名',
      body: Stack(
        children: [
          Column(
            children: [
              _buildPreviewCover(),
              _buildSignContainer(),
            ],
          ),
          _buildSaveButton(),
        ],
      ),
    );
  }

  /// 分享封面预览
  Widget _buildPreviewCover() {
    BuildContext context = Get.context!;
    return Container(
      color: context.color_f8f8f8,
      padding: EdgeInsets.symmetric(
        horizontal: context.wbSize.s12,
        vertical: context.wbSize.s16,
      ),
      child: _buildVirtualCover(),
    );
  }

  /// 封面对话框
  Widget _buildVirtualCover() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildShareCover(),
        ProfileImage(
          src: _cardDetailController.cardDetails.headimg ?? '',
          width: 40,
          height: 40,
          borderRadius: Get.context!.wbSize.radius4,
        ),
      ],
    );
  }

  /// 分享封面
  /// todo: 可提取为公共组件
  Widget _buildShareCover() {
    return Container(
      padding: EdgeInsets.only(top: Get.context!.wbSize.s6),
      child: DSBubbleTheme.merge(
          data: DSBubbleThemeData(
            borderColor: Get.context!.color_white,
            arrowOffset: Get.context!.wbSize.s16,
          ),
          child: DSBubble(
            arrow: DSBubbleArrow.rightTop,
            child: Container(
              color: Get.context!.color_white,
              child: Column(
                children: [
                  _buildSignContext(),
                  BusinessCardCoverShare(
                    cardDetail: _cardDetailController.cardDetails,
                  ),
                ],
              ),
            ),
          )),
    );
  }

  Widget _buildSignContext() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(Get.context!.wbSize.radius12),
                color: Get.context!.color_primary,
              ),
            ),
            SizedBox(
              width: Get.context!.wbSize.s12,
            ),
            Text(
              AppConfig.appNameCN,
              style: Get.context!.t12.fw500.color_858c96(context),
            ),
          ],
        ),
        SizedBox(
          height: Get.context!.wbSize.s8,
        ),
        SizedBox(
          width: 210,
          child: Text(
            '董事长早上好，各位领导同事早上好！',
            style: Get.context!.t16.fw500
                .color_27292b(context)
                .copyWith(height: 1.4),
          ),
        ),
        SizedBox(
          height: Get.context!.wbSize.s8,
        ),
      ],
    );
  }

  /// 分享的签名内容
  Widget _buildSignContainer() {
    return Container(
      color: Get.context!.color_white,
      width: double.infinity,
      height: 100,
    );
  }

  /// 保存按钮
  Widget _buildSaveButton() {
    final double width = MediaQuery.of(Get.context!).size.width;
    final double bottom = MediaQuery.of(Get.context!).padding.bottom;
    return Positioned(
        bottom: bottom,
        child: Container(
          width: width,
          padding: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s12),
          child: DSButton(
            type: DSButtonType.primary,
            size: DSButtonSize.large,
            mainAxisSize: MainAxisSize.max,
            text: '保存',
            onPress: () {},
          ),
        ));
  }
}
