import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/merchant_news_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class MerchantNewsController extends GetxController with MerchantNewService {
  /// 构造
  MerchantNewsController();

  ///  商品列表
  final _goodsList = <GoodsManageReponseList>[].obs;

  ///  商品列表
  List<GoodsManageReponseList> get goodsList => _goodsList;

  ///  选择列表
  final _chooseList = <GoodsManageReponseList>[].obs;

  ///  选择列表
  List<GoodsManageReponseList> get chooseList => _chooseList;

  ///   是否可以加载
  // final _loadingDisable = true.obs;

  ///
  // set loadingDisable(bool val) {
  //   _loadingDisable(val);
  // }
  //
  // ///
  // bool get loadingDisable => _loadingDisable.value;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  ///  获取商家自定义分类
  //if (data[i].sort >= 0) 自定义分类
  //      else 平台默认分类
  Future<List<TagResponse>> getTypeList({required String code}) async {
    return getMerchantNewTypeList(code: code);
  }

  ///  添加分类
  Future<TagResponse> addType(String typeName) async {
    return addNewsType(typeName: typeName);
  }

  ///  添加分类  id:typeResponse.id
  Future<bool> delType(String id) async {
    final data = await delNewsType(id: id);
    return data.result;
  }

  ///  编辑分类
  Future<TagResponse> editType(
      {required String id, required String typeName}) async {
    return editNewsType(id: id, typeName: typeName);
  }

  ///  获取商品列表
  Future<GoodsManageReponseData> getGoodsList({int? index}) async {
    if (index == 1) {
      _goodsList.clear();
    }
    final _result = await getStorePage(pageIndex: index);
    if (_result.xList != null) {
      var temp = <GoodsManageReponseList>[];
      for (var list in _result.xList!) {
        for (var choose in chooseList) {
          if (list.id == choose.id) {
            list.isChoose = true;
          }
        }
        temp.add(list);
      }
      _goodsList.addAll(temp);
    }
    // loadingDisable = _result.lastDisable!;
    return _result;
  }

  ///  发布动态
  Future<void> publishNews(
      {required String type,
      required String typeName,
      required String description,
      int? clerk,
      String? syncToBranch,
      List<Map<String, Object>>? uploaderData,
      Map<String, Object>? threeData}) async {
    final cancel = DSToast.show(type: DSToastType.loading, text: '发布动态');

    // json  数据格式
    final map = <Map<String, Object>>[
      {"type": "text", "value": description},
    ];
    if (threeData != null && threeData.isNotEmpty) {
      map.add(threeData);
    }
    if (uploaderData != null && uploaderData.isNotEmpty) {
      map.addAll(uploaderData);
    }
    // 处理数据 拼接选中商品的编号
    final eventList = <String>[];
    for (var list in chooseList) {
      if (list.code != null) {
        eventList.add(list.code!);
      }
    }
    if (await addNews(
      type: type,
      typeName: typeName,
      description: description,
      evenList: eventList, //商品code列表
      jsonMap: map,
      clerk: clerk, //是否展示在名片
      syncToBranch: syncToBranch, //是否同步到分店
    )) {
      Get.back<dynamic>();
    }
    await cancel();
  }

  /// 企业展示列表
  Future<void> getMerchantNewsList(
      {required int pageIndex,
      required EasyRefreshController controller}) async {}
}
