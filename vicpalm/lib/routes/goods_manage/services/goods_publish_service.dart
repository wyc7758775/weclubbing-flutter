import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 商品发布/编辑数据层服务
mixin GoodsPublishService {
  /// 获取规格清单
  /// * 参数
  /// 返回值 List<SpecListItemEntity>
  Future<List<SpecListItemEntity>?> specListReq() async {
    try {
      final _result = await ApiClient().getResult<List<SpecListItemEntity>>(
        path: GoodsManageApiKeys.specList,
        showErrorToast: true,
      );
      return _result.data;
    } catch (error, stackTrace) {
      Logger().debug(
        'specListReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }
}