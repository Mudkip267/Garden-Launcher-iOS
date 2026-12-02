// ============================================================================
// TAB 9: DONATE & SUPPORT (VietQR Offline CIQRCodeGenerator + Ko-fi)
// Features original Anime-Portrait-Mod inspired Haley (holding VietQR)
// & Abigail (holding shimmering "Buy me a Coffee" bar) — 0% copyrighted assets
// ============================================================================
#import <dlfcn.h>

@protocol SDVCIImageLike <NSObject>
@property(nonatomic, readonly) CGRect extent;
@end

@protocol SDVCIFilterLike <NSObject>
+(id<SDVCIFilterLike>)filterWithName:(NSString *)name;
-(void)setValue:(id)value forKey:(NSString *)key;
-(id)valueForKey:(NSString *)key;
@end

@protocol SDVCIContextLike <NSObject>
+(id<SDVCIContextLike>)contextWithOptions:(NSDictionary *)options;
-(CGImageRef)createCGImage:(id)image fromRect:(CGRect)fromRect CF_RETURNS_RETAINED;
@end

static NSString *const kSDVVietQRPayload = @"00020101021138520010A000000727012200069704150108142706860208QRIBFTTA53037045802VN63042E7D";
static NSString *const kSDVVietQRBank    = @"VietinBank";
static NSString *const kSDVVietQRAccount = @"14270686";
static NSString *const kSDVKofiDonateURL = @"https://ko-fi.com/gardenlc/";

static UIImage *sdvLoadDonateFrameworkImage(NSString *filename) {
    if (!filename.length) return nil;
    NSBundle *fwBundle = [NSBundle bundleWithIdentifier:@"dev.stardewmobile.gardenkit"];
    if (fwBundle) {
        NSString *p = [fwBundle pathForResource:filename ofType:nil];
        if (p.length) {
            UIImage *img = [UIImage imageWithContentsOfFile:p];
            if (img) return img;
        }
    }
    NSString *fwDir = [NSBundle.mainBundle.privateFrameworksPath stringByAppendingPathComponent:@"SDVModGarden.framework"];
    NSString *direct = [fwDir stringByAppendingPathComponent:filename];
    if ([fm() fileExistsAtPath:direct]) {
        UIImage *img = [UIImage imageWithContentsOfFile:direct];
        if (img) return img;
    }
    NSString *resPath = [NSBundle.mainBundle.resourcePath stringByAppendingPathComponent:filename];
    if ([fm() fileExistsAtPath:resPath]) {
        return [UIImage imageWithContentsOfFile:resPath];
    }
    return [UIImage imageNamed:filename];
}

// Generates a razor-sharp pixel-aligned QR code completely offline via CoreImage CIQRCodeGenerator (runtime-loaded, zero extra link dep!)
static UIImage *sdvGenerateCrispQRImage(NSString *payload, CGFloat targetSidePx) {
    if (!payload.length || targetSidePx < 32.0) return nil;
    static dispatch_once_t onceCI;
    dispatch_once(&onceCI, ^{
        dlopen("/System/Library/Frameworks/CoreImage.framework/CoreImage", RTLD_LAZY);
    });
    Class filterCls = NSClassFromString(@"CIFilter");
    Class ctxCls = NSClassFromString(@"CIContext");
    if (!filterCls || !ctxCls) return nil;

    NSData *data = [payload dataUsingEncoding:NSUTF8StringEncoding];
    id<SDVCIFilterLike> filter = [(Class<SDVCIFilterLike>)filterCls filterWithName:@"CIQRCodeGenerator"];
    if (!filter) return nil;
    [filter setValue:data forKey:@"inputMessage"];
    [filter setValue:@"M" forKey:@"inputCorrectionLevel"];
    id<SDVCIImageLike> ciOut = [filter valueForKey:@"outputImage"];
    if (!ciOut) return nil;
    CGRect ext = ciOut.extent;
    if (CGRectIsEmpty(ext)) return nil;

    id<SDVCIContextLike> ciCtx = [(Class<SDVCIContextLike>)ctxCls contextWithOptions:nil];
    if (!ciCtx) return nil;
    CGImageRef rawCg = [ciCtx createCGImage:ciOut fromRect:ext];
    if (!rawCg) return nil;

    CGFloat side = ceil(targetSidePx);
    CGFloat quiet = floor(side * 0.075);
    CGFloat drawSide = side - quiet * 2.0;

    UIGraphicsImageRendererFormat *fmt = [UIGraphicsImageRendererFormat defaultFormat];
    fmt.scale = 1.0;
    fmt.opaque = YES;
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(side, side) format:fmt];
    UIImage *finalImg = [renderer imageWithActions:^(UIGraphicsImageRendererContext *ctx) {
        CGContextRef c = ctx.CGContext;
        [UIColor.whiteColor setFill];
        CGContextFillRect(c, CGRectMake(0, 0, side, side));
        CGContextSetInterpolationQuality(c, kCGInterpolationNone);
        // Flip for CoreGraphics image draw
        CGContextSaveGState(c);
        CGContextTranslateCTM(c, 0, side);
        CGContextScaleCTM(c, 1.0, -1.0);
        CGContextDrawImage(c, CGRectMake(quiet, quiet, drawSide, drawSide), rawCg);
        CGContextRestoreGState(c);
    }];
    CGImageRelease(rawCg);
    return finalImg;
}

