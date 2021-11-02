import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 协议列表item
class EsignListItem extends StatelessWidget {
  ///
  const EsignListItem({
    Key? key,
    required this.item,
  }) : super(key: key);

  /// 数据
  final AgreementListItem item;

  /// item点击处理
  void itemOnPress() {
    final Map<String, dynamic> params = <String, dynamic>{};
    params['protocolData'] = item;
    Get.toNamed<dynamic>(EsignPageKeys.protocolDetail, arguments: params);
  }

  @override
  Widget build(BuildContext context) {
    final String? img = item.logoUrl;
    String signDateStr = '';
    if (item.type != 'agent') {
      if (item.signDate != null && item.dueDate != null) {
        signDateStr = '有效期' + item.signDate! + '至' + item.dueDate!;
      }
    }
    return DSTouchable(
      onPress: itemOnPress,
      child: Container(
        alignment: Alignment.center,
        constraints: const BoxConstraints(
            minHeight: 74
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            SizedBox(
              height: 34,
              width: 34,
              child: img != null
                  ? DSImage.network(
                      img,
                      height: 34,
                      width: 34,
                    )
                  : null,
            ),
            const SizedBox(
              width: 12,
            ),
            Expanded(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "${item.fileName}",
                          style: TextStyle(
                              color: DSColors.black3,
                              fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  if (signDateStr.isNotEmpty)
                    Column(
                      children: [
                        const SizedBox(
                          height: 12,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                signDateStr,
                                style:
                                const TextStyle(color: Color(0xff858C96), fontSize: 11),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            Text(
              "${item.tip}",
              style: const TextStyle(
                color: Color(0xff2e6dff),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
