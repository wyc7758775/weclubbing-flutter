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

  /// 获取所有名片模板
  final _styleAllList = <GetStyleAllResponseData>[].obs;

  ///
  List<GetStyleAllResponseData> get styleAllList => _styleAllList;

  ///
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
  final versionIndex = 0.obs;

  /// 商务名片和贺卡名片选择
  final currentIndex = [0, -1].obs;

  /// 商务名片下标
  final _businessIndex = 0.obs;

  /// 获取商务名片下标
  int get businessIndex => _businessIndex.value;

  /// 设置商务名片下标
  set businessIndex(int value) {
    _businessIndex(value);
  }

  /// 贺卡名片下标
  final _festivalIndex = 0.obs;

  /// 获取贺卡名片下标
  int get festivalIndex => _festivalIndex.value;

  /// 设置贺卡名片下标
  set festivalIndex(int value) {
    _festivalIndex(value);
  }

  // ///
  // List<int> get currentIndex => _currentIndex;
  //
  // ///
  // set currentIndex(List<int> value) {
  //   print('print 15:05: ${value.toString()}');
  //   print('print 15:05: ${value.toString().contains([0, 1].toString())}');
  //   _currentIndex(value);
  //   // _currentIndex.addAll(_currentIndex.toList());
  // }

  // /// 商务名片和贺卡名片背景图map
  // final businessAndFestivalBgImg = <String, List<String>>{
  //   "businessBg": [
  //     CardCommon.imgUrlOne,
  //     CardCommon.imgUrlTwo,
  //     CardCommon.imgUrlOne,
  //     CardCommon.imgUrlTwo,
  //     CardCommon.imgUrlOne,
  //     CardCommon.imgUrlTwo,
  //     CardCommon.imgUrlOne,
  //   ],
  //   "festivalBg": [],
  // }.obs;

  // /// 商务名片和贺卡名片背景图map
  // final businessAndFestivalBgImg = <String, List<Map<String, String>>>{
  //   "businessBg": [
  //     {"value": CardCommon.imgUrlOne, "params": "0"},
  //     {"value": CardCommon.imgUrlTwo, "params": "1"},
  //     {"value": CardCommon.imgUrlOne, "params": "2"},
  //     {"value": CardCommon.imgUrlTwo, "params": "3"},
  //     {"value": CardCommon.imgUrlOne, "params": "4"},
  //     {"value": CardCommon.imgUrlTwo, "params": "5"},
  //     {"value": CardCommon.imgUrlOne, "params": "6"},
  //   ],
  //   "festivalBg": [],
  // }.obs;

  /// 商务名片和贺卡名片背景图map
  final businessAndFestivalBgImg = <String, List<Map<String, String>>>{
    "businessBg": [],
    "festivalBg": [],
  }.obs;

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
        Get.toNamed<dynamic>(
          CardPageKeys.editCard,
          arguments: {
            "title": "商务",
            "type": "business",
            "params": businessAndFestivalBgImg["businessBg"]![value[1]],
          },
        );
        break;
      case 1:
        Get.toNamed<dynamic>(
          CardPageKeys.editCard,
          arguments: {
            "title": "贺卡",
            "type": "festival",
            "params": businessAndFestivalBgImg["festivalBg"]![value[1]],
          },
        );
        break;
      case 2:
        Get.toNamed<dynamic>(
          CardPageKeys.editCard,
          arguments: {"title": "海报", "type": "placard", "params": ""},
        );
        break;
      case 3:
        Get.toNamed<dynamic>(
          CardPageKeys.editCard,
          arguments: {"title": "视频", "type": "video", "params": ""},
        );
        break;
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
      final result = await getStyleAll(loading: true);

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
