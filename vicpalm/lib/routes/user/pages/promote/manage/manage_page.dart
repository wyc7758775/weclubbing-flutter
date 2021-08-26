import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/protocol/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/8/16 16:44
/// 说明: 推广管理
class ManagePage extends StatefulWidget {
  /// 构造函数
  const ManagePage({Key? key}) : super(key: key);

  @override
  _ManagePageState createState() => _ManagePageState();
}

class _ManagePageState extends State<ManagePage>
    with SingleTickerProviderStateMixin {
  final _promoteController = Get.find<PromoteController>();

  final List<String> _incomeAndEnterpriseItemList = ["收入", "企业数"];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _incomeAndEnterpriseItemList.length,
      vsync: this,
    );
  }

  /// 推广员
  Widget promoterView() {
    return Container(
      margin: EdgeInsets.only(
        top: 12,
        left: 12,
        right: 12,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            height: 45,
            child: Row(
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: NetworkImage(
                        CardCommon.imgUrlOne,
                      ),
                      fit: BoxFit.fill,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        DSText(
                          data: "这是名字十之二这是名字十之二这是名字十之二这是名字十之二",
                          overflow: TextOverflow.ellipsis,
                        ),
                        DSText(
                          data: "这是名字十之二这是名字十之二这是名字十之二这是名字十之二",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 24,
          ),
          Row(
            children: const [
              Icon(
                Icons.perm_identity,
                size: 20,
                color: Colors.grey,
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: DSText(
                    data: "推广员推广员推广员推广员推广员推广员推广员推广员推广员推广员推广员推广员",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 10,
            ),
            child: Row(
              children: [
                DSText(
                  data: "0",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 10),
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                DSText(
                  data: "0/999999",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 收入和企业数item
  Widget incomeAndEnterpriseItemView({
    String? label,
    String? amount,
    String? unit = "元",
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(
            data: label,
            style: const TextStyle(
              fontWeight: FontWeight.normal,
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 7,
            ),
            child: Row(
              children: [
                Flexible(
                  child: DSText(
                    data: amount,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                DSText(
                  data: unit,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 收入
  Widget incomeView() {
    return Row(
      children: [
        incomeAndEnterpriseItemView(
          label: '我推广的总收益',
          amount: "0.000000000",
        ),
        const SizedBox(
          width: 10,
        ),
        incomeAndEnterpriseItemView(
          label: '我推广的年费',
          amount: "0.000000000",
        ),
      ],
    );
  }

  /// 企业数
  Widget enterpriseView() {
    return Row(
      children: [
        incomeAndEnterpriseItemView(
          label: '我推广的总入驻',
          amount: "0",
          unit: "家",
        ),
        const SizedBox(
          width: 10,
        ),
        incomeAndEnterpriseItemView(
          label: '总年费入驻',
          amount: "0",
          unit: "家",
        ),
      ],
    );
  }

  /// 收入和企业数
  Widget incomeAndEnterpriseView() {
    return Container(
      margin: const EdgeInsets.only(
        left: 12,
        top: 12,
        right: 12,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Obx(() {
          //   return Row(
          //     children:
          //         List.generate(_incomeAndEnterpriseItemList.length, (index) {
          //       return DSTouchable(
          //         onPress: () {
          //           _promoteController.manageCurrentIndex = index;
          //         },
          //         child: Container(
          //           padding: EdgeInsets.only(
          //             left: index != 0 ? 20 : 0,
          //           ),
          //           child: Column(
          //             children: [
          //               DSText(
          //                 data: _incomeAndEnterpriseItemList[index],
          //               ),
          //               Container(
          //                 width: 20,
          //                 height: 5,
          //                 margin: EdgeInsets.only(top: 5),
          //                 decoration: BoxDecoration(
          //                   color:
          //                       index == _promoteController.manageCurrentIndex
          //                           ? Colors.blue
          //                           : Colors.transparent,
          //                   borderRadius: BorderRadius.circular(10),
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),
          //       );
          //     }),
          //   );
          // }),
          // Obx(() {
          //   return Padding(
          //     padding: const EdgeInsets.only(top: 10),
          //     child: IndexedStack(
          //       index: _promoteController.manageCurrentIndex,
          //       children: <Widget>[
          //         incomeView(),
          //         enterpriseView(),
          //       ],
          //     ),
          //   );
          // }),
          TabBar(
            tabs: _incomeAndEnterpriseItemList.map((f) {
              return Text(f);
            }).toList(),
            isScrollable: true,
            controller: _tabController,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.black,
          ),
          Container(
            height: 60,
            padding: const EdgeInsets.only(top: 10),
            child: TabBarView(
              controller: _tabController,
              children: [
                incomeView(),
                enterpriseView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 过期企业管理
  Widget expiredBusinessView() {
    return Container(
      height: 56,
      margin: const EdgeInsets.only(
        left: 12,
        top: 12,
        right: 12,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const DSText(
            data: "过期企业管理",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 15,
            color: Colors.grey.withAlpha(100),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Colors.black, //修改颜色
        ),
        title: DSText(
          data: "推广管理",
          style: TextStyle(
            color: DSColors.black,
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
        ),
        centerTitle: true,
        actions: [
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(
                ProtocolPageKeys.protocolPage,
                arguments: {
                  "title": "推广说明",
                  "url": IndustryConstant.link_promoterIntroduce
                },
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Row(
                children: const [
                  Icon(
                    Icons.help_outline,
                    color: Colors.blue,
                    size: 20,
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  DSText(
                    data: "推广说明",
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          promoterView(),
          incomeAndEnterpriseView(),
          expiredBusinessView(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
