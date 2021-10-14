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
                    style: _titleStyle,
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
          text(title: '户型', content: '2/3/4室'),
          Container(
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
          text(title: '参考报价', content: '住宅最低1100元/㎡'),
          text(title: '楼盘总价', content: '住宅总价96万元/套起'),
          text(title: '在售户型', content: '3室户型，4室户型，5室户型'),
          text(title: '售楼地址', content: '那红大道与合浦路交汇处'),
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
          text(title: '建筑类型', content: '高层住宅'),
          text(title: '产权年限', content: '住宅70年'),
          text(title: '装修标准', content: '带精装'),
          text(title: '开  发  商', content: '南宁市万安房地产有限公司'),
          text(title: '容  积  率', content: '住宅：4'),
          text(title: '绿  化  率', content: '35%'),
          text(title: '规划用户', content: '1672户'),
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
