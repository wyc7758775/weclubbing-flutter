import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/services_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_auth_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_clerk_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_selected_merchants_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_self_im_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';

/// 数据层服务
mixin IMService {
  String? get _userId => Get.isRegistered<UserController>()
      ? Get.find<UserController>().userId
      : null;

  /// 登陆 im sdk 的账号密码
  GetImAuthData get imAuth => _imAuth.value;
  final _imAuth = (const ApiClientResult<GetImAuthData>().dataFromCache(
            cacheKey: IMCacheKeys.imAuthCacheKey,
            shouldAddUserIdPrefix: true,
          ) ??
          GetImAuthData())
      .obs;

  final _selfIMInfo = (const ApiClientResult<GetSelfImInfoData>().dataFromCache(
            cacheKey: IMCacheKeys.selfIMInfoCacheKey,
            shouldAddUserIdPrefix: true,
          ) ??
          GetSelfImInfoData())
      .obs;

  /// 清除im账号
  void clearIMAuth() {
    // 更新
    _imAuth(GetImAuthData());
    // 缓存本地
    ApiClientResult<GetImAuthData>(data: GetImAuthData()).toCache(
      cacheKey: IMCacheKeys.imAuthCacheKey,
      shouldAddUserIdPrefix: true,
    );
  }

  /// 清除im详情
  void clearSelfIMInfo() {
    // 更新
    _selfIMInfo(GetSelfImInfoData());
    // 缓存本地
    ApiClientResult<GetSelfImInfoData>(data: GetSelfImInfoData()).toCache(
      cacheKey: IMCacheKeys.selfIMInfoCacheKey,
      shouldAddUserIdPrefix: true,
    );
  }

  /// 清除im信息
  void clearIMAuthAndInfo() {
    clearIMAuth();
    clearSelfIMInfo();
  }

  /// 获取登陆 im sdk 的账号密码
  Future<bool> getIMAuthService() async {
    if (_userId != null) {
      try {
        final _result = await ApiClient()
            .getResult<GetImAuthData>(path: IMApiKeys.getIMAuth);
        if (_result.isDataValid) {
          // 更新
          _imAuth(_result.data);
          // 缓存本地
          _result.toCache(
            cacheKey: IMCacheKeys.imAuthCacheKey,
            shouldAddUserIdPrefix: true,
          );
          return true;
        }
      } catch (error, stackTrace) {
        Logger().debug(
          'getIMAuth',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    clearIMAuth();
    return false;
  }

  /// 获取自己的 im 信息
  Future<bool> getSelfIMInfoService() async {
    if (_userId != null) {
      try {
        final _result = await ApiClient()
            .getResult<GetSelfImInfoData>(path: IMApiKeys.getSelfIMInfo);
        if (_result.isDataValid) {
          // 更新
          _selfIMInfo(_result.data);
          // 缓存本地
          _result.toCache(
            cacheKey: IMCacheKeys.selfIMInfoCacheKey,
            shouldAddUserIdPrefix: true,
          );
          return true;
        }
      } catch (error, stackTrace) {
        Logger().debug(
          'getSelfIMInfo',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    clearSelfIMInfo();
    return false;
  }

  /// 群组列表
  Future<List<GetImGroupsListEntityData>> getCustomerImGroupsList() async {
    final List<GetImGroupsListEntityData> groupList = [];
    try {
      final _result = await ApiClient()
          .getResult<List<GetImGroupsListEntityData>>(
              path: IMServicesKeys.imGroupJoinedgroups);
      groupList.addAll(_result.data ?? []);
    } catch (e) {
      e.printError();
    }
    return groupList;
  }

  /// 获取群成员信息列表
  Future<EMCursorResult<EMUserInfo>> requestGroupMembers(
    String groupId, {
    int pageSize = 200,
    String cursor = '',
  }) async {
    EMCursorResult<String>? _result;
    try {
      _result = await EMGroupManager().fetchGroupMembers(
        groupId,
        pageSize: pageSize,
        cursor: cursor,
      );
      if (_result.list != null && _result.list!.isNotEmpty) {
        final _result2 =
            await EMUserInfoManager().fetchUserInfoByUserId(_result.list!);
        return EMCursorResult<EMUserInfo>(
          list: _result2,
          cursor: _result.cursor,
        );
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'requestGroupMembers',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return EMCursorResult<EMUserInfo>(
      list: const [],
      cursor: _result?.cursor ?? '',
    );
  }

  /// 企业名片关联列表（添加群成员时用）
  /// groupId 群ID index当前页 limit条数 merchantCode商家code userId群主的userID
  /// condition 查询条件('all':全部; 'never':从未进入任意企业群; 'current':未进当前群)
  Future<GetImMemberClerkInfoEntityData?> getMultipleGroupsClerkData(
    int index,
    int limit,
    String groupId,
    String merchantCode,
    String userId,
    String condition,
  ) async {
    try {
      final _result = await ApiClient()
          .getResult<GetImMemberClerkInfoEntityData>(
              path: IMServicesKeys.imGroupsClerkList,
              query: <String, dynamic>{
            'index': index,
            "limit": limit,
            "groupId": groupId,
            "merchantCode": merchantCode,
            "userId": userId,
            "condition": condition,
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (e) {
      e.printError();
    }
    return null;
  }

  /// 群分店企业列表
  Future<List<GetImSelectedMerchantsEntity>> getImSelectedMerchantsList(
      String merchantCode,
      {int hidden = 1,
      bool checkMerchantType = false}) async {
    // final List<GetImSelectedMerchantsEntity> merchantsList = [];
    try {
      final _result = await ApiClient()
          .getResult<List<GetImSelectedMerchantsEntity>>(
              path: IMServicesKeys.imbranchNotAll,
              query: <String, dynamic>{
            'merchantCode': merchantCode,
            "hidden": hidden,
            "checkMerchantType": checkMerchantType,
          });
      if (_result.isDataValid) {
        return _result.data ?? [];
      }
    } catch (e) {
      e.printError();
    }
    return <GetImSelectedMerchantsEntity>[];
  }
}

// /// 用户相关
//
// /// 获取登陆 im sdk 的账号密码
// @GET('/im/user/auth')
// Future<ApiClientResult<GetImAuthData>> getIMAuth();
//
// /// 获取自己的 im 信息
// @GET('/im/user/info')
// Future<ApiClientResult<GetSelfImInfoData>> getSelfIMInfo();
//
// /// 获取用户的 im 信息
// @GET('/im/user/info/{userId}')
// Future<void> getUserIMInfo(
//
//     /// 用户 id
//     @Path('userId') String userId,);
//
// /// 批量获取用户信息，通常用于批量获取群成员、好友信息
// @GET('/im/user/list')
// Future<void> getUserIMList(
//
//     /// 用户 id 列表
//     @Query('list') String list,);
//
// /// 获取用户状态
// @GET('/im/user/status')
// Future<ApiClientResult<int>> getUserIMStatus(
//
//     /// 用户 id
//     @Query('userId') String userId,);
//
// /// 强制用户下线
// @GET('/im/user/disconnect')
// Future<void> disconnectIMUser(@Query('userId') String userId,);
//
// /// 强制用户下线
// @GET('/im/user/getCSID')
// Future<void> getIMCSID();
//
// /// 群组相关
//
// /// 创建
// @POST('/im/group/create')
// Future<void> createIMGroup(// 名称
//     @Query('groupname') String groupName,
//     // 所属人
//     @Query('owner') String owner,
//     // 简介
//     @Query('desc') String desc,
//     // 头像
//     @Query('headimg') String headImg,
//     // 是否公开
//     @Query('public') bool public,
//     // 最大人数，默认200，最大2000
//     @Query('maxusers') int maxUsers,
//     // 审核
//     @Query('members_only') bool membersOnly,
//     // 是否允许邀请进群
//     @Query('allowinvites') bool allowInvites,
//     // 标签
//     @Query('tags') String tags,);
//
// /// 修改
// @POST('/im/group/update')
// Future<void> updateIMGroup(// 0/1
//     @Query('type') String type,
//     // 名称
//     @Query('name') String groupName,
//     // 简介
//     @Query('desc') String desc,
//     // 头像
//     @Query('headimg') String headImg,
//     // 是否校验, 0/1
//     @Query('verify') int verify,
//     // 是否公开
//     @Query('pbl') bool pbl,
//     // 最大人数，默认200，最大2000
//     @Query('maxusers') int maxUsers,
//     // 标签
//     @Query('tags') String tags,);
//
// /// 解散
// @POST('/im/group/delete')
// Future<void> deleteIMGroup(// 群 id
//     @Query('groupId') String groupId,);
//
// /// 群信息
// @GET('/im/group/info')
// Future<void> getIMGroupInfo(// 群 id
//     @Query('groupId') String groupId,);
//
// /// 成员列表
// @GET('/im/group/members')
// Future<void> getIMGroupMembers(// 群 id
//     @Query('groupId') String groupId,
//     // 群主商家代码(可传可不传，有商家代码即执行差异化删除操作)
//     @Query('merchantCode') String merchantCode,);
//
// /// 批量添加群成员
// @POST('/im/group/addmembers')
// Future<void> addIMGroupMembers(// 群 id
//     @Query('groupId') String groupId,
//     // 用户 id 列表
//     @Query('ids') String ids,
//     // 业务经理群需要额外新增参数
//     // json = [{groupId:'96744254799873',userId:'7962',cardId:'33',nickname:'大哥',headimg:'url'},{groupId:'96744254799873',userId:'99',cardId:'57',nickname:'无名',headimg:'url'}]
//     @Query('json') String json,);
//
// /// 添加单个群成员
// @POST('/im/group/addmember')
// Future<void> addIMGroupMember(// 群 id
//     @Query('groupId') String groupId,
//     // 用户 id
//     @Query('id') String id,
//     // 业务经理群需要额外新增参数
//     // json = {groupId:'100091681636355',userId:'3885',cardId:'27',nickname:'王者',headimg:'url'}
//     @Query('json') String json,);
//
// /// 批量移除群成员
// @POST('/im/group/removemembers')
// Future<void> removeIMGroupMembers(// 群 id
//     @Query('groupId') String groupId,
//     // 用户 id 列表
//     @Query('ids') String ids,);
//
// /// 移除群成员
// @POST('/im/group/removemember')
// Future<void> removeIMGroupMember(// 群 id
//     @Query('groupId') String groupId,
//     // 用户 id 列表
//     @Query('id') String id,);
//
// /// 批量禁言成员
// @POST('/im/group/muteAdd')
// Future<void> muteAddIMGroup(// 群 id
//     @Query('groupId') String groupId,
//     // 用户 id
//     @Query('ids') String ids,);
//
// /// 批量解除成员禁言
// @POST('/im/group/muteRemove')
// Future<void> muteRemoveIMGroup(// 群 id
//     @Query('groupId') String groupId,
//     // 用户 id
//     @Query('ids') String ids,);
//
// /// 禁言列表
// @GET('/im/group/muteList')
// Future<void> getIMGroupMuteList(// 群 id
//     @Query('groupId') String groupId,);
//
// /// 用户所有群列表
// @GET('/im/group/joinedgroups')
// Future<void> getIMGroupJoinedList();
//
// /// 修改企业群主
// /// 注：仅限企业主群操作
// @POST('/im/group/changeOwer')
// Future<void> changeIMGroupOwner(// 原有群主userID
//     @Query('oldUserId') String oldUserId,
//     // 新群主userID
//     @Query('newUserId') String newUserId,);
//
// /// 业务经理群成员列表
// /// 注：仅限企业主群操作
// @GET('/im/group/memberList')
// Future<void> getIMGroupMemberList(// 群 id
//     @Query('groupId') String groupId,);
//
// /// 修改本人在业务经理群的昵称、头像
// /// 注：仅限企业主群操作
// @POST('/im/group/changeNickName')
// Future<void> changeIMGroupUserNickName(
//     // json = {groupId:'100094160470017',userId:'3885',nickname:'大帝',headimg:'url'}
//     @Query('json') String json,);
//
// /// 申请消息列表
// @GET('/im/group/applyList')
// Future<void> getIMGroupApplyList(// 群 id
//     @Query('groupId') String groupId,);
//
// /// 新增申请消息
// @POST('/im/group/applyAdd')
// Future<void> addIMGroupApply(
//     // json = {groupId:'100094160470017',userId:'3885',content:'json字符串'}
//     @Query('json') String json,);
//
// /// 删除申请消息
// @POST('/im/group/applyRemove')
// Future<void> removeIMGroupApply(// 群 id
//     @Query('groupId') String groupId,
//     // 用户 id
//     @Query('id') String userId,);
//
// /// 删除申请消息
// @POST('/im/group/applyRemoves')
// Future<void> clearIMGroupApply(// 群 id
//     @Query('groupId') String groupId,);
//
// /// 会话相关
//
// /// 发送消息
// @POST('/im/msg/send')
// Future<void> sendIMMsg(// 发送目标用户名/目标群ID
//     @Query('target') String target,
//     // "users"/"groups",发送到个人/群
//     @Query('target_type') String targetType,
//     // 扩展消息类型
//     @Query('ext_type') String extType,
//     // 扩展消息内容
//     @Query('ext_msg') String extMsg,
//     // 环信的消息类型，不用填，默认使用txt
//     @Query('type') String type,
//     // 环信消息内容，不用填，默认空字符串
//     @Query('msg') String msg,);
//
// /// 会话列表
// @POST('/im/msg/chatlist')
// Future<ApiClientResult<List<GetImChatListResponseData>>> getIMChatList(
//     // data=[{'id':'userId1','type':0},{'id':'groupId1','type':1}]
//     // *注：type=0为单聊， type=1为群聊，id与type从环信SDK会话列表里取
//     @Query('data') String data,);
