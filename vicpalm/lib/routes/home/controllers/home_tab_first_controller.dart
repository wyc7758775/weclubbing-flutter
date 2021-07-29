import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/services/home_service.dart';

/// 控制器
class HomeTabFirstController extends GetxController with HomeService {
  /// 构造
  HomeTabFirstController();

  /// 标签活动下标
  final _currentIndex = 0.obs;

  /// 商品列表分类
  final _classIndex = 0.obs;

  /// 商品列表页码
  final productPage = 1.obs;

  /// 直播间列表页码
  final chatRoomPage = 1.obs;

  /// 商品列表
  final _productList = <GetProductListResponseDataList>[].obs;

  /// 商品列表
  List<GetProductListResponseDataList> get productList => _productList;

  /// 首页直播列表
  final _liveList = <GetChatroomListResponseData>[].obs;

  /// 首页直播列表

  List<GetChatroomListResponseData> get liveList => _liveList;

  /// 首页直播列表
  set liveList(List<GetChatroomListResponseData> list) {
    _liveList(list);
  }

  /// 初始化
  Future<void> init() async {
    await Future.wait([
      getAdvertList(),
      getRecommendMerchantList(),
      getProductListByPage(),
      getLiveList(),
    ]);
  }

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }

  /// 设置活动下标
  set currentIndex(int newValue) {
    _currentIndex(newValue);
  }

  /// 获取活动下标
  int get currentIndex => _currentIndex.value;

  /// 分类索引
  int get classIndex => _classIndex.value;

  /// 分类索引
  set classIndex(int value) {
    _classIndex(value);
  }

  /// 获取商品列表
  Future<void> getProductListByPage() async {
    final result = await getProductList(
        request: GetProductListRequestEntity(pageIndex: productPage.value));
    final GetProductListResponseData? data = result.data;
    _productList.assignAll(data!.xList!);
  }

  /// 获取首页直播列表
  Future<void> getLiveList() async {
    final result = await getChatroomList(
        request: GetChatroomListRequestEntity(skip: chatRoomPage.value - 1));
    final List<GetChatroomListResponseData>? data = result.data;
    _liveList.assignAll(data ?? []);
    _liveList.forEach((element) {
      print(element.id);
    });
  }
}
