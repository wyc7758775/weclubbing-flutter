import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/corporate_rank_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

@GetXRouteGetPage(name: UserPageKeys.corporateRankings)
class CorporateRanKings extends StatelessWidget {
  final controller = Get.put(CorporateController());

  final dataList = <CorporateRankResponseEntity>[].obs;
  //final data = <CorporateRankResponseEntity>[].obs;
  int pageIndex = 1;
  // ignore: public_member_api_docs
  CorporateRanKings({Key? key}) : super(key: key);

  @override
  void initState() {}

  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    // print();
    //print("${dataList[1].name}dataList+++++++++++++++++++++++++++++++++++++++++++++++++");
    return Scaffold(
        body: Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.horizontal(
            left: Radius.circular(15), right: Radius.circular(15)),
        color: const Color(0xFF0099ff),
      ),
      margin: const EdgeInsets.only(top: 150),
      child: EasyRefresh(
        onRefresh: refresh, //下拉刷新
        onLoad: getData, //加载更多
        child: ListView.builder(
            itemCount: 10,
            itemBuilder: (BuildContext context, int index) {
              final item = dataList[index];
              return Column(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8.0)),
                        color: Colors.white),
                    height: 100,
                    child: Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                          width: 75,
                          height: 75,
                          decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8.0)),
                              color: Colors.amberAccent),
                          child: Stack(
                            children: [
                              Container(
                                child: Image.network(item.headimg.toString()),
                              ),
                              Rank(index),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                          width: 200,
                          height: 75,
                          decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8.0)),
                              color: Colors.white),
                          child: Column(
                            children: [
                              Container(
                                //color: Colors.blue,
                                height: 20,
                                child: Row(
                                  //mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      //mainAxisSize: MainAxisSize.min,
                                      margin:
                                          const EdgeInsets.fromLTRB(5, 0, 0, 0),
                                      //color: Colors.amberAccent,
                                      height: 20,
                                      child: Text(
                                        "${item.name}",
                                        style: const TextStyle(
                                          color: Colors.black87,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Container(
                                      //mainAxisSize: MainAxisSize.min,
                                      margin:
                                          const EdgeInsets.fromLTRB(5, 0, 0, 0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(6.0)),
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.cyanAccent,
                                            Colors.blue,
                                          ],
                                        ),
                                      ),

                                      height: 14,
                                      child: Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            5, 1, 5, 0),
                                        child: Text(
                                          "${item.tagName}",
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                  ],
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.fromLTRB(0, 18, 0, 0),
                                // color: Colors.blue,
                                height: 12,
                                child: Row(
                                  children: [
                                    Container(
                                      margin:
                                          const EdgeInsets.fromLTRB(5, 0, 0, 0),
                                      // color: Colors.amberAccent,
                                      height: 12,
                                      //width: 50,
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.whatshot,
                                            size: 10,
                                          ),
                                          Text(
                                            "${item.hot}",
                                            style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      margin:
                                          const EdgeInsets.fromLTRB(5, 0, 0, 0),
                                      // color: Colors.amberAccent,
                                      height: 12,
                                      //width: 50,
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.add_location,
                                            size: 10,
                                          ),
                                          Text(
                                            "6565km",
                                            style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                                //color: Colors.blue,
                                height: 12,
                                child: Row(
                                  children: [
                                    Container(
                                      margin:
                                          const EdgeInsets.fromLTRB(5, 0, 0, 0),
                                      //color: Colors.amberAccent,
                                      height: 12,
                                      //width: 50,
                                      child: Text(
                                        "本地排名${item.tagRankLocal!.round()} 本地行业排名${item.hotRankLocal!.round()}",
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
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
                  // Container(
                  //   margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  //   decoration: const BoxDecoration(
                  //       borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  //       color: Colors.white),
                  //   height: 100,
                  //   // width: 330,
                  // ),
                ],
              );
            }),
      ),
    ));
  }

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
    final data = await controller.getcorporateranklist(index: pageIndex);
    print("111111111111111111111111111111");
    // print(data!.bgUrls);
    if (data != null) {
      dataList.addAll(data);
      print(dataList[1].name);
      print(dataList.length);
    }
  }
}

Widget Rank(int a) {
  print(a);
  print("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");
  if (a < 3) {
    return Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 35, 55),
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
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                )),
          ),
        ));
  } else {
    return Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 35, 55),
        child: Container(
          width: 28,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
            color: const Color(0xFF0099ff),
          ),
          child: Center(
            child: Text("0${a + 1}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                )),
          ),
        ));
    ;
  }
}

// void Rank({int? int}) {
//   print(int);
//
//   return;
// }
