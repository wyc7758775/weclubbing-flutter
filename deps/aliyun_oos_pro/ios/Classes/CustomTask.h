//
//  CustomTask.h
//  aliyun_oos_pro
//
//  Created by at on 2021/9/23.
//

#import <Foundation/Foundation.h>
#import <Flutter/Flutter.h>
#import <AliyunOSSiOS/OSSService.h>

NS_ASSUME_NONNULL_BEGIN

@interface CustomTask : NSObject

@property (nonatomic, strong) NSString *taskId;

@property (nonatomic, strong) OSSTask *putTask;

- (instancetype)initWithAgrs:(NSString *)taskId ossTask:(OSSTask *)putTask onSuccess:( void (^)(NSString *) )success onFail:(void (^)(NSString *,NSString *)) fail;

- (instancetype)initByMultipart:(NSString *)taskId ossTask:(OSSTask *)putTask onSuccess:( void (^)(NSString *,NSString *) )success onFail:(void (^)(NSString *,NSString *)) fail;

@end

NS_ASSUME_NONNULL_END
