package weclubbing.vicpalm.aliyun_push;

import android.content.Context;
import android.util.Log;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;

import com.alibaba.sdk.android.push.AliyunMessageIntentService;
import com.alibaba.sdk.android.push.notification.CPushMessage;

import java.util.HashMap;
import java.util.Map;

public final class AliyunPushIntentService extends AliyunMessageIntentService {
  static final String TAG = "AliyunPushIntentService";

  protected void onNotificationRemoved(@NonNull Context context, @Nullable String messageId) {
    Log.d(TAG, "onNotificationRemoved messageId is " + messageId);
    AliyunPushClient.getInstance()
        .postDelayed(
            () -> {
              Map<String, Object> data = new HashMap<>();
              data.put("messageId", messageId);
              AliyunPushClient.getInstance()
                  .updateObjectSuccess(AliyunPushMethod.onAliyunPushNotificationRemoved, data);
            });
  }

  protected void onNotification(
      @NonNull Context context,
      @Nullable String title,
      @Nullable String summary,
      @Nullable Map extras) {
    Log.d(
        TAG,
        "onNotification title is " + title + ", summary is " + summary + ", extras: " + extras);
    AliyunPushClient.getInstance()
        .postDelayed(
            () -> {
              Map<String, Object> data = new HashMap<>();
              data.put("title", title);
              data.put("summary", summary);
              data.put("extras", extras != null ? extras.toString() : null);
              AliyunPushClient.getInstance()
                  .updateObjectSuccess(AliyunPushMethod.onAliyunPushNotification, data);
            });
  }

  protected void onMessage(@NonNull Context context, @NonNull CPushMessage message) {
    Log.d(
        TAG,
        "onMessage title is "
            + message.getTitle()
            + ", messageId is "
            + message.getMessageId()
            + ", content is "
            + message.getContent());
    AliyunPushClient.getInstance()
        .postDelayed(
            () -> {
              Map<String, Object> data = new HashMap<>();
              data.put("messageId", message.getMessageId());
              data.put("appId", message.getAppId());
              data.put("title", message.getTitle());
              data.put("content", message.getContent());
              data.put("traceInfo", message.getTraceInfo());
              AliyunPushClient.getInstance()
                  .updateObjectSuccess(AliyunPushMethod.onAliyunPushMessage, data);
            });
  }

  protected void onNotificationOpened(
      @Nullable Context context,
      @Nullable String title,
      @Nullable String summary,
      @Nullable String extras) {
    Log.d(
        TAG,
        "onNotificationOpened title is "
            + title
            + ", summary is "
            + summary
            + ", extras: "
            + extras);
    AliyunPushClient.getInstance()
        .postDelayed(
            () -> {
              Map<String, Object> data = new HashMap<>();
              data.put("title", title);
              data.put("summary", summary);
              data.put("extras", extras);
              AliyunPushClient.getInstance()
                  .updateObjectSuccess(AliyunPushMethod.onAliyunPushNotificationOpened, data);
            });
  }

  protected void onNotificationReceivedInApp(
      @Nullable Context context,
      @Nullable String title,
      @Nullable String summary,
      @Nullable Map extras,
      int openType,
      @Nullable String openActivity,
      @Nullable String openUrl) {
    Log.d(
        TAG,
        "onNotificationReceivedInApp title is "
            + title
            + ", summary is "
            + summary
            + ", extras: "
            + extras);
    AliyunPushClient.getInstance()
        .postDelayed(
            () -> {
              Map<String, Object> data = new HashMap<>();
              data.put("title", title);
              data.put("summary", summary);
              data.put("extras", extras != null ? extras.toString() : null);
              data.put("openType", openType);
              data.put("openActivity", openActivity);
              data.put("openUrl", openUrl);
              AliyunPushClient.getInstance()
                  .updateObjectSuccess(
                      AliyunPushMethod.onAliyunPushNotificationReceivedInApp, data);
            });
  }

  protected void onNotificationClickedWithNoAction(
      @NonNull Context context,
      @Nullable String title,
      @Nullable String summary,
      @Nullable String extras) {
    Log.d(
        TAG,
        "onNotificationClickedWithNoAction title is "
            + title
            + ", summary is "
            + summary
            + ", extras: "
            + extras);
    AliyunPushClient.getInstance()
        .postDelayed(
            () -> {
              Map<String, Object> data = new HashMap<>();
              data.put("title", title);
              data.put("summary", summary);
              data.put("extras", extras);
              AliyunPushClient.getInstance()
                  .updateObjectSuccess(
                      AliyunPushMethod.onAliyunPushNotificationClickedWithNoAction, data);
            });
  }
}
