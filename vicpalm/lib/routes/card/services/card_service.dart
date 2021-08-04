import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/repositories/my_card_repository.dart';

/// 数据层服务
mixin CardService {
  final _myCardRepository = MyCardRepository();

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
}
