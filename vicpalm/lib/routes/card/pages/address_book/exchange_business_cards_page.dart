import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/exchange_business_cards_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/exchange_business_cards_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_apply_list_response_entity.dart';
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
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "名片交换记录",
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: DSList<GetApplyListResponseData>.list(
          listController: _exchangeBusinessCardsController.applyController,
          requestNetworkData: _exchangeBusinessCardsController.getApplyLists,
          itemBuilder: (GetApplyListResponseData item, int index) {
            return ExchangeBusinessCardsItemPage(
              item: item,
              isShowBorder: true,
              onAgree: (value) {
                _exchangeBusinessCardsController.handleExchangeClerks(
                  item: item,
                );
              },
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
