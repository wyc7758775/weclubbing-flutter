package weclubbing.vicpalm.aliyun_push;

import android.app.Application;
import android.content.pm.ApplicationInfo;
import android.util.Log;

import androidx.annotation.NonNull;

import com.alibaba.sdk.android.push.CloudPushService;
import com.alibaba.sdk.android.push.huawei.HuaWeiRegister;
import com.alibaba.sdk.android.push.noonesdk.PushInitConfig;
import com.alibaba.sdk.android.push.noonesdk.PushServiceFactory;
import com.alibaba.sdk.android.push.register.MeizuRegister;
import com.alibaba.sdk.android.push.register.MiPushRegister;
import com.alibaba.sdk.android.push.register.OppoRegister;
import com.alibaba.sdk.android.push.register.VivoRegister;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel.Result;

public class AliyunPushClient extends AliyunPushWrapper {
  static final String TAG = "AliyunPushClient";

  public static AliyunPushClient getInstance() {
    return SingletonClassInstance.instance;
  }

  private static class SingletonClassInstance {
    private static final AliyunPushClient instance = new AliyunPushClient();
  }

  private AliyunPushClient() {
    super("client");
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
      switch (call.method) {
        case AliyunPushMethod.getDeviceId:
          getDeviceId(param, result);
          break;
        case AliyunPushMethod.checkPushChannelStatus:
          checkPushChannelStatus(param, result);
          break;
        case AliyunPushMethod.getApnsDeviceToken:
          getApnsDeviceToken(param, result);
          break;
        case AliyunPushMethod.register:
          register(param, result);
          break;
        case AliyunPushMethod.enableLog:
          enableLog(param, result);
          break;
        case AliyunPushMethod.turnOnPushChannel:
          turnOnPushChannel(param, result);
          break;
        case AliyunPushMethod.turnOffPushChannel:
          turnOffPushChannel(param, result);
          break;
        case AliyunPushMethod.bindAccount:
          bindAccount(param, result);
          break;
        case AliyunPushMethod.unbindAccount:
          unbindAccount(param, result);
          break;
        case AliyunPushMethod.bindTag:
          bindTag(param, result);
          break;
        case AliyunPushMethod.unbindTag:
          unbindTag(param, result);
          break;
        case AliyunPushMethod.listTags:
          listTags(param, result);
          break;
        case AliyunPushMethod.addAlias:
          addAlias(param, result);
          break;
        case AliyunPushMethod.removeAlias:
          removeAlias(param, result);
          break;
        case AliyunPushMethod.listAliases:
          listAliases(param, result);
          break;
        case AliyunPushMethod.setNotificationSoundFilePath:
          setNotificationSoundFilePath(param, result);
          break;
        case AliyunPushMethod.setDoNotDisturb:
          setDoNotDisturb(param, result);
          break;
        case AliyunPushMethod.closeDoNotDisturbMode:
          closeDoNotDisturbMode(param, result);
          break;
        case AliyunPushMethod.clearNotifications:
          clearNotifications(param, result);
          break;
        case AliyunPushMethod.bindPhoneNumber:
          bindPhoneNumber(param, result);
          break;
        case AliyunPushMethod.unbindPhoneNumber:
          unbindPhoneNumber(param, result);
          break;
        case AliyunPushMethod.configureNotificationPresentationOption:
          configureNotificationPresentationOption(param, result);
          break;
        case AliyunPushMethod.registerMiPush:
          registerMiPush(param, result);
          break;
        case AliyunPushMethod.registerHuaWeiPush:
          registerHuaWeiPush(param, result);
          break;
        case AliyunPushMethod.registerVivoPush:
          registerVivoPush(param, result);
          break;
        case AliyunPushMethod.registerOppoPush:
          registerOppoPush(param, result);
          break;
        case AliyunPushMethod.registerMeiZuPush:
          registerMeiZuPush(param, result);
          break;
        default:
          super.onMethodCall(call, result);
          break;
      }
    } catch (JSONException e) {
      e.printStackTrace();
    }
  }

  private void getDeviceId(JSONObject param, Result result) throws JSONException {
    String deviceId = PushServiceFactory.getCloudPushService().getDeviceId();
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.getDeviceId, deviceId));
  }

  private void checkPushChannelStatus(JSONObject param, Result result) throws JSONException {
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.checkPushChannelStatus(
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.checkPushChannelStatus) {
          @Override
          public void onSuccess(String response) {
            AliyunPushClient.getInstance().onSuccess(result, channelName, response.equals("on"));
          }
        });
  }

  private void getApnsDeviceToken(JSONObject param, Result result) throws JSONException {
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.getApnsDeviceToken, null));
  }

  private void register(JSONObject param, Result result) throws JSONException {
    String appKey = param.getString("appKey");
    String appSecret = param.getString("appSecret");

    Application application = (Application) applicationContext;
    PushInitConfig config =
        new PushInitConfig.Builder()
            .application(application)
            .appKey(appKey)
            .appSecret(appSecret)
            .build();
    PushServiceFactory.init(config);

    CloudPushService pushService = PushServiceFactory.getCloudPushService();

    pushService.register(
        applicationContext,
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.register) {
          @Override
          public void onSuccess(String s) {
            // super.onSuccess(s);
            super.updateObjectSuccess(AliyunPushMethod.onAliyunPushRegister, s);
          }

          @Override
          public void onFailed(String s, String s1) {
            // super.onFailed(s, s1);
            super.updateObjectError(AliyunPushMethod.onAliyunPushRegister, s, s1);
          }
        });

    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.register, null));

    ApplicationInfo appInfo = applicationContext.getApplicationInfo();

    if (appInfo == null || appInfo.metaData == null) {
      Log.d(TAG, "null appInfo.metaData");
      return;
    }

    String xiaomiAppId = appInfo.metaData.getString("com.xiaomi.push.client.app_id");
    String xiaomiAppKey = appInfo.metaData.getString("com.xiaomi.push.client.app_key");
    if (xiaomiAppId != null
        && !xiaomiAppId.isEmpty()
        && xiaomiAppKey != null
        && !xiaomiAppKey.isEmpty()) {
      MiPushRegister.register(applicationContext, xiaomiAppId, xiaomiAppKey);
    }

    String huaweiAppId = appInfo.metaData.getString("com.huawei.hms.client.appid");
    if (huaweiAppId != null && !huaweiAppId.isEmpty()) {
      HuaWeiRegister.register(application);
    }

    String oppoAppKey = appInfo.metaData.getString("com.oppo.push.client.app_key");
    String oppoAppSecret = appInfo.metaData.getString("com.oppo.push.client.app_secret");
    if (oppoAppKey != null
        && !oppoAppKey.isEmpty()
        && oppoAppSecret != null
        && !oppoAppSecret.isEmpty()) {
      OppoRegister.register(applicationContext, oppoAppKey, oppoAppSecret);
    }

    String meizuAppId = appInfo.metaData.getString("com.meizu.push.client.app_id");
    String meizuAppKey = appInfo.metaData.getString("com.meizu.push.client.app_key");
    if (meizuAppId != null
        && !meizuAppId.isEmpty()
        && meizuAppKey != null
        && !meizuAppKey.isEmpty()) {
      MeizuRegister.register(applicationContext, meizuAppId, meizuAppKey);
    }

    String vivoAppId = appInfo.metaData.getString("com.vivo.push.app_id");
    String vivoApiKey = appInfo.metaData.getString("com.vivo.push.api_key");
    if (vivoAppId != null && !vivoAppId.isEmpty() && vivoApiKey != null && !vivoApiKey.isEmpty()) {
      VivoRegister.register(applicationContext);
    }
  }

  private void enableLog(JSONObject param, Result result) throws JSONException {
    boolean enable = param.getBoolean("enable");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    if (enable) {
      pushService.setLogLevel(CloudPushService.LOG_DEBUG);
    } else {
      pushService.setLogLevel(CloudPushService.LOG_OFF);
    }
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.enableLog, null));
  }

  private void turnOnPushChannel(JSONObject param, Result result) throws JSONException {
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.turnOnPushChannel(
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.turnOnPushChannel) {});
  }

  private void turnOffPushChannel(JSONObject param, Result result) throws JSONException {
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.turnOffPushChannel(
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.turnOffPushChannel) {});
  }

  private void bindAccount(JSONObject param, Result result) throws JSONException {
    String account = param.getString("account");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.bindAccount(
        account, new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.bindAccount) {});
  }

  private void unbindAccount(JSONObject param, Result result) throws JSONException {
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.unbindAccount(
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.unbindAccount) {});
  }

  private void bindTag(JSONObject param, Result result) throws JSONException {
    int target = param.getInt("target");
    JSONArray tagsArray = param.getJSONArray("tags");
    String[] tags = new String[tagsArray.length()];
    for (int i = 0; i < tagsArray.length(); i++) {
      tags[i] = (String) tagsArray.get(i);
    }
    String alias = param.getString("alias");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.bindTag(
        target,
        tags,
        alias,
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.bindTag) {});
  }

  private void unbindTag(JSONObject param, Result result) throws JSONException {
    int target = param.getInt("target");
    JSONArray tagsArray = param.getJSONArray("tags");
    String[] tags = new String[tagsArray.length()];
    for (int i = 0; i < tagsArray.length(); i++) {
      tags[i] = (String) tagsArray.get(i);
    }
    String alias = param.getString("alias");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.unbindTag(
        target,
        tags,
        alias,
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.unbindTag) {});
  }

  private void listTags(JSONObject param, Result result) throws JSONException {
    int target = param.getInt("target");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.listTags(
        target, new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.listTags) {});
  }

  private void addAlias(JSONObject param, Result result) throws JSONException {
    String alias = param.getString("alias");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.addAlias(
        alias, new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.addAlias) {});
  }

  private void removeAlias(JSONObject param, Result result) throws JSONException {
    String alias = param.getString("alias");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.removeAlias(
        alias, new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.removeAlias) {});
  }

  private void listAliases(JSONObject param, Result result) throws JSONException {
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.listAliases(
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.listAliases) {});
  }

  private void setNotificationSoundFilePath(JSONObject param, Result result) throws JSONException {
    String filePath = param.getString("filePath");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.setNotificationSoundFilePath(filePath);
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.setNotificationSoundFilePath, null));
  }

  private void setDoNotDisturb(JSONObject param, Result result) throws JSONException {
    int startHour = param.getInt("startHour");
    int starMinute = param.getInt("starMinute");
    int endHour = param.getInt("endHour");
    int endMinute = param.getInt("endMinute");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.setDoNotDisturb(
        startHour,
        starMinute,
        endHour,
        endMinute,
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.setDoNotDisturb) {});
  }

  private void closeDoNotDisturbMode(JSONObject param, Result result) throws JSONException {
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.closeDoNotDisturbMode();
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.closeDoNotDisturbMode, null));
  }

  private void clearNotifications(JSONObject param, Result result) throws JSONException {
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.clearNotifications();
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.clearNotifications, null));
  }

  private void bindPhoneNumber(JSONObject param, Result result) throws JSONException {
    String phoneNumber = param.getString("phoneNumber");
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.bindPhoneNumber(
        phoneNumber,
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.bindPhoneNumber) {});
  }

  private void unbindPhoneNumber(JSONObject param, Result result) throws JSONException {
    CloudPushService pushService = PushServiceFactory.getCloudPushService();
    pushService.unbindPhoneNumber(
        new AliyunPushWrapperCallBack(result, channel, AliyunPushMethod.unbindPhoneNumber) {});
  }

  private void configureNotificationPresentationOption(JSONObject param, Result result)
      throws JSONException {
    asyncRunnable(
        () -> onSuccess(result, AliyunPushMethod.configureNotificationPresentationOption, null));
  }

  private void registerMiPush(JSONObject param, Result result) throws JSONException {
    String appID = param.getString("appID");
    String appKey = param.getString("appKey");
    if (!appID.isEmpty() && !appKey.isEmpty()) {
      MiPushRegister.register(applicationContext, appID, appKey);
    }
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.registerMiPush, null));
  }

  private void registerHuaWeiPush(JSONObject param, Result result) throws JSONException {
    ApplicationInfo appInfo = applicationContext.getApplicationInfo();
    String huaweiAppId = appInfo.metaData.getString("com.huawei.hms.client.appid");
    if (huaweiAppId != null && !huaweiAppId.isEmpty()) {
      HuaWeiRegister.register((Application) applicationContext);
    }
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.registerHuaWeiPush, null));
  }

  private void registerVivoPush(JSONObject param, Result result) throws JSONException {
    ApplicationInfo appInfo = applicationContext.getApplicationInfo();
    String vivoAppId = appInfo.metaData.getString("com.vivo.push.app_id");
    String vivoApiKey = appInfo.metaData.getString("com.vivo.push.api_key");
    if (vivoAppId != null && !vivoAppId.isEmpty() && vivoApiKey != null && !vivoApiKey.isEmpty()) {
      VivoRegister.register(applicationContext);
    }
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.registerVivoPush, null));
  }

  private void registerOppoPush(JSONObject param, Result result) throws JSONException {
    String appId = param.getString("appId");
    String appKey = param.getString("appKey");
    if (!appId.isEmpty() && !appKey.isEmpty()) {
      OppoRegister.register(applicationContext, appId, appKey);
    }
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.registerOppoPush, null));
  }

  private void registerMeiZuPush(JSONObject param, Result result) throws JSONException {
    String appId = param.getString("appId");
    String appKey = param.getString("appKey");
    if (!appId.isEmpty() && !appKey.isEmpty()) {
      MeizuRegister.register(applicationContext, appId, appKey);
    }
    asyncRunnable(() -> onSuccess(result, AliyunPushMethod.registerMeiZuPush, null));
  }
}
