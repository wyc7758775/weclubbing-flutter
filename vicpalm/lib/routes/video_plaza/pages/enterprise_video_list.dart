import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/widgets/entertprise_video_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

///
@GetXRouteGetPage(name: UserPageKeys.enterpriseVideoList)
class EnterpriseVideoList extends StatelessWidget {
  ///
  const EnterpriseVideoList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _controller = Get.find<VideoPlazaController>();
    final _item = Get.arguments as GetVideoPlazaListItem;
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          Container(height: 200, color: const Color.fromRGBO(15, 28, 60, 1)),
          Positioned(
            top: 80,
            left: 5,
            child: Row(
              children: [
                SizedBox(
                  height: 60,
                  width: 365,
                  //color: Colors.amberAccent,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(8)),
                        child: Image.network(
                          _item.merchantHeadImg.toString(),
                          width: 60,
                          height: 60,
                          // fit: BoxFit.fitHeight,
                        ),
                      ),
                      Expanded(
                          child: Container(
                              margin: const EdgeInsets.fromLTRB(3, 0, 0, 0),
                              height: 20,
                              child: Text(
                                "${_item.merchantName}",
                                style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis,
                                    decoration: TextDecoration.none),
                              ))),
                      TextButton(
                        onPressed: () {
                          Get.toNamed<dynamic>(
                              CompanyPageKeys.companyDetailsPage,
                              arguments: _item.merchantCode.toString());
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 6),
                          height: 25,
                          width: 70,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(24)),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color.fromRGBO(88, 184, 253, 50),
                                Color.fromRGBO(48, 114, 255, 1),
                              ],
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              "查看企业",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                // fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 160),
            child: ClipRRect(
              borderRadius: BorderRadius.horizontal(
                  left: Radius.circular(15), right: Radius.circular(15)),
              child: Container(
                color: Colors.white,
                child: DSList<GetVideoPlazaListItem>.grid(
                  requestNetworkData: _controller.getVideoPlazaListByPageIndex,
                  itemBuilder: _buildItem,
                  gridCrossAxisCount: 3,
                  gridCrossAxisSpacing: 10,
                  gridMainAxisSpacing: 10,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(GetVideoPlazaListItem item, int index) {
    return EnterpriseVideoListItem(item: item, index: index);
  }
}
