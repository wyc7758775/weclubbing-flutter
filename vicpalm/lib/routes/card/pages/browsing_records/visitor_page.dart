import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/browsing_records/browsing_records_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_clerk_customer_List_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_min_brows_load_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/browsing_records/visitor_item_page.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 浏览记录-访客
class VisitorPage extends StatefulWidget {
  /// 构造
  const VisitorPage({Key? key}) : super(key: key);

  @override
  _VisitorPageState createState() => _VisitorPageState();
}

class _VisitorPageState extends State<VisitorPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// 控制器
  final _browsingRecordsController = Get.find<BrowsingRecordsController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: DSList<GetClerkCustomerListDataList>.list(
        listController: _browsingRecordsController.visitorController,
        requestNetworkData: _browsingRecordsController.getClerkCustomerLists,
        itemBuilder: (GetClerkCustomerListDataList item, int index) {
          return Container(
            padding: EdgeInsets.only(
              left: DSCommonStyles.spacingSm,
              top: DSCommonStyles.spacingSm,
              right: DSCommonStyles.spacingSm,
            ),
            child: VisitorItemPage(
              headImg: item.customerHeadimg,
              title: item.customer,
            ),
          );
        },
      ),
    );
  }
}
