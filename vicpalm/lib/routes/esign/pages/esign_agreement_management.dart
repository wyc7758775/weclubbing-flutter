import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/bindings/agreement_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/widgets/esign_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
export 'package:com_weclubbing_vicpalm/routes/esign/bindings/agreement_list_bindings.dart';

@GetXRouteGetPage(
    name: EsignPageKeys.agreementManagement,
    binding: AgreementListBinding,
    middlewares: [
      MustSignIn,
    ],
)

/// 协议管理列表
class EsingAgreementManagement extends StatelessWidget {

  /// 控制器
  final _controller = Get.put(EsignController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(title: Text("协议管理",
          style: TextStyle(
              color: CustomTheme.naviBarTitleColor, //设置字体颜色
              fontSize: CustomTheme.fontSize18,
              fontFamily: CustomTheme.fontFamily //设置字体大小ß
          ))),
      body: DSList<List<AgreementListItem>>.list(
        listController: _controller.listController,
        requestNetworkData: _controller.getAgreementList,
        itemBuilder: _buildItem,
      ),
    );
  }

  Widget _buildAgreementItem(AgreementListItem item) {
    return EsignListItem(item: item);
  }

  Widget _buildItem(List<AgreementListItem> list, int index) {
    final childrenList = <Widget>[];
    for (int i = 0; i < list.length; i++) {
      final AgreementListItem item = list[i];
      childrenList.add(_buildAgreementItem(item));
      // 下划线
      if (i < list.length - 1) {
        childrenList.add(
            Container(
              margin: const EdgeInsets.only(left:58),
              color: const Color(0xF1F2F5FF),
              child: const SizedBox(
                height: 1,
                width: 281,
              ),
            )
        );
      }
    }
    if (childrenList.isEmpty) {
      return Container();
    }
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      padding: const EdgeInsets.only(left:12, right:12),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: Colors.white,
      ),
      child: Column(
        children: childrenList,
      ),
    );
  }
}