// Renders a high-res shareable / saveable VietQR card PNG (640x780) right on-device
static UIImage *sdvRenderSaveableVietQRCard(void) {
    UIImage *qr = sdvGenerateCrispQRImage(kSDVVietQRPayload, 480.0);
    if (!qr) return nil;
    CGSize sz = CGSizeMake(640.0, 780.0);
    UIGraphicsImageRendererFormat *fmt = [UIGraphicsImageRendererFormat defaultFormat];
    fmt.scale = 1.0;
    fmt.opaque = YES;
    UIGraphicsImageRenderer *r = [[UIGraphicsImageRenderer alloc] initWithSize:sz format:fmt];
    return [r imageWithActions:^(UIGraphicsImageRendererContext *ctx) {
        (void)ctx;
        [rgb(0xFFFBF2) setFill];
        UIRectFill(CGRectMake(0, 0, sz.width, sz.height));

        [rgb(0x005BAC) setFill];
        UIRectFill(CGRectMake(0, 0, sz.width, 14.0));

        NSMutableParagraphStyle *ps = [NSMutableParagraphStyle new];
        ps.alignment = NSTextAlignmentCenter;

        [@"Garden Launcher · VietQR" drawInRect:CGRectMake(24, 34, sz.width - 48, 42)
                                 withAttributes:@{
                                     NSFontAttributeName: iosFont(32, UIFontWeightBold),
                                     NSForegroundColorAttributeName: rgb(0x0F172A),
                                     NSParagraphStyleAttributeName: ps
                                 }];
        [@"NAPAS 24/7 · Quét bằng App Ngân hàng VN / MoMo" drawInRect:CGRectMake(24, 80, sz.width - 48, 28)
                                                        withAttributes:@{
                                                            NSFontAttributeName: iosFont(18, UIFontWeightMedium),
                                                            NSForegroundColorAttributeName: rgb(0x475569),
                                                            NSParagraphStyleAttributeName: ps
                                                        }];

        CGRect qrBox = CGRectMake(72, 126, 496, 496);
        UIBezierPath *bp = [UIBezierPath bezierPathWithRoundedRect:qrBox cornerRadius:24.0];
        [UIColor.whiteColor setFill];
        [bp fill];
        [rgba(0x005BAC, 0.25) setStroke];
        bp.lineWidth = 3.0;
        [bp stroke];
        [qr drawInRect:CGRectInset(qrBox, 10, 10)];

        CGRect footBox = CGRectMake(88, 650, sz.width - 176, 92);
        UIBezierPath *fb = [UIBezierPath bezierPathWithRoundedRect:footBox cornerRadius:20.0];
        [UIColor.whiteColor setFill];
        [fb fill];
        [rgba(0x005BAC, 0.20) setStroke];
        fb.lineWidth = 2.0;
        [fb stroke];

        [[NSString stringWithFormat:@"%@  ·  %@", kSDVVietQRBank, kSDVVietQRAccount]
            drawInRect:CGRectMake(88, 666, sz.width - 176, 36)
        withAttributes:@{
            NSFontAttributeName: iosMonoDigits(28, UIFontWeightBold),
            NSForegroundColorAttributeName: rgb(0x005BAC),
            NSParagraphStyleAttributeName: ps
        }];
        [@"Thank you for supporting Garden Launcher iOS!" drawInRect:CGRectMake(88, 706, sz.width - 176, 24)
                                                       withAttributes:@{
                                                           NSFontAttributeName: iosFont(16, UIFontWeightMedium),
                                                           NSForegroundColorAttributeName: rgb(0x64748B),
                                                           NSParagraphStyleAttributeName: ps
                                                       }];
    }];
}

