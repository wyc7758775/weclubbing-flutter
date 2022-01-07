import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_partner_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_partner_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/pages/business_team_manager_search_more_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_partner_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: BusinessTeamManagerPageKeys.businessTeamManagerSearchMore,
  binding: BusinessTeamPartnerListBindings,
)

/// 旗下合伙人界面
class BusinessTeamManagerSearchMorePage extends GetView<dynamic> {
  ///
  BusinessTeamManagerSearchMorePage({
    Key? key,
  }) : super(key: key);

  /// 设置控制器
  final _businessTeamPartnerListController =
      Get.find<BusinessTeamPartnerListController>();

  ///
  int pageIndex = 1;

  ///
  final orderValue = "amount".obs;

  ///
  final startTime =
      (DateTime(2017, 1, 1).format(format: "yyyy-MM-dd").toString() +
              " 00:00:00")
          .obs;

  ///
  final endtTime =
      (DateTime.now().format(format: "yyyy-MM-dd").toString() + " 23:59:59")
          .obs;

  ///
  Map<String, dynamic> dic = Get.parameters;

  ///
  List<String> cellItemList = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',
  ];

  ///
  void getDataFromService() {
    _businessTeamPartnerListController.businseeTeamPartnerListAction(
      storeCode: "6",
      beginDate: startTime.value.toString(),
      endDate: endtTime.value.toString(),
    );
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    getDataFromService();

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
        title: Text(
          "旗下精英",
          style: TextStyle(
              color: CustomTheme.naviBarTitleColor, //设置字体颜色
              fontSize: CustomTheme.fontSize18,
              fontFamily: CustomTheme.fontFamily //设置字体大小ß
              ),
        ),
      ),
      body: Column(
        children: [
          GestureDetector(
            onTap: () {},
            child: DSSearch(
              placeholder: "请输入关键字",
              showIcon: true,
              showClear: false,
              onChange: (v) {},
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          SizedBox(
            height: 40,
            width: MediaQuery.of(context).size.width - 20,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    constraints: BoxConstraints(
                        maxWidth: (MediaQuery.of(context).size.width - 48) / 3,
                        minWidth: 70),
                    child: Stack(
                      alignment: AlignmentDirectional.centerStart,
                      children: const [
                        Text("订单量"),
                        Positioned(
                          right: 10,
                          child: Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    constraints: BoxConstraints(
                        maxWidth: (MediaQuery.of(context).size.width - 48) / 3,
                        minWidth: 70),
                    child: Stack(
                      alignment: AlignmentDirectional.centerStart,
                      children: const [
                        Text("销售额"),
                        Positioned(
                            right: 10,
                            child: Icon(
                              Icons.arrow_drop_down,
                              color: Colors.white,
                            )),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  height: 24,
                  child: Row(children: [
                    Image.asset('assets/images/icon_search.png',
                        width: 12, height: 12),
                    SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      child: Obx(
                        () {
                          return Container(
                            constraints: const BoxConstraints(
                              maxWidth: 80,
                            ),
                            child: Text(
                              startTime.substring(0, 10),
                              style: TextStyle(
                                  color: Color(0xff858C96), fontSize: 12),
                            ),
                          );
                        },
                      ),
                      onTap: () {
                        DSDatetimePicker.show(
                          visibleItemCount: 6,
                          type: DSDatetimePickerType.date,
                          onConfirm: (str) {
                            String dateString =
                                str.format(format: "yyyy-MM-dd").toString() +
                                    " 00:00:00";

                            startTime(dateString);
                            pageIndex = 1;
                            getDataFromService();
                          },
                        );
                      },
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      child: const Text(
                        "~",
                        style:
                            TextStyle(color: Color(0xff858C96), fontSize: 12),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      child: Obx(
                        () {
                          return Container(
                            constraints: const BoxConstraints(
                              maxWidth: 80,
                            ),
                            child: Text(
                              endtTime.substring(0, 10), //"2021-01-01",
                              style: const TextStyle(
                                color: Color(0xff858C96),
                                fontSize: 12,
                              ),
                            ),
                          );
                        },
                      ),
                      onTap: () {
                        DSDatetimePicker.show(
                          visibleItemCount: 6,
                          type: DSDatetimePickerType.date,
                          onConfirm: (str) {
                            String dateString =
                                str.format(format: "yyyy-MM-dd").toString() +
                                    " 23:59:59";
                            endtTime(dateString);
                            pageIndex = 1;
                            getDataFromService();
                          },
                        );
                      },
                    ),
                  ]),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: const Color(0xfff0f0f0),
                      width: 0.5, //边框宽度
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xfff0f0f0), //阴影颜色
                        blurRadius: 2, //阴影范围
                        spreadRadius: 12, //阴影浓度
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () {
              return Expanded(
                child: EasyRefresh(
                  onRefresh: () async {
                    pageIndex = 1;
                    getDataFromService();
                  },
                  child: ListView.separated(
                    padding: const EdgeInsets.only(left: 12, right: 12),
                    itemCount: _businessTeamPartnerListController
                            .businessTeamPartnerListList.isNotEmpty
                        ? _businessTeamPartnerListController
                            .businessTeamPartnerListList.length
                        : 0,
                    separatorBuilder: (context, index) {
                      return Container(
                        color: const Color(0xfff5f5f5),
                        height: 10,
                      );
                    },
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {},
                        child: GestureDetector(
                          onTap: () {
                            Get.toNamed<dynamic>(BusinessTeamManagerPageKeys
                                .businessTeamPartnerDetailsPage);
                          },
                          child: Obx(
                            () {
                              return BusinessTeamManagerSearchMoreCell(
                                model: _businessTeamPartnerListController
                                    .businessTeamPartnerListList[index],
                              );
                            },
                          ),
                        ),
                      ); //layoutCell(context,index);
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void onPress() {}
}
