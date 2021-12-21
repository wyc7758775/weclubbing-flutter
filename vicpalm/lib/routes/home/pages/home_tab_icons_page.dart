import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_icons/weclubbing_icons.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

/// 图标实例页面
@GetXRouteGetPage(name: HomePageKeys.homeIcons)
class HomeTabIconsPage extends StatefulWidget {
  /// 构造
  const HomeTabIconsPage({Key? key}) : super(key: key);

  @override
  _HomeTabIconsPageState createState() => _HomeTabIconsPageState();
}

class _HomeTabIconsPageState extends State<HomeTabIconsPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final _safe = MediaQuery.of(context).padding.bottom;
    const size = 120.0;
    const iconSize = 36.0;
    final crossAxisCount = (MediaQuery.of(context).size.width ~/ size).floor();
    final icons = _icons.keys.toList();
    return Scaffold(
      appBar: const DSNavBar(showLeading: false, titleText: '图标集'),
      body: GridView.builder(
        padding: EdgeInsets.only(bottom: _safe + 88),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
        ),
        itemCount: icons.length,
        itemBuilder: (BuildContext context, int index) {
          final _iconKey = icons[index];
          final _icon = _icons[_iconKey];
          return Container(
            width: size,
            height: size,
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: Icon(
                    _icon,
                    color: Colors.blue,
                    size: iconSize,
                  ),
                ),
                Text(_iconKey),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// 所有图标
final _icons = <String, IconData>{
  'icon_account': WeclubbingIcons.icon_account,
  'icon_add_people': WeclubbingIcons.icon_add_people,
  'icon_add_to': WeclubbingIcons.icon_add_to,
  'icon_address': WeclubbingIcons.icon_address,
  'icon_after_sales': WeclubbingIcons.icon_after_sales,
  'icon_agent_management': WeclubbingIcons.icon_agent_management,
  'icon_agreement': WeclubbingIcons.icon_agreement,
  'icon_analyse': WeclubbingIcons.icon_analyse,
  'icon_announcement': WeclubbingIcons.icon_announcement,
  'icon_aptitude': WeclubbingIcons.icon_aptitude,
  'icon_begin': WeclubbingIcons.icon_begin,
  'icon_brightness': WeclubbingIcons.icon_brightness,
  'icon_browse_the_history': WeclubbingIcons.icon_browse_the_history,
  'icon_business_card_research': WeclubbingIcons.icon_business_card_research,
  'icon_business_card': WeclubbingIcons.icon_business_card,
  'icon_business_partner': WeclubbingIcons.icon_business_partner,
  'icon_business': WeclubbingIcons.icon_business,
  'icon_cell_phone': WeclubbingIcons.icon_cell_phone,
  'icon_chat_share': WeclubbingIcons.icon_chat_share,
  'icon_check': WeclubbingIcons.icon_check,
  'icon_circle_attention': WeclubbingIcons.icon_circle_attention,
  'icon_collection': WeclubbingIcons.icon_collection,
  'icon_collectors': WeclubbingIcons.icon_collectors,
  'icon_commodity_share': WeclubbingIcons.icon_commodity_share,
  'icon_commodity': WeclubbingIcons.icon_commodity,
  'icon_contact_number': WeclubbingIcons.icon_contact_number,
  'icon_contacts': WeclubbingIcons.icon_contacts,
  'icon_copy': WeclubbingIcons.icon_copy,
  'icon_corporate_benchmark': WeclubbingIcons.icon_corporate_benchmark,
  'icon_costome': WeclubbingIcons.icon_costome,
  'icon_crown': WeclubbingIcons.icon_crown,
  'icon_customer': WeclubbingIcons.icon_customer,
  'icon_database': WeclubbingIcons.icon_database,
  'icon_default': WeclubbingIcons.icon_default,
  'icon_delete': WeclubbingIcons.icon_delete,
  'icon_download': WeclubbingIcons.icon_download,
  'icon_dynamic': WeclubbingIcons.icon_dynamic,
  'icon_earnings_more': WeclubbingIcons.icon_earnings_more,
  'icon_earnings': WeclubbingIcons.icon_earnings,
  'icon_edit': WeclubbingIcons.icon_edit,
  'icon_emoji_pack': WeclubbingIcons.icon_emoji_pack,
  'icon_enterprise_services': WeclubbingIcons.icon_enterprise_services,
  'icon_enterprise': WeclubbingIcons.icon_enterprise,
  'icon_flow_rate': WeclubbingIcons.icon_flow_rate,
  'icon_fluency': WeclubbingIcons.icon_fluency,
  'icon_forward': WeclubbingIcons.icon_forward,
  'icon_front_and_rear_lens': WeclubbingIcons.icon_front_and_rear_lens,
  'icon_full_screen': WeclubbingIcons.icon_full_screen,
  'icon_gold': WeclubbingIcons.icon_gold,
  'icon_hd': WeclubbingIcons.icon_hd,
  'icon_heat': WeclubbingIcons.icon_heat,
  'icon_illustrate': WeclubbingIcons.icon_illustrate,
  'icon_image': WeclubbingIcons.icon_image,
  'icon_ime_out': WeclubbingIcons.icon_ime_out,
  'icon_individual': WeclubbingIcons.icon_individual,
  'icon_information': WeclubbingIcons.icon_information,
  'icon_integral': WeclubbingIcons.icon_integral,
  'icon_larger_image': WeclubbingIcons.icon_larger_image,
  'icon_learn': WeclubbingIcons.icon_learn,
  'icon_like': WeclubbingIcons.icon_like,
  'icon_live_broadcast': WeclubbingIcons.icon_live_broadcast,
  'icon_lock': WeclubbingIcons.icon_lock,
  'icon_man': WeclubbingIcons.icon_man,
  'icon_manage': WeclubbingIcons.icon_manage,
  'icon_member': WeclubbingIcons.icon_member,
  'icon_membership': WeclubbingIcons.icon_membership,
  'icon_merchandise_management': WeclubbingIcons.icon_merchandise_management,
  'icon_money': WeclubbingIcons.icon_money,
  'icon_more': WeclubbingIcons.icon_more,
  'icon_other_features': WeclubbingIcons.icon_other_features,
  'icon_payment': WeclubbingIcons.icon_payment,
  'icon_phone': WeclubbingIcons.icon_phone,
  'icon_photograph': WeclubbingIcons.icon_photograph,
  'icon_physical_goods': WeclubbingIcons.icon_physical_goods,
  'icon_positioning': WeclubbingIcons.icon_positioning,
  'icon_pr_code': WeclubbingIcons.icon_pr_code,
  'icon_promoter': WeclubbingIcons.icon_promoter,
  'icon_promotional_benefits': WeclubbingIcons.icon_promotional_benefits,
  'icon_publish': WeclubbingIcons.icon_publish,
  'icon_radar': WeclubbingIcons.icon_radar,
  'icon_ranking_of_enterprises': WeclubbingIcons.icon_ranking_of_enterprises,
  'icon_real_estate': WeclubbingIcons.icon_real_estate,
  'icon_receipt_1': WeclubbingIcons.icon_receipt_1,
  'icon_receipt': WeclubbingIcons.icon_receipt,
  'icon_recommend': WeclubbingIcons.icon_recommend,
  'icon_red_envelope': WeclubbingIcons.icon_red_envelope,
  'icon_refund': WeclubbingIcons.icon_refund,
  'icon_renewal': WeclubbingIcons.icon_renewal,
  'icon_reply': WeclubbingIcons.icon_reply,
  'icon_sales_volume': WeclubbingIcons.icon_sales_volume,
  'icon_sales': WeclubbingIcons.icon_sales,
  'icon_sd': WeclubbingIcons.icon_sd,
  'icon_search': WeclubbingIcons.icon_search,
  'icon_set_up': WeclubbingIcons.icon_set_up,
  'icon_share': WeclubbingIcons.icon_share,
  'icon_shared_partner': WeclubbingIcons.icon_shared_partner,
  'icon_shipments': WeclubbingIcons.icon_shipments,
  'icon_shopping_cart_subtract': WeclubbingIcons.icon_shopping_cart_subtract,
  'icon_shopping_cart': WeclubbingIcons.icon_shopping_cart,
  'icon_shut_down': WeclubbingIcons.icon_shut_down,
  'icon_sift': WeclubbingIcons.icon_sift,
  'icon_small_image': WeclubbingIcons.icon_small_image,
  'icon_small_screen': WeclubbingIcons.icon_small_screen,
  'icon_supply_square': WeclubbingIcons.icon_supply_square,
  'icon_survey': WeclubbingIcons.icon_survey,
  'icon_sweep': WeclubbingIcons.icon_sweep,
  'icon_tab_more': WeclubbingIcons.icon_tab_more,
  'icon_team': WeclubbingIcons.icon_team,
  'icon_ticket': WeclubbingIcons.icon_ticket,
  'icon_ultra_clear': WeclubbingIcons.icon_ultra_clear,
  'icon_update': WeclubbingIcons.icon_update,
  'icon_upgrade': WeclubbingIcons.icon_upgrade,
  'icon_value_added_services': WeclubbingIcons.icon_value_added_services,
  'icon_verification': WeclubbingIcons.icon_verification,
  'icon_video': WeclubbingIcons.icon_video,
  'icon_virtual_goods': WeclubbingIcons.icon_virtual_goods,
  'icon_voice_off': WeclubbingIcons.icon_voice_off,
  'icon_voice_off2': WeclubbingIcons.icon_voice_off2,
  'icon_voice': WeclubbingIcons.icon_voice,
  'icon_wallet': WeclubbingIcons.icon_wallet,
  'icon_wechat': WeclubbingIcons.icon_wechat,
  'icon_withdraw': WeclubbingIcons.icon_withdraw,
  'icon_withdrawals': WeclubbingIcons.icon_withdrawals,
  'icon_woman': WeclubbingIcons.icon_woman,
};
