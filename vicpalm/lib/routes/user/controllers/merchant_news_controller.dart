import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/merchant_news_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

/// 控制器
class MerchantNewsController extends GetxController with MerchantNewService {
  /// 构造
  MerchantNewsController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  ///  获取商家自定义分类
  //if (data[i].sort >= 0) 自定义分类
  //      else 平台默认分类
  Future<List<TagResponse>> getTypeList() async {
    return getMerchantNewTypeList();
  }

  ///  添加分类
  Future<void> addType(String typeName) async {
    addNewsType(typeName: typeName);
  }

  ///  添加分类  id:typeResponse.id
  Future<void> delType(String id) async {
    delNewsType(id: id);
  }

  ///  添加分类
  Future<void> editType({required String id, required String typeName}) async {
    editNewsType(id: id, typeName: typeName);
  }

  /// 企业展示列表
  Future<void> getMerchantNewsList(
      {required int pageIndex,
      required EasyRefreshController controller}) async {}
}
