import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

@GetXRouteGetPage(name: LivePageKeys.LiveDetailPage, binding: LiveDetailBinding)

///直播详情
class LiveDetailPage extends StatelessWidget {
  ///

  LiveDetailPage({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  final _controller = Get.find<LiveDetailController>();

  @override
  Widget build(BuildContext context) {
    final parameters = Get.parameters;
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Container(
            //color: Colors.black.withOpacity(0.5),
            color: const Color.fromRGBO(50, 107, 204, 1),
            height: 160,
            child: SafeArea(
              top: true,
              child: Column(
                children: [
                  Row(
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
                              size: 23,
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
                        child: Center(
                            child: Text(
                          "ss",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        )),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(),
          Positioned(
            top: 100,
            child: HeaderShow(size, parameters),
          ),
          Positioned(
            top: 230,
            child: LiveList(size),
          ),
        ],
      ),
    );
  }

  ///下拉刷新

}

Widget LiveList(Size size) {
  return Container(
    margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
    decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
        color: Colors.white),
    height: 90,
    width: size.width - 40,
    child: Row(
      children: [
        Column(
          children: [
            Container(
              margin: const EdgeInsets.only(left: 5, top: 10),
              height: 55,
              width: 55,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8)),
                color: Colors.black,
              ),
            ),
          ],
        ),
        Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      // color: Colors.blue,
                      margin: const EdgeInsets.only(top: 10, left: 5),
                      child: DSText(
                        data: "阿斯蒂啊实打实阿萨12331313116",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(top: 10, left: 5),
                      child: DSText(
                        data: "已开播：2020-12-30 18:24:35",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.black26),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blue, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          width: 70,
          height: 24,
          margin: const EdgeInsets.only(top: 50, right: 5, bottom: 5),
          child: Center(
            child: DSText(
              data: "进入直播",
              style: TextStyle(
                color: Colors.blue,
              ),
            ),
          ),
        )
      ],
    ),
  );
}

Widget HeaderShow(Size size, Map<String, String?> parameters) {
  return Container(
    margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
    decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
        color: Colors.white),
    height: 115,
    width: size.width - 40,
    child: Column(
      children: [
        Container(
          margin: EdgeInsets.fromLTRB(8, 8, 8, 0),
          height: 50,
          child: Row(
            children: [
              Container(
                width: 45,
                height: 45,
                color: Colors.amberAccent,
              ),
              Column(
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 5, top: 3, right: 20),
                    height: 25,
                    width: 240,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: DSText(
                                overflow: TextOverflow.ellipsis,
                                softWrap: true,
                                data: parameters["type"],
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(3, 0, 0, 0),
                              decoration: const BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(4.0)),
                                  color: Color.fromRGBO(245, 207, 93, 1)),
                              //height: 14,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(3, 0, 3, 0),
                                child: Text(
                                  "智控",
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 5, top: 3, right: 20),
                    width: 240,
                    child: Row(
                      children: [
                        DSText(
                          data: "手机数码",
                          style: TextStyle(color: Colors.black26),
                        )
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        Container(
          height: 1,
          color: Colors.black12,
          margin: EdgeInsets.only(right: 10, left: 10, top: 10),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DSTouchable(
                onPress: () {},
                child: Row(
                  children: [
                    ImageIcon(
                      const AssetImage("assets/images/icon_like.png"),
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    DSText(
                      data: "收藏企业",
                      style: TextStyle(fontSize: 13),
                    )
                  ],
                ),
              ),
              DSTouchable(
                onPress: () {},
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/icon_call.png",
                      width: 20,
                    ),
                    const SizedBox(width: 4),
                    DSText(
                      data: "致电联系",
                      style: TextStyle(color: DSColors.black6, fontSize: 13),
                    )
                  ],
                ),
              ),
              DSTouchable(
                onPress: () {},
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/icon_earth.png",
                      width: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "企业展示",
                      style: TextStyle(color: DSColors.black6, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
