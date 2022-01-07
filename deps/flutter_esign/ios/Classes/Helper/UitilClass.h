#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
//NS_ASSUME_NONNULL_BEGIN

@interface UitilClass : NSObject

+ (void)creatAlertControllerAlert:(NSString *)megStr target:(UIViewController *)vc handle:(void (^)(void))handleBlock;

@end

//NS_ASSUME_NONNULL_END
