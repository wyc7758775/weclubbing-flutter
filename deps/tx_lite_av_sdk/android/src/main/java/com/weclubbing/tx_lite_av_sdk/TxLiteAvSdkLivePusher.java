package com.weclubbing.tx_lite_av_sdk;

import android.annotation.SuppressLint;
import android.content.Context;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;

import androidx.annotation.NonNull;

import com.tencent.rtmp.TXLivePushConfig;
import com.tencent.rtmp.TXLivePusher;
import com.tencent.rtmp.TXLog;
import com.tencent.rtmp.ui.TXCloudVideoView;

import java.lang.reflect.Method;

import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.platform.PlatformView;

public class TxLiteAvSdkLivePusher implements PlatformView, MethodChannel.MethodCallHandler {
    private static final String TAG = "TxLiteAvSdkLivePusher";
    private final TXCloudVideoView view;
    private final TXLivePushConfig config;
    private final TXLivePusher pusher;
    private final TxLiteAvSdkLiveListener listener;
    private boolean isFrontCamera = true;

    TxLiteAvSdkLivePusher(Context context, BinaryMessenger messenger, int id) {
        LayoutInflater inflater = (LayoutInflater) context.getSystemService(Context.LAYOUT_INFLATER_SERVICE);
        @SuppressLint("InflateParams") View layout = inflater.inflate(R.layout.layout, null);
        view = layout.findViewById(R.id.video_view);
        config = new TXLivePushConfig();
        pusher = new TXLivePusher(context);
        pusher.setConfig(config);
        MethodChannel channel = new MethodChannel(messenger, "tx_lite_av_sdk_live_pusher_" + id);
        channel.setMethodCallHandler(this);
        listener = new TxLiteAvSdkLiveListener(channel);
        pusher.setPushListener(listener);
    }

    @Override
    public View getView() {
        return this.view;
    }

    @Override
    public void dispose() {
        this.pusher.stopCameraPreview(true);
//        this.pusher.stopPusher();
    }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        TXLog.i(TAG, "call method: " + call.method + " and arguments: " + call.arguments());
        try {
            Class<? extends TxLiteAvSdkLivePusher> t_class = this.getClass();
            Method method = t_class.getDeclaredMethod(call.method, MethodCall.class, MethodChannel.Result.class);
            Log.i(TAG, method.toString());
            method.invoke(this, call, result);
        } catch (Exception e) {
            Log.e(TAG, e.toString());
            result.notImplemented();
        }
    }

    // 开启摄像头预览
    public void startPreview(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        this.pusher.startCameraPreview(this.view);
        result.success(null);
    }

    // 停止摄像头预览
    public void stopPreview(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        boolean isNeedClearLastImg = (boolean) call.argument("isNeedClearLastImg");
        this.pusher.stopCameraPreview(isNeedClearLastImg);
        result.success(null);
    }

    // 开启推流
    public void startPush(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        String rtmpURL = (String) call.argument("rtmpURL");
        int code = this.pusher.startPusher(rtmpURL);
        result.success(code);
    }

    // 停止推流
    public void stopPush(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        this.pusher.stopPusher();
        boolean isNeedClearLastImg = (boolean) call.argument("isNeedClearLastImg");
        this.pusher.stopCameraPreview(isNeedClearLastImg);
        result.success(null);
    }

    // 纯音频推流，只有在调用 startPusher 前设置才会生效
    public void enablePureAudioPush(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        boolean enable = (boolean) call.argument("enable");
        config.enablePureAudioPush(enable);
        pusher.setConfig(config);
        result.success(null);
    }

    // 设定画面清晰度
    public void setVideoQuality(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        int quality = (int) call.argument("quality");
        boolean adjustBitrate = (boolean) call.argument("adjustBitrate");
        boolean adjustResolution = (boolean) call.argument("adjustResolution");
        this.pusher.setVideoQuality(quality, adjustBitrate, adjustResolution);
        result.success(null);
    }

    // 美颜
    public void setBeautyFilter(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        int style = (int) call.argument("style");
        int beautyLevel = (int) call.argument("beautyLevel");
        int whiteningLevel = (int) call.argument("whiteningLevel");
        int ruddyLevel = (int) call.argument("ruddyLevel");
        this.pusher.setBeautyFilter(style, beautyLevel, whiteningLevel, ruddyLevel);
        result.success(null);
    }

    // 切换摄像头
    public void switchCamera(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        this.pusher.switchCamera();
        this.isFrontCamera = !this.isFrontCamera;
        result.success(null);
    }

    // 是否前置摄像头
    public void isFrontCamera(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        result.success(isFrontCamera);
    }

    // 打开或关闭闪光灯，仅在当前是后置摄像头时有效
    public void turnOnFlashLight(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        boolean enable = (boolean) call.argument("enable");
        boolean code = this.pusher.turnOnFlashLight(enable);
        result.success(code);
    }

    // 调整摄像头的焦距，取值范围即为 1 - 最大焦距
    public void setZoom(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        int zoom = (int) call.argument("zoom");
        int maxZoom = this.pusher.getMaxZoom();
        boolean code = this.pusher.setZoom(Math.min(zoom, maxZoom));
        result.success(code);
    }

    // 设置曝光比例，取值范围从-1到1
    // public void setExposureCompensation(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
    //     float exposure = (float) call.argument("exposure");
    //     this.pusher.setExposureCompensation(exposure);
    //     result.success(null);
    // }

    // 设置观众端的镜像效果
    public void setMirror(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        boolean isMirror = (boolean) call.argument("isMirror");
        this.pusher.setMirror(isMirror);
        result.success(null);
    }

    // 设置视频画面的渲染方向
    public void setRenderRotation(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        int rotation = (int) call.argument("rotation");
        this.pusher.setRenderRotation(rotation);
        result.success(null);
    }

    // 隐私模式，暂停推流，进入垫片推流状态
    public void pausePush(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        this.pusher.pausePusher();
        result.success(null);
    }

    // 隐私模式，恢复推流，结束垫片推流状态
    public void resumePush(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        this.pusher.resumePusher();
        result.success(null);
    }

    // 是否推流中
    public void isPublishing(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        boolean isPushing = this.pusher.isPushing();
        result.success(isPushing);
    }

    // 设置聚焦点
    public void setFocusPosition(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        float x = (float) call.argument("x");
        float y = (float) call.argument("y");
        this.pusher.setFocusPosition(x, y);
        result.success(null);
    }

    // 开始录屏推流
    // public void startScreenCapture(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
    //     this.pusher.startScreenCapture();
    //     result.success(null);
    // }

    // 停止录屏推流
    // public void stopScreenCapture(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
    //     this.pusher.stopScreenCapture();
    //     result.success(null);
    // }

    // 开始本地录制
    // public void startRecord(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
    //     String videoFilePath = (String) call.argument("videoFilePath");
    //     int code = this.pusher.startRecord(videoFilePath);
    //     result.success(code);
    // }

    // 结束本地录制
    // public void stopRecord(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
    //     this.pusher.stopRecord();
    //     result.success(null);
    // }
}
