import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/bindings/view_more_member_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/controller/view_more_member_controller.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/view_more_list/bindings/view_more_member_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: ViewMoreListPageKeys.viewMoreList, binding: ViewMoreMemberBinding)
class ViewMoreListPage extends GetView<dynamic> {
  /// 设置控制器
  final _viewMoreMemberController = Get.find<ViewMoreMemberController>();
  int pageIndex = 1;

  ///membertype要查看的列表
  Map<String, dynamic> dic = Get.parameters;

  ///
  ViewMoreListPage({Key? key}) : super(key: key);

  void tapAction(int index, BuildContext context) {
// Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
  }

  void getDataFromService() {
    var str = dic["memberType"] as String;

    String merchantCode = "";
    if (dic.isNotEmpty && dic["merchantCode"] != null) {
      merchantCode = dic["merchantCode"] as String;
    }

    String userId = "";
    if (dic.isNotEmpty && dic["userId"] != null) {
      userId = dic["userId"] as String;
    }

    var grade = str;
    switch (grade) {
      case "CareerPartner":
        {
          //获取和活泼人列表
          _viewMoreMemberController.getClerkListWithAll(
              merchantCode: merchantCode,
              orderBy: "desc",
              orderValue: "amount",
              role: "all",
              index: pageIndex,
              limit: 10); //parentUserId
        }
        break;
      case "SharesPartner":
        {
          //获取和活泼人列表
          _viewMoreMemberController.getClerkListWithAll(
              merchantCode: merchantCode,
              orderBy: "desc",
              orderValue: "amount",
              role: "all",
              index: pageIndex,
              limit: 10,
              parentUserId: userId); //parentUserId
        }
        break;
      case "Agent":
        {
          //获取代理商列表
          _viewMoreMemberController.getAgentListModel(
              merchantCode, "desc", "amount", pageIndex, 10);
        }
        break;
      case "CustomerMerchant":
        {
          //获取商家客户列表
          _viewMoreMemberController.getCustomerMerchantListModel(
              merchantCode, "desc", "amount", pageIndex.toString(), "10");
        }
        break;
      case "CustomerClerk":
        {
          //获取合伙人客户列表
          _viewMoreMemberController.getCustomerClerkListModel(merchantCode,
              "desc", "amount", pageIndex.toString(), "10", userId);
        }
        break;
      default:
        {}
        break;
    }
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    var str = dic["memberType"] as String;
    getDataFromService();
    print(str);
    return Scaffold(
        backgroundColor: const Color(0xffF5F5F5),
        appBar: const DSNavBar(
            title: Text("人员管理",
                style: TextStyle(
                    color: CustomTheme.naviBarTitleColor, //设置字体颜色
                    fontSize: CustomTheme.fontSize18,
                    fontFamily: CustomTheme.fontFamily //设置字体大小ß
                    ))),
        body: Column(
          children: [
            Expanded(child: Obx(() {
              return EasyRefresh(
                onRefresh: () async {
                  pageIndex = 1;
                  getDataFromService();
                },
                onLoad: () async {
                  pageIndex = pageIndex + 1;
                  getDataFromService();
                },
                child: ListView.separated(
                    padding:
                        const EdgeInsets.only(left: 12, right: 12, top: 10),
                    itemCount: str == "Agent"
                        ? _viewMoreMemberController.agentList.length
                        : str == "CareerPartner" || str == "SharesPartner"
                            ? _viewMoreMemberController.clerkList.length
                            : str == "CustomerMerchant"
                                ? _viewMoreMemberController
                                    .customerMerchantList.length
                                : str == "CustomerClerk"
                                    ? _viewMoreMemberController
                                        .customerClerkList.length
                                    : 0,
                    separatorBuilder: (context, index) {
                      return Container(
                        color: const Color(0xfff5f5f5),
                        height: 10,
                      );
                    },
                    itemBuilder: (context, index) {
                      /*加载到底部时且集合数量小于100的话，获取更多数据*/
                      // if (index == list.length - 1 && list.length < 100) {
                      //   _getMoreData(index);
                      // }
                      var grade = str;
                      switch (grade) {
                        case "CareerPartner":
                          {
                            return
                                // Obx((){return
                                _buildListItemCareerPartner(context, index);
                            // });
                          }
                        case "SharesPartner":
                          {
                            return
                                // Obx((){return
                                _buildListItemCareerPartner(context, index);
                            // });
                          }
                          break;
                        case "Agent":
                          {
                            return
                                // Obx((){return
                                _buildListItemAgent(context, index);
                            // });
                          }
                          break;
                        case "CustomerMerchant":
                          {
                            return
                                // Obx((){return
                                _buildListItemCustomer(context, index);
                            // });
                          }
                        case "CustomerClerk":
                          {
                            return
                                // Obx((){return
                                _buildListItemCustomer(context, index);
                            // });
                          }
                          break;
                        default:
                          {
                            return
                                // Obx((){return
                                _buildListItemCareerPartner(context, index);
                            // });
                          }
                          break;
                      }
                      // return memberType==MemberType.CareerPartner?_buildListItemCareerPartner(context, index):memberType==MemberType.SharesPartner?_buildListItemSharesPartner(context, index):memberType==MemberType.Agent?_buildListItemAgent(context, index):memberType==MemberType.Customer?_buildListItemCustomer(context, index):_buildListItemMerchant(context, index);
                    }),
              );
            })),
          ],
        ));
  }

// 列表项1
  Widget _buildListItemMerchant(BuildContext context, int index) {
    return Obx(() {
      return MemberCell(
        cell_index: index,
        itemModel: _viewMoreMemberController.clerkList[index],
        memberType: MemberType.Merchant,
        borderRadius: 0,
      );
    });
  }

// 列表项1
  Widget _buildListItemCareerPartner(BuildContext context, int index) {
    return Obx(() {
      return MemberCell(
        cell_index: index,
        itemModel: _viewMoreMemberController.clerkList[index],
        memberType: _viewMoreMemberController.clerkList.length > index &&
                _viewMoreMemberController.clerkList[index].role == "1"
            ? MemberType.CareerPartner
            : MemberType.SharesPartner,
        borderRadius: 0,
      );
    });
  }

// 列表项1
  Widget _buildListItemSharesPartner(BuildContext context, int index) {
    return Obx(() {
      return MemberCell(
        cell_index: index,
        itemModel: _viewMoreMemberController.clerkList[index],
        memberType: MemberType.SharesPartner,
        borderRadius: 0,
      );
    });
  }

// 列表项
  Widget _buildListItemAgent(BuildContext context, int index) {
    return Obx(() {
      return GestureDetector(
        onTap: () {
          Get.toNamed<dynamic>(AgentDetailsPageKeys.agentDetails,
              arguments: _viewMoreMemberController.agentList[index]);
        },
        child: MemberCell(
          cell_index: index,
          itemModel: _viewMoreMemberController.agentList[index],
          memberType: MemberType.Agent,
          borderRadius: 0,
        ),
      );
    });
  }

// 列表项
  Widget _buildListItemCustomer(BuildContext context, int index) {
    return GestureDetector(
        onTap: () {
          Get.toNamed<dynamic>(CustomerDataPageKeys.customerDetails,
              parameters: {
                "memberType":
                    (dic["memberType"] as String == "CustomerMerchant")
                        ? "CustomerMerchant"
                        : "CustomerClerk"
              },
              arguments: (dic["memberType"] as String == "CustomerMerchant")
                  ? _viewMoreMemberController.customerMerchantList[index]
                  : _viewMoreMemberController.customerClerkList[index]);
        },
        child: MemberCell(
          cell_index: index,
          itemModel: (dic["memberType"] as String == "CustomerMerchant")
              ? _viewMoreMemberController.customerMerchantList[index]
              : _viewMoreMemberController.customerClerkList[index],
          memberType: (dic["memberType"] as String == "CustomerMerchant")
              ? MemberType.CustomerMerchant
              : MemberType.CustomerClerk,
          borderRadius: 0,
        ));
  }
}
