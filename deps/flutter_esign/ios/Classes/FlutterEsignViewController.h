#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface FlutterEsignViewController : UIViewController

@property (copy, nonatomic) NSString *realnameUrl;

- (void)reloadUrl:(NSString *)url;

@end

NS_ASSUME_NONNULL_END
