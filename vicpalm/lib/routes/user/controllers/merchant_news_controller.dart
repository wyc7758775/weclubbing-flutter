import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/merchant_news_service.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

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
  final _loadingDisable = true.obs;

  ///
  set loadingDisable(bool val) {
    _loadingDisable(val);
  }

  ///
  bool get loadingDisable => _loadingDisable.value;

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
  Future<void> getGoodsList({int? index}) async {
    if (index == 1) {
      _goodsList.clear();
    }
    final _result = await getStorePage(pageIndex: index);
    if (_result.xList != null) {
      _goodsList.addAll(_result.xList!);
    }
    loadingDisable = _result.lastDisable!;
  }

  ///  发布动态
  Future<void> publishNews({
    required String type,
    required String typeName,
    required String description,
    List<String>? evenList,
    int? clerk,
    String? syncToBranch,
    List<AliyunOssUploaderItem>? uploaderList,
    List<AliyunOssUploaderItem>? threeDList,
  }) async {
    chooseList.forEach((element) {
      print(element.toJson());
    });

    ///  json  数据格式
    final map = [
      {"type": "text", "value": description},
      {
        "type": "image",
        "value":
            "https://oss.vicpalm.com/upload/merchant/dynamic/2021/09/13/15/38/30/20060_GpuraJ.jpg"
      },
      // {
      //   "type": "video",
      //   "value":
      //   "https://oss.vicpalm.com/upload/merchant/dynamic/2021/09/13/15/39/45/20060_GAEdpg.mp4",
      //   "image":
      //   "https://oss.vicpalm.com/upload/merchant/dynamic/2021/09/13/15/39/45/20060_GAEdpg.mp4?x-oss-process=video/snapshot,t_1000,f_jpg"
      // },
      {
        "type": "link",
        "value":
            "https://oss.vicpalm.com/upload/3d/2021/09/14/15/21/1631604082282973649/index.html",
        "image":
            "https://oss.vicpalm.com/upload/merchant/Image3D_lv0/2021/09/14/15/21/14/98451_ZQ6NbX.jpg",
        "is3D": true
      }
    ];
    // addNews(
    //   type: type,
    //   typeName: typeName,
    //   description: description,
    //   evenList: evenList, //商品code列表
    //   jsonMap: map,
    //   clerk: clerk, //是否展示在名片
    //   syncToBranch: syncToBranch, //是否同步到分店
    // );
  }

  /// 企业展示列表
  Future<void> getMerchantNewsList(
      {required int pageIndex,
      required EasyRefreshController controller}) async {}
}
