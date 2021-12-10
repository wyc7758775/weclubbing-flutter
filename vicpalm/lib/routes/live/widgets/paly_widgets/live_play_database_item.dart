import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_preview_file.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/popup/popup.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///  数据库item
class DataBaseItem extends StatelessWidget {
  ///  构造
  const DataBaseItem({Key? key, required this.item, required this.index})
      : super(key: key);

  ///  item
  final LivePushGetFileListItem item;

  ///  坐标
  final int index;

  @override
  Widget build(BuildContext context) {
    String url = "";
    switch (item.typeId) {
      case "1": //视频类型
        url = "assets/images/estate/video.png";
        break;
      case "2": //图片类型
        url = "assets/images/estate/picture.png";
        break;
      case "3": //文档类型
        item.suffix == "txt" || item.suffix == "rtf"
            ? url = "assets/images/estate/word.png"
            : item.suffix == "pptx"
                ? url = "assets/images/estate/ppt.png"
                : url = "assets/images/estate/${item.suffix}.png";
        break;
      case "4": //音乐类型
        url = "assets/images/estate/music.png";
        break;
      case "5": //3D类型
        url = "assets/images/estate/panorama.png";
        break;
    }
    return DSTouchable(
      onPress: () {
        SimplePreviewFile.open(
          SimplePreviewFileProps(
            title: item.title,
            fileUrl: item.url ?? '',
          ),
        );
        // print(index);
        // print(item.toJson());
        // if (item.url != null) {
        //   Get.toNamed<dynamic>(BasePageKeys.simpleWebview,
        //       arguments: SimpleWebviewProps(title: item.title, url: item.url));
        // } else {
        //   DSToast.show(text: "链接为空无法使用webView查看");
        // }
      },
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0), color: DSColors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(
                top: 32,
                left: 30,
                right: 30,
              ),
              child: DSImage.asset(url, height: 48, width: 48),
            ),
            Container(
              height: 45,
              padding: const EdgeInsets.fromLTRB(6, 16, 6, 4),
              child: Text(
                item.title?.substring(0, item.title?.indexOf('.')) ?? "",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.t12.color_27292b(context),
              ),
            ),
            Container(
              padding: const EdgeInsets.only(left: 8, bottom: 5),
              child: Text(
                DateTime.fromMillisecondsSinceEpoch(item.modifiedTime ?? 0)
                    .format(format: "yyyy.MM.dd"),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.t11.color_858c96(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

///  资料库item
Widget _itemBuilder(LivePushGetFileListItem item, int index) {
  return DataBaseItem(index: index, item: item);
}

///  资料库
class DataBase {
  ///  弹出资料库
  static void showDatabase() {
    ///  控制器
    final controller = Get.find<LivePlayController>();
    DSPopup.show(
      child: Container(
        height: MediaQuery.of(Get.context!).size.height * 574 / 812,
        decoration: BoxDecoration(
          color: DSColors.white.withOpacity(0.4),
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(12.0),
              child: Text("资料库",
                  style: Get.context!.t17.color_white(Get.context!)),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(left: 12, right: 12, bottom: 26),
                child: DSList<LivePushGetFileListItem>.waterfallFlow(
                    waterfallFlowCrossAxisCount: 3,
                    waterfallFlowCrossAxisSpacing: 12,
                    waterfallFlowMainAxisSpacing: 12,
                    dataToJson: (item) => item.toJson(),
                    dataFromJson: (item) =>
                        LivePushGetFileListItem().fromJson(item),
                    requestNetworkData: (int index) async {
                      return controller.getFile(index: index);
                    },
                    itemBuilder: _itemBuilder),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
