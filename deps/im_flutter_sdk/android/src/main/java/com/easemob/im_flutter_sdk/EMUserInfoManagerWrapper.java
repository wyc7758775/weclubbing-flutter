package com.easemob.im_flutter_sdk;

import androidx.annotation.NonNull;

import com.hyphenate.chat.EMClient;
import com.hyphenate.chat.EMUserInfo;
import com.hyphenate.util.EMLog;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.HashMap;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel.Result;

public class EMUserInfoManagerWrapper extends EMWrapper {

  public EMUserInfoManagerWrapper() {
    super("em_userInfo_manager");
  }

  @Override
  public void onAttachedToEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onAttachedToEngine(binding);
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onDetachedFromEngine(binding);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    JSONObject param = (JSONObject) call.arguments;
    try {
      if (EMSDKMethod.updateOwnInfo.equals(call.method)) {
        updateOwnInfo(param, result);
      } else if (EMSDKMethod.updateOwnInfoByAttribute.equals(call.method)) {
        updateOwnInfoByAttribute(param, result);
      } else if (EMSDKMethod.fetchUserInfoByUserId.equals(call.method)) {
        fetchUserInfoByUserId(param, result);
      } else if (EMSDKMethod.fetchUserInfoByAttribute.equals(call.method)) {
        fetchUserInfoByAttribute(param, result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException e) {
      e.printStackTrace();
    }
  }

  private void updateOwnInfo(JSONObject params, Result result) throws JSONException {
    JSONObject obj = params.getJSONObject("userInfo");
    EMUserInfo userInfo = EMUserInfoHelper.fromJson(obj);
    asyncRunnable(
        () -> {
          EMValueWrapperCallBack<String> callBack =
              new EMValueWrapperCallBack<String>(result, EMSDKMethod.updateOwnInfo) {
                @Override
                public void onSuccess(final String object) {
                  updateObject(EMUserInfoHelper.toJson(userInfo));
                }

                @Override
                public void onError(final int code, final String desc) {
                  super.onError(code, desc);
                }
              };
          EMClient.getInstance().userInfoManager().updateOwnInfo(userInfo, callBack);
        });
  }

  private void updateOwnInfoByAttribute(JSONObject params, Result result) throws JSONException {
    int userInfoTypeInt = params.getInt("userInfoType");
    String userInfoTypeValue = params.getString("userInfoValue");
    EMUserInfo.EMUserInfoType userInfoType = getUserInfoTypeFromInt(userInfoTypeInt);
    asyncRunnable(
        () -> {
          EMValueWrapperCallBack<String> callBack =
              new EMValueWrapperCallBack<String>(result, EMSDKMethod.updateOwnInfoByAttribute) {
                @Override
                public void onSuccess(final String object) {
                  EMLog.e("updateOwnInfoByAttribute", "object: " + object);

                  if (object != null && object.length() > 0) {
                    JSONObject obj;
                    try {
                      obj = new JSONObject(object);
                      String userId = EMClient.getInstance().getCurrentUser();
                      obj.put("userId", userId);
                      EMUserInfo userInfo = EMUserInfoHelper.fromJson(obj);
                      updateObject(EMUserInfoHelper.toJson(userInfo));
                    } catch (JSONException e) {
                      e.printStackTrace();
                    }
                  }
                }
              };

          EMClient.getInstance()
              .userInfoManager()
              .updateOwnInfoByAttribute(userInfoType, userInfoTypeValue, callBack);
        });
  }

  void fetchUserInfoByUserId(JSONObject params, Result result) throws JSONException {
    JSONArray userIdArray = params.getJSONArray("userIds");
    String[] userIds = new String[userIdArray.length()];
    for (int i = 0; i < userIdArray.length(); i++) {
      userIds[i] = (String) userIdArray.get(i);
    }

    asyncRunnable(
        () -> {
          EMValueWrapperCallBack<Map<String, EMUserInfo>> callBack =
              new EMValueWrapperCallBack<Map<String, EMUserInfo>>(
                  result, EMSDKMethod.fetchUserInfoByUserId) {
                @Override
                public void onSuccess(Map<String, EMUserInfo> object) {
                  final Map<String, Map<String, Object>> rMap = generateMapFromMap(object);
                  updateObject(rMap);
                }
              };

          EMClient.getInstance().userInfoManager().fetchUserInfoByUserId(userIds, callBack);
        });
  }

  private void fetchUserInfoByAttribute(JSONObject params, Result result) throws JSONException {
    JSONArray userIdArray = params.getJSONArray("userIds");
    JSONArray userInfoTypeArray = params.getJSONArray("userInfoTypes");

    String[] userIds = new String[userIdArray.length()];
    for (int i = 0; i < userIdArray.length(); i++) {
      userIds[i] = (String) userIdArray.get(i);
    }

    EMUserInfo.EMUserInfoType[] infoTypes =
        new EMUserInfo.EMUserInfoType[userInfoTypeArray.length()];
    for (int i = 0; i < userInfoTypeArray.length(); i++) {
      EMUserInfo.EMUserInfoType infoType = getUserInfoTypeFromInt((int) userInfoTypeArray.get(i));
      infoTypes[i] = infoType;
    }

    asyncRunnable(
        () -> {
          EMValueWrapperCallBack<Map<String, EMUserInfo>> callBack =
              new EMValueWrapperCallBack<Map<String, EMUserInfo>>(
                  result, EMSDKMethod.fetchUserInfoByAttribute) {
                @Override
                public void onSuccess(Map<String, EMUserInfo> object) {
                  final Map<String, Map<String, Object>> rMap = generateMapFromMap(object);
                  updateObject(rMap);
                }
              };

          EMClient.getInstance()
              .userInfoManager()
              .fetchUserInfoByAttribute(userIds, infoTypes, callBack);
        });
  }

  // 组装response map
  Map<String, Map<String, Object>> generateMapFromMap(Map<String, EMUserInfo> aMap) {
    Map<String, Map<String, Object>> resultMap = new HashMap<>();

    for (Map.Entry<String, EMUserInfo> entry : aMap.entrySet()) {
      String mapKey = entry.getKey();
      EMUserInfo mapValue = entry.getValue();
      resultMap.put(mapKey, EMUserInfoHelper.toJson(mapValue));
    }
    return resultMap;
  }

  // 获取用户属性类型
  private EMUserInfo.EMUserInfoType getUserInfoTypeFromInt(int value) {
    EMUserInfo.EMUserInfoType infoType;
    switch (value) {
      case 1:
        {
          infoType = EMUserInfo.EMUserInfoType.AVATAR_URL;
        }
        break;
      case 2:
        {
          infoType = EMUserInfo.EMUserInfoType.EMAIL;
        }
        break;
      case 3:
        {
          infoType = EMUserInfo.EMUserInfoType.PHONE;
        }
        break;
      case 4:
        {
          infoType = EMUserInfo.EMUserInfoType.GENDER;
        }
        break;
      case 5:
        {
          infoType = EMUserInfo.EMUserInfoType.SIGN;
        }
        break;
      case 6:
        {
          infoType = EMUserInfo.EMUserInfoType.BIRTH;
        }
        break;
      case 100:
        {
          infoType = EMUserInfo.EMUserInfoType.EXT;
        }
        break;
      default:
        {
          infoType = EMUserInfo.EMUserInfoType.NICKNAME;
        }
        break;
    }
    return infoType;
  }
}
