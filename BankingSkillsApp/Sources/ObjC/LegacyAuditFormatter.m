#import "LegacyAuditFormatter.h"

@implementation LegacyAuditFormatter

+ (NSString *)auditMessageForUser:(NSString *)userID {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateStyle = NSDateFormatterShortStyle;
    formatter.timeStyle = NSDateFormatterShortStyle;
    return [NSString stringWithFormat:@"Secure audit ready for %@ at %@", userID, [formatter stringFromDate:[NSDate date]]];
}

@end
