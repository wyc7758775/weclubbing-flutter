#import <Flutter/Flutter.h>

NS_ASSUME_NONNULL_BEGIN

#define AliyunOssChannelName(name) [NSString stringWithFormat:@"aliyun_oss/%@", name]

@interface AliyunOssWrapper : NSObject <FlutterPlugin>
@property(nonatomic, strong) FlutterMethodChannel *channel;
@property(nonatomic, strong) NSObject<FlutterPluginRegistrar> *flutterPluginRegister;

- (instancetype)initWithChannelName:(NSString *)aChannelName
        registrar:(NSObject<FlutterPluginRegistrar> *)registrar;

- (void)wrapperCallBack:(FlutterResult)result
        channelName:(NSString *)aChannelName
        uploadId:(NSString *__nullable)uploadId
        error:(NSError *__nullable)error
        object:(NSObject *__nullable)aObj;

- (void)wrapperInvokeMethod:(NSString *)method
        uploadId:(NSString *__nullable)uploadId
        error:(NSError *__nullable)error
        object:(NSObject *__nullable)aObj;

+ (NSString *)convert2JSONWithDictionary:(NSDictionary *)dic;
+ (NSDictionary *)convert2DictionaryWithJSONString:(NSString *)jsonString;

@end

NS_ASSUME_NONNULL_END
