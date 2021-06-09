package com.weclubbing.tx_lite_av_sdk;

import android.os.Bundle;

import com.google.gson.Gson;
import com.tencent.rtmp.ITXLiveBaseListener;
import com.tencent.rtmp.ITXLivePlayListener;
import com.tencent.rtmp.ITXLivePushListener;
import com.tencent.rtmp.ITXVodPlayListener;
import com.tencent.rtmp.TXLog;
import com.tencent.rtmp.TXVodPlayer;
import com.tencent.ugc.TXRecordCommon;

import java.util.HashMap;
import java.util.Map;

import io.flutter.plugin.common.MethodChannel;

/**
 * 腾讯云音视频通信监听器
 */
public class TxLiteAvSdkLiveListener implements ITXLiveBaseListener, ITXLivePlayListener, ITXLivePushListener, ITXVodPlayListener, TXRecordCommon.ITXVideoRecordListener {
    private static final String TAG = TxLiteAvSdkLiveListener.class.getName();

    /**
     * 监听器回调的方法名
     */
    private static final String LISTENER_FUNC_NAME = "onListener";

    /**
     * 与Flutter的通信管道
     */
    private final MethodChannel channel;

    public TxLiteAvSdkLiveListener(MethodChannel channel) {
        this.channel = channel;
    }

    /**
     * 调用监听器
     */
    private void invokeListener(String type, Object params) {
        Map<String, Object> result = new HashMap<>();
        result.put("type", type);
        if (params != null) {
            result.put("params", params);
        }
        channel.invokeMethod(LISTENER_FUNC_NAME, new Gson().toJson(result));
    }

    /**
     * 日志回调
     */
    @Override
    public void OnLog(int level, String s, String s1) {
        TXLog.i(TAG, "OnLog: " + s + ": " + s1);
        Map<String, Object> params = new HashMap<>();
        params.put("level", level);
        params.put("msg", s + ": " + s1);
        this.invokeListener("onLog", new Gson().toJson(params));
    }

    /**
     * 直播播放回调
     */
    @Override
    public void onPlayEvent(int code, Bundle param) {
        TXLog.i(TAG, "onPlayEvent, code: " + code + ", param: " + param);
        param.putInt("code", code);
        this.invokeListener("onPlayEvent", param);
    }

    /**
     * 推流回调
     */
    @Override
    public void onPushEvent(int code, Bundle param) {
        TXLog.i(TAG, "onPushEvent, code: " + code + ", param: " + param);
        param.putInt("code", code);
        this.invokeListener("onPushEvent", param);
    }

    /**
     * 直播播放网络状态回调
     */
    @Override
    public void onNetStatus(Bundle param) {
        TXLog.i(TAG, "onNetStatus, param: " + param);
        this.invokeListener("onNetStatus", param);
    }

    /**
     * 点播播放回调
     */
    @Override
    public void onPlayEvent(TXVodPlayer txVodPlayer, int code, Bundle param) {
        TXLog.i(TAG, "onVodPlayEvent, code: " + code + ", param: " + param);
        param.putInt("code", code);
        this.invokeListener("onVodPlayEvent", param);
    }

    /**
     * 点播播放网络状态回调
     */
    @Override
    public void onNetStatus(TXVodPlayer txVodPlayer, Bundle param) {
        TXLog.i(TAG, "onVodNetStatus, param: " + param);
        this.invokeListener("onVodNetStatus", param);

    }

    /**
     * 本地录制回调
     */
    @Override
    public void onRecordEvent(int code, Bundle param) {
        TXLog.i(TAG, "onRecordEvent, code: " + code + ", param: " + param);
        param.putInt("code", code);
        this.invokeListener("onRecordEvent", param);
    }

    /**
     * 本地录制进度回调
     */
    @Override
    public void onRecordProgress(long progress) {
        TXLog.i(TAG, "onRecordProgress, progress: " + progress);
        Map<String, Object> param = new HashMap<>();
        param.put("progress", progress);
        this.invokeListener("onRecordProgress", param);
    }

    /**
     * 本地录制完成回调
     */
    @Override
    public void onRecordComplete(TXRecordCommon.TXRecordResult txRecordResult) {
        TXLog.i(TAG, "onRecordComplete, result: " + txRecordResult);
        Map<String, Object> param = new HashMap<>();
        param.put("code", txRecordResult.retCode);
        param.put("desc", txRecordResult.descMsg);
        param.put("videoPath", txRecordResult.videoPath);
        param.put("coverPath", txRecordResult.coverPath);
        this.invokeListener("onRecordComplete", param);

    }
}