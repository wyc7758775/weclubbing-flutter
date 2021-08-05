package com.easemob.im_flutter_sdk;

import androidx.annotation.NonNull;

import com.hyphenate.chat.EMClient;
import com.hyphenate.chat.EMGroup;
import com.hyphenate.chat.EMPushConfigs;
import com.hyphenate.chat.EMPushManager.DisplayStyle;
import com.hyphenate.exceptions.HyphenateException;

import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel.Result;

public class EMPushManagerWrapper extends EMWrapper {

  public EMPushManagerWrapper() {
    super("em_push_manager");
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
      if (EMSDKMethod.getImPushConfig.equals(call.method)) {
        getImPushConfig(result);
      } else if (EMSDKMethod.getImPushConfigFromServer.equals(call.method)) {
        getImPushConfigFromServer(result);
      } else if (EMSDKMethod.updatePushNickname.equals(call.method)) {
        updatePushNickname(param, result);
      } else if (EMSDKMethod.imPushNoDisturb.equals(call.method)) {
        imPushNoDisturb(param);
      } else if (EMSDKMethod.updateImPushStyle.equals(call.method)) {
        updateImPushStyle(param, result);
      } else if (EMSDKMethod.updateGroupPushService.equals(call.method)) {
        updateGroupPushService(param, result);
      } else if (EMSDKMethod.getNoDisturbGroups.equals(call.method)) {
        getNoDisturbGroups(result);
      } else if (EMSDKMethod.updateHMSPushToken.equals(call.method)) {
        updateHMSPushToken(param, result);
      } else if (EMSDKMethod.updateFCMPushToken.equals(call.method)) {
        updateFCMPushToken(param, result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException ignored) {

    }
  }

  private void getImPushConfig(Result result) {
    EMPushConfigs configs = EMClient.getInstance().pushManager().getPushConfigs();
    onSuccess(result, EMSDKMethod.getImPushConfig, EMPushConfigsHelper.toJson(configs));
  }

  private void getImPushConfigFromServer(Result result) {
    asyncRunnable(
        () -> {
          try {
            EMPushConfigs configs = EMClient.getInstance().pushManager().getPushConfigsFromServer();
            onSuccess(
                result, EMSDKMethod.getImPushConfigFromServer, EMPushConfigsHelper.toJson(configs));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void updatePushNickname(JSONObject params, Result result) throws JSONException {
    String nickname = params.getString("nickname");

    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().pushManager().updatePushNickname(nickname);
            onSuccess(result, EMSDKMethod.updatePushNickname, nickname);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void imPushNoDisturb(JSONObject params) throws JSONException {
    boolean noDisturb = params.getBoolean("noDisturb");
    int startTime = params.getInt("startTime");
    int endTime = params.getInt("endTime");
    asyncRunnable(
        () -> {
          try {
            if (noDisturb) {
              EMClient.getInstance().pushManager().disableOfflinePush(startTime, endTime);
            } else {
              EMClient.getInstance().pushManager().enableOfflinePush();
            }
          } catch (HyphenateException ignored) {

          }
        });
  }

  private void updateImPushStyle(JSONObject params, Result result) throws JSONException {
    DisplayStyle style =
        params.getInt("pushStyle") == 0 ? DisplayStyle.SimpleBanner : DisplayStyle.MessageSummary;
    EMClient.getInstance()
        .pushManager()
        .asyncUpdatePushDisplayStyle(
            style, new EMWrapperCallBack(result, EMSDKMethod.updateImPushStyle, true));
  }

  private void updateGroupPushService(JSONObject params, Result result) throws JSONException {
    String groupId = params.getString("group_id");
    boolean noDisturb = params.getBoolean("noDisturb");
    List<String> groupList = new ArrayList<>();
    groupList.add(groupId);
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().pushManager().updatePushServiceForGroup(groupList, noDisturb);
            EMGroup group = EMClient.getInstance().groupManager().getGroup(groupId);
            onSuccess(result, EMSDKMethod.updateGroupPushService, EMGroupHelper.toJson(group));
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getNoDisturbGroups(Result result) {
    List<String> groupIds = EMClient.getInstance().pushManager().getNoPushGroups();
    onSuccess(result, EMSDKMethod.getNoDisturbGroups, groupIds);
  }

  private void updateHMSPushToken(JSONObject params, Result result) throws JSONException {
    String token = params.getString("token");
    asyncRunnable(
        () -> {
          EMClient.getInstance().sendHMSPushTokenToServer(token);
          onSuccess(result, EMSDKMethod.updateHMSPushToken, token);
        });
  }

  private void updateFCMPushToken(JSONObject params, Result result) throws JSONException {
    String token = params.getString("token");
    asyncRunnable(
        () -> {
          EMClient.getInstance().sendFCMTokenToServer(token);
          onSuccess(result, EMSDKMethod.updateFCMPushToken, token);
        });
  }
}
