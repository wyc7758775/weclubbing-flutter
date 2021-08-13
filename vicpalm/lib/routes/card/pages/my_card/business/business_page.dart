import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/30 15:12
/// 说明: 商务名片
@GetXRouteGetPage(name: CardPageKeys.business)
class BusinessPage extends StatefulWidget {
  ///
  const BusinessPage({Key? key}) : super(key: key);

  @override
  _BusinessPageState createState() => _BusinessPageState();
}

class _BusinessPageState extends State<BusinessPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("商务名片"),
        actions: [
          DSTouchable(
            onPress: () {
              DSActionSheet.show(
                actions: <DSActionSheetItem>[
                  DSActionSheetItem(name: '编辑名片', color: DSColors.blue),
                  DSActionSheetItem(name: '删除名片', color: DSColors.red),
                ],
                cancelText: '取消',
                fullWidth: true,
                onSelect: (item, index) {
                  if (index == 0) {
                    Get.toNamed<dynamic>(CardPageKeys.chooseCardTemplate);
                  } else if (index == 1) {
                    DSDialog.show(
                      titleText: '提示',
                      messageText: '是否要删除该名片',
                    );
                  }
                },
              );
            },
            child: const Padding(
              padding:  EdgeInsets.only(right: 16,),
              child: Icon(Icons.menu,color: Colors.white,),
            ),
          ),
        ],
      ),
    );
  }
}
