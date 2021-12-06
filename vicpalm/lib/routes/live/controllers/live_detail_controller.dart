import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_detail_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_detail_page.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/c_service.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class LiveDetailController extends GetxController with CService {
  /// 用户控制器
  final _userController = Get.find<UserController>();

  ///  关注人数
  final _count = 0.obs;

  ///  关注人数
  int get count => _count.value;

  ///  关注人数
  set count(int value) {
    _count(value);
  }

  /// 路由参数
  late LiveDetailPageProps props;

  /// 商家数据
  MerchantInfo get info => _info.value;
  final _info = MerchantInfo().obs;

  /// 是否个人所在商家
  bool selfMerchant = false;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    props = Get.arguments as LiveDetailPageProps;
    selfMerchant = props.merchantCode == _userController.merchantInfo.code;
  }

  /// 详情
  Future<void> getInfo() async {
    return Future.wait([
      getMerchantInfo(code: props.merchantCode),
      getCounts(code: props.merchantCode),
    ]).then((value) {
      _info(value[0] as MerchantInfo);
      _info.refresh();
      count = value[1] as int;
    });
  }

  /// 列表
  Future<DSListRequestNetworkResult<LiveDetailList>> getData(int index) async {
    LiveDetailEntity? _result;
    if (index == 1) {
      final _value = await Future.wait([
        getMerchantInfo(code: props.merchantCode),
        getCounts(code: props.merchantCode),
        getDetails(
          limit: "20",
          chatroomId: props.roomId,
          index: index.toString(),
        ),
      ]);
      _info(_value[0] as MerchantInfo);
      count = _value[1] as int;
      _result = _value[2] as LiveDetailEntity;
    } else {
      _result = await getDetails(
        limit: "20",
        chatroomId: props.roomId,
        index: index.toString(),
      );
    }
    return DSListRequestNetworkResult<LiveDetailList>(
      noMore: _result.xList == null || _result.xList!.isEmpty,
      data: _result.xList ?? [],
    );
  }

  /// 加入/取消收藏
  Future<void> toggleStart() async {
    bool _isFavorites = info.merchant?.isFavorites == 1;
    final _cancelToast = DSToast.show(type: DSToastType.loading);

    // TODO 加入/取消收藏
    // _isFavorites = true;
    _isFavorites ? noCollect() : collect();

    // 再次获取详情
    await getInfo();
    // 重置收藏状态
    _isFavorites = info.merchant?.isFavorites == 1;
    // 收藏状态回调
    if (props.onStar != null) {
      props.onStar!(_isFavorites);
    }
    // 取消加载
    await _cancelToast();
  }

  /// 收藏
  /// wzj 2021/11/16 10:17
  ///
  /// 参数：
  ///
  /// 结果：
  ///
  void collect() async {
    var temp = MerchantInfo();
    temp = info;
    bool tag =
        await addCollection(info.merchant?.code ?? "", CollectionType.company);
    if (tag) {
      DSToast.show(text: "收藏成功");
      temp.merchant!.isFavorites = 1;
    } else {
      DSToast.show(text: "收藏失败");
      temp.merchant!.isFavorites = 0;
    }
    _info(temp);
    _info.refresh();
  }

  /// 取消收藏
  /// wzj 2021年11月24日14:36:25
  ///
  /// 参数：
  ///
  /// 结果：
  ///
  void noCollect() async {
    var temp = MerchantInfo();
    temp = info;
    bool tag = await cancelCollection(
        contentCode: info.merchant?.code ?? "", type: CollectionType.company);
    if (tag) {
      DSToast.show(text: "取消收藏");
      temp.merchant!.isFavorites = 0;
    } else {
      DSToast.show(text: "取消收藏失败");
      temp.merchant!.isFavorites = 1;
    }
    _info(temp);
    _info.refresh();
  }
}