// Adaptive 2-column horizontal stack that automatically collapses to 1 column on narrow screens (< 520pt)
@interface SDVAdaptiveSplitStack : UIStackView
@property(nonatomic, assign) CGFloat collapseWidth;
@end

@implementation SDVAdaptiveSplitStack
-(instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        _collapseWidth = 500.0;
        self.axis = UILayoutConstraintAxisHorizontal;
        self.distribution = UIStackViewDistributionFillEqually;
        self.alignment = UIStackViewAlignmentFill;
        self.spacing = 12.0;
    }
    return self;
}
-(void)layoutSubviews {
    CGFloat w = self.bounds.size.width;
    if (w > 20.0) {
        UILayoutConstraintAxis want = (w < _collapseWidth) ? UILayoutConstraintAxisVertical : UILayoutConstraintAxisHorizontal;
        if (self.axis != want) {
            self.axis = want;
            self.distribution = (want == UILayoutConstraintAxisHorizontal) ? UIStackViewDistributionFillEqually : UIStackViewDistributionFill;
        }
    }
    [super layoutSubviews];
}
@end

// Full-screen crisp QR zoom preview sheet (easy scanning from another phone!)
@interface SDVQRZoomViewController : UIViewController
@property(nonatomic, strong) UIImage *qrImage;
@property(nonatomic, copy) void (^onSaveQR)(UIButton *sender);
@property(nonatomic, copy) void (^onCopyAcct)(void);
@end

