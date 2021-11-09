import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/pages/video_plaza_list.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/widgets/entertprise_video_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

///
class EnterprisePageProps {
  ///
  EnterprisePageProps({
    required this.item,
    this.onLike,
  });

  /// 当前已请求数据列表
  final GetVideoPlazaListItem item;

  /// 关注回调
  final Function(GetVideoPlazaListItem item, int index, bool isLike)? onLike;
}

///
@GetXRouteGetPage(name: UserPageKeys.enterpriseVideoList)
class EnterpriseVideoList extends StatefulWidget {
  const EnterpriseVideoList({Key? key}) : super(key: key);

  ///

  @override
  _EnterpriseVideoListState createState() => _EnterpriseVideoListState();
}

class _EnterpriseVideoListState extends State<EnterpriseVideoList> {
  /// 列表控制器
  final _listController = DSListController<GetVideoPlazaListItem>();

  @override
  Widget build(BuildContext context) {
    final _controller = Get.find<VideoPlazaController>();
    final _args = Get.arguments as EnterprisePageProps;
    final _item = _args.item;
    final onLike = _args.onLike;
    return DSNavBarTheme.merge(
      data: DSNavBarTheme.of(context).copyWith(
        navBarBackgroundColor: const Color.fromRGBO(15, 28, 60, 1),
        navBarLeadingIconColor: Colors.white,
      ),
      child: Scaffold(
        appBar: const DSNavBar(),
        backgroundColor: const Color.fromRGBO(15, 28, 60, 1),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              height: 60 + 16 * 2,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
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
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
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
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                clipBehavior: Clip.hardEdge,
                child: DSList<GetVideoPlazaListItem>.waterfallFlow(
                  listController: _listController,
                  padding: const EdgeInsets.all(10),
                  requestNetworkData: _controller.getVideoPlazaListByPageIndex,
                  itemBuilder: _buildItem,
                  waterfallFlowCrossAxisCount: 3,
                  waterfallFlowCrossAxisSpacing: 10,
                  waterfallFlowMainAxisSpacing: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(GetVideoPlazaListItem item, int index) {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(
          VideoPlazaPageKeys.videoPlazaList,
          arguments: VideoPlazaListPageProps(
              fromEnterprise: true,
              list: _listController.list,
              pageCount: _listController.pageCount,
              data: item,
              index: index,
              onLike: _handleLike),
        );
      },
      child: EnterpriseVideoListItem(
        item: item,
        index: index,
      ),
    );
  }

  void _handleLike(GetVideoPlazaListItem item, int index, bool isLike) {
    bool _shouldUpdate = true;
    for (final _item in _listController.list) {
      if (item.merchantCode != null &&
          _item.merchantCode! != null &&
          _item.merchantCode == item.merchantCode) {
        _item.collect = isLike ? 1 : 0;
        _listController.upadteAt(index, _item);
        _shouldUpdate = true;
      }
    }
    if (_shouldUpdate) {
      setState(() {});
    }
  }
}
