import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/repositories/my_card_repository.dart';

/// 数据层服务
mixin CardService {
  final _myCardRepository = MyCardRepository();

  /// 获取名片列表
  Future<List<GetMyCardResponseData>> getMyCardsByFilter({
    String skip = "1",
    String limit = "10",
  }) async {
    try {
      final _result = await _myCardRepository.getMyCardList(
          "", "", "", "", skip, limit, "", "", "");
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
}
