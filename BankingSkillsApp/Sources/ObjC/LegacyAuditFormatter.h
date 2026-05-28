#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface LegacyAuditFormatter : NSObject

+ (NSString *)auditMessageForUser:(NSString *)userID;

@end

NS_ASSUME_NONNULL_END
