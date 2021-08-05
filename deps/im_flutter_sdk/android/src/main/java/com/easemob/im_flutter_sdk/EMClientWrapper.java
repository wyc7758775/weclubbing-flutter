package com.easemob.im_flutter_sdk;

import androidx.annotation.NonNull;

import com.hyphenate.EMConnectionListener;
import com.hyphenate.EMMultiDeviceListener;
import com.hyphenate.chat.EMClient;
import com.hyphenate.chat.EMDeviceInfo;
import com.hyphenate.chat.EMOptions;
import com.hyphenate.exceptions.HyphenateException;

import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel.Result;

public class EMClientWrapper extends EMWrapper {
  private EMMultiDeviceListener multiDeviceListener;
  private EMConnectionListener connectionListener;

  private EMChatManagerWrapper emChatManagerWrapper;
  private EMContactManagerWrapper emContactManagerWrapper;
  private EMChatRoomManagerWrapper emChatRoomManagerWrapper;
  private EMGroupManagerWrapper emGroupManagerWrapper;
  private EMConversationWrapper emConversationWrapper;
  private EMPushManagerWrapper emPushManagerWrapper;
  private EMUserInfoManagerWrapper emUserInfoManagerWrapper;

  public EMClientWrapper() {
    super("em_client");
  }

