import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/bvideo_list_entity.dart';

/// 数据层服务
mixin VideoPlazaService {
  /// 获取视频广场列表
  Future<ApiClientResult<GetVideoPlazaListResponseData>>
      getVideoPlazaListService({
    int index = 0,
    int limit = 20,
  }) async {
    ApiClientResult<GetVideoPlazaListResponseData> _data =
        const ApiClientResult<GetVideoPlazaListResponseData>();
    try {
      _data = await ApiClient().getResult<GetVideoPlazaListResponseData>(
        path: VideoPlazaApiKeys.getVideoPlazaList,
        query: <String, String>{
          'index': index.toString(),
          'limit': limit.toString(),
        },
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getVideoPlazaListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _data;
  }

  Future<BvideoListEntity?> bebvideo({required String? merchantCode}) async {
    // final _result = await ApiClient().get<BvideoListEntity>(
    // path: VideoPlazaApis.getEnterpriseVideoList,

    // data: {
    //   'ownerCode': merchantCode,
    //   'index': 1,
    //   'limit': 10,
    // },
    // loading: false,

    // );
    // return _result;
    //  _data = await ApiClient().getResult<GetVideoPlazaListResponseData>(
    //    path: VideoPlazaApis.getVideoPlazaList,
    //    query: <String, String>{
    //      'ownerCode': merchantCode.toString(),
    //      'index': "1",
    //      'limit': "10",
    //    },
    //
    //  );
    ApiClientResult<BvideoListEntity> _data =
        const ApiClientResult<BvideoListEntity>();
    try {
      _data = await ApiClient().getResult<BvideoListEntity>(
        path: VideoPlazaApiKeys.getVideoPlazaList,
        query: <String, String>{
          'ownerCode': merchantCode.toString(),
          'index': "1",
          'limit': "10",
        },
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getVideoPlazaListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _data.data;
  }
}
