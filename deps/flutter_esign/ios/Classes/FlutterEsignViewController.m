#import "FlutterEsignViewController.h"

@interface FlutterEsignViewController () <EsignProtocol>

@end

@implementation FlutterEsignViewController

//- (void)loadView {
//	[super loadView];
//}

- (void)viewDidLoad {
	[super viewDidLoad];
//    NSLog(@"viewDidLoad %@", _url);
	self.view.backgroundColor = [UIColor whiteColor];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [EsignSDK esignCtrlWithUrl:@"https://www.baidu.com" ctrl:self esignProtocol:self];
}

- (void)businessNode:(id)pramas {
	// 拿到业务节点可对原H5 功能匹配处理   ps: 签署的话会触发两次业务节点  (意愿+签署) or (实名+签署) 需注意处理
	NSLog(@"获取到了回调:%@", pramas);
}

@end
