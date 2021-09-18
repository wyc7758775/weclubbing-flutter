import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'freight_repository.g.dart';

/// 运费模板相关接口
class FreightRepository extends _FreightApis {
  /// 构造
  FreightRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class FreightApis {
  ///构造
  factory FreightApis(Dio dio) = _FreightApis;

  ///  新增物流模板 编辑物流模板需要传code
  @POST("/order/logisticstemple/addTemplate")
  Future<ApiClientResult> addTemplate({
    //  物流模板名称
    @Query("name") required String name,
    //  企业code code
    @Query("storeCode") required String storeCode,
    //  编辑用code
    @Query("code") String? code,
    // 发货地址省份Code
    @Query("sourceProvinceCode") required String sourceProvinceCode,
    // 发货地址城市Code
    @Query("sourceCityCode") required String sourceCityCode,
    //  发货地址地区code
    @Query("sourceAreaCode") required String sourceAreaCode,
    //  发货地详细地址
    @Query("sourceAddress") String? sourceAddress,
    // 计费方式 1重量  2数量
    @Query("chargeType") required String chargeType,
    // 包邮区域列表（内容：[{provinceCode:省份ID,provinceName:省份名称},{...}]）
    @Query("freeShippAreaList") String? freeShippAreaList,
    //  不配送区域列表（包含内容：[{provinceCode:省份ID,provinceName:省份名称 },{...}]）
    @Query("notlogisticAreaList") String? notlogisticAreaList,
    // 付费区域列表（包含内容：[{provinceCode:省份ID,provinceName:省份名称 ,
    // proBasicNum:基础数量,basicPrice:基础价格,increaseNum:递增数量,
    // increasePrice:递增价格,freePostageNum:满额包邮起始数量,
    // isArrival:是否到付0/1},{...}]）
    @Query("payAreaList") String? payAreaList,
  });

  ///获取物流模板列表
  @GET("/order/logisticstemple/page")
  Future<ApiClientResult<FerightEntity>> getFreightList({
    //  分页
    @Query("PageIndex") required int PageIndex,
    // 回话id
    @Query("PageLimit") required int PageLimit,
    //用户企业编号
    @Query("storeCode") required int storeCode,
  });
}
