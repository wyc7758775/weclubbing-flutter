import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/repositories/goods_recommend_repository.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///数据服务层
mixin GoodsRecommendService {
  ///网络请求
  final _shoppingCartRepository = GoodsRecommendRepository();

  ///获取掌创推荐商家
  Future<String> getCode() async {
    late ApiClientResult<String> _result;
    try {
      _result = await _shoppingCartRepository
          .getRecommendedBusinessCode('recommend.merchant.code');
    } catch (e) {
      e.toString();
    }
    if (_result.result && _result.data != null) {
      return _result.data!;
    } else {
      DSToast.show(text: _result.message);
      return _result.data!;
    }
  }

  ///获取掌创推荐分类
  Future<EventTypesEntity> getEventTypes() async {
    late ApiClientResult<EventTypesEntity> _result;
    try {
      _result = await _shoppingCartRepository.getEventTypes(await getCode(),
          '1', '1', '[1]', "['original', 'universalRebate', 'inreward']");
    } catch (e) {
      e.toString();
    }
    if (_result.result && _result.data != null) {
      return _result.data!;
    } else {
      return EventTypesEntity();
    }
  }
}
