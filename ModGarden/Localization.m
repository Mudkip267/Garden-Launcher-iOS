// ============================================================================
// GARDEN LAUNCHER GLOBAL LOCALIZATION ENGINE (English Default + Vietnamese)
// Zero-overhead runtime bilingual switching with live UI reload (0 restart!)
// ============================================================================
#import <Foundation/Foundation.h>

static NSString *const kSDVLangDefaultsKey         = @"sdv_launcher_lang_v2";
static NSString *const kSDVLangChosenDefaultsKey   = @"sdv_launcher_lang_chosen_v2";
static NSString *const kSDVLanguageDidChangeNotif  = @"SDVLauncherLanguageDidChangeNotification";

static volatile int32_t gSdvLangLoaded = 0;
static volatile int32_t gSdvLangIsVi   = 0; // 0 = English (default), 1 = Vietnamese

static NSString *sdvLangConfigFilePath(void) {
    NSString *docs = [NSFileManager.defaultManager URLsForDirectory:NSDocumentDirectory inDomains:NSUserDomainMask].firstObject.path;
    if (!docs.length) return nil;
    return [[docs stringByAppendingPathComponent:@".garden"] stringByAppendingPathComponent:@"sdv_lang.cfg"];
}

static void sdvEnsureLangLoaded(void) {
    if (__atomic_load_n(&gSdvLangLoaded, __ATOMIC_ACQUIRE)) return;
    NSString *saved = [NSUserDefaults.standardUserDefaults stringForKey:kSDVLangDefaultsKey];
    if (!saved.length) {
        NSString *cfgPath = sdvLangConfigFilePath();
        if (cfgPath.length) {
            NSString *raw = [NSString stringWithContentsOfFile:cfgPath encoding:NSUTF8StringEncoding error:nil];
            saved = [raw stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet].lowercaseString;
            if ([saved isEqualToString:@"en"] || [saved isEqualToString:@"vi"]) {
                [NSUserDefaults.standardUserDefaults setObject:saved forKey:kSDVLangDefaultsKey];
                [NSUserDefaults.standardUserDefaults setBool:YES forKey:kSDVLangChosenDefaultsKey];
            }
        }
    }
    int32_t isVi = ([saved.lowercaseString isEqualToString:@"vi"]) ? 1 : 0;
    __atomic_store_n(&gSdvLangIsVi, isVi, __ATOMIC_RELEASE);
    __atomic_store_n(&gSdvLangLoaded, 1, __ATOMIC_RELEASE);
    if ([saved.lowercaseString isEqualToString:@"en"] || [saved.lowercaseString isEqualToString:@"vi"]) {
        NSString *cfgPath = sdvLangConfigFilePath();
        if (cfgPath.length && ![NSFileManager.defaultManager fileExistsAtPath:cfgPath]) {
            NSString *dirPath = cfgPath.stringByDeletingLastPathComponent;
            [NSFileManager.defaultManager createDirectoryAtPath:dirPath withIntermediateDirectories:YES attributes:nil error:nil];
            [saved.lowercaseString writeToFile:cfgPath atomically:YES encoding:NSUTF8StringEncoding error:nil];
        }
    }
}

static inline BOOL sdvIsVietnamese(void) {
    sdvEnsureLangLoaded();
    return __atomic_load_n(&gSdvLangIsVi, __ATOMIC_ACQUIRE) != 0;
}

static inline NSString *sdvCurrentLangCode(void) {
    return sdvIsVietnamese() ? @"vi" : @"en";
}

static inline NSString *SDVL(NSString *en, NSString *vi) {
    return sdvIsVietnamese() ? (vi ?: en ?: @"") : (en ?: vi ?: @"");
}

static BOOL sdvNeedsFirstLaunchLanguagePicker(void) {
    sdvEnsureLangLoaded();
    if ([NSUserDefaults.standardUserDefaults boolForKey:kSDVLangChosenDefaultsKey]) {
        return NO;
    }
    NSString *cfgPath = sdvLangConfigFilePath();
    if (cfgPath.length && [NSFileManager.defaultManager fileExistsAtPath:cfgPath]) {
        [NSUserDefaults.standardUserDefaults setBool:YES forKey:kSDVLangChosenDefaultsKey];
        return NO;
    }
    return YES;
}

static void sdvSetLauncherLanguage(NSString *langCode, BOOL markChosen) {
    NSString *norm = [langCode.lowercaseString isEqualToString:@"vi"] ? @"vi" : @"en";
    int32_t newVi = [norm isEqualToString:@"vi"] ? 1 : 0;
    __atomic_store_n(&gSdvLangIsVi, newVi, __ATOMIC_RELEASE);
    __atomic_store_n(&gSdvLangLoaded, 1, __ATOMIC_RELEASE);

    [NSUserDefaults.standardUserDefaults setObject:norm forKey:kSDVLangDefaultsKey];
    if (markChosen) {
        [NSUserDefaults.standardUserDefaults setBool:YES forKey:kSDVLangChosenDefaultsKey];
    }

    NSString *cfgPath = sdvLangConfigFilePath();
    if (cfgPath.length) {
        NSString *dirPath = cfgPath.stringByDeletingLastPathComponent;
        [NSFileManager.defaultManager createDirectoryAtPath:dirPath withIntermediateDirectories:YES attributes:nil error:nil];
        [norm writeToFile:cfgPath atomically:YES encoding:NSUTF8StringEncoding error:nil];
    }

    dispatch_async(dispatch_get_main_queue(), ^{
        [NSNotificationCenter.defaultCenter postNotificationName:kSDVLanguageDidChangeNotif object:nil userInfo:@{@"lang": norm}];
    });
}
