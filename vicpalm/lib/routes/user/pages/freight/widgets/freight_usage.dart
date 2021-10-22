import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/freight_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/freight_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 新增/编辑/复制新建地址页
@GetXRouteGetPage(name: UserPageKeys.freightUsage, binding: FreightBinding)
class FreightUsage extends StatelessWidget {
  /// 控制器
  final controller = Get.find<FreightController>();
  @override
  Widget build(BuildContext context) {
    print("code");
    print(controller.getUsagePage(logistictempCode: "code"));
    return PageWidget(
        titleLabel: "使用情况",
        body: SizedBox(
          child: Container(
            margin: EdgeInsets.fromLTRB(20, 20, 20, 0),
            color: Colors.white,
            height: 215,
            child: Column(
              children: [
                Container(
                  height: 80,
                  //color: Colors.black12,
                  child: Container(
                    margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
                    child: Row(
                      children: [
                        Container(
                          color: Colors.blue,
                          width: 80,
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 20),
                          color: Colors.blue,
                          width: 80,
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 20),
                          color: Colors.blue,
                          width: 80,
                        )
                      ],
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 5),
                  child: Row(
                    children: [
                      Text(
                        "皮卡丘摆件（不发货勿拍）",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 5),
                  child: Row(
                    children: [
                      Text(
                        "库存数：1",
                        style: TextStyle(color: Colors.blue),
                      ),
                      Expanded(child: SizedBox()),
                      Text("已关联在售商品：0",
                          style: TextStyle(color: Colors.black54)),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 5),
                  child: Row(
                    children: [
                      Text(
                        "运费模板：包邮",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 10),
                  height: 1,
                  color: Colors.black12,
                ), //分割线
                Row(
                  children: [
                    Expanded(child: SizedBox()),
                    Container(
                      margin: EdgeInsets.fromLTRB(0, 10, 20, 0),
                      height: 30,
                      width: 95,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black54,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                      child: Center(
                          child: Text(
                        "查看关联在售",
                        style: TextStyle(color: Colors.black54),
                      )),
                    )
                  ],
                )
              ],
            ),
          ),
        ));
  }
}
