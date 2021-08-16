import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/shopping_panel_item_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/26 19:59
/// 说明: 购物面板
class ShoppingPanelPage extends StatefulWidget {
  /// 构造函数
  const ShoppingPanelPage({Key? key}) : super(key: key);

  @override
  _ShoppingPanelPageState createState() => _ShoppingPanelPageState();
}

class _ShoppingPanelPageState extends State<ShoppingPanelPage> {
  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  Future<bool> _refresh() async {
    await _loadData();

    return true;
  }

  Future<void> _loadData({bool isRefresh = false}) async {
    if (isRefresh) {
      _shoppingPanelController.page = 1;
    }
    await _shoppingPanelController.getData();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: 60,
              padding: const EdgeInsets.only(left: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: DSText(
                      data:
                          _shoppingPanelController.cardMallGoodsList.isNotEmpty
                              ? _shoppingPanelController
                                  .cardMallGoodsList[0].merchant?.name
                              : "",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: DSColors.blue,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(.6),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(120),
                          bottomLeft: Radius.circular(120),
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            offset: Offset(0.0, 5.0), //阴影xy轴偏移量
                            blurRadius: 5.0, //阴影模糊程度
                            // spreadRadius: 1.0 //阴影扩散程度
                          )
                        ]),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.all(
                              Radius.circular(120),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(2),
                            child: Container(
                              padding: EdgeInsets.all(1),
                              decoration: BoxDecoration(
                                // color: Colors.deepOrangeAccent,
                                border: Border.all(
                                  color: DSColors.white,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_ios_outlined,
                                size: 12,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            "进入店铺",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                return EasyRefresh(
                  controller: _shoppingPanelController.easyRefreshController,
                  onRefresh: _refresh,
                  onLoad: _loadData,
                  child: ListView.builder(
                    itemCount:
                        _shoppingPanelController.cardMallGoodsList.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        margin: const EdgeInsets.only(
                          top: 12,
                          left: 16,
                          right: 16,
                        ),
                        child: ShoppingPanelItemPage(
                          item:
                              _shoppingPanelController.cardMallGoodsList[index],
                          onItem: (value) {
                            print('print 09:38: ${value.toJson()}');
                          },
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