  @Override
  public void onAttachedToEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onAttachedToEngine(binding);
    setListener();
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onDetachedFromEngine(binding);
    unsetManager();
    unregisterListener();
    unsetListener();
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    JSONObject param = (JSONObject) call.arguments;
    try {
      if (EMSDKMethod.init.equals(call.method)) {
        init(param, result);
      } else if (EMSDKMethod.createAccount.equals(call.method)) {
        createAccount(param, result);
      } else if (EMSDKMethod.login.equals(call.method)) {
        login(param, result);
      } else if (EMSDKMethod.logout.equals(call.method)) {
        logout(param, result);
      } else if (EMSDKMethod.changeAppKey.equals(call.method)) {
        changeAppKey(param, result);
      } else if (EMSDKMethod.isLoggedInBefore.equals(call.method)) {
        isLoggedInBefore(result);
      } else if (EMSDKMethod.uploadLog.equals(call.method)) {
        uploadLog(result);
      } else if (EMSDKMethod.compressLogs.equals(call.method)) {
        compressLogs(result);
      } else if (EMSDKMethod.kickDevice.equals(call.method)) {
        kickDevice(param, result);
      } else if (EMSDKMethod.kickAllDevices.equals(call.method)) {
        kickAllDevices(param, result);
      } else if (EMSDKMethod.getCurrentUser.equals(call.method)) {
        getCurrentUser(result);
      } else if (EMSDKMethod.getLoggedInDevicesFromServer.equals(call.method)) {
        getLoggedInDevicesFromServer(param, result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException ignored) {
    }
  }

  private void init(JSONObject param, Result result) throws JSONException {

    EMOptions options = EMOptionsHelper.fromJson(param, super.applicationContext);
    EMClient.getInstance().init(super.applicationContext, options);
    EMClient.getInstance().setDebugMode(param.getBoolean("debugModel"));

    setManager();
    registerListener();

    Map<String, Object> data = new HashMap<>();
    data.put("isLoginBefore", EMClient.getInstance().isLoggedInBefore());
    data.put("currentUsername", EMClient.getInstance().getCurrentUser());
    onSuccess(result, EMSDKMethod.init, data);
  }

  private void createAccount(JSONObject param, Result result) throws JSONException {
    String username = param.getString("username");
    String password = param.getString("password");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().createAccount(username, password);
            onSuccess(result, EMSDKMethod.createAccount, username);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void login(JSONObject param, Result result) throws JSONException {
    boolean isPwd = param.getBoolean("isPassword");
    String username = param.getString("username");
    String pwdOrToken = param.getString("pwdOrToken");
    EMWrapperCallBack callBack =
        new EMWrapperCallBack(result, EMSDKMethod.login, null) {
          @Override
          public void onSuccess() {
            post(
                () -> {
                  Map<String, String> param = new HashMap<>();
                  param.put("username", EMClient.getInstance().getCurrentUser());
                  param.put("token", EMClient.getInstance().getAccessToken());
                  object = param;
                  super.onSuccess();
                });
          }
        };
    if (isPwd) {
      EMClient.getInstance().login(username, pwdOrToken, callBack);
    } else {
      EMClient.getInstance().loginWithToken(username, pwdOrToken, callBack);
    }
  }

  private void logout(JSONObject param, Result result) throws JSONException {
    boolean unbindToken = param.getBoolean("unbindToken");
    EMClient.getInstance()
        .logout(
            unbindToken,
            new EMWrapperCallBack(result, EMSDKMethod.logout, null) {
              @Override
              public void onSuccess() {
                object = true;
                super.onSuccess();
              }
            });
  }

  private void changeAppKey(JSONObject param, Result result) throws JSONException {
    String appKey = param.getString("appKey");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().changeAppkey(appKey);
            onSuccess(result, EMSDKMethod.changeAppKey, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void isLoggedInBefore(Result result) {
    onSuccess(result, EMSDKMethod.isLoggedInBefore, EMClient.getInstance().isLoggedInBefore());
  }

  private void uploadLog(Result result) {
    EMClient.getInstance().uploadLog(new EMWrapperCallBack(result, EMSDKMethod.uploadLog, true));
  }

  private void compressLogs(Result result) {
    asyncRunnable(
        () -> {
          try {
            String path = EMClient.getInstance().compressLogs();
            onSuccess(result, EMSDKMethod.compressLogs, path);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void kickDevice(JSONObject param, Result result) throws JSONException {
    String username = param.getString("username");
    String password = param.getString("password");
    String resource = param.getString("resource");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().kickDevice(username, password, resource);
            onSuccess(result, EMSDKMethod.kickDevice, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void kickAllDevices(JSONObject param, Result result) throws JSONException {
    String username = param.getString("username");
    String password = param.getString("password");
    asyncRunnable(
        () -> {
          try {
            EMClient.getInstance().kickAllDevices(username, password);
            onSuccess(result, EMSDKMethod.kickAllDevices, true);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  private void getCurrentUser(Result result) {
    onSuccess(result, EMSDKMethod.getCurrentUser, EMClient.getInstance().getCurrentUser());
  }

  private void getLoggedInDevicesFromServer(JSONObject param, Result result) throws JSONException {
    String username = param.getString("username");
    String password = param.getString("password");
    new Thread(
        () -> {
          try {
            List<EMDeviceInfo> devices =
                EMClient.getInstance().getLoggedInDevicesFromServer(username, password);
            List<Map<String, Object>> jsonList = new ArrayList<>();
            for (EMDeviceInfo info : devices) {
              jsonList.add(EMDeviceInfoHelper.toJson(info));
            }
            onSuccess(result, EMSDKMethod.getLoggedInDevicesFromServer, jsonList);
          } catch (HyphenateException e) {
            onError(result, e);
          }
        });
  }

  void unsetManager() {
    if (emChatManagerWrapper != null) {
      emChatManagerWrapper.onDetachedFromEngine(binding);
      emChatManagerWrapper = null;
    }
    if (emContactManagerWrapper != null) {
      emContactManagerWrapper.onDetachedFromEngine(binding);
      emContactManagerWrapper = null;
    }
    if (emChatRoomManagerWrapper != null) {
      emChatRoomManagerWrapper.onDetachedFromEngine(binding);
      emChatRoomManagerWrapper = null;
    }
    if (emGroupManagerWrapper != null) {
      emGroupManagerWrapper.onDetachedFromEngine(binding);
      emGroupManagerWrapper = null;
    }
    if (emConversationWrapper != null) {
      emConversationWrapper.onDetachedFromEngine(binding);
      emConversationWrapper = null;
    }
    if (emPushManagerWrapper != null) {
      emPushManagerWrapper.onDetachedFromEngine(binding);
      emPushManagerWrapper = null;
    }
    if (emUserInfoManagerWrapper != null) {
      emUserInfoManagerWrapper.onDetachedFromEngine(binding);
      emUserInfoManagerWrapper = null;
    }
  }

  void setManager() {
    if (emChatManagerWrapper == null) {
      emChatManagerWrapper = new EMChatManagerWrapper();
      emChatManagerWrapper.onAttachedToEngine(binding);
    }
    if (emContactManagerWrapper == null) {
      emContactManagerWrapper = new EMContactManagerWrapper();
      emContactManagerWrapper.onAttachedToEngine(binding);
    }
    if (emChatRoomManagerWrapper == null) {
      emChatRoomManagerWrapper = new EMChatRoomManagerWrapper();
      emChatRoomManagerWrapper.onAttachedToEngine(binding);
    }
    if (emGroupManagerWrapper == null) {
      emGroupManagerWrapper = new EMGroupManagerWrapper();
      emGroupManagerWrapper.onAttachedToEngine(binding);
    }
    if (emConversationWrapper == null) {
      emConversationWrapper = new EMConversationWrapper();
      emConversationWrapper.onAttachedToEngine(binding);
    }
    if (emPushManagerWrapper == null) {
      emPushManagerWrapper = new EMPushManagerWrapper();
      emPushManagerWrapper.onAttachedToEngine(binding);
    }
    if (emUserInfoManagerWrapper == null) {
      emUserInfoManagerWrapper = new EMUserInfoManagerWrapper();
      emUserInfoManagerWrapper.onAttachedToEngine(binding);
    }
  }

  private void unsetListener() {
    multiDeviceListener = null;
    connectionListener = null;
  }

  private void setListener() {
    if (multiDeviceListener == null) {
      multiDeviceListener =
          new EMMultiDeviceListener() {
            @Override
            public void onContactEvent(int event, String target, String ext) {
              Map<String, Object> data = new HashMap<>();
              data.put("event", event);
              data.put("target", target);
              data.put("ext", ext);
              post(() -> channel.invokeMethod(EMSDKMethod.onMultiDeviceEvent, data));
            }

            @Override
            public void onGroupEvent(int event, String target, List<String> userNames) {
              Map<String, Object> data = new HashMap<>();
              data.put("event", event);
              data.put("target", target);
              data.put("userNames", userNames);
              post(() -> channel.invokeMethod(EMSDKMethod.onMultiDeviceEvent, data));
            }
          };
    }
    if (connectionListener == null) {
      connectionListener =
          new EMConnectionListener() {
            @Override
            public void onConnected() {
              Map<String, Object> data = new HashMap<>();
              data.put("connected", Boolean.TRUE);
              post(() -> channel.invokeMethod(EMSDKMethod.onConnected, data));
            }

            @Override
            public void onDisconnected(int errorCode) {
              Map<String, Object> data = new HashMap<>();
              data.put("errorCode", errorCode);
              post(() -> channel.invokeMethod(EMSDKMethod.onDisconnected, data));
            }
          };
    }
  }

  private void registerListener() {
    EMClient.getInstance().addMultiDeviceListener(multiDeviceListener);
    EMClient.getInstance().addConnectionListener(connectionListener);
  }

  private void unregisterListener() {
    EMClient.getInstance().addMultiDeviceListener(multiDeviceListener);
    EMClient.getInstance().addConnectionListener(connectionListener);
  }
}
