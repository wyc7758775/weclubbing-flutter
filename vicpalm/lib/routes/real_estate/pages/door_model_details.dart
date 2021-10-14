import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';

//@GetXRouteGetPage(name: UserPageKeys.promoter)

/// 户型详情
class DoorModelDetails extends StatelessWidget {
  ///
  const DoorModelDetails({Key? key}) : super(key: key);

  TextStyle get _titleStyle => const TextStyle(fontSize: 14);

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
          text(title: '户型分布', content: '12#、7#'),
          text(title: '首付比例', content: '3成60万、月供6000元'),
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
          text(title: '装修类型', content: '极简精装'),
          text(title: '家  具  比', content: '附带60%日常家具'),
          text(title: '隔  墙  率', content: '3面可拆新隔墙'),
          text(title: '施  工  队', content: '镜美天合室内装修公司'),
        ],
      ),
    );
  }

  ///
  Widget text({required String title, required String content}) {
    return Container(
      //  color: Colors.amberAccent,
      margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.black26, fontSize: 14),
          ),
          Container(
            margin: const EdgeInsets.only(left: 16),
            child: Text(
              content,
              style: _titleStyle,
            ),
          ),
        ],
      ),
    );
  }
}
