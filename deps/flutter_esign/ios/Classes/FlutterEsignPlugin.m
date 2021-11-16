#import "FlutterEsignPlugin.h"

@interface FlutterEsignPlugin () <EsignProtocol> {
	UIViewController *_viewController;
}

@end

@implementation FlutterEsignPlugin

FlutterMethodChannel *channel = nil;

- (instancetype)initWithViewController:(UIViewController *)viewController {
	self = [super init];
	if (self) {
		_viewController = viewController;
	}
	return self;
}

+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
	channel = [FlutterMethodChannel
	           methodChannelWithName:@"flutter_esign"
	           binaryMessenger:[registrar messenger]];
	UIViewController *viewController = [UIApplication sharedApplication].delegate.window.rootViewController;
	FlutterEsignPlugin* instance = [[FlutterEsignPlugin alloc] initWithViewController:viewController];
	[registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
	if ([@"init" isEqualToString:call.method]) {
		result(nil);
	} else if ([@"startH5" isEqualToString:call.method]) {
		NSString* url = call.arguments[@"url"];
		[EsignSDK esignCtrlWithUrl:url ctrl:_viewController esignProtocol:self];
		result(nil);
	} else {
		result(FlutterMethodNotImplemented);
	}
}

- (void)businessNode:(id)pramas {
	[channel invokeMethod:@"onResult" arguments:pramas];
}

@end
