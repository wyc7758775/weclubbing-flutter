import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_card_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/widgets/avatar_preview/avatar_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(
  name: CardPageKeys.cardQrCode,
  binding: CardDetailsBinding,
)

/// 名片二维码
class BusinessCardQrCodePage extends StatefulWidget {
  ///
  const BusinessCardQrCodePage({Key? key}) : super(key: key);

  @override
  _BusinessCardQrCodePageState createState() => _BusinessCardQrCodePageState();
}

class _BusinessCardQrCodePageState extends State<BusinessCardQrCodePage> {
  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  /// 分享控制器
  final _shareController = Get.find<ShareController>();

  ///
  final _miniQrcode = ''.obs;

  String get miniQrcode => _miniQrcode.value;

  set miniQrcode(String value) {
    _miniQrcode(value);
  }

  Future<void> getMiniQrcode() async {
    _shareController.getShareCard(
      type: ShareType.clerk,
      path: SharePath.poster,
      model: ShareCardEntity(
        workerId: _cardDetailController.cardDetails.clerkId,
        merchantCode: _cardDetailController.cardDetails.merchantCode,
        userId: _cardDetailController.cardDetails.userId,
      ),
      callBack: (ShareCallbackEntity result) {
        // print('二维码：${result.miniQrcode}');
        _miniQrcode(result.miniQrcode);
      },
    );
  }

  void _share() {
    Share.shareImage(
      types: [ShareTypes.wechat, ShareTypes.moments],
      imageUrl: _miniQrcode.value,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '我的名片二维码',
      body: Column(
        children: [
          _buildInfoContainer(),
          SizedBox(
            height: context.wbSize.s12,
          ),
          _buildButton(),
        ],
      ),
    );
  }

  Widget _buildInfoContainer() {
    return Container(
      margin: EdgeInsets.all(context.wbSize.s24),
      width: double.infinity,
      padding: EdgeInsets.all(context.wbSize.s12),
      decoration: BoxDecoration(
        // boxShadow: [context.shadow  as BoxShadow],
        color: context.color_white,
        borderRadius: BorderRadius.circular(context.wbSize.radius12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildClerkInfo(),
          _buildQrcode(),
        ],
      ),
    );
  }

  Widget _buildClerkInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AvatarPreview(
              src: _cardDetailController.cardDetails.headimg ?? '',
              width: 66,
              height: 66,
              isPreview: true,
            ),
            SizedBox(
              width: context.wbSize.s12,
            ),
            Column(
              children: [
                Text(
                  _cardDetailController.cardDetails.name ?? '',
                  style: context.t16.fw500.color_27292b(context),
                ),
                SizedBox(
                  height: context.wbSize.s12,
                ),
                Text(
                  _cardDetailController.cardDetails.phone ?? '',
                  style: context.t13.fw400.color_858c96(context),
                ),
              ],
            ),
          ],
        ),
        SizedBox(
          height: context.wbSize.s12,
        ),
        Text(
          '公司:${_cardDetailController.cardDetails.company ?? ''}',
          style: context.t12.color_27292b(context),
        ),
        SizedBox(
          height: context.wbSize.s4,
        ),
        Text(
          '地址:${_cardDetailController.cardDetails.addr ?? ''}',
          style: context.t12.color_27292b(context),
        ),
      ],
    );
  }

  Widget _buildQrcode() {
    return Column(
      children: [
        DSLoader(
          request: () async {
            await getMiniQrcode();
            return const DSLoaderEvent.done();
          },
          builder: (BuildContext context) => Obx(
            () => Padding(
              padding: EdgeInsets.all(
                context.wbSize.s12,
              ),
              child: DSImage.network(
                _miniQrcode.value,
              ),
            ),
          ),
        ),
        SizedBox(
          height: context.wbSize.s12,
        ),
        SizedBox(
          height: context.wbSize.s12,
        ),
        Center(
          child: Text(
            'wechat_exchange_clerk'.tr,
            style: context.t16.fw500.color_27292b(context),
          ),
        ),
        SizedBox(
          height: context.wbSize.s12,
        ),
      ],
    );
  }

  Widget _buildButton() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.wbSize.s24,
      ),
      child: DSButton(
        size: DSButtonSize.large,
        type: DSButtonType.primary,
        mainAxisSize: MainAxisSize.max,
        onPress: _share,
        text: 'share'.tr,
      ),
    );
  }
}
