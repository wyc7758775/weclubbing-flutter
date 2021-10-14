import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';

//@GetXRouteGetPage(name:)

/// 房产 项目详情
class ProjectDetails extends StatelessWidget {
  ///
  const ProjectDetails({Key? key}) : super(key: key);

  ///
  TextStyle get _titleStyle => const TextStyle(fontSize: 14);
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "项目详情",
      body: Column(
        children: [
          basicInformation(),
          marketInformation(),
          architecturalPlanning(),
        ],
      ),
    );
  }

  ///基本信息
  Widget basicInformation() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: 375,
      height: 191,
      color: const Color.fromRGBO(255, 255, 255, 1),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 18, 0, 0),
            child: Row(
              children: [
                Text(
                  "万安·天健和府",
                  style: _titleStyle,
                ),
              ],
            ),
          ),
          // Container(
          //   //  color: Colors.amberAccent,
          //   margin: const EdgeInsets.fromLTRB(16, 12, 0, 0),
          //   child: Row(
          //     children: [
          //       const Text(
          //         "状态 ",
          //         style: TextStyle(color: Colors.black26, fontSize: 14),
          //       ),
          //       Container(
          //         margin: const EdgeInsets.only(left: 12),
          //         child: Text(
          //           "在售",
          //           style: TextStyle(fontSize: 14),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          text(title: '状态', content: '在售'),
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
                  margin: const EdgeInsets.only(left: 118),
                  child: const Text(
                    "建筑面积",
                    style: TextStyle(fontSize: 14, color: Colors.black26),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "117-147㎡",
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
                  "户型 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "2/3/4室",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          Container(
            //height: 34,
            // color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 16, 0, 0),
            child: Row(
              children: [
                const Text(
                  "户型 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                    margin: const EdgeInsets.only(left: 12),
                    child: const Icon(
                      Icons.approval,
                      size: 14,
                      //color: Colors.black26,
                    )),
                Expanded(
                  child: Container(
                    height: 34,
                    //color: Colors.black,
                    child: Text(
                      "广西壮族自治区南宁市良庆区五象大道399号龙光国际广场2号楼13楼1330 ",
                      style: TextStyle(color: Colors.black26, fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  ///销售信息
  Widget marketInformation() {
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
                  "销售信息",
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
                  "参考报价 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "住宅最低1100元/㎡",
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
                  "楼盘总价 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "住宅总价96万元/套起",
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
                  "在售户型 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "3室户型，4室户型，5室户型",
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
                  "售楼地址 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: EdgeInsets.only(left: 12),
                  child: Text(
                    "那红大道与合浦路交汇处",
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

  ///建筑规划
  Widget architecturalPlanning() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: 375,
      height: 340,
      color: const Color.fromRGBO(255, 255, 255, 1),
      child: Column(
        children: [
          Container(
            //   color: Colors.amberAccent,
            margin: const EdgeInsets.fromLTRB(16, 18, 0, 0),
            child: Row(
              children: const [
                Text(
                  "建筑规划",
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
                  "建筑类型 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "高层住宅",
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
                  "产权年限 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "住宅70年",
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
                  "装修标准 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "带精装",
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
                  "开  发  商 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "南宁市万安房地产有限公司",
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
                  "容  积  率 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "住宅：4",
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
                  "绿  化  率 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "35%",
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
                  "规划用户 ",
                  style: TextStyle(color: Colors.black26, fontSize: 14),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  child: Text(
                    "1672户",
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
            margin: const EdgeInsets.only(left: 12),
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