@implementation SDVQRZoomViewController
-(UIInterfaceOrientationMask)supportedInterfaceOrientations { return UIInterfaceOrientationMaskLandscape; }
-(void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.62];

    UITapGestureRecognizer *bgTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(closeTapped)];
    [self.view addGestureRecognizer:bgTap];

    UIView *card = [UIView new];
    card.backgroundColor = UIColor.whiteColor;
    card.layer.cornerRadius = 22.0;
    card.layer.cornerCurve = kCACornerCurveContinuous;
    card.layer.shadowColor = UIColor.blackColor.CGColor;
    card.layer.shadowOpacity = 0.28;
    card.layer.shadowRadius = 24.0;
    card.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:card];

    UIStackView *row = mkHStack(16);
    row.alignment = UIStackViewAlignmentCenter;

    UIImageView *qrIv = [[UIImageView alloc] initWithImage:_qrImage];
    qrIv.contentMode = UIViewContentModeScaleAspectFit;
    qrIv.layer.magnificationFilter = kCAFilterNearest;
    qrIv.translatesAutoresizingMaskIntoConstraints = NO;
    [qrIv.widthAnchor constraintEqualToConstant:230.0].active = YES;
    [qrIv.heightAnchor constraintEqualToConstant:230.0].active = YES;
    [row addArrangedSubview:qrIv];

    UIStackView *info = mkVStack(8);
    [info addArrangedSubview:mkBadgePill(@"VietQR · NAPAS 24/7", rgba(0x005BAC, 0.12), rgb(0x005BAC), 11.5)];
    [info addArrangedSubview:mkLabel(kSDVVietQRBank, 19, UIFontWeightBold, rgb(0x0F172A))];
    UILabel *stkLbl = mkLabel(kSDVVietQRAccount, 22, UIFontWeightHeavy, rgb(0x005BAC));
    stkLbl.font = iosMonoDigits(22, UIFontWeightHeavy);
    [info addArrangedSubview:stkLbl];
    [info addArrangedSubview:mkLabel(SDVL(@"Scan with any Vietnamese banking app, MoMo, or ZaloPay.", @"Quét trực tiếp bằng app ngân hàng VN, MoMo hoặc ZaloPay."), 12.5, UIFontWeightRegular, rgb(0x475569))];

    SDVAppleButton *cpBtn = mkIOSButton(SDVL(@"Copy Account No.", @"Sao chép STK"), @"doc.on.doc.fill", rgba(0x005BAC, 0.12), rgb(0x005BAC), 13, UIEdgeInsetsMake(9, 12, 9, 12));
    [cpBtn addTarget:self action:@selector(copyTapped) forControlEvents:UIControlEventTouchUpInside];
    SDVAppleButton *svBtn = mkIOSButton(SDVL(@"Save QR Image", @"Lưu ảnh QR"), @"square.and.arrow.down.fill", rgb(0x005BAC), UIColor.whiteColor, 13, UIEdgeInsetsMake(9, 12, 9, 12));
    [svBtn addTarget:self action:@selector(saveTapped:) forControlEvents:UIControlEventTouchUpInside];
    SDVAppleButton *clBtn = mkIOSButton(SDVL(@"Close", @"Đóng"), @"xmark", rgba(0x0F172A, 0.08), rgb(0x334155), 13, UIEdgeInsetsMake(8, 12, 8, 12));
    [clBtn addTarget:self action:@selector(closeTapped) forControlEvents:UIControlEventTouchUpInside];

    [info addArrangedSubview:cpBtn];
    [info addArrangedSubview:svBtn];
    [info addArrangedSubview:clBtn];
    [row addArrangedSubview:info];

    [card addSubview:row];
    pinInsets(row, card, UIEdgeInsetsMake(18, 18, 18, 20));

    [NSLayoutConstraint activateConstraints:@[
        [card.centerXAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.centerXAnchor],
        [card.centerYAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.centerYAnchor],
        [card.widthAnchor constraintLessThanOrEqualToAnchor:self.view.safeAreaLayoutGuide.widthAnchor constant:-32.0],
        [card.heightAnchor constraintLessThanOrEqualToAnchor:self.view.safeAreaLayoutGuide.heightAnchor constant:-24.0]
    ]];
}
-(void)copyTapped { if (_onCopyAcct) _onCopyAcct(); }
-(void)saveTapped:(UIButton *)sender { if (_onSaveQR) _onSaveQR(sender); }
-(void)closeTapped { [self dismissViewControllerAnimated:YES completion:nil]; }
@end

// Gradient Shimmer CTA Button for Abigail's "Buy me a Coffee" Sign!
@interface SDVKofiBannerButton : SDVAppleButton
@end

@implementation SDVKofiBannerButton {
    CAGradientLayer *_grad;
}
-(instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.layer.cornerRadius = 14.0;
        self.layer.cornerCurve = kCACornerCurveContinuous;
        self.layer.borderWidth = 1.2;
        self.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.45].CGColor;
        self.clipsToBounds = YES;
        _grad = [CAGradientLayer layer];
        _grad.colors = @[
            (id)rgb(0xFF5E5B).CGColor,
            (id)rgb(0xEC4899).CGColor,
            (id)rgb(0x8B5CF6).CGColor
        ];
        _grad.startPoint = CGPointMake(0.0, 0.2);
        _grad.endPoint = CGPointMake(1.0, 0.8);
        [self.layer insertSublayer:_grad atIndex:0];
        sdvAttachShimmer(self, 2.7);
    }
    return self;
}
-(void)layoutSubviews {
    [super layoutSubviews];
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _grad.frame = self.bounds;
    [CATransaction commit];
}
@end
