import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_sign_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_cover_share.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/avatar_preview/avatar_preview.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';

@GetXRouteGetPage(
  name: CardPageKeys.signContext,
  binding: AllDetailsBinding,
)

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

  /// 签名控制器
  final _signContextController = Get.put(BusinessSignController());

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      resizeToAvoidBottomInset: false,
      titleLabel: '名片签名',
      body: Stack(
        children: [
          Container(
            color: Colors.white,
            child: Obx(
              () => DSList<BusinessCardSignListList>.list(
                listController: _signContextController.listScrollController,
                requestNetworkData: (int index) async =>
                    _signContextController.getList(index),
                header: Column(
                  children: [
                    _buildPreviewCover(),
                    _buildSignContainer(),
                    _packCellItem(null, null, {
                      'content': _signContextController.defaultSign,
                      'id': '0',
                    }),
                  ],
                ),
                itemBuilder: _packCellItem,
              ),
            ),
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
        AvatarPreview(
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
            // Container(
            //   width: 18,
            //   height: 18,
            //   decoration: BoxDecoration(
            //     borderRadius:
            //         BorderRadius.circular(Get.context!.wbSize.radius12),
            //     color: Get.context!.color_primary,
            //   ),
            // ),
            DSImage.asset(AppConfig.appLogo, width: 18, height: 18),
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
        Obx(
          () => SizedBox(
            width: 210,
            child: Text(
              _signContextController.currentSignContext,
              style: Get.context!.t16.fw500
                  .color_27292b(context)
                  .copyWith(height: 1.4),
            ),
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
      child: Column(
        children: [
          SizedBox(
            height: Get.context!.wbSize.s8,
          ),
          _packTitle('名片签名', _buildSaveSignButton()),
          Obx(
            () => DSField(
              hint: '请文明填写，勿含任何涉及政治、暴力、色情、侮辱等信息',
              value: _signContextController.inputSignContext,
              showError: true,
              showMax: true,
              maxLength: 30,
              maxLine: 3,
              change: (text) {
                _signContextController.inputSignContext = text;
              },
            ),
          ),
          const DSDivider(),
          SizedBox(
            height: Get.context!.wbSize.s12,
          ),
          _packTitle('签名模版', null),
        ],
      ),
    );
  }

  Widget _buildSaveSignButton() {
    return DSTouchable(
      onPress: () {
        _signContextController.handleAddSign();
      },
      child: Text(
        '保存签名，并存入模版',
        style: Get.context!.t12.fw500.color_primary(context),
      ),
    );
  }

  Widget _packTitle(String name, Widget? rightWidget) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s12),
      height: 38,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: Get.context!.t15.fw500.color_27292b(context),
            ),
            if (rightWidget != null) rightWidget
          ],
        ),
      ),
    );
  }

  // /// 启用视图
  // Widget _activeView() {
  //   return widget.activeView ??
  //       const Icon(
  //         Icons.radio_button_checked,
  //         color: Color(0xFF2E6DFF),
  //       );
  // }
  //
  // /// 未启用视图
  // Widget _unActiveView() {
  //   return widget.unActiveView ??
  //       const Icon(
  //         Icons.radio_button_unchecked,
  //         color: Color(0xFFABB1B8),
  //       );
  // }
  //
  Widget _packCellItem([
    BusinessCardSignListList? item,
    int? index,
    Map<String, String>? extraData,
  ]) {
    String? value = item?.content ?? extraData?['content'] ?? '';
    String? id = item?.id ?? extraData?['id'] ?? '';

    return DSTouchable(
      onPress: () => _signContextController.handleChange(item, id),
      child: Obx(() => Container(
            padding: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s12),
            margin: EdgeInsets.symmetric(
              horizontal: Get.context!.wbSize.s12,
              vertical: Get.context!.wbSize.s8,
            ),
            decoration: BoxDecoration(
              color: _signContextController.currentSignId == id
                  ? const Color.fromARGB(18, 46, 109, 255)
                  : Get.context!.color_f8f8f8,
              borderRadius: BorderRadius.circular(Get.context!.wbSize.radius12),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: Get.context!.wbSize.s12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 300,
                      child: Text(
                        value,
                        style: TextStyle(
                            fontSize: 14,
                            color: _signContextController.currentSignId == id
                                ? Get.context!.color_primary
                                : Get.context!.color_27292b),
                        // style: Get.context!.t14.fw400.color_27292b(context),
                      ),
                    ),
                    DSIcon(
                      icon: _signContextController.currentSignId == id
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                    ),
                  ],
                ),
                SizedBox(
                  height: Get.context!.wbSize.s16,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    id == _cardDetailController.signContextSelfTableId
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  Get.context!.wbSize.radius12),
                              border: Border.all(
                                  color: Get.context!.color_primary,
                                  width: 1,
                                  style: BorderStyle.solid),
                            ),
                            child: Text(
                              '当前使用中',
                              style:
                                  Get.context!.t12.fw400.color_2e6dff(context),
                            ),
                          )
                        : Container(),
                    if (id != '0')
                      DSTouchable(
                        onPress: () {
                          _signContextController
                              .handleDeleteSign(item?.id ?? '');
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: Get.context!.wbSize.s12,
                          ),
                          child: Center(
                            child: Text(
                              '删除',
                              style:
                                  Get.context!.t12.fw400.color_858c96(context),
                            ),
                          ),
                        ),
                      ),
                    if (id == '0')
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              Get.context!.wbSize.radius12),
                          border: Border.all(
                              color: Get.context!.color_27292b,
                              width: 1,
                              style: BorderStyle.solid),
                        ),
                        child: Text(
                          '默认模版',
                          style: Get.context!.t12.fw400.color_27292b(context),
                        ),
                      )
                  ],
                )
              ],
            ),
          )),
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
        // margin: EdgeInsets.only(bottom: bottom),
        child: DSButton(
          type: DSButtonType.primary,
          size: DSButtonSize.large,
          mainAxisSize: MainAxisSize.max,
          text: '确定模版',
          onPress: _signContextController.handleSaveLatestSignContext,
        ),
      ),
    );
  }
}
