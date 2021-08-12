import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_recommend_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/repositories/goods_recommend_repository.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///数据服务层
mixin GoodsRecommendService {
  ///网络请求
  final _goodsRecommendRepository = GoodsRecommendRepository();

  ///获取掌创推荐商家
  Future<String> getCode() async {
    late ApiClientResult<String> _result;
    try {
      _result = await _goodsRecommendRepository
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
      _result = await _goodsRecommendRepository.getEventTypes(await getCode(),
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

  ///获取掌创举荐商品列表
  Future<GoodsRecommendEntity> getRecommendedEvent() async {
    late GoodsRecommendEntity goodsRecommendEntity;
    final code = await getCode(); //获取掌创推荐code
    try {
      final _result = await _goodsRecommendRepository.getRecommendedEvent(
        merchantCode: code,
        storeCode: code,
        excludedProductTypeCodes: "['estate']", //不显示房产项目
        typeCodes: "['original', 'universalRebate', 'inreward']",
        pageIndex: '1',
        pageLimit: '10',
      );
      if (_result.result && _result.data != null) {
        goodsRecommendEntity = _result.data!;
      } else {
        goodsRecommendEntity = GoodsRecommendEntity();
      }
    } catch (e) {
      e.toString();
    }
    return goodsRecommendEntity;
  }
}
