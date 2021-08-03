#import "EMCursorResult+Flutter.h"

@implementation EMCursorResult (Flutter)
- (NSDictionary *)toJson {
	NSMutableDictionary *data = [NSMutableDictionary dictionary];
	NSMutableArray *dataList = [NSMutableArray array];

	for (id obj in self.list) {
		if ([obj respondsToSelector:@selector(toJson)]) {
			[dataList addObject:[obj toJson]];
		} else if ([obj isKindOfClass:[NSString class]]) {
			[dataList addObject:obj];
		}
	}

	data[@"list"] = dataList;
	data[@"cursor"] = self.cursor;

	return data;
}
@end
