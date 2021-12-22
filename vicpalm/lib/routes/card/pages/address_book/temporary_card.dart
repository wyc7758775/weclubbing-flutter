import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/temporary_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/temporary_card_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/card/bindings/temporary_card_bindings.dart';

/// create by 韦斌 on 2021/9/22 19:25
/// 说明: 临时名片
@GetXRouteGetPage(
  name: CardPageKeys.temporaryCard,
  binding: TemporaryCardBinding,
)
class TemporaryCard extends StatefulWidget {
  /// 构造函数
  const TemporaryCard({Key? key}) : super(key: key);

  @override
  _TemporaryCardState createState() => _TemporaryCardState();
}

class _TemporaryCardState extends State<TemporaryCard> {
  /// 控制器
  final _temporaryCardController = Get.find<TemporaryCardController>();

  /// 排序视图
  Container conditionScreeningView(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 36,
      color: DSColors.white,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: filterMenu(),
          )
        ],
      ),
    );
  }

  /// 筛选菜单
  List<Widget> filterMenu({String? text}) {
    final List<Widget> viewList =
        _temporaryCardController.filterList.asMap().keys.map(
      (index) {
        return Expanded(
          child: DSTouchable(
            onPress: () async {
              if (_temporaryCardController.currentFilterIndex == index) {
                if (_temporaryCardController.filterList[index]["index"] == 0) {
                  _temporaryCardController.handleFilterListIndex(index, 1);
                } else {
                  _temporaryCardController.handleFilterListIndex(index, 0);
                }
              }

              _temporaryCardController.currentFilterIndex = index;
              _temporaryCardController.temporaryClerkController.refresh();
            },
            child: Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DSText(
                    data: _temporaryCardController.filterList[index]["dataList"]
                            [0]["value"]
                        .toString(),
                    style: TextStyle(
                      color:
                          index == _temporaryCardController.currentFilterIndex
                              ? DSColors.black
                              : DSColors.color_858C96,
                    ),
                  ),
                  Icon(
                    index == _temporaryCardController.currentFilterIndex
                        ? _temporaryCardController.filterList[index]["index"] ==
                                0
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down
                        : Icons.unfold_more_outlined,
                    size: index == _temporaryCardController.currentFilterIndex
                        ? 22
                        : 14,
                    color: index == _temporaryCardController.currentFilterIndex
                        ? DSColors.black
                        : DSColors.color_858C96,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ).toList();

    return viewList;
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "临时名片",
      body: Container(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 1,
              ),
              child: conditionScreeningView(context),
            ),
            Expanded(
              child: DSList<GetTemporaryClerkResponseDataList>.list(
                listController:
                    _temporaryCardController.temporaryClerkController,
                requestNetworkData:
                    _temporaryCardController.getTemporaryClerkLists,
                itemBuilder:
                    (GetTemporaryClerkResponseDataList item, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TemporaryCardItem(
                      headImg: item.headimg,
                      name: item.name,
                      phone: item.phone,
                      id: item.id ?? 0,
                      onTap: () {
                        Get.toNamed<dynamic>(
                          CardPageKeys.temporaryCardDetails,
                          arguments: {
                            "item": item,
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
