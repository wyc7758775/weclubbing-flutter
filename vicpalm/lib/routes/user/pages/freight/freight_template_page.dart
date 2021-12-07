import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/freight_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/freight_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(
    name: UserPageKeys.freightTemplatePage, binding: FreightBinding)

///运费模板页
// ignore: must_be_immutable
class FreightTemplatePage extends GetView<FreightController> {
  /// index
  int pageIndex = 1;

  /// 物流数据
  final dataList = <FerightEbtityList>[].obs;

  ///  模式  选择模式传1  点击后返回实体
  final model =
      Get.parameters["model"] == null ? 0 : Get.parameters["model"]! as int;

  /// 构造
  FreightTemplatePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "运费模板",
        appBarColor: DSColors.white,
        titleStyle: TextStyle(color: DSColors.black),
        leadingColor: DSColors.black,
        action: [
          TextButton(
            onPressed: () async {
              bool tag = await Get.toNamed<dynamic>(
                UserPageKeys.editTemplatePage,
                arguments: {"name": "新增运费模板", 'item': FerightEbtityList()},
              ) as bool;
              if (tag) {
                refresh();
              }
            },
            child: const Text(
              "新增模板",
              style: TextStyle(
                //color: Colors.black87,
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          // const SizedBox(width: 5,)
        ],
        body: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Obx(() {
            return EasyRefresh(
              firstRefresh: true,
              header: ClassicalHeader(
                infoText: '下拉刷新',
                refreshedText: '刷新完成',
                refreshText: '刷新中....',
                refreshReadyText: '刷新完毕',
                noMoreText: '',
              ),
              footer: ClassicalFooter(
                infoText: '上拉加载',
                loadingText: '加载中....',
                noMoreText: '',
              ),
              onRefresh: refresh, //下拉刷新
              onLoad: getData, //加载更多
              child: ListView.builder(
                  itemCount: dataList.length,
                  itemBuilder: (BuildContext context, int index) {
                    final item = dataList[index];
                    //print(item.code);
                    final arr =
                        item.freeShippAreaList!.map((i) => i.provinceName);
                    var str = '';
                    for (final list in arr) {
                      str = str + list.toString() + ",";
                    }
                    var userPay = '';
                    if (item.payAreaList != [null]) {
                      for (final list in item.payAreaList!) {
                        userPay = userPay + "${list.provinceName},";
                      }
                    } else {
                      userPay = '无';
                    }

                    return GestureDetector(
                      onTap: () {
                        model == 1
                            ? Get.back<dynamic>(result: item)
                            : Get.toNamed<dynamic>(
                                UserPageKeys.freightInfo,
                                arguments: {"item": item},
                              );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(top: 10),
                        // width: MediaQuery.of(context).size.width,
                        height: 165,
                        color: Colors.white,
                        child: Column(
                          children: [
                            Container(
                                color: Colors.white,
                                width: MediaQuery.of(context).size.width,
                                height: 20,
                                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 0, 0, 0),
                                  child: Text(
                                    "${item.name}${item.code}",
                                    style: const TextStyle(
                                      color: Colors.black87,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                )),
                            Container(
                              color: Colors.white,
                              width: MediaQuery.of(context).size.width,
                              margin: const EdgeInsets.only(top: 2),
                              // ignore: avoid_unnecessary_containers
                              child: Container(
                                color: Colors.white,
                                height: 33,
                                child: Row(
                                  children: [
                                    Padding(
                                      padding:
                                          const EdgeInsets.fromLTRB(5, 0, 0, 0),
                                      child: SizedBox(
                                        height: 33,
                                        child: TextButton(
                                          onPressed: () {},
                                          child: Text(
                                            dataList[index].chargeType == 2
                                                ? "按件数计费"
                                                : "按重量计费",
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            // textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(top: 2),
                                      width: 1.2,
                                      height: 12,
                                      color: Colors.black12,
                                    ),
                                    Expanded(
                                      child: Container(
                                          height: 35,
                                          width: 100,
                                          margin:
                                              const EdgeInsets.only(left: 8),
                                          color: Colors.white,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                                0, 9, 0, 0),
                                            child: Text(
                                              "最后编辑日期:${DateTime.fromMillisecondsSinceEpoch(item.modifiedTime!).format(format: "yyyy-MM-dd HH:mm:ss")}",
                                              style: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Divider(),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 15,
                              color: Colors.white,
                              margin: const EdgeInsets.only(top: 1),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(14, 2, 0, 0),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 150,
                                      child: Text(
                                        "包邮配送:$str",
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      "等${item.freeShippAreaList!.length}个地区包邮",
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 15,
                              color: Colors.white,
                              margin: const EdgeInsets.only(top: 1),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(14, 1, 0, 0),
                                child: DSText(
                                  data: "买家付费:$userPay",
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                            const Divider(),
                            Container(
                              color: Colors.white,
                              height: 38,
                              //margin: EdgeInsets.only(top: 0),
                              child: Row(
                                children: [
                                  Container(
                                    width: 86,
                                    height: 28,
                                    margin: const EdgeInsets.only(left: 125),
                                    decoration: BoxDecoration(
                                      //容器内的方框
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(17.0)),
                                      border: Border.all(
                                        color: Colors.blue, //边框粗细
                                      ),
                                    ),
                                    // ignore: deprecated_member_use
                                    child: FlatButton(
                                      color: Colors.white,
                                      textColor: Colors.blue,
                                      shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(17))),
                                      onPressed: () async {
                                        bool tag = await Get.toNamed<dynamic>(
                                          UserPageKeys.freightUsage,
                                          arguments: {
                                            "code": item.storeCode,
                                            //   "item": item
                                          },
                                        ) as bool;
                                        if (tag) {
                                          refresh();
                                        }
                                      },
                                      child: const Text(
                                        "使用情况",
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 86,
                                    height: 28,
                                    margin: const EdgeInsets.only(left: 10),
                                    decoration: BoxDecoration(
                                      //容器内的方框
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(17.0)),
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1.0, //边框粗细
                                      ),
                                    ),
                                    // ignore: deprecated_member_use
                                    child: FlatButton(
                                      color: Colors.white,
                                      textColor: Colors.grey,
                                      shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(17))),
                                      onPressed: () async {
                                        bool tag = await Get.toNamed<dynamic>(
                                          UserPageKeys.editTemplatePage,
                                          arguments: {
                                            "name": "复制新建",
                                            "item": item
                                          },
                                        ) as bool;
                                        if (tag) {
                                          refresh();
                                        }
                                      },
                                      child: const Text(
                                        "复制新建",
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                      child: Container(
                                          color: Colors.white,
                                          margin:
                                              const EdgeInsets.only(left: 0),
                                          child: PopupMenuButton<String>(
                                              onSelected: (String value) async {
                                                if (value == 'del') {
                                                  controller.del(
                                                      code: item.code!,
                                                      callBack: () {
                                                        refresh();
                                                      });
                                                } else if (value == 'edit') {
                                                  bool tag = await Get.toNamed<
                                                      dynamic>(
                                                    UserPageKeys
                                                        .editTemplatePage,
                                                    arguments: {
                                                      "name": "编辑模板",
                                                      "item": item
                                                    },
                                                  ) as bool;
                                                  if (tag) {
                                                    refresh();
                                                  }
                                                }
                                              },
                                              itemBuilder: (BuildContext
                                                      context) =>
                                                  <PopupMenuItem<String>>[
                                                    const PopupMenuItem<String>(
                                                      value: 'del',
                                                      child: Text('删除模板'),
                                                    ),
                                                    const PopupMenuItem<String>(
                                                      value: 'edit',
                                                      child: Text('编辑模板'),
                                                    )
                                                  ],
                                              child: const Padding(
                                                padding:
                                                    EdgeInsets.only(left: 17),
                                                child: Text(
                                                  "更多",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              )))),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            );
          }),
        ));
  }

  ///下拉刷新
  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  ///上拉加载
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
    } else {
      pageIndex++;
    }
    if (pageIndex == 1) {
      dataList.clear();
    }
    final data = await controller.getfreightList(index: pageIndex);
    if (data.xList != null) {
      dataList.addAll(data.xList!);
    }
  }
}
