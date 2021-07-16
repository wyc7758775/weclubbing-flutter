import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/exchange_business_cards_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 交换名片
@GetXRouteGetPage(
  name: CardPageKeys.exchangeBusinessCards,
)
class ExchangeBusinessCardsPage extends StatefulWidget {
  /// 构造
  const ExchangeBusinessCardsPage({Key? key}) : super(key: key);

  @override
  _ExchangeBusinessCardsPageState createState() =>
      _ExchangeBusinessCardsPageState();
}

class _ExchangeBusinessCardsPageState extends State<ExchangeBusinessCardsPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "名片交换记录",
      // leading: const Icon(
      //   Icons.arrow_back_ios,
      //   color: Colors.black,
      //   size: 18,
      // ),
      leadingColor: Colors.black,
      appBarColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: ListView.builder(
        itemCount: 100,
        itemBuilder: (BuildContext context, int index) {
          return const ExchangeBusinessCardsItemPage();
        },
      ),
    );
  }
}
