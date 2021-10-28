import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_folds.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 企业详情-房地产资料
class MerchantDocument extends StatelessWidget {
  ///
  const MerchantDocument({Key? key, required this.documentList})
      : super(key: key);

  /// 资料列表
  final List<EstateFolds> documentList;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, top: 26),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "楼市资料",
                style: TextStyle(color: DSColors.black, fontSize: 16),
              ),
              Text(
                "更多资料",
                style: TextStyle(color: DSColors.black9, fontSize: 12),
              )
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: documentList.length,
              itemBuilder: (BuildContext context, int index) {
                final item = documentList[index];
                final size = double.parse(item.fileSize ?? "0");
                String sizeStr = "";
                if (size < 1024) {
                  sizeStr = "$size K";
                } else if (size > 1024 && size < 1024 * 1024) {
                  sizeStr = "${size / 1024} M";
                } else {
                  sizeStr = "${size / 1024 / 1024} G";
                }

                String time = DateTime.fromMillisecondsSinceEpoch(
                        (item.createdTime ?? 0).toInt())
                    .format(format: "yyyy.MM.dd");

                Widget content = Container();
                switch (item.typeId) {
                  case "1": // 视频类型
                    content = Image.network(
                      item.url ?? "",
                      fit: BoxFit.cover,
                      width: 70,
                      height: 70,
                    );
                    break;
                  case "2": // 图片类型
                    content = (item.url ?? "").isEmpty
                        ? Image.asset(
                            "assets/images/estate/picture.png",
                            fit: BoxFit.cover,
                            width: 70,
                            height: 70,
                          )
                        : Image.network(
                            item.url ?? "",
                            fit: BoxFit.cover,
                            width: 70,
                            height: 70,
                          );
                    break;
                  case "3": // 文档类型
                    final expList = (item.url ?? "").split(".");
                    final exp = expList[expList.length - 1];
                    String asset = "";
                    if (exp == "doc" || exp == "docx") {
                      asset = "assets/images/estate/word.png";
                    } else if (exp == "xlsx" || exp == "xls") {
                      asset = "assets/images/estate/excel.png";
                    } else if (exp == "pdf") {
                      asset = "assets/images/estate/pdf.png";
                    } else if (exp == "ppt" || exp == "pptx") {
                      asset = "assets/images/estate/ppt.png";
                    } else {
                      asset = "assets/images/estate/usually.png";
                    }
                    content = Image.asset(
                      asset,
                      fit: BoxFit.cover,
                      width: 70,
                      height: 70,
                    );
                    break;
                  case "4": // 音乐类型
                    content = Image.asset(
                      "assets/images/estate/music.png",
                      fit: BoxFit.cover,
                      width: 70,
                      height: 70,
                    );
                    break;
                  case "5": // 3d类型
                    content = Image.asset(
                      "assets/images/estate/panorama.png",
                      fit: BoxFit.cover,
                      width: 70,
                      height: 70,
                    );
                    break;
                  default:
                    break;
                }

                return Container(
                  width: 110,
                  margin: EdgeInsets.only(right: (index == 10 - 1) ? 0 : 10),
                  decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 110,
                        height: 110,
                        padding: const EdgeInsets.all(20),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: content,
                            ),
                            if (item.typeId == "1")
                              Icon(
                                Icons.play_circle_outline,
                                size: 20,
                                color: DSColors.white,
                              )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title ?? "",
                                style: TextStyle(
                                    color: DSColors.black, fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              sizeStr,
                              style: TextStyle(
                                  color: DSColors.black9, fontSize: 10),
                            ),
                            Text(
                              time,
                              style: TextStyle(
                                  color: DSColors.black9, fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
