import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_style_all_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:logger/logger.dart' as lg;

/// 控制器
class ChooseCardTemplateController extends GetxController with CardService {
  /// 初始化
  ChooseCardTemplateController();

  /// 所有名片模板
  final _styleAllList = <GetStyleAllResponseData>[].obs;

  /// 获取所有名片模板
  List<GetStyleAllResponseData> get styleAllList => _styleAllList;

  /// 设置所有名片模板
  set styleAllList(List<GetStyleAllResponseData> value) {
    _styleAllList(value);
  }

  /// 商务名片类型
  final _kClerkType = [
    'card_black',
    'card_blue',
    'card_violet',
    'card_yellow',
    'card_control',
    'card_51',
    'card_52',
    'card_365'
  ];

  /// 版本切换
  final versionIndex = 1.obs;

  /// 商务名片和贺卡名片选择
  final currentIndex = [0, -1].obs;

  /// 商务名片和贺卡名片背景图map
  final businessAndFestivalBgImg = <String, List<Map<String, String>>>{
    "businessBg": [],
    "festivalBg": [],
  }.obs;

  /// 名片类型
  final cardTypeLists = <Map<String, Object>>[
    {
      "title": "商务名片",
      "type": "business",
      "params": "",
    },
    {
      "title": "贺卡名片",
      "type": "festival",
      "params": "",
    },
    {
      "title": "海报名片",
      "type": "placard",
      "params": "",
    },
    {
      "title": "视频名片",
      "type": "video",
      "params": "",
    },
  ].obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    Future.delayed(Duration.zero, () {
      getStyleAlls();
    });
  }

  /// 处理点击事件
  dynamic handleBgTap(List<int> value) {
    currentIndex(value);

    switch (value[0]) {
      case 0:
        if (value[1] != -1) {
          cardTypeLists[value[0]]["params"] =
              businessAndFestivalBgImg["businessBg"]![value[1]];
        }

        break;
      case 1:
        if (value[1] != -1) {
          cardTypeLists[value[0]]["params"] =
              businessAndFestivalBgImg["festivalBg"]![value[1]];
        }
        break;
      case 2:
        break;
      case 3:
        break;
    }

    if (versionIndex.value == 0) {
      Get.toNamed<dynamic>(
        CardPageKeys.editCard,
      );
    }
  }

  /// 判断是否有值
  String judgeValue({
    required dynamic parse,
    required int index,
  }) {
    return (parse != null && (parse as List).isNotEmpty)
        ? (parse.length > index)
            ? parse[index].toString()
            : ""
        : "";
  }

  /// 获取所有模板
  Future<void> getStyleAlls() async {
    /// 贺卡
    final festivalTemp = <Map<String, String>>[];

    /// 商务
    final businessTemp = <Map<String, String>>[];

    try {
      final result = await getStyleAll(loading: false);

      if (result != null) {
        _styleAllList(result);
        result.map((value) {
          if (value.styleValue == "festival") {
            if ((value.jsonUrl ?? []).isNotEmpty) {
              final Map<String, dynamic> parseJson =
                  json.decode(value.jsonUrl![0]) as Map<String, dynamic>;

              // lg.Logger().v(parseJson);
              if (parseJson.isNotEmpty &&
                  (parseJson["imgUrl"] as List).isNotEmpty) {
                for (int i = 0; i < (parseJson["imgUrl"] as List).length; i++) {
                  festivalTemp.add({
                    "params": "festival_${i}",
                    "bgmUrl": judgeValue(parse: parseJson["bgmUrl"], index: i),
                    "bgskin": judgeValue(parse: parseJson["bgskin"], index: i),
                    "boxUrl": judgeValue(parse: parseJson["boxUrl"], index: i),
                    "clerkskin":
                        judgeValue(parse: parseJson["clerkskin"], index: i),
                    "imgUrl": judgeValue(parse: parseJson["imgUrl"], index: i),
                    "pendant":
                        judgeValue(parse: parseJson["pendant"], index: i),
                  });
                }
              }
            }
          } else if (value.styleValue == "business_lucency") {
            if ((value.jsonUrl ?? []).isNotEmpty) {
              final Map<String, dynamic> parseJson =
                  json.decode(value.jsonUrl![0]) as Map<String, dynamic>;

              _kClerkType.asMap().keys.map((i) {
                businessTemp.add({
                  "params": _kClerkType[i],
                  "bgmUrl": judgeValue(parse: parseJson["bgmUrl"], index: i),
                  "bgskin": judgeValue(parse: parseJson["bgskin"], index: i),
                  "boxUrl": judgeValue(parse: parseJson["boxUrl"], index: i),
                  "clerkskin":
                      judgeValue(parse: parseJson["clerkskin"], index: i),
                  "imgUrl": judgeValue(parse: parseJson["imgUrl"], index: i),
                  "pendant": judgeValue(parse: parseJson["pendant"], index: i),
                });
              }).toList();
            }
          }
        }).toList();

        if (festivalTemp.isNotEmpty) {
          businessAndFestivalBgImg['festivalBg'] = festivalTemp;
        }

        if (businessTemp.isNotEmpty) {
          businessAndFestivalBgImg["businessBg"] = businessTemp;
        }
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCardLives',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
