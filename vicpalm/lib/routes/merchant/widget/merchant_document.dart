import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/controllers/real_estate_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_folds.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 企业详情-房地产资料
class MerchantDocument extends StatefulWidget {
  ///
  const MerchantDocument({Key? key, required this.merchantInfo})
      : super(key: key);

  final CompanyInfo merchantInfo;

  @override
  _MerchantDocumentState createState() => _MerchantDocumentState();
}

class _MerchantDocumentState extends State<MerchantDocument> {
  /// 资料列表
  final documentList = <EstateFolds>[].obs;

  final estateController = Get.find<RealEstateController>();

  @override
  void initState() {
    /// 楼市文档
    estateController
        .getProjectDocument(
            merchantCode: widget.merchantInfo.merchant?.code ?? "")
        .then((value) {
      documentList.addAll(value);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (documentList.isEmpty) {
        return Container();
      }
      return Container(
        margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "楼市资料",
                  style: TextStyle(
                    color: DSColors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "更多资料",
                  style: TextStyle(color: DSColors.black6, fontSize: 12),
                )
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 156,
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
                    sizeStr = "${(size / 1024).toStringAsFixed(2)} M";
                  } else {
                    sizeStr = "${(size / 1024 / 1024).toStringAsFixed(2)} G";
                  }

                  String time = DateTime.fromMillisecondsSinceEpoch(
                          (item.createdTime ?? 0).toInt())
                      .format(format: "yyyy.MM.dd");

                  Widget content = Container();
                  switch (item.typeId) {
                    case "1": // 视频类型
                      content = Image.network(
                        Util.getVideoShotImg(item.url ?? "", 1),
                        fit: BoxFit.cover,
                        width: 48,
                        height: 48,
                      );
                      break;
                    case "2": // 图片类型
                      content = (item.url ?? "").isEmpty
                          ? Image.asset(
                              "assets/images/estate/picture.png",
                              fit: BoxFit.cover,
                              width: 48,
                              height: 48,
                            )
                          : Image.network(
                              item.url ?? "",
                              fit: BoxFit.cover,
                              width: 48,
                              height: 48,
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
                        width: 48,
                        height: 48,
                      );
                      break;
                    case "4": // 音乐类型
                      content = Image.asset(
                        "assets/images/estate/music.png",
                        fit: BoxFit.cover,
                        width: 48,
                        height: 48,
                      );
                      break;
                    case "5": // 3d类型
                      content = Image.asset(
                        "assets/images/estate/panorama.png",
                        fit: BoxFit.cover,
                        width: 48,
                        height: 48,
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
                          width: 112,
                          padding: const EdgeInsets.only(
                              left: 32, right: 32, top: 32, bottom: 16),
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
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title ?? "",
                                    style: TextStyle(
                                        color: DSColors.black, fontSize: 13),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 6, right: 6, bottom: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  sizeStr,
                                  style: TextStyle(
                                      color: DSColors.black9, fontSize: 10),
                                ),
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
    });
  }
}
