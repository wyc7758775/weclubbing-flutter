#import <Foundation/Foundation.h>
@import Flutter;


NS_ASSUME_NONNULL_BEGIN

@interface TxLiteAvSdkVodPlayerFactory : NSObject<FlutterPlatformViewFactory>

- (instancetype)initWithMessenger:(NSObject<FlutterBinaryMessenger>*)messenger;

@end

NS_ASSUME_NONNULL_END
