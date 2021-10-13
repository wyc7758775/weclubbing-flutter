import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

@GetXRouteGetPage(name: UserPageKeys.promoter)

///
class doorModelDetails extends StatelessWidget {
  doorModelDetails({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "户型详情",
      body: Column(
        children: [
          basicInformation(),
          familyDecorate(),
        ],
      ),
    );
  }

  ///基本信息
  Widget basicInformation() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: 375,
      height: 168,
      color: const Color.fromRGBO(255, 255, 255, 1),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 18, 0, 0),
            child: Row(
              children: [
                Text(
                  "B2户型",
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          Container(
            // color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
            child: Row(
              children: [
                const Text(
                  "建筑面积 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "住宅",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 80),
                  child: const Text(
                    "可用面积",
                    style: TextStyle(fontSize: 14, color: Colors.black26),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "110㎡",
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            // color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
            child: Row(
              children: [
                const Text(
                  "类型 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "住宅",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 110),
                  child: const Text(
                    "楼层高度",
                    style: TextStyle(fontSize: 14, color: Colors.black26),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "3米",
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            // color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
            child: Row(
              children: [
                const Text(
                  "户型分布 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "12#、7#",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          Container(
            // color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
            child: Row(
              children: [
                const Text(
                  "首付比例 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "3成60万、月供6000元",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ///户型装修
  Widget familyDecorate() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: 375,
      height: 168,
      color: const Color.fromRGBO(255, 255, 255, 1),
      child: Column(
        children: [
          Container(
            //   color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 18, 0, 0),
            child: Row(
              children: [
                Text(
                  "户型装修",
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          Container(
            //  color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
            child: Row(
              children: [
                const Text(
                  "装修类型 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "极简精装",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          Container(
            //  color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
            child: Row(
              children: [
                const Text(
                  "家  具  比 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "附带60%日常家具",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 16,
            //  color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
            child: Row(
              children: [
                const Text(
                  "隔  墙  率 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "3面可拆新隔墙",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          Container(
            //  color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
            child: Row(
              children: [
                const Text(
                  "施  工  队 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "镜美天合室内装修公司",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
