#import "TxLiteAvSdkListener.h"
#import "TxLiteAvSdkLivePusher.h"
@import Flutter;
@import TXLiteAVSDK_Professional;

@interface TxLiteAvSdkLivePusher()

@property (nonatomic, strong) UIView *localView;
@property (nonatomic, strong) TXLivePush *pusher;
@property (nonatomic, strong) TXLivePushConfig *config;
@property (nonatomic, strong) FlutterMethodChannel *channel;
@property (nonatomic, strong) TxLiteAvSdkListener *listener;

@end

@implementation TxLiteAvSdkLivePusher

- (instancetype)initWithFrame:(CGRect)frame viewId:(NSInteger)viewId args:(id)args messenger:(NSObject<FlutterBinaryMessenger> *)messenger {
    if (self = [super init]) {
        self.localView = [[UIView alloc] initWithFrame:frame];
        self.config = [[TXLivePushConfig alloc] init];
        self.pusher = [[TXLivePush alloc] initWithConfig:self.config];
        self.channel = [FlutterMethodChannel methodChannelWithName:[NSString stringWithFormat:@"tx_lite_av_sdk_live_pusher_%ld", (long)viewId] binaryMessenger:messenger];
        self.listener = [[TxLiteAvSdkListener alloc] initWithChannel:self.channel];
        [self.pusher setDelegate:self.listener];
        __weak typeof(self) weakSelf = self;
        [self.channel setMethodCallHandler:^(FlutterMethodCall * _Nonnull call, FlutterResult _Nonnull result) {
            NSLog(@"tx_lite_av_sdk_live_pusher call method: %@, arguments: %@", call.method, call.arguments);
            NSString *method = [NSString stringWithFormat:@"%@:result:", call.method];
            SEL selector = NSSelectorFromString(method);
            if ([weakSelf respondsToSelector:selector]) {
                IMP imp = [weakSelf methodForSelector:selector];
                void(*func)(id, SEL, FlutterMethodCall *, FlutterResult) = (void *)imp;
                func(weakSelf, selector, call, result);
            }
        }];
    }
    return self;
}

// 开启摄像头预览
- (void)startPreview:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    int code = [self.pusher startPreview:self.localView];
    result(@(code));
}

// 停止摄像头预览
- (void)stopPreview:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    [self.pusher stopPreview];
    result(@(true));
}

// 开启推流
- (void)startPush:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    NSString *rtmpURL = [call.arguments objectForKey:@"rtmpURL"];
    int code = [self.pusher startPush:rtmpURL];
    result(@(code));
}

// 停止推流
- (void)stopPush:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    [self.pusher stopPreview];
    [self.pusher stopPush];
    result(nil);
}

// 纯音频推流，只有在调用 startPusher 前设置才会生效
- (void)enablePureAudioPush:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    self.config.enablePureAudioPush = YES;
    [self.pusher setConfig:self.config];
    result(nil);
}

// 设定画面清晰度
- (void)setVideoQuality:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    TX_Enum_Type_VideoQuality quality = [[call.arguments objectForKey:@"quality"] intValue];
    BOOL adjustBitrate = [[call.arguments objectForKey:@"adjustBitrate"] boolValue];
    BOOL adjustResolution = [[call.arguments objectForKey:@"adjustResolution"] boolValue];
    [self.pusher setVideoQuality:quality adjustBitrate:adjustBitrate adjustResolution:adjustResolution];
    result(nil);
}

// 美颜
- (void)setBeautyFilter:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    TX_Enum_Type_BeautyStyle beautyStyle = [[call.arguments objectForKey:@"style"] floatValue];
    float beautyLevel = [[call.arguments objectForKey:@"beautyLevel"] floatValue];
    float whiteningLevel = [[call.arguments objectForKey:@"whiteningLevel"] floatValue];
    int ruddinessLevel = [[call.arguments objectForKey:@"ruddyLevel"] intValue];
    [self.pusher setBeautyStyle:beautyStyle beautyLevel:beautyLevel whitenessLevel:whiteningLevel ruddinessLevel:ruddinessLevel];
    result(nil);
}

// 切换摄像头
- (void)switchCamera:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    int code = [self.pusher switchCamera];
    result(@(code));
}

// 是否前置摄像头
- (void)isFrontCamera:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    result(@(self.pusher.frontCamera));
}

// 打开或关闭闪光灯，仅在当前是后置摄像头时有效
- (void)turnOnFlashLight:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    BOOL bEnable = [[call.arguments objectForKey:@"enable"] boolValue];
    BOOL code = [self.pusher toggleTorch:bEnable];
    result(@(code));
}

// 调整摄像头的焦距，取值范围即为 1 - 最大焦距
- (void)setZoom:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    CGFloat distance = [[call.arguments objectForKey:@"zoom"] doubleValue];
    [self.pusher setZoom:distance];
    result(nil);
}

// 设置观众端的镜像效果
- (void)setMirror:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    BOOL isMirror = [[call.arguments objectForKey:@"isMirror"] boolValue];
    [self.pusher setMirror:isMirror];
    result(nil);
}

// 设置视频画面的渲染方向
- (void)setRenderRotation:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    int rotation = [[call.arguments objectForKey:@"rotation"] intValue];
    [self.pusher setRenderRotation:rotation];
    result(nil);
}

// 隐私模式，暂停推流，进入垫片推流状态
- (void)pausePush:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    [self.pusher pausePush];
    result(nil);
}

// 隐私模式，恢复推流，结束垫片推流状态
- (void)resumePush:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    [self.pusher resumePush];
    result(nil);
}

// 是否推流中
- (void)isPublishing:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    result(@(self.pusher.isPublishing));
}

// 设置聚焦点
- (void)setFocusPosition:(FlutterMethodCall * _Nonnull)call result:(FlutterResult  _Nonnull)result {
    CGFloat x = [[call.arguments objectForKey:@"x"] doubleValue];
    CGFloat y = [[call.arguments objectForKey:@"y"] doubleValue];
    [self.pusher setFocusPosition:CGPointMake(x, y)];
    result(nil);
}

- (UIView *)view{
    return self.localView;
}

@end
