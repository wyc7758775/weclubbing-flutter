import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_other_card_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/repositories/my_card_repository.dart';

/// 数据层服务
mixin CardService {
  final _myCardRepository = MyCardRepository();

  /// 获取名片直播列表
  Future<List<GetCardLiveResponseData>> getCardLive({
    required String userId,
  }) async {
    try {
      final _result = await _myCardRepository.getCardLive(
        userId: userId,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCardLive',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return [];
  }

  /// 获取名片列表
  Future<List<GetMyCardResponseData>> getMyCardsByFilter({
    String? tagCode,
    String? orderBy,
    String? styleType,
    String? role,
    String skip = "1",
    String limit = "10",
    String? keyword,
    String? filter,
    String? level,
  }) async {
    try {
      assert(tagCode != null);
      assert(orderBy != null);
      assert(role != null);

      final _result = await _myCardRepository.getMyCardList(
        tagCode: tagCode!,
        orderBy: orderBy!,
        styleType: "",
        role: role!,
        skip: skip,
        limit: limit,
        keyword: "",
        filter: "",
        level: "",
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMyCardsByFilter',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return [];
  }

  /// 获取其他名片详情
  Future<GetOtherCardInfoResponseData?> getOtherCardInfo({
    required String id,
  }) async {
    try {
      final _result = await _myCardRepository.getOtherCardInfo(
        id: id,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getOtherCardInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }
}
