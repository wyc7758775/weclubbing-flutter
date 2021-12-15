package weclubbing.vicpalm.aliyun_push;

import android.annotation.SuppressLint;
import android.os.Bundle;
import android.util.Log;

import androidx.annotation.Nullable;

import com.alibaba.sdk.android.push.AndroidPopupActivity;

import java.util.HashMap;
import java.util.Map;

public class AliyunPushPopupPushActivity extends AndroidPopupActivity {
  static final String TAG = "AliyunPushPopupPushActivity";

  @Override
  protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);
  }

  /**
   * 实现通知打开回调方法，获取通知相关信息
   *
   * @param title 标题
   * @param summary 内容
   * @param extMap 额外参数
   */
  @SuppressLint("LongLogTag")
  @Override
  protected void onSysNoticeOpened(
      @Nullable String title, @Nullable String summary, @Nullable Map<String, String> extMap) {
    Log.d(
        TAG,
        "onSysNoticeOpened, title: " + title + ", content: " + summary + ", extMap: " + extMap);
    this.startActivity(this.getPackageManager().getLaunchIntentForPackage(this.getPackageName()));
    AliyunPushClient.getInstance()
        .postDelayed(
            () -> {
              Map<String, Object> data = new HashMap<>();
              data.put("title", title);
              data.put("summary", summary);
              data.put("extras", extMap != null ? extMap.toString() : null);
              AliyunPushClient.getInstance()
                  .updateObjectSuccess(AliyunPushMethod.onAliyunPushNotificationOpened, data);
              AliyunPushPopupPushActivity.this.finish();
            });
  }
}
