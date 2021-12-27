import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/index_bar/index_bar.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetIndexBarExample)
class IndexBarExample extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return IndexBarExampleState();
  }
}

///
class IndexBarExampleState extends State<IndexBarExample>
    with TickerProviderStateMixin {
  int index = 1;

  List<String> items1 = [
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "G",
    "H",
    "I",
    "J",
    "K",
    "L",
    "M",
    "N",
    "O",
    "P",
    "Q",
    "R",
    "S",
    "T",
    "U",
    "V",
    "W",
    "X",
    "Y",
    "Z"
  ];
  List<String> items2 = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"];

  late TabController _tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "索引栏",
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: IndexedStack(
              index: index,
              children: [
                DSIndexBar(
                  count: items1.length,
                  headHeight: 50,
                  childHeight: 60,
                  childCount:
                      List.filled(items1.length, null).asMap().keys.map((i) {
                    return Random().nextInt(5);
                    // return 2;
                  }).toList(),
                  headBuilder: (BuildContext context, int index) {
                    return Container(
                      height: 50,
                      decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(width: 1, color: Colors.grey)),
                        color: Colors.white,
                      ),
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: Row(
                        children: [
                          Text(
                            items1[index],
                          )
                        ],
                      ),
                    );
                  },
                  childBuilder: (BuildContext context, int section, int index) {
                    return Container(
                      height: 60,
                      decoration: const BoxDecoration(
                          border:
                              Border(bottom: BorderSide(color: Colors.white)),
                          color: Colors.blue),
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: Row(
                        children: [
                          Text(
                            "子项${items2[index]}",
                          )
                        ],
                      ),
                    );
                  },
                  tagBuilder: (BuildContext context, int index, bool isCheck) {
                    return Container(
                      width: 20,
                      height: 20,
                      margin: const EdgeInsets.only(bottom: 2),
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                        color: Colors.black.withOpacity(0.5),
                      ),
                      child: Center(
                        child: Text(
                          items1[index],
                          style: TextStyle(
                              color: isCheck ? Colors.red : Colors.white),
                        ),
                      ),
                    );
                  },
                ),
                DSIndexBar.simple(
                  data: items1.map((item) {
                    return DSIndexBarSimpleModel(
                        title: item,
                        child: List.filled(Random().nextInt(5), null)
                            .asMap()
                            .keys
                            .map((e) {
                          return "子项$e";
                        }).toList());
                  }).toList(),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
