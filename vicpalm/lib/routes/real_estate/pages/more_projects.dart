import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';

//@GetXRouteGetPage(name: )

/// 房产 更多项目
class MoreProjects extends StatelessWidget {
  ///
  const MoreProjects({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "更多项目",
      appBarColor: DSColors.white,
      titleStyle: TextStyle(fontSize: 16, color: DSColors.black),
      leadingColor: DSColors.black,
      // backgroundColor: Color.fromARGB(100, 246, 246, 246),
      body: Column(
        children: [
          Center(
              child: Container(
                  margin: const EdgeInsets.only(top: 12),
                  height: 80,
                  width: 343,
                  color: Colors.blue)),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              width: 343,
              child: dataList(),
            ),
          ),
        ],
      ),
    );
  }
}

///
Widget dataList() {
  return ListView.builder(
      itemCount: 10,
      itemBuilder: (BuildContext context, int index) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  color: Color.fromARGB(254, 254, 254, 254)),
              width: 343,
              height: 80,
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      color: Colors.amberAccent,
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    ),
                    child: Stack(
                      children: [],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(4, 0, 0, 0),
                    width: 200,
                    height: 75,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          //mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(8, 8, 0, 0),
                              height: 16,
                              width: 28,
                              decoration: const BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(4.0)),
                                  color: Color.fromRGBO(255, 111, 0, 0.1)),
                              //height: 14,

                              child: const Center(
                                child: Text(
                                  "在售",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(255, 111, 0, 100),
                                  ),
                                ),
                              ),
                            ),
                            Flexible(
                              child: Container(
                                margin: EdgeInsets.fromLTRB(4, 5, 0, 0),
                                child: Text(
                                  "万安·天健和府",
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(4, 4, 0, 0),
                              child: Text(
                                "良庆 五象大道  建筑面加 100-300㎡",
                                style: TextStyle(fontSize: 11),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              // color: Colors.amberAccent,
                              margin: const EdgeInsets.fromLTRB(4, 11, 0, 0),
                              //color: Colors.blue,
                              height: 16,
                              child: Text(
                                "30万",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                            Container(
                              // color: Colors.amberAccent,
                              margin: const EdgeInsets.fromLTRB(0, 15, 0, 0),
                              //color: Colors.blue,
                              height: 16,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  "起",
                                  style: TextStyle(fontSize: 10),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        );
      });
}
