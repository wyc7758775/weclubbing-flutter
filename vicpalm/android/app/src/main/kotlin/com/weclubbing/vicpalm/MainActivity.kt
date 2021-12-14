package com.weclubbing.vicpalm

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugins.GeneratedPluginRegistrant
import weclubbing.vicpalm.aliyun_push.AliyunPushPlugin

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // 初始化阿里云推送
        AliyunPushPlugin.initPushServiceFactory(context)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine)

        // 初始化阿里云推送
        AliyunPushPlugin.initPushServiceFactory(context)
    }
}
