import 'package:com_weclubbing_vicpalm/routes/goods/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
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
    // late ApiClientResult<String> _result;
    // try {
    //   _result = await _goodsRecommendRepository
    //       .getRecommendedBusinessCode('recommend.merchant.code');
    // } catch (e) {
    //   e.toString();
    // }
    // if (_result.result && _result.data != null) {
    //   return _result.data!;
    // } else {
    //   DSToast.show(text: _result.message);
    //   return _result.data!;
    // }
    final _result = await HttpControl().get<ResultInfo>(
        GoodsApi.recommendedBusinessCode,
        data: {'variable': 'recommend.merchant.code'});
    if (_result?.data == null) {
      DSToast.show(text: '获取掌创推荐商家失败');
    }
    return _result?.data as String;
  }

  ///获取掌创推荐分类
  Future<EventTypesEntity> getEventTypes() async {
    // late ApiClientResult<EventTypesEntity> _result;
    // try {
    //   _result = await _goodsRecommendRepository.getEventTypes(await getCode(),
    //       '1', '1', '[1]', "['original', 'universalRebate', 'inreward']");
    // } catch (e) {
    //   e.toString();
    // }
    // if (_result.result && _result.data != null) {
    //   return _result.data!;
    // } else {
    //   return EventTypesEntity();
    // }

    final queryParameters = <String, dynamic>{
      r'storeCode': await getCode(),
      r'countEvent': '1',
      r'excludeEmpty': '1',
      r'statuses': '[1]',
      r'typeCodes': "['original', 'universalRebate', 'inreward']"
    };
    final _result = await HttpControl()
        .get<EventTypesEntity>(GoodsApi.eventTypes, data: queryParameters);
    return _result ?? EventTypesEntity();
  }

  ///获取掌创举荐商品列表
  Future<GoodsRecommendEntity> getRecommendedEvent({
    String? pageIndex,
    String? pageLimit,
    String? keyword,
    String? tabListCode,
    required int sortIndex,
  }) async {
    final code = await getCode(); //获取掌创推荐code
    var data = <String, dynamic>{};
    switch (sortIndex) {
      case 0:
        {
          data = <String, dynamic>{
            'merchantCode': code, //我也不知道为什么要传两个code
            'storeCode': code, //原来项目传两个我也传两个
            'excludedProductTypeCodes': "['estate']", //不显示房产项目
            'typeCodes': "['original', 'universalRebate', 'inreward']",
            'pageIndex': pageIndex ?? '1',
            'pageLimit': pageLimit ?? '10',
            'keyword': keyword,
            'categoryCode': tabListCode
          };
        }
        break;
      case 1:
        {
          data = <String, dynamic>{
            'merchantCode': code, //我也不知道为什么要传两个code
            'storeCode': code, //原来项目传两个我也传两个
            'excludedProductTypeCodes': "['estate']", //不显示房产项目
            'typeCodes': "['original', 'universalRebate', 'inreward']",
            'pageIndex': pageIndex ?? '1',
            'pageLimit': pageLimit ?? '10',
            'keyword': keyword,
            'categoryCode': tabListCode,
            'addressType': 'user',
            'productTypeCode': 'logistics'
          };
        }
        break;
      case 2:
        {
          data = <String, dynamic>{
            'merchantCode': code, //我也不知道为什么要传两个code
            'storeCode': code, //原来项目传两个我也传两个
            'excludedProductTypeCodes': "['estate']", //不显示房产项目
            'typeCodes': "['original', 'universalRebate', 'inreward']",
            'pageIndex': pageIndex ?? '1',
            'pageLimit': pageLimit ?? '10',
            'keyword': keyword,
            'categoryCode': tabListCode,
            'addressType': 'merchant',
            'productTypeCode': 'service',
            'productTypeCodes': "['logistics', 'service']"
          };
        }
        break;
    }
    data.removeWhere((key, dynamic value) => value == null);
    final _result = await HttpControl().get<GoodsRecommendEntity>(
      GoodsApi.recommendedEvent,
      data: data,
    );
    return _result ?? GoodsRecommendEntity();
    // late GoodsRecommendEntity goodsRecommendEntity;
    // final code = await getCode(); //获取掌创推荐code
    //0最新（全部） 1物流  2到店
    // switch (sortIndex) {
    //   case 0:
    //     {
    //       try {
    //         final _result = await _goodsRecommendRepository.getRecommendedEvent(
    //           merchantCode: code, //我也不知道为什么要传两个code
    //           storeCode: code, //原来项目传两个我也传两个
    //           excludedProductTypeCodes: "['estate']", //不显示房产项目
    //           typeCodes: "['original', 'universalRebate', 'inreward']",
    //           pageIndex: pageIndex ?? '1',
    //           pageLimit: pageLimit ?? '10',
    //           keyword: keyword,
    //           categoryCode: tabListCode,
    //         );
    //
    //         if (_result.result && _result.data != null) {
    //           goodsRecommendEntity = _result.data!;
    //         } else {
    //           goodsRecommendEntity = GoodsRecommendEntity();
    //         }
    //       } catch (e) {
    //         e.toString();
    //       }
    //     }
    //     break;
    //   case 1:
    //     {
    //       try {
    //         final _result = await _goodsRecommendRepository.getRecommendedEvent(
    //           merchantCode: code, //我也不知道为什么要传两个code
    //           storeCode: code, //原来项目传两个我也传两个
    //           excludedProductTypeCodes: "['estate']", //不显示房产项目
    //           typeCodes: "['original', 'universalRebate', 'inreward']",
    //           pageIndex: pageIndex ?? '1',
    //           pageLimit: pageLimit ?? '10',
    //           keyword: keyword,
    //           categoryCode: tabListCode,
    //           addressType: 'user',
    //           productTypeCode: 'logistics',
    //         );
    //
    //         if (_result.result && _result.data != null) {
    //           goodsRecommendEntity = _result.data!;
    //         } else {
    //           goodsRecommendEntity = GoodsRecommendEntity();
    //         }
    //       } catch (e) {
    //         e.toString();
    //       }
    //     }
    //     break;
    //   case 2:
    //     {
    //       try {
    //         final _result = await _goodsRecommendRepository.getRecommendedEvent(
    //             merchantCode: code, //我也不知道为什么要传两个code
    //             storeCode: code, //原来项目传两个我也传两个
    //             excludedProductTypeCodes: "['estate']", //不显示房产项目
    //             typeCodes: "['original', 'universalRebate', 'inreward']",
    //             pageIndex: pageIndex ?? '1',
    //             pageLimit: pageLimit ?? '10',
    //             keyword: keyword,
    //             categoryCode: tabListCode,
    //             addressType: 'merchant',
    //             productTypeCode: 'service',
    //             productTypeCodes: "['logistics', 'service']");
    //
    //         if (_result.result && _result.data != null) {
    //           goodsRecommendEntity = _result.data!;
    //         } else {
    //           goodsRecommendEntity = GoodsRecommendEntity();
    //         }
    //       } catch (e) {
    //         e.toString();
    //       }
    //     }
    //     break;
    // }
    //return goodsRecommendEntity;
  }
}
