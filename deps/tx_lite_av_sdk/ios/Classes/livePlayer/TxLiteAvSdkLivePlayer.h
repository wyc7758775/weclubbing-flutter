#import <Foundation/Foundation.h>
@import Flutter;

NS_ASSUME_NONNULL_BEGIN

@interface TxLiteAvSdkLivePlayer : NSObject<FlutterPlatformView>

- (instancetype)initWithFrame:(CGRect)frame viewId:(NSInteger)viewId args: (id)args messenger:(NSObject<FlutterBinaryMessenger>*)messenger;

@end

NS_ASSUME_NONNULL_END
