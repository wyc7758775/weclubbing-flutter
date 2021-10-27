import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';

@GetXRouteGetPage(name: EsignPageKeys.agreementManagement)

///
class EsingAgreementManagement extends StatelessWidget {
  ///

  EsingAgreementManagement({Key? key}) : super(key: key);

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "协议管理",
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(5, 10, 5, 0),
              height: 74,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(30)),
                      child: Container(
                        color: Colors.amberAccent,
                        width: 34,
                        height: 34,
                        // fit: BoxFit.fitHeight,
                      ),
                    ),
                  ),
                  Expanded(
                      child: Container(
                    margin: const EdgeInsets.fromLTRB(12, 0, 0, 0),
                    // height: 20,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 12, 0, 0),
                              child: Text(
                                "品牌旗舰店",
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  // overflow: TextOverflow.ellipsis
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 12, 0, 0),
                              child: Text(
                                "有效期2021-07-01至2022-06-30",
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontSize: 11,
                                  // overflow: TextOverflow.ellipsis
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )),
                  TextButton(
                    onPressed: () {},
                    child: Container(
                      margin: const EdgeInsets.only(right: 5),
                      child: Center(
                        child: Text(
                          "title",
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 14,
                            // fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(5, 10, 5, 0),
              //height: 150,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: Colors.white,
              ),
              // color: Colors.white,
              child: Column(
                children: [
                  text(
                    content: '区县代理【意向协议]-广西壮族自治区来宾市象州县',
                    title: '重新签约',
                  ),
                  Container(
                    width: 300,
                    height: 1,
                    color: Colors.black12,
                  ),
                  text(
                    content: '区县代理【正式协议】-新疆维吾尔自治区新疆维吾尔自治区省直辖行政单位可克达拉市',
                    title: '重新签约',
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(5, 10, 5, 0),
              //height: 70,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: Colors.white,
              ),
              // color: Colors.white,
              child: text(
                content: '个人代理',
                title: '完善信息',
              ),
            ),
            SafeArea(
                bottom: true,
                child: Container(
                  margin: const EdgeInsets.fromLTRB(5, 10, 5, 0),
                  //height: 1000,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(15), right: Radius.circular(15)),
                  ),
                  child: Column(
                    children: [
                      text(
                        content: '智能名片',
                        title: '查看详情',
                      ),
                      Container(
                        width: 300,
                        height: 1,
                        color: Colors.black12,
                      ),
                      text(
                        content: '智能小店',
                        title: '完善信息',
                      ),
                      Container(
                        width: 300,
                        height: 1,
                        color: Colors.black12,
                      ),
                      text(
                        content: '品牌厂家【基础版】',
                        title: '查看详情',
                      ),
                      Container(
                        width: 300,
                        height: 1,
                        color: Colors.black12,
                      ),
                      text(
                        content: '品牌厂家【专业版】',
                        title: '查看详情',
                      ),
                      Container(
                        width: 300,
                        height: 1,
                        color: Colors.black12,
                      ),
                      text(
                        content: '旗舰智控店',
                        title: '查看详情',
                      ),
                      Container(
                        width: 300,
                        height: 1,
                        color: Colors.black12,
                      ),
                      text(
                        content: '企业商家',
                        title: '查看详情',
                      ),
                      Container(
                        width: 300,
                        height: 1,
                        color: Colors.black12,
                      ),
                    ],
                  ),
                ))
          ],
        ),
      ),
    );
  }

  Widget text({required String content, required String title}) {
    return SizedBox(
      height: 74,
      // color: Colors.blue,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(30)),
              child: Container(
                color: Colors.amberAccent,
                width: 34,
                height: 34,
                // fit: BoxFit.fitHeight,
              ),
            ),
          ),
          Expanded(
              child: Container(
            margin: const EdgeInsets.fromLTRB(12, 0, 0, 0),
            // height: 20,
            child: Text(
              content,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                // overflow: TextOverflow.ellipsis
              ),
            ),
          )),
          TextButton(
            onPressed: () {},
            child: Container(
              margin: const EdgeInsets.only(right: 5),
              child: Center(
                child: Text(
                  title,
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 14,
                    // fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
