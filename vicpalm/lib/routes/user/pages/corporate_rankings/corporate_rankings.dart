import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/corporate_rankings_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/corporate_rank_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/corporate_rankings_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(
    name: UserPageKeys.corporateRankings, binding: CorporateBinding)
class CorporateRanKings extends StatelessWidget {
  ///

  final controller = Get.find<CorporateController>();

  ///企业排名数据
  final dataList = <CorporateRankResponseEntity>[].obs;

  ///页面
  int pageIndex = 1;

  /// 发货地址省份Code
  final sourceProvinceCode = ''.obs;

  ///  发货地址城市Code
  final sourceCityCode = ''.obs;

  /// 发货地址地区code
  final sourceAreaCode = ''.obs;

  ///  请选择省/市/区
  final text = '请选择省/市/区'.obs;

  ///zxh
  CorporateRanKings({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(
                      //渐变位置
                      begin: Alignment.bottomRight, //右上
                      end: Alignment.topLeft, //左下

                      colors: [
                    Color.fromARGB(250, 49, 146, 243),
                    Color.fromARGB(240, 88, 168, 249)
                  ])),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 33),
                    //   color: Colors.black,
                    height: 40,
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      children: [
                        SizedBox(
                          //   color: Colors.amberAccent,
                          height: 50,
                          width: 50,
                          child: TextButton(
                            onPressed: () {
                              Get.back<dynamic>();
                            },
                            child: const Center(
                              child: Icon(
                                Icons.arrow_back_ios,
                                size: 25,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(left: 10),
                          //   color: Colors.amberAccent,
                          height: 50,
                          width: 250,
                          child: const Center(
                              child: Text(
                            "企业综合排名",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          )),
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 1),
                    // color: Colors.black,
                    height: 35,
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 100),
                          //color: Colors.amberAccent,
                          width: 110,
                          height: 35,
                          child: const Center(
                              child: Text(
                            "按企业热度排序 ·",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          )),
                        ),
                        SizedBox(
                          width: 60,
                          height: 35,
                          child: TextButton(
                            onPressed: () {
                              // if (controller.cityData.isNotEmpty) {
                              //   DSPickerCascade.show(
                              //     level: 3,
                              //     textStyle: const TextStyle(fontSize: 10),
                              //     data: controller.cityData,
                              //     defaultIndexes: const [0, 0, 0],
                              //     onConfirm: (code, index) {
                              //       if (code.length == 3) {
                              //         sourceProvinceCode(code[0]);
                              //         sourceCityCode(code[1]);
                              //         sourceAreaCode(code[2]);
                              //       }
                              //       text(
                              //           "${controller.cityData[index[0]].name}-"
                              //           "${controller.cityData[index[0]].children![index[1]].name}-"
                              //           "${controller.cityData[index[0]].children![index[1]].children![index[2]].name}");
                              //     },
                              //   );
                              // }
                            },
                            child: const Text(
                              "南宁▼",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(15), right: Radius.circular(15)),
                  color: Color.fromARGB(252, 247, 246, 252)),
              margin: const EdgeInsets.only(top: 145),
              child: Obx(() {
                print(sourceProvinceCode);
                print(sourceCityCode);
                print(sourceAreaCode);
                print("++++++++++++++++++++++++++++++++++++++++++++++++++++++");
                return EasyRefresh(
                  onRefresh: refresh, //下拉刷新
                  onLoad: getData, //加载更多
                  firstRefresh: true,
                  child: ListView.builder(
                      itemCount: dataList.length,
                      itemBuilder: (BuildContext context, int index) {
                        final item = dataList[index];
                        return Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                              decoration: const BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8.0)),
                                  color: Color.fromARGB(254, 254, 254, 254)),
                              height: 100,
                              child: Row(
                                children: [
                                  Container(
                                    margin:
                                        const EdgeInsets.fromLTRB(15, 0, 0, 0),
                                    width: 75,
                                    height: 75,
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(8.0)),
                                    ),
                                    child: Stack(
                                      children: [
                                        Image.network(item.headimg.toString()),
                                        rank(index),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin:
                                        const EdgeInsets.fromLTRB(15, 0, 0, 0),
                                    width: 200,
                                    height: 75,
                                    decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8.0)),
                                        color: Colors.white),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: 20,
                                          width: 200,
                                          child: Row(
                                            //mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Flexible(
                                                child: SizedBox(
                                                  height: 20,
                                                  child: Text(
                                                    "${item.name}",
                                                    style: const TextStyle(
                                                      color: Colors.black87,
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                              // const SizedBox(width: 12),
                                              Container(
                                                margin:
                                                    const EdgeInsets.fromLTRB(
                                                        10, 0, 0, 0),
                                                decoration: const BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(4.0)),
                                                  gradient: LinearGradient(
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                    colors: [
                                                      Colors.cyanAccent,
                                                      Colors.blue,
                                                    ],
                                                  ),
                                                ),
                                                //height: 14,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          3, 0, 3, 0),
                                                  child: Text(
                                                    "${item.tagName}",
                                                    style: const TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              //const SizedBox(width: 12),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.fromLTRB(
                                              0, 18, 0, 0),
                                          // color: Colors.blue,
                                          height: 12,
                                          child: Row(
                                            children: [
                                              Container(
                                                margin:
                                                    const EdgeInsets.fromLTRB(
                                                        5, 0, 0, 0),
                                                // color: Colors.amberAccent,
                                                height: 12,
                                                //width: 50,
                                                child: Row(
                                                  children: [
                                                    const Icon(
                                                      Icons.whatshot,
                                                      size: 10,
                                                    ),
                                                    Text(
                                                      "${item.hot}",
                                                      style: const TextStyle(
                                                        color: Colors.grey,
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                margin:
                                                    const EdgeInsets.fromLTRB(
                                                        5, 0, 0, 0),
                                                // color: Colors.amberAccent,
                                                height: 12,
                                                //width: 50,
                                                child: Row(
                                                  children: const [
                                                    Icon(
                                                      Icons.add_location,
                                                      size: 10,
                                                    ),
                                                    Text(
                                                      "6565km",
                                                      style: TextStyle(
                                                        color: Colors.grey,
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        Container(
                                          // color: Colors.amberAccent,
                                          margin: const EdgeInsets.fromLTRB(
                                              0, 10, 0, 0),
                                          //color: Colors.blue,
                                          height: 15,
                                          child: Row(
                                            children: [
                                              Container(
                                                margin: const EdgeInsets.only(
                                                    left: 5),
                                                //color: Colors.amberAccent,
                                                height: 14,
                                                //width: 50,
                                                child: Center(
                                                  child: Text(
                                                    "本地排名${item.tagRankLocal!.round()} 本地行业排名${item.hotRankLocal!.round()}",
                                                    style: const TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        );
                      }),
                );
              }),
            ),
          ],
        ),
      ),
    );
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
    final data = await controller.getcorporateranklist(
        index: pageIndex, orderBy: "hot", limit: 20);

    if (data != null) {
      dataList.addAll(data);
    }
  }
}

///企业排名
Widget rank(int a) {
  if (a < 3) {
    return Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 40, 60),
        child: Container(
          decoration: const BoxDecoration(
              // borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
              color: Colors.deepOrange),
          child: Center(
            child: Text("Top ${a + 1}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                )),
          ),
        ));
  }
  if (a < 9) {
    return Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 35, 60),
        child: Container(
          width: 28,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
            color: Color(0xFF0099ff),
          ),
          child: Center(
            child: Text("0${a + 1}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                )),
          ),
        ));
  } else {
    return Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 35, 60),
        child: Container(
          width: 28,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
            color: Color(0xFF0099ff),
          ),
          child: Center(
            child: Text("${a + 1}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                )),
          ),
        ));
  }
}
