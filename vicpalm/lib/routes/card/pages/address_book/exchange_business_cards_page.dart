import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/exchange_business_cards_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/exchange_business_cards_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/exchange_business_cards_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/exchange_business_cards_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// 交换名片
@GetXRouteGetPage(
  name: CardPageKeys.exchangeBusinessCards,
  binding: ExchangeBusinessCardsBinding,
)
class ExchangeBusinessCardsPage extends StatefulWidget {
  /// 构造
  const ExchangeBusinessCardsPage({Key? key}) : super(key: key);

  @override
  _ExchangeBusinessCardsPageState createState() =>
      _ExchangeBusinessCardsPageState();
}

class _ExchangeBusinessCardsPageState extends State<ExchangeBusinessCardsPage> {
  /// 控制器
  final _exchangeBusinessCardsController =
      Get.find<ExchangeBusinessCardsController>();

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _loadData(isRefresh: true);
    });
  }

  Future<bool> _refresh() async {
    await _loadData(isRefresh: true);
    return true;
  }

  Future<void> _loadData({bool isRefresh = false}) async {
    if (isRefresh) {
      _exchangeBusinessCardsController.pageIndex = 1;
    } else {
      _exchangeBusinessCardsController.pageIndex++;
    }
    await _exchangeBusinessCardsController.getApplyLists();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "名片交换记录",
      body: SafeArea(
        child: Obx(() {
          return EasyRefresh(
            /// 下拉刷新
            onRefresh: _refresh,

            /// 上拉加载
            onLoad: _loadData,
            controller: _exchangeBusinessCardsController.easyRefreshController,
            child: ListView.builder(
              itemCount: _exchangeBusinessCardsController.dataList.length,
              itemBuilder: (BuildContext context, int index) {
                return ExchangeBusinessCardsItemPage(
                  item: _exchangeBusinessCardsController.dataList[index],
                  isShowBorder:
                      _exchangeBusinessCardsController.dataList.length - 1 !=
                          index,
                );
              },
            ),
          );
        }),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
