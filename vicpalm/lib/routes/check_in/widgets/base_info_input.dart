import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/controllers/check_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/pages/merchant_name_input_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

///
class BaseInfoInput extends StatelessWidget {
  /// 控制器
  final _checkInController = Get.find<CheckInController>();

  /// 联系电话
  TextEditingController phoneController = TextEditingController();

  /// 构造
  BaseInfoInput({
    Key? key,
    this.checkInType,
  }) : super(key: key);

  /// 入驻类型
  final String? checkInType;

  ///编辑企业名称
  Future<void> editNameOnPress() async {
    final Map<String, dynamic> params = <String, dynamic>{};
    params['name'] = _checkInController.name;
    params['shortName'] = _checkInController.shortName;
    final dynamic data = await Get.to<dynamic>(const MerchantNameInputPage(), arguments: params);
    if (data != null) {
      final String name = data['name'] as String;
      final String shortName = data['shortName'] as String;
      _checkInController.name = name;
      _checkInController.shortName = shortName;
    }
  }

  ///编辑企业行业分类
  Future<void> editTagOnPress() async {
    // final dynamic data = await Get.to<dynamic>(const MerchantNameInputPage());
    // if (data != null) {
    // }
  }

  @override
  Widget build(BuildContext context) {
    String nameStr = '企业';
    String tagNameStr = '经营行业';
    if (checkInType == CheckInConstantsKeys.merchantType) {
      nameStr = '企业名称';
      tagNameStr = '经营行业';
    } else if (checkInType == CheckInConstantsKeys.channelType) {
      nameStr = '品牌名称';
      tagNameStr = '经营行业';
    } else if (checkInType == CheckInConstantsKeys.personalType) {
      nameStr = '商家名称';
      tagNameStr = '经营行业';
    } else if (checkInType == CheckInConstantsKeys.officeType) {
      nameStr = '名称';
      tagNameStr = '类型';
    } else if (checkInType == CheckInConstantsKeys.ultimateType) {
      nameStr = '${CheckInConstantsKeys.checkInTypeNameMap[checkInType]}名称';
      tagNameStr = '经营行业';
    }

    return Column(
      children: [
        SizedBox(
          height: 48,
          child: DSTouchable(
            onPress: editNameOnPress,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.keyboard_arrow_left,
                    size: 18,
                  ),
                  const SizedBox(width: 12),
                  DSText(
                    data: nameStr,
                    style: TextStyle(
                      fontSize: CustomTheme.fontSize16,
                      color: DSColors.color_37424D,
                    ),
                  ),
                  const Spacer(),
                  Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Container(
                        constraints: const BoxConstraints(
                          maxWidth: 200,
                        ),
                        child: Obx(
                          () => DSText(
                            data: _checkInController.name,
                            softWrap: true,
                            style: TextStyle(
                              fontSize: CustomTheme.fontSize16,
                              color: DSColors.color_37424D,
                            ),
                          ),
                        ),
                      )),
                  const Icon(
                    Icons.keyboard_arrow_right,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),
        const DSDivider(),
        SizedBox(
          height: 48,
          child: DSTouchable(
            onPress: editTagOnPress,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.keyboard_arrow_left,
                    size: 18,
                  ),
                  const SizedBox(width: 12),
                  DSText(
                    data: tagNameStr,
                    style: TextStyle(
                      fontSize: CustomTheme.fontSize16,
                      color: DSColors.color_37424D,
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      constraints: const BoxConstraints(
                        maxWidth: 200,
                      ),
                      child: DSText(
                        data: '乱玩玩的',
                        softWrap: true,
                        style: TextStyle(
                          fontSize: CustomTheme.fontSize16,
                          color: DSColors.color_37424D,
                        ),
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.keyboard_arrow_right,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),
        const DSDivider(),
        SizedBox(
          height: 48,
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 8),
            child: Row(
              children: [
                const Icon(
                  Icons.keyboard_arrow_left,
                  size: 18,
                ),
                const SizedBox(width: 12),
                DSText(
                  data: '联系电话',
                  style: TextStyle(
                    fontSize: CustomTheme.fontSize16,
                    color: DSColors.color_37424D,
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: SizedBox(
                    width: 200,
                    child: TextField(
                      controller: phoneController,
                      textAlign: TextAlign.end,
                      keyboardType: TextInputType.phone,
                      style: TextStyle(
                          color: DSColors.black3, fontSize: CustomTheme.fontSize12),
                      decoration: InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: "请输入电话",
                          hintStyle: TextStyle(color: DSColors.color_CC,
                              fontSize: CustomTheme.fontSize14),
                          contentPadding: EdgeInsets.zero),
                      onChanged: (val) {
                        _checkInController.phone = val;
                      },
                    ),
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_right,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
