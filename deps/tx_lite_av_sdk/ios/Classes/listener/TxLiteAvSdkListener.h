#import <Foundation/Foundation.h>
@import Flutter;
@import TXLiteAVSDK_Professional;

NS_ASSUME_NONNULL_BEGIN

@interface TxLiteAvSdkListener : NSObject<TXLivePushListener>

- (instancetype)initWithChannel:(FlutterMethodChannel * _Nonnull)channel;

@end

NS_ASSUME_NONNULL_END
