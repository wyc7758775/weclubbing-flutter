import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

//定义枚举类型
enum MemberType {
  Merchant,
  CareerPartner,
  SharesPartner,
  Agent,
  CustomerMerchant,
  CustomerClerk
}

///
class MemberCell extends StatelessWidget {
  ///
  final MemberType memberType;

  ///
  final int cell_index;

  ///
  final double borderRadius;

  ///
  final dynamic itemModel;

  ///
  MemberCell(
      {Key? key,
      required this.memberType,
      required this.itemModel,
      required this.cell_index,
      required this.borderRadius})
      : super(key: key);

  ///
  List<String> cellItemListMerchant = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',
  ];

  ///
  List<String> cellItemListCareerPartner = [
    '总销量(单)',
    '商品分享数(次)',
    '客户总量(人)',
    '总销售金额(元)',
    '直播分享数(次)'
  ];

  ///
  List<String> cellItemListSharesPartner = [
    '总销量(单)',
    '商品分享数(次)',
    '总销售金额(元)',
    '直播分享数(次)'
  ];

  ///
  List<String> cellItemListAgent = [
    '总销量(单)',
    '货源代理总数(个)',
  ];

  ///
  List<String> cellItemListCustomer = [
    '总消费金额(元)',
    '带来收益(元)',
    '分享获客量(人)',
    '订单(个)',
    '分享(次)'
  ];

  @override
  Widget build(BuildContext context) {
    return layoutCell(context, memberType, cell_index, itemModel, borderRadius);
  }

  ///绘制cell
  Widget layoutCell(BuildContext context, MemberType cellType, int cellIndex,
      dynamic model, double cellBorderRadius) {
    return Container(
      width: MediaQuery.of(context).size.width - 24,
      height: cellType == MemberType.Agent ? 130 : 180,
      decoration: BoxDecoration(
          color: Colors.white, // 底色
          border: Border.all(
            color: const Color(0xfff0f0f0), //边框颜色
            width: 0.5, //边框宽度
          ), // 边色与边宽度
          borderRadius: BorderRadius.circular(cellBorderRadius), // 圆角也可控件一边圆角大小
          //borderRadius: BorderRadius.only(
          //  topRight: Radius.circular(10),
          // bottomRight: Radius.circular(10)) //单独加某一边圆角
          boxShadow: const [
            BoxShadow(
              color: Color(0xfff0f0f0), //阴影颜色
              blurRadius: 0, //阴影范围
              spreadRadius: 0, //阴影浓度
            ),
          ]),
      child: Column(
        children: [
          ///头像一行
          Container(
            height: 60,
            padding: EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Container(
                  width: 60,
                  padding: EdgeInsets.only(left: 12, top: 12),
                  child: Stack(
                    children: [
                      Positioned(
                          bottom: 0,
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(24.0), //弧度
                              child: Image.network(
                                (model is MemberListModelList)
                                    ? model.headImg.toString()
                                    : (model is AgentListModelList)
                                        ? model.headImg.toString()
                                        : model.customerHeadimg.toString(),
                                scale: 1.0,
                                width: 48,
                                height: 48,
                              ))),
                      // Image.asset('assets/images/ic_launcher_ios.jpg',width: 48,height: 48,)),
                      // SizedBox(width: 10,),
                      Positioned(
                        bottom: 0,
                        child: Container(
                            alignment: Alignment.center,
                            width: cellIndex > 2 ? 0 : 48,
                            height: cellIndex > 2 ? 0 : 20,
                            decoration: BoxDecoration(
                                color: cell_index > 0
                                    ? Color(0xff5ABDFF)
                                    : Color(0xff2E6DFF),
                                // 底色
                                border: Border.all(
                                  color: Color(0xff2E6DFF), //边框颜色
                                  width: 0, //边框宽度
                                ),
                                // 边色与边宽度
                                borderRadius: BorderRadius.circular(10),
                                // 圆角也可控件一边圆角大小
                                //borderRadius: BorderRadius.only(
                                //  topRight: Radius.circular(10),
                                // bottomRight: Radius.circular(10)) //单独加某一边圆角
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0xfff0f0f0), //阴影颜色
                                    blurRadius: 0, //阴影范围
                                    spreadRadius: 0, //阴影浓度
                                  ),
                                ]),
                            child: Text("TOP" + (cellIndex + 1).toString(),
                                style: TextStyle(
                                    color: Color(0xffffffff), fontSize: 12),
                                textAlign: TextAlign.center)),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 8,
                ),

                ///标题，电话，地址
                Expanded(
                    child: Container(
                  padding: EdgeInsets.only(top: 12),
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            child: Row(
                              children: [
                                Container(
                                    constraints: BoxConstraints(
                                      maxWidth: (memberType ==
                                                  MemberType.CustomerMerchant ||
                                              memberType ==
                                                  MemberType.CustomerClerk)
                                          ? MediaQuery.of(context).size.width -
                                              48 -
                                              48 -
                                              8 * 2 -
                                              40
                                          : MediaQuery.of(context).size.width -
                                              48 -
                                              48 -
                                              8 * 3 -
                                              40 -
                                              90,
                                    ),
                                    child: Text(
                                        ((model is AgentListModelList)
                                            ? model.merchantName
                                            : ((model
                                                    is CustomerMerchantListModelList)
                                                ? model.customer
                                                : ((model
                                                        is CustomerClerkListModelList)
                                                    ? model.customer
                                                    : ((model
                                                            is MemberListModelList)
                                                        ? model.name
                                                        : "")))) ?? '',
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        style: TextStyle(
                                            color: Color(0xff27292B),
                                            fontSize: 14),
                                        textAlign: TextAlign.left)),
                                SizedBox(
                                  width: (memberType ==
                                              MemberType.CustomerMerchant ||
                                          memberType ==
                                              MemberType.CustomerClerk)
                                      ? 0
                                      : 8,
                                ),
                                Container(
                                    width: (memberType ==
                                                MemberType.CustomerMerchant ||
                                            memberType ==
                                                MemberType.CustomerClerk)
                                        ? 0
                                        : 90,
                                    height: (memberType ==
                                                MemberType.CustomerMerchant ||
                                            memberType ==
                                                MemberType.CustomerClerk)
                                        ? 0
                                        : 18,
                                    child: Text(model.phone.toString(),
                                        style: TextStyle(
                                            color: Color(0xff27292B),
                                            fontSize: 13),
                                        textAlign: TextAlign.left)),
                              ],
                            ),
                          ),
                          Container(
                              width: 40,
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text("详情",
                                        style: TextStyle(
                                            color: Color(0xffDADEE2),
                                            fontSize: 12),
                                        textAlign: TextAlign.right),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Color(0xffDADEE2),
                                      size: 12,
                                    )
                                  ]))
                        ],
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Container(
                          decoration: BoxDecoration(
                              color: (memberType ==
                                          MemberType.CustomerMerchant ||
                                      memberType == MemberType.CustomerClerk)
                                  ? Colors.white
                                  : cellType == MemberType.Agent
                                      ? Color(0xff2E6DFF)
                                      : cellType == MemberType.SharesPartner
                                          ? Color(0xff5ABDFF)
                                          : Color(0xff2E6DFF), // 底色
                              border: Border.all(
                                color: const Color(0xffffffff), //边框颜色
                                width: (memberType ==
                                            MemberType.CustomerMerchant ||
                                        memberType == MemberType.CustomerClerk)
                                    ? 0
                                    : 0.5, //边框宽度
                              ), // 边色与边宽度
                              borderRadius:
                                  BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                              //borderRadius: BorderRadius.only(
                              //  topRight: Radius.circular(10),
                              // bottomRight: Radius.circular(10)) //单独加某一边圆角
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0xffffffff), //阴影颜色
                                  blurRadius: 0, //阴影范围
                                  spreadRadius: 0, //阴影浓度
                                ),
                              ]),
                          alignment:
                              (memberType == MemberType.CustomerMerchant ||
                                      memberType == MemberType.CustomerClerk)
                                  ? Alignment.centerLeft
                                  : Alignment.center,
                          width: (memberType == MemberType.CustomerMerchant ||
                                  memberType == MemberType.CustomerClerk)
                              ? 100
                              : cellType == MemberType.Agent
                                  ? 48
                                  : 72,
                          height: 20,
                          child: Text(
                              ((memberType == MemberType.CustomerMerchant)
                                  ? (model as CustomerMerchantListModelList)
                                      .phone
                                  : (memberType == MemberType.CustomerClerk)
                                      ? (model as CustomerClerkListModelList)
                                          .phone
                                      : cellType == MemberType.Agent
                                          ? "代理商"
                                          : cellType == MemberType.SharesPartner
                                              ? "共享合伙人"
                                              : "事业合伙人") ?? '',
                              style: TextStyle(
                                  color: (memberType ==
                                              MemberType.CustomerMerchant ||
                                          memberType ==
                                              MemberType.CustomerClerk)
                                      ? Color(0xff27292B)
                                      : Color(0xffffffff),
                                  fontSize: (memberType ==
                                              MemberType.CustomerMerchant ||
                                          memberType == MemberType.CustomerClerk)
                                      ? 13
                                      : 12),
                              textAlign: TextAlign.left))
                    ],
                  ),
                ))
              ],
            ),
          ),

          // ///数据
          // ///
          // GridView.extent(
          //     maxCrossAxisExtent: 150.0,
          //     padding: const EdgeInsets.all(4.0),
          //     mainAxisSpacing: 4.0,
          //     crossAxisSpacing: 4.0,
          //     children: [Image.asset('assets/images/ic_launcher_ios.jpg',width: 48,height: 48,)]
          // ),
          SizedBox(
            height: 13,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                  width: (cellType == MemberType.Agent ||
                          cellType == MemberType.SharesPartner ||
                          cellType == MemberType.Merchant)
                      ? (MediaQuery.of(context).size.width - 44) / 2
                      : (MediaQuery.of(context).size.width - 44) / 3,
                  height: 50,
                  child: layoutItem(
                      context,
                      0,
                      cellType == MemberType.Agent
                          ? cellItemListAgent[0]
                          : cellType == MemberType.Merchant
                              ? cellItemListMerchant[0]
                              : cellType == MemberType.CareerPartner
                                  ? cellItemListCareerPartner[0]
                                  : cellType == MemberType.SharesPartner
                                      ? cellItemListSharesPartner[0]
                                      : cellItemListCustomer[0],
                      cellType == MemberType.Agent
                          ? (model != null &&
                                  (model is AgentListModelList) &&
                                  (model as AgentListModelList).orderCount !=
                                      null
                              ? (model as AgentListModelList)
                                  .orderCount
                                  .toString()
                              : "0")
                          : cellType == MemberType.Merchant
                              ? cellItemListMerchant[0]
                              : cellType == MemberType.CareerPartner
                                  ? (model != null &&
                                          (model is MemberListModelList) &&
                                          (model as MemberListModelList).orderCount !=
                                              null
                                      ? (model as MemberListModelList)
                                          .orderCount
                                          .toString()
                                      : "0")
                                  : cellType == MemberType.SharesPartner
                                      ? (model != null &&
                                              (model is MemberListModelList) &&
                                              (model as MemberListModelList)
                                                      .orderCount !=
                                                  null
                                          ? (model as MemberListModelList)
                                              .orderCount
                                              .toString()
                                          : "0")
                                      : (model != null && (model is CustomerMerchantListModelList) && (model as CustomerMerchantListModelList).amount != null
                                          ? (((model as CustomerMerchantListModelList).amount as int) / 100)
                                              .toString()
                                          : (model != null &&
                                                  (model is CustomerClerkListModelList) &&
                                                  (model as CustomerClerkListModelList).amount != null
                                              ? (((model as CustomerClerkListModelList).amount as int) / 100).toString()
                                              : "0")))),
              Container(
                  width: (cellType == MemberType.Agent ||
                          cellType == MemberType.SharesPartner ||
                          cellType == MemberType.Merchant)
                      ? (MediaQuery.of(context).size.width - 44) / 2
                      : (MediaQuery.of(context).size.width - 44) / 3,
                  height: 50,
                  child: layoutItem(
                      context,
                      0,
                      cellType == MemberType.Agent
                          ? cellItemListAgent[1]
                          : cellType == MemberType.Merchant
                              ? cellItemListMerchant[1]
                              : cellType == MemberType.CareerPartner
                                  ? cellItemListCareerPartner[1]
                                  : cellType == MemberType.SharesPartner
                                      ? cellItemListSharesPartner[1]
                                      : cellItemListCustomer[1],
                      cellType == MemberType.Agent
                          ? (model != null &&
                                  (model is AgentListModelList) &&
                                  (model as AgentListModelList).agentProductCount !=
                                      null
                              ? (model as AgentListModelList)
                                  .agentProductCount
                                  .toString()
                              : "0")
                          : cellType == MemberType.Merchant
                              ? cellItemListMerchant[0]
                              : cellType == MemberType.CareerPartner
                                  ? (model != null &&
                                          (model is MemberListModelList) &&
                                          (model as MemberListModelList).orderShares !=
                                              null
                                      ? (model as MemberListModelList)
                                          .orderShares
                                          .toString()
                                      : "0")
                                  : cellType == MemberType.SharesPartner
                                      ? (model != null &&
                                              (model is MemberListModelList) &&
                                              (model as MemberListModelList).orderShares !=
                                                  null
                                          ? (model as MemberListModelList)
                                              .orderShares
                                              .toString()
                                          : "0")
                                      : (model != null && (model is CustomerMerchantListModelList) && (model as CustomerMerchantListModelList).merchantIncome != null
                                          ? (((model as CustomerMerchantListModelList).merchantIncome as int) / 100)
                                              .toString()
                                          : (model != null &&
                                                  (model is CustomerClerkListModelList) &&
                                                  (model as CustomerClerkListModelList).clerkIncome != null
                                              ? (((model as CustomerClerkListModelList).clerkIncome as int) / 100).toString()
                                              : "0")))),
              if (cellType == MemberType.Agent ||
                  cellType == MemberType.SharesPartner ||
                  cellType == MemberType.Merchant)
                Container(
                  width: 0,
                  height: 0,
                )
              else
                Container(
                    width: (MediaQuery.of(context).size.width - 44) / 3,
                    height: 50,
                    child: layoutItem(
                        context,
                        0,
                        cellType == MemberType.CareerPartner
                            ? cellItemListCareerPartner[2]
                            : cellItemListCustomer[2],
                        cellType == MemberType.CareerPartner
                            ? (model != null &&
                                    (model is MemberListModelList) &&
                                    (model as MemberListModelList)
                                            .customerNum !=
                                        null
                                ? (model as MemberListModelList)
                                    .customerNum
                                    .toString()
                                : "0")
                            : (model != null &&
                                    (model is CustomerMerchantListModelList) &&
                                    (model as CustomerMerchantListModelList)
                                            .userCount !=
                                        null
                                ? (model as CustomerMerchantListModelList)
                                    .userCount
                                    .toString()
                                : (model != null &&
                                        (model is CustomerClerkListModelList) &&
                                        (model as CustomerClerkListModelList)
                                                .userCount !=
                                            null
                                    ? (model as CustomerClerkListModelList)
                                        .userCount
                                        .toString()
                                    : "0")))),
            ],
          ),
          if (cellType == MemberType.Agent)
            Container(
              width: 0,
              height: 0,
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                    width: (cellType == MemberType.SharesPartner || cellType == MemberType.Merchant)
                        ? (MediaQuery.of(context).size.width - 44) / 2
                        : (MediaQuery.of(context).size.width - 44) / 3,
                    height: 50,
                    child: layoutItem(
                        context,
                        0,
                        cellType == MemberType.CareerPartner
                            ? cellItemListCareerPartner[3]
                            : (memberType == MemberType.CustomerMerchant ||
                                    memberType == MemberType.CustomerClerk)
                                ? cellItemListCustomer[3]
                                : cellType == MemberType.Merchant
                                    ? cellItemListMerchant[2]
                                    : cellItemListSharesPartner[2],
                        cellType == MemberType.Merchant
                            ? cellItemListMerchant[0]
                            : cellType == MemberType.CareerPartner
                                ? (model != null &&
                                        (model is MemberListModelList) &&
                                        (model as MemberListModelList).amount !=
                                            null
                                    ? (((model as MemberListModelList).amount as int) / 100)
                                        .toString()
                                    : "0")
                                : cellType == MemberType.SharesPartner
                                    ? (model != null &&
                                            (model is MemberListModelList) &&
                                            (model as MemberListModelList).amount !=
                                                null
                                        ? (((model as MemberListModelList).amount as int) / 100)
                                            .toString()
                                        : "0")
                                    : (model != null &&
                                            (model
                                                is CustomerMerchantListModelList) &&
                                            (model as CustomerMerchantListModelList).orderCount !=
                                                null
                                        ? (model as CustomerMerchantListModelList)
                                            .orderCount
                                            .toString()
                                        : (model != null &&
                                                (model is CustomerClerkListModelList) &&
                                                (model as CustomerClerkListModelList).orderCount != null
                                            ? (model as CustomerClerkListModelList).orderCount.toString()
                                            : "0")))),
                Container(
                    width:
                        (cellType == MemberType.SharesPartner || cellType == MemberType.Merchant)
                            ? (MediaQuery.of(context).size.width - 44) / 2
                            : (MediaQuery.of(context).size.width - 44) / 3,
                    height: 50,
                    child: layoutItem(
                        context,
                        0,
                        cellType == MemberType.CareerPartner
                            ? cellItemListCareerPartner[4]
                            : (memberType == MemberType.CustomerMerchant ||
                                    memberType == MemberType.CustomerClerk)
                                ? cellItemListCustomer[4]
                                : cellType == MemberType.SharesPartner
                                    ? cellItemListSharesPartner[3]
                                    : "",
                        cellType == MemberType.Merchant
                            ? ""
                            : cellType == MemberType.Agent
                                ? (model != null &&
                                        (model is AgentListModelList) &&
                                        (model as AgentListModelList).orderCount !=
                                            null
                                    ? (model as AgentListModelList)
                                        .orderCount
                                        .toString()
                                    : "0")
                                : cellType == MemberType.Merchant
                                    ? cellItemListMerchant[0]
                                    : cellType == MemberType.CareerPartner
                                        ? (model != null &&
                                                (model
                                                    is MemberListModelList) &&
                                                (model as MemberListModelList).liveShares !=
                                                    null
                                            ? (model as MemberListModelList)
                                                .liveShares
                                                .toString()
                                            : "0")
                                        : cellType == MemberType.SharesPartner
                                            ? (model != null && (model is MemberListModelList) && (model as MemberListModelList).liveShares != null
                                                ? (model as MemberListModelList)
                                                    .liveShares
                                                    .toString()
                                                : "0")
                                            : (model != null &&
                                                    (model
                                                        is CustomerMerchantListModelList) &&
                                                    (model as CustomerMerchantListModelList).shares !=
                                                        null
                                                ? (model as CustomerMerchantListModelList)
                                                    .shares
                                                    .toString()
                                                : (model != null &&
                                                        (model is CustomerClerkListModelList) &&
                                                        (model as CustomerClerkListModelList).shares != null
                                                    ? (model as CustomerClerkListModelList).shares.toString()
                                                    : "0")))),
                if (cellType == MemberType.SharesPartner ||
                    cellType == MemberType.Merchant)
                  Container(
                    width: 0,
                    height: 0,
                  )
                else
                  Container(
                      width: (MediaQuery.of(context).size.width - 44) / 3,
                      height: 50,
                      child: layoutItem(context, 0, "", "")),
              ],
            )
        ],
      ),
    );
  }

  Widget layoutItem(
      BuildContext context, int index, String title, String subStr) {
    return Column(
      children: [
        Text(title,
            maxLines: 1,
            style: TextStyle(color: Color(0xff858C96), fontSize: 13),
            textAlign: TextAlign.left),
        SizedBox(
          height: 5,
        ),
        Text(subStr,
            maxLines: 1,
            style: TextStyle(color: Color(0xff27292B), fontSize: 14),
            textAlign: TextAlign.left),
      ],
    );
  }
}
