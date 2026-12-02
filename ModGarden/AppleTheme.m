#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

// ============================================================================
// NATIVE APPLE iOS DESIGN SYSTEM (Settings / Files / Control Center Aesthetic)
// 100% UIKit Dynamic System Colors · SF Pro · Animated SF Symbols · Popovers
// Designed for iOS / iPadOS 14.0 through 27+ (Light & Dark Mode adaptive)
// ============================================================================

static inline UIColor *rgb(uint32_t hex) {
    return [UIColor colorWithRed:((hex >> 16) & 0xFF) / 255.0
                           green:((hex >> 8) & 0xFF) / 255.0
                            blue:(hex & 0xFF) / 255.0
                           alpha:1.0];
}

static inline UIColor *rgba(uint32_t hex, CGFloat a) {
    return [UIColor colorWithRed:((hex >> 16) & 0xFF) / 255.0
                           green:((hex >> 8) & 0xFF) / 255.0
                            blue:(hex & 0xFF) / 255.0
                           alpha:a];
}

// Dynamic Apple System Color Tokens
#define kBgCanvas          UIColor.systemGroupedBackgroundColor
#define kBgSidebar         UIColor.secondarySystemGroupedBackgroundColor
#define kBgCard            UIColor.secondarySystemGroupedBackgroundColor
#define kBgCardSubtle      UIColor.tertiarySystemFillColor
#define kBgCardDim         UIColor.tertiarySystemGroupedBackgroundColor
#define kSepColor          UIColor.separatorColor
#define kInkPrimary        UIColor.labelColor
#define kInkSecondary      UIColor.secondaryLabelColor
#define kInkTertiary       UIColor.tertiaryLabelColor

#define kTintBlue          UIColor.systemBlueColor
#define kTintGreen         UIColor.systemGreenColor
#define kTintOrange        UIColor.systemOrangeColor
#define kTintRed           UIColor.systemRedColor
#define kTintIndigo        UIColor.systemIndigoColor
#define kTintPurple        UIColor.systemPurpleColor
#define kTintTeal          UIColor.systemTealColor
#define kTintPink          UIColor.systemPinkColor

static inline UIFont *iosFont(CGFloat pt, UIFontWeight w) {
    return [UIFont systemFontOfSize:pt weight:w];
}

static inline UIFont *iosMonoDigits(CGFloat pt, UIFontWeight w) {
    return [UIFont monospacedDigitSystemFontOfSize:pt weight:w];
}

static inline UIImage *sfIcon(NSString *name, CGFloat pt, UIImageSymbolWeight w) {
    if (!name.length) return nil;
    UIImageSymbolConfiguration *cfg = [UIImageSymbolConfiguration configurationWithPointSize:pt weight:w];
    UIImage *img = [UIImage systemImageNamed:name withConfiguration:cfg];
    if (!img) {
        // Guaranteed iOS 13/14 SF Symbols fallbacks for newer iOS 15–17 symbol names
        static NSDictionary<NSString *, NSString *> *sFallbackMap = nil;
        static dispatch_once_t once;
        dispatch_once(&once, ^{
            sFallbackMap = @{
                @"iphone.gen3": @"iphone",
                @"hand.raised.fingers.spread.fill": @"hand.raised.fill",
                @"bolt.badge.checkmark.fill": @"bolt.circle.fill",
                @"bolt.shield.fill": @"shield.fill",
                @"shield.lefthalf.filled": @"shield.lefthalf.fill",
                @"circle.lefthalf.filled": @"circle.lefthalf.fill",
                @"rectangle.lefthalf.inset.filled": @"rectangle.lefthalf.fill",
                @"rectangle.topthird.inset.filled": @"rectangle.topthird.inset",
                @"memorychip.fill": @"memorychip",
                @"battery.75": @"battery.100",
                @"repeat.circle.fill": @"repeat",
                @"arrow.down.to.line.compact": @"arrow.down.to.line",
                @"gauge.medium": @"gauge",
                @"hand.tap.fill": @"hand.point.up.left.fill",
                @"rectangle.resize": @"arrow.up.left.and.arrow.down.right",
                @"folder.fill.badge.gearshape": @"folder.fill",
                @"cup.and.saucer.fill": @"heart.circle.fill",
                @"qrcode.viewfinder": @"qrcode",
                @"paintpalette.fill": @"paintbrush.fill",
                @"swatchpalette.fill": @"paintbrush.fill",
                @"photo.badge.arrow.down": @"square.and.arrow.down",
                @"puzzlepiece.extension.fill": @"puzzlepiece.fill",
                @"speaker.wave.2.fill": @"speaker.2.fill",
                @"doc.zipper": @"doc.fill",
                @"checkerboard.rectangle": @"square.grid.2x2.fill",
                @"dot.radiowaves.left.and.right": @"antenna.radiowaves.left.and.right",
                @"heart.text.square.fill": @"heart.fill",
                @"gift.fill": @"heart.circle.fill",
                @"arrow.up.left.and.down.right.and.arrow.up.right.and.down.left": @"arrow.up.left.and.arrow.down.right",
                @"slider.horizontal.below.rectangle": @"slider.horizontal.3"
            };
        });
        NSString *fb = sFallbackMap[name];
        if (fb.length) {
            img = [UIImage systemImageNamed:fb withConfiguration:cfg];
        }
    }
    return img ? [img imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate] : nil;
}

static UIStackView *mkVStack(CGFloat spacing) {
    UIStackView *s = [UIStackView new];
    s.axis = UILayoutConstraintAxisVertical;
    s.spacing = spacing;
    s.alignment = UIStackViewAlignmentFill;
    return s;
}

static UIStackView *mkHStack(CGFloat spacing) {
    UIStackView *s = [UIStackView new];
    s.axis = UILayoutConstraintAxisHorizontal;
    s.spacing = spacing;
    s.alignment = UIStackViewAlignmentCenter;
    return s;
}

static void pinAll(UIView *child, UIView *parent, CGFloat inset) {
    child.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [child.leadingAnchor constraintEqualToAnchor:parent.leadingAnchor constant:inset],
        [child.trailingAnchor constraintEqualToAnchor:parent.trailingAnchor constant:-inset],
        [child.topAnchor constraintEqualToAnchor:parent.topAnchor constant:inset],
        [child.bottomAnchor constraintEqualToAnchor:parent.bottomAnchor constant:-inset]
    ]];
}

static void pinInsets(UIView *child, UIView *parent, UIEdgeInsets e) {
    child.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [child.leadingAnchor constraintEqualToAnchor:parent.leadingAnchor constant:e.left],
        [child.trailingAnchor constraintEqualToAnchor:parent.trailingAnchor constant:-e.right],
        [child.topAnchor constraintEqualToAnchor:parent.topAnchor constant:e.top],
        [child.bottomAnchor constraintEqualToAnchor:parent.bottomAnchor constant:-e.bottom]
    ]];
}

static UILabel *mkLabel(NSString *text, CGFloat size, UIFontWeight weight, UIColor *color) {
    UILabel *l = [UILabel new];
    l.text = text;
    l.font = iosFont(size, weight);
    l.textColor = color;
    l.numberOfLines = 0;
    return l;
}

static UILabel *mkSectionHeader(NSString *title) {
    UILabel *l = [UILabel new];
    l.text = [title uppercaseString];
    l.font = iosFont(11.5, UIFontWeightSemibold);
    l.textColor = kInkSecondary;
    l.numberOfLines = 1;
    UIView *wrap = nil;
    (void)wrap;
    return l;
}

static UIView *mkSectionTitle(NSString *title) {
    UIView *box = [UIView new];
    UILabel *l = mkSectionHeader(title);
    [box addSubview:l];
    pinInsets(l, box, UIEdgeInsetsMake(6, 12, 0, 12));
    return box;
}

static UIView *mkHairline(void) {
    UIView *v = [UIView new];
    v.backgroundColor = kSepColor;
    v.translatesAutoresizingMaskIntoConstraints = NO;
    [v.heightAnchor constraintEqualToConstant:0.5].active = YES;
    return v;
}

static UIView *mkInsetHairline(CGFloat leftInset) {
    UIView *wrap = [UIView new];
    UIView *line = [UIView new];
    line.backgroundColor = kSepColor;
    line.translatesAutoresizingMaskIntoConstraints = NO;
    [wrap addSubview:line];
    [NSLayoutConstraint activateConstraints:@[
        [line.leadingAnchor constraintEqualToAnchor:wrap.leadingAnchor constant:leftInset],
        [line.trailingAnchor constraintEqualToAnchor:wrap.trailingAnchor],
        [line.topAnchor constraintEqualToAnchor:wrap.topAnchor],
        [line.bottomAnchor constraintEqualToAnchor:wrap.bottomAnchor],
        [line.heightAnchor constraintEqualToConstant:0.5]
    ]];
    return wrap;
}

// ============================================================================
// ANIMATED FEATURE ICON BADGES (GPU CoreAnimation · SF Symbols · ReduceMotion)
// ============================================================================
typedef NS_ENUM(NSInteger, SDVIconAnimStyle) {
    SDVIconAnimNone    = 0,
    SDVIconAnimPulse   = 1, // Rhythmic scale + glow pulse (RAM, Radar, Shield, Console)
    SDVIconAnimBreathe = 2, // Soft vertical float / breathe (Aurora, Weather, Auto-Save, Touch)
    SDVIconAnimWiggle  = 3, // Playful tilt rock (Gamepad, Auto-Tool, Auto-Attack, Emote)
    SDVIconAnimSparkle = 4, // Shimmering twinkle pulse (Clean RAM, Hotkeys, Updates)
    SDVIconAnimSweep   = 5  // Smooth pendulum sweep (FPS, Speedometer, Sync, Diagnostics)
};

static SDVIconAnimStyle sdvInferIconAnimStyle(NSString *symbolName) {
    if (!symbolName.length) return SDVIconAnimPulse;
    NSString *s = symbolName.lowercaseString;
    if ([s containsString:@"sparkle"] || [s containsString:@"wand"] || [s containsString:@"star"] || [s containsString:@"bolt"] || [s containsString:@"gift"]) {
        return SDVIconAnimSparkle;
    }
    if ([s containsString:@"gamecontroller"] || [s containsString:@"hammer"] || [s containsString:@"hand"] ||
        [s containsString:@"face"] || [s containsString:@"flame"] || [s containsString:@"wrench"] || [s containsString:@"bell"] || [s containsString:@"paint"]) {
        return SDVIconAnimWiggle;
    }
    if ([s containsString:@"speedometer"] || [s containsString:@"clock"] || [s containsString:@"arrow.clockwise"] ||
        [s containsString:@"repeat"] || [s containsString:@"battery"] || [s containsString:@"gauge"] || [s containsString:@"gear"]) {
        return SDVIconAnimSweep;
    }
    if ([s containsString:@"cloud"] || [s containsString:@"pause"] || [s containsString:@"keyboard"] ||
        [s containsString:@"sidebar"] || [s containsString:@"rectangle"] || [s containsString:@"slider"] || [s containsString:@"text.bubble"] || [s containsString:@"cup"]) {
        return SDVIconAnimBreathe;
    }
    if ([s containsString:@"memorychip"] || [s containsString:@"wifi"] || [s containsString:@"shield"] ||
        [s containsString:@"terminal"] || [s containsString:@"waveform"] || [s containsString:@"ladybug"] ||
        [s containsString:@"heart"] || [s containsString:@"globe"] || [s containsString:@"externaldrive"] || [s containsString:@"qrcode"]) {
        return SDVIconAnimPulse;
    }
    return SDVIconAnimBreathe;
}

@interface SDVAnimatedIconBadge : UIView
@property(nonatomic, assign) SDVIconAnimStyle animStyle;
-(instancetype)initWithSymbol:(NSString *)symbolName color:(UIColor *)bgColor size:(CGFloat)boxSize anim:(SDVIconAnimStyle)anim;
-(void)playTapBounce;
@end

@implementation SDVAnimatedIconBadge {
    CAGradientLayer *_grad;
    UIImageView *_iconView;
    UIColor *_baseColor;
    CGFloat _boxSize;
    BOOL _symbolEffectApplied;
}

-(instancetype)initWithSymbol:(NSString *)symbolName color:(UIColor *)bgColor size:(CGFloat)boxSize anim:(SDVIconAnimStyle)anim {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _baseColor = bgColor ?: kTintBlue;
        _boxSize = boxSize;
        _animStyle = anim;
        self.backgroundColor = _baseColor;
        self.layer.cornerRadius = round(boxSize * 0.26);
        self.layer.cornerCurve = kCACornerCurveContinuous;
        self.layer.borderWidth = 0.6;
        self.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.24].CGColor;
        self.clipsToBounds = YES;
        self.translatesAutoresizingMaskIntoConstraints = NO;
        [self.widthAnchor constraintEqualToConstant:boxSize].active = YES;
        [self.heightAnchor constraintEqualToConstant:boxSize].active = YES;
        [self setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
        [self setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];

        // Subtle vertical specular highlight for modern Apple icon depth
        _grad = [CAGradientLayer layer];
        _grad.colors = @[
            (id)[UIColor colorWithWhite:1.0 alpha:0.24].CGColor,
            (id)[UIColor colorWithWhite:1.0 alpha:0.0].CGColor,
            (id)[UIColor colorWithWhite:0.0 alpha:0.10].CGColor
        ];
        _grad.locations = @[@(0.0), @(0.48), @(1.0)];
        _grad.startPoint = CGPointMake(0.5, 0.0);
        _grad.endPoint = CGPointMake(0.5, 1.0);
        [self.layer addSublayer:_grad];

        _iconView = [[UIImageView alloc] initWithImage:sfIcon(symbolName, boxSize * 0.53, UIImageSymbolWeightSemibold)];
        _iconView.tintColor = UIColor.whiteColor;
        _iconView.contentMode = UIViewContentModeScaleAspectFit;
        _iconView.translatesAutoresizingMaskIntoConstraints = NO;
        [self addSubview:_iconView];
        [NSLayoutConstraint activateConstraints:@[
            [_iconView.centerXAnchor constraintEqualToAnchor:self.centerXAnchor],
            [_iconView.centerYAnchor constraintEqualToAnchor:self.centerYAnchor]
        ]];

        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(onPowerOrMotionChanged:) name:NSProcessInfoPowerStateDidChangeNotification object:nil];
        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(onPowerOrMotionChanged:) name:UIAccessibilityReduceMotionStatusDidChangeNotification object:nil];
    }
    return self;
}

-(void)dealloc {
    [NSNotificationCenter.defaultCenter removeObserver:self];
}

-(void)layoutSubviews {
    [super layoutSubviews];
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _grad.frame = self.bounds;
    [CATransaction commit];
}

-(void)didMoveToWindow {
    [super didMoveToWindow];
    if (self.window) {
        [self updateIconAnimation];
    } else {
        [_iconView.layer removeAllAnimations];
    }
}

-(void)onPowerOrMotionChanged:(NSNotification *)n {
    (void)n;
    dispatch_async(dispatch_get_main_queue(), ^{
        [self updateIconAnimation];
    });
}

-(void)updateIconAnimation {
    if (!self.window || _animStyle == SDVIconAnimNone ||
        UIAccessibilityIsReduceMotionEnabled() || NSProcessInfo.processInfo.lowPowerModeEnabled) {
        [_iconView.layer removeAnimationForKey:@"sdvIconLive"];
        return;
    }

    // Use native Apple SF Symbols Pulse/VariableColor effect on iOS 17+ for Pulse/Sparkle icons
    if (!_symbolEffectApplied && (_animStyle == SDVIconAnimPulse || _animStyle == SDVIconAnimSparkle)) {
        SEL addSel = NSSelectorFromString(@"addSymbolEffect:");
        Class fxCls = NSClassFromString(_animStyle == SDVIconAnimSparkle ? @"NSSymbolPulseEffect" : @"NSSymbolVariableColorEffect");
        SEL effSel = NSSelectorFromString(@"effect");
        if (fxCls && [_iconView respondsToSelector:addSel] && [fxCls respondsToSelector:effSel]) {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"
            id eff = [fxCls performSelector:effSel];
            if (eff) {
                [_iconView performSelector:addSel withObject:eff];
                _symbolEffectApplied = YES;
            }
#pragma clang diagnostic pop
        }
    }

    if ([_iconView.layer animationForKey:@"sdvIconLive"]) return;

    // Lightweight GPU-only CoreAnimation (works smoothly across iOS 14–27+, 0% CPU!)
    CFTimeInterval phase = (CFTimeInterval)(((uintptr_t)self >> 4) % 13) * 0.17;
    if (_animStyle == SDVIconAnimPulse) {
        CAKeyframeAnimation *sc = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
        sc.values = @[@(1.0), @(1.10), @(1.0), @(1.0)];
        sc.keyTimes = @[@(0.0), @(0.30), @(0.62), @(1.0)];
        sc.duration = 2.6;
        sc.repeatCount = HUGE_VALF;
        sc.beginTime = CACurrentMediaTime() - phase;
        sc.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        sc.removedOnCompletion = NO;
        [_iconView.layer addAnimation:sc forKey:@"sdvIconLive"];
    } else if (_animStyle == SDVIconAnimBreathe) {
        CABasicAnimation *ty = [CABasicAnimation animationWithKeyPath:@"transform.translation.y"];
        ty.fromValue = @(-1.3);
        ty.toValue = @(1.3);
        ty.duration = 2.1;
        ty.autoreverses = YES;
        ty.repeatCount = HUGE_VALF;
        ty.beginTime = CACurrentMediaTime() - phase;
        ty.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        ty.removedOnCompletion = NO;
        [_iconView.layer addAnimation:ty forKey:@"sdvIconLive"];
    } else if (_animStyle == SDVIconAnimWiggle) {
        CAKeyframeAnimation *rot = [CAKeyframeAnimation animationWithKeyPath:@"transform.rotation.z"];
        rot.values = @[@(0.0), @(-0.11), @(0.11), @(-0.06), @(0.0), @(0.0)];
        rot.keyTimes = @[@(0.0), @(0.14), @(0.28), @(0.40), @(0.52), @(1.0)];
        rot.duration = 3.2;
        rot.repeatCount = HUGE_VALF;
        rot.beginTime = CACurrentMediaTime() - phase;
        rot.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        rot.removedOnCompletion = NO;
        [_iconView.layer addAnimation:rot forKey:@"sdvIconLive"];
    } else if (_animStyle == SDVIconAnimSparkle) {
        CAKeyframeAnimation *sc = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
        sc.values = @[@(1.0), @(1.16), @(0.96), @(1.08), @(1.0), @(1.0)];
        sc.keyTimes = @[@(0.0), @(0.18), @(0.34), @(0.48), @(0.62), @(1.0)];
        CAKeyframeAnimation *op = [CAKeyframeAnimation animationWithKeyPath:@"opacity"];
        op.values = @[@(1.0), @(0.74), @(1.0), @(0.86), @(1.0), @(1.0)];
        op.keyTimes = sc.keyTimes;
        CAAnimationGroup *g = [CAAnimationGroup animation];
        g.animations = @[sc, op];
        g.duration = 2.8;
        g.repeatCount = HUGE_VALF;
        g.beginTime = CACurrentMediaTime() - phase;
        g.removedOnCompletion = NO;
        [_iconView.layer addAnimation:g forKey:@"sdvIconLive"];
    } else if (_animStyle == SDVIconAnimSweep) {
        CAKeyframeAnimation *rot = [CAKeyframeAnimation animationWithKeyPath:@"transform.rotation.z"];
        rot.values = @[@(-0.16), @(0.16), @(-0.16)];
        rot.keyTimes = @[@(0.0), @(0.5), @(1.0)];
        rot.duration = 3.0;
        rot.repeatCount = HUGE_VALF;
        rot.beginTime = CACurrentMediaTime() - phase;
        rot.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        rot.removedOnCompletion = NO;
        [_iconView.layer addAnimation:rot forKey:@"sdvIconLive"];
    }
}

-(void)playTapBounce {
    if (UIAccessibilityIsReduceMotionEnabled()) return;
    CAKeyframeAnimation *pop = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
    pop.values = @[@(1.0), @(1.22), @(0.92), @(1.04), @(1.0)];
    pop.duration = 0.34;
    pop.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
    [_iconView.layer addAnimation:pop forKey:@"sdvTapBounce"];
}
@end

static SDVAnimatedIconBadge *mkAnimatedIconBadge(NSString *symbolName, UIColor *bgColor, CGFloat boxSize, SDVIconAnimStyle anim) {
    return [[SDVAnimatedIconBadge alloc] initWithSymbol:symbolName color:bgColor size:boxSize anim:anim];
}

// Apple Settings rounded-square colored SF Symbol badge (automatically animated!)
static UIView *mkSettingsIconBadge(NSString *symbolName, UIColor *bgColor, CGFloat boxSize) {
    return mkAnimatedIconBadge(symbolName, bgColor, boxSize, sdvInferIconAnimStyle(symbolName));
}

// Native Apple Inset Grouped Card Container (Aurora-frosted adaptive surface + luminous hairline)
static UIColor *sdvDynamicAuroraCardBg(void) {
    return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *tc) {
        BOOL dark = (tc.userInterfaceStyle == UIUserInterfaceStyleDark);
        return dark
            ? [UIColor colorWithRed:0.105 green:0.118 blue:0.188 alpha:0.78]
            : [UIColor colorWithRed:0.992 green:0.994 blue:1.000 alpha:0.84];
    }];
}

static UIColor *sdvDynamicAuroraCardBorder(void) {
    return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *tc) {
        BOOL dark = (tc.userInterfaceStyle == UIUserInterfaceStyleDark);
        return dark
            ? [UIColor colorWithRed:0.68 green:0.74 blue:1.00 alpha:0.17]
            : [UIColor colorWithRed:0.38 green:0.42 blue:0.88 alpha:0.16];
    }];
}

static UIView *mkGroupedCard(UIView *inner, UIEdgeInsets pad) {
    UIView *card = [UIView new];
    card.backgroundColor = sdvDynamicAuroraCardBg();
    card.layer.cornerRadius = 13.5;
    card.layer.cornerCurve = kCACornerCurveContinuous;
    card.layer.borderWidth = 0.65;
    card.layer.borderColor = sdvDynamicAuroraCardBorder().CGColor;
    card.clipsToBounds = YES;
    [card addSubview:inner];
    pinInsets(inner, card, pad);
    return card;
}

// Native Apple Inset Grouped List (joins multiple row views with 0.5pt hairline separators!)
static UIView *mkGroupedRows(NSArray<UIView *> *rows, CGFloat sepLeftInset) {
    UIStackView *st = mkVStack(0);
    for (NSUInteger i = 0; i < rows.count; i++) {
        UIView *rWrap = [UIView new];
        [rWrap addSubview:rows[i]];
        pinInsets(rows[i], rWrap, UIEdgeInsetsMake(10, 14, 10, 14));
        [st addArrangedSubview:rWrap];
        if (i + 1 < rows.count) {
            [st addArrangedSubview:mkInsetHairline(sepLeftInset)];
        }
    }
    return mkGroupedCard(st, UIEdgeInsetsZero);
}

// Native Apple Tinted Pill Tag
static UILabel *mkBadgePill(NSString *text, UIColor *bg, UIColor *fg, CGFloat size) {
    UILabel *l = [UILabel new];
    l.text = [NSString stringWithFormat:@"  %@  ", text];
    l.font = iosFont(size, UIFontWeightSemibold);
    l.textColor = fg;
    l.backgroundColor = bg;
    l.layer.cornerRadius = 7.0;
    l.layer.cornerCurve = kCACornerCurveContinuous;
    l.clipsToBounds = YES;
    l.translatesAutoresizingMaskIntoConstraints = NO;
    [l setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [l setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [l.heightAnchor constraintGreaterThanOrEqualToConstant:size + 9.0].active = YES;
    return l;
}

// Native Apple Interactive Button with smooth tactile spring-opacity press feedback (iOS 14–26+)
@interface SDVAppleButton : UIButton
@property(nonatomic, strong) UIColor *normalBg;
@property(nonatomic, assign) CGFloat cornerRad;
@end

@implementation SDVAppleButton
-(instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.layer.cornerCurve = kCACornerCurveContinuous;
        self.clipsToBounds = YES;
    }
    return self;
}
-(void)setHighlighted:(BOOL)highlighted {
    [super setHighlighted:highlighted];
    [UIView animateWithDuration:0.12 delay:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
        self.alpha = highlighted ? 0.65 : 1.0;
        self.transform = highlighted ? CGAffineTransformMakeScale(0.985, 0.985) : CGAffineTransformIdentity;
    } completion:nil];
}
@end

static SDVAppleButton *mkIOSButton(NSString *title, NSString *sfSymbol, UIColor *bg, UIColor *fg, CGFloat fontSize, UIEdgeInsets pad) {
    SDVAppleButton *b = [SDVAppleButton buttonWithType:UIButtonTypeCustom];
    b.normalBg = bg;
    b.backgroundColor = bg;
    b.layer.cornerRadius = 11.0;
    b.layer.cornerCurve = kCACornerCurveContinuous;
    b.tintColor = fg;
    [b setTitleColor:fg forState:UIControlStateNormal];
    b.titleLabel.font = iosFont(fontSize, UIFontWeightSemibold);
    b.titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
    b.contentEdgeInsets = pad;
    if (title.length) [b setTitle:title forState:UIControlStateNormal];
    if (sfSymbol.length) {
        UIImage *img = sfIcon(sfSymbol, fontSize, UIImageSymbolWeightSemibold);
        if (img) {
            [b setImage:img forState:UIControlStateNormal];
            if (title.length) {
                b.imageEdgeInsets = UIEdgeInsetsMake(0, -3, 0, 3);
                b.titleEdgeInsets = UIEdgeInsetsMake(0, 3, 0, -3);
            }
        }
    }
#pragma clang diagnostic pop
    return b;
}

// Native Apple Frosted Glass Container (adapts seamlessly to iOS 14–18 Blur & iOS 26 Liquid Glass!)
static UIVisualEffectView *mkGlassCard(UIBlurEffectStyle style, CGFloat radius) {
    UIVisualEffectView *blur = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:style]];
    blur.layer.cornerRadius = radius;
    blur.layer.cornerCurve = kCACornerCurveContinuous;
    blur.clipsToBounds = YES;
    blur.layer.borderWidth = 0.5;
    blur.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.20].CGColor;
    return blur;
}

static NSString *const kSDVAuroraPrefChangedNotification = @"SDVAuroraPrefChangedNotification";
static NSString *const kSDVAuroraDefaultsKey = @"sdv_aurora_backdrop_enabled_v1";
static BOOL gSdvAuroraEnabled = YES;
static BOOL gSdvAuroraDefaultsLoaded = NO;

static inline void sdvEnsureAuroraPrefLoaded(void) {
    if (gSdvAuroraDefaultsLoaded) return;
    gSdvAuroraDefaultsLoaded = YES;
    NSNumber *saved = [NSUserDefaults.standardUserDefaults objectForKey:kSDVAuroraDefaultsKey];
    if (saved) gSdvAuroraEnabled = saved.boolValue;
}

static inline void sdvSetAuroraBackdropEnabled(BOOL enabled) {
    sdvEnsureAuroraPrefLoaded();
    [NSUserDefaults.standardUserDefaults setBool:enabled forKey:kSDVAuroraDefaultsKey];
    if (gSdvAuroraEnabled == enabled) return;
    gSdvAuroraEnabled = enabled;
    [NSNotificationCenter.defaultCenter postNotificationName:kSDVAuroraPrefChangedNotification object:nil];
}

static inline BOOL sdvShouldPauseAmbientEffects(void) {
    sdvEnsureAuroraPrefLoaded();
    return !gSdvAuroraEnabled || UIAccessibilityIsReduceMotionEnabled() || NSProcessInfo.processInfo.lowPowerModeEnabled;
}

// ============================================================================
// FULL-MENU LIVING AURORA AMBIENT BACKDROP (GPU Radial Ribbons · Light & Dark)
// ============================================================================
@interface SDVAuroraCanvasView : UIView
@end

@implementation SDVAuroraCanvasView {
    CAGradientLayer *_baseGrad;
    CAGradientLayer *_orbEmerald;
    CAGradientLayer *_orbBlurple;
    CAGradientLayer *_orbAmethyst;
    CAGradientLayer *_orbCyan;
    CAGradientLayer *_veilWave;
}

-(instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.userInteractionEnabled = NO;
        self.clipsToBounds = YES;

        _baseGrad = [CAGradientLayer layer];
        _baseGrad.startPoint = CGPointMake(0.0, 0.0);
        _baseGrad.endPoint = CGPointMake(1.0, 1.0);
        _baseGrad.locations = @[@(0.0), @(0.38), @(0.72), @(1.0)];
        [self.layer addSublayer:_baseGrad];

        _orbEmerald = [CAGradientLayer layer];
        _orbEmerald.type = kCAGradientLayerRadial;
        _orbEmerald.startPoint = CGPointMake(0.5, 0.5);
        _orbEmerald.endPoint = CGPointMake(1.0, 1.0);
        [self.layer addSublayer:_orbEmerald];

        _orbBlurple = [CAGradientLayer layer];
        _orbBlurple.type = kCAGradientLayerRadial;
        _orbBlurple.startPoint = CGPointMake(0.5, 0.5);
        _orbBlurple.endPoint = CGPointMake(1.0, 1.0);
        [self.layer addSublayer:_orbBlurple];

        _orbAmethyst = [CAGradientLayer layer];
        _orbAmethyst.type = kCAGradientLayerRadial;
        _orbAmethyst.startPoint = CGPointMake(0.5, 0.5);
        _orbAmethyst.endPoint = CGPointMake(1.0, 1.0);
        [self.layer addSublayer:_orbAmethyst];

        _orbCyan = [CAGradientLayer layer];
        _orbCyan.type = kCAGradientLayerRadial;
        _orbCyan.startPoint = CGPointMake(0.5, 0.5);
        _orbCyan.endPoint = CGPointMake(1.0, 1.0);
        [self.layer addSublayer:_orbCyan];

        _veilWave = [CAGradientLayer layer];
        _veilWave.startPoint = CGPointMake(0.0, 0.25);
        _veilWave.endPoint = CGPointMake(1.0, 0.75);
        _veilWave.locations = @[@(0.0), @(0.32), @(0.64), @(1.0)];
        [self.layer addSublayer:_veilWave];

        [self applyPaletteForCurrentTrait];
        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(onMotionOrPowerChanged:) name:NSProcessInfoPowerStateDidChangeNotification object:nil];
        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(onMotionOrPowerChanged:) name:UIAccessibilityReduceMotionStatusDidChangeNotification object:nil];
        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(onMotionOrPowerChanged:) name:kSDVAuroraPrefChangedNotification object:nil];
    }
    return self;
}

-(void)dealloc {
    [NSNotificationCenter.defaultCenter removeObserver:self];
}

-(void)didMoveToWindow {
    [super didMoveToWindow];
    if (self.window) {
        [self applyPaletteForCurrentTrait];
        [self updateAuroraAnimations];
    } else {
        [_orbEmerald removeAllAnimations];
        [_orbBlurple removeAllAnimations];
        [_orbAmethyst removeAllAnimations];
        [_orbCyan removeAllAnimations];
        [_veilWave removeAllAnimations];
    }
}

-(void)traitCollectionDidChange:(UITraitCollection *)previousTraitCollection {
    [super traitCollectionDidChange:previousTraitCollection];
    if (!previousTraitCollection || previousTraitCollection.userInterfaceStyle != self.traitCollection.userInterfaceStyle) {
        [self applyPaletteForCurrentTrait];
    }
}

-(void)onMotionOrPowerChanged:(NSNotification *)n {
    (void)n;
    dispatch_async(dispatch_get_main_queue(), ^{
        [self updateAuroraAnimations];
    });
}

-(void)applyPaletteForCurrentTrait {
    BOOL dark = (self.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark);
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    if (dark) {
        _baseGrad.colors = @[
            (id)rgb(0x090D1A).CGColor,
            (id)rgb(0x10172B).CGColor,
            (id)rgb(0x15122B).CGColor,
            (id)rgb(0x0B1624).CGColor
        ];
        _orbEmerald.colors = @[
            (id)[rgb(0x10B981) colorWithAlphaComponent:0.30].CGColor,
            (id)[rgb(0x10B981) colorWithAlphaComponent:0.10].CGColor,
            (id)[rgb(0x10B981) colorWithAlphaComponent:0.0].CGColor
        ];
        _orbBlurple.colors = @[
            (id)[rgb(0x5865F2) colorWithAlphaComponent:0.36].CGColor,
            (id)[rgb(0x4F46E5) colorWithAlphaComponent:0.13].CGColor,
            (id)[rgb(0x4F46E5) colorWithAlphaComponent:0.0].CGColor
        ];
        _orbAmethyst.colors = @[
            (id)[rgb(0xA855F7) colorWithAlphaComponent:0.28].CGColor,
            (id)[rgb(0xEC4899) colorWithAlphaComponent:0.09].CGColor,
            (id)[rgb(0xEC4899) colorWithAlphaComponent:0.0].CGColor
        ];
        _orbCyan.colors = @[
            (id)[rgb(0x06B6D4) colorWithAlphaComponent:0.28].CGColor,
            (id)[rgb(0x38BDF8) colorWithAlphaComponent:0.09].CGColor,
            (id)[rgb(0x38BDF8) colorWithAlphaComponent:0.0].CGColor
        ];
        _veilWave.colors = @[
            (id)[UIColor colorWithWhite:1.0 alpha:0.0].CGColor,
            (id)[rgb(0x38BDF8) colorWithAlphaComponent:0.09].CGColor,
            (id)[rgb(0x8B5CF6) colorWithAlphaComponent:0.10].CGColor,
            (id)[UIColor colorWithWhite:1.0 alpha:0.0].CGColor
        ];
    } else {
        _baseGrad.colors = @[
            (id)rgb(0xEAF2FF).CGColor,
            (id)rgb(0xF1ECFF).CGColor,
            (id)rgb(0xE8FBF4).CGColor,
            (id)rgb(0xEEF4FF).CGColor
        ];
        _orbEmerald.colors = @[
            (id)[rgb(0x34D399) colorWithAlphaComponent:0.28].CGColor,
            (id)[rgb(0x34D399) colorWithAlphaComponent:0.10].CGColor,
            (id)[rgb(0x34D399) colorWithAlphaComponent:0.0].CGColor
        ];
        _orbBlurple.colors = @[
            (id)[rgb(0x6366F1) colorWithAlphaComponent:0.27].CGColor,
            (id)[rgb(0x6366F1) colorWithAlphaComponent:0.10].CGColor,
            (id)[rgb(0x6366F1) colorWithAlphaComponent:0.0].CGColor
        ];
        _orbAmethyst.colors = @[
            (id)[rgb(0xC084FC) colorWithAlphaComponent:0.26].CGColor,
            (id)[rgb(0xF472B6) colorWithAlphaComponent:0.08].CGColor,
            (id)[rgb(0xF472B6) colorWithAlphaComponent:0.0].CGColor
        ];
        _orbCyan.colors = @[
            (id)[rgb(0x38BDF8) colorWithAlphaComponent:0.27].CGColor,
            (id)[rgb(0x2DD4BF) colorWithAlphaComponent:0.09].CGColor,
            (id)[rgb(0x2DD4BF) colorWithAlphaComponent:0.0].CGColor
        ];
        _veilWave.colors = @[
            (id)[UIColor colorWithWhite:1.0 alpha:0.0].CGColor,
            (id)[rgb(0x60A5FA) colorWithAlphaComponent:0.11].CGColor,
            (id)[rgb(0xA78BFA) colorWithAlphaComponent:0.11].CGColor,
            (id)[UIColor colorWithWhite:1.0 alpha:0.0].CGColor
        ];
    }
    [CATransaction commit];
}

-(void)layoutSubviews {
    [super layoutSubviews];
    CGFloat w = MAX(320.0, self.bounds.size.width);
    CGFloat h = MAX(240.0, self.bounds.size.height);
    CGFloat bigR = MAX(w, h) * 0.72;
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _baseGrad.frame = self.bounds;
    _orbEmerald.frame  = CGRectMake(-bigR * 0.34, -bigR * 0.36, bigR, bigR);
    _orbBlurple.frame  = CGRectMake(w - bigR * 0.62, -bigR * 0.32, bigR * 1.04, bigR * 1.04);
    _orbAmethyst.frame = CGRectMake(w * 0.38, h - bigR * 0.60, bigR * 0.96, bigR * 0.96);
    _orbCyan.frame     = CGRectMake(-bigR * 0.18, h - bigR * 0.54, bigR * 0.90, bigR * 0.90);
    _veilWave.frame    = CGRectInset(self.bounds, -w * 0.20, -h * 0.15);
    [CATransaction commit];
}

-(void)addDriftToLayer:(CALayer *)layer key:(NSString *)key dx:(CGFloat)dx dy:(CGFloat)dy scale:(CGFloat)sc dur:(CFTimeInterval)dur {
    if ([layer animationForKey:key]) return;
    CABasicAnimation *ax = [CABasicAnimation animationWithKeyPath:@"transform.translation.x"];
    ax.fromValue = @(-dx);
    ax.toValue = @(dx);
    CABasicAnimation *ay = [CABasicAnimation animationWithKeyPath:@"transform.translation.y"];
    ay.fromValue = @(-dy);
    ay.toValue = @(dy);
    CABasicAnimation *as = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    as.fromValue = @(1.0);
    as.toValue = @(sc);
    CAAnimationGroup *g = [CAAnimationGroup animation];
    g.animations = @[ax, ay, as];
    g.duration = dur;
    g.autoreverses = YES;
    g.repeatCount = HUGE_VALF;
    g.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    g.removedOnCompletion = NO;
    [layer addAnimation:g forKey:key];
}

-(void)updateAuroraAnimations {
    if (sdvShouldPauseAmbientEffects() || !self.window) {
        [_orbEmerald removeAllAnimations];
        [_orbBlurple removeAllAnimations];
        [_orbAmethyst removeAllAnimations];
        [_orbCyan removeAllAnimations];
        [_veilWave removeAllAnimations];
        return;
    }
    [self addDriftToLayer:_orbEmerald  key:@"sdvAur1" dx:38.0  dy:24.0  scale:1.12 dur:7.6];
    [self addDriftToLayer:_orbBlurple  key:@"sdvAur2" dx:-44.0 dy:28.0  scale:1.15 dur:8.8];
    [self addDriftToLayer:_orbAmethyst key:@"sdvAur3" dx:-32.0 dy:-26.0 scale:1.14 dur:9.6];
    [self addDriftToLayer:_orbCyan     key:@"sdvAur4" dx:36.0  dy:-22.0 scale:1.10 dur:8.2];

    if (![_veilWave animationForKey:@"sdvAurVeil"]) {
        CABasicAnimation *sp = [CABasicAnimation animationWithKeyPath:@"startPoint"];
        sp.fromValue = [NSValue valueWithCGPoint:CGPointMake(0.0, 0.15)];
        sp.toValue = [NSValue valueWithCGPoint:CGPointMake(0.20, 0.85)];
        CABasicAnimation *ep = [CABasicAnimation animationWithKeyPath:@"endPoint"];
        ep.fromValue = [NSValue valueWithCGPoint:CGPointMake(1.0, 0.85)];
        ep.toValue = [NSValue valueWithCGPoint:CGPointMake(0.80, 0.15)];
        CAAnimationGroup *vg = [CAAnimationGroup animation];
        vg.animations = @[sp, ep];
        vg.duration = 10.4;
        vg.autoreverses = YES;
        vg.repeatCount = HUGE_VALF;
        vg.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        vg.removedOnCompletion = NO;
        [_veilWave addAnimation:vg forKey:@"sdvAurVeil"];
    }
}
@end

// ============================================================================
// FEATURE INFO POPOVER (Inline ⓘ button -> Native Floating Apple Popover)
// Replaces verbose small notes with crisp on-demand EN/VI explanations!
// ============================================================================
static UIViewController *sdvNearestViewController(UIView *v) {
    UIResponder *r = v.nextResponder;
    while (r) {
        if ([r isKindOfClass:UIViewController.class]) return (UIViewController *)r;
        r = r.nextResponder;
    }
    return nil;
}

@interface SDVFeatureInfoPopoverController : UIViewController <UIPopoverPresentationControllerDelegate>
@property(nonatomic, copy) NSString *infoTitle;
@property(nonatomic, copy) NSString *infoBody;
@property(nonatomic, copy) NSString *infoSymbol;
@property(nonatomic, strong) UIColor *infoColor;
@property(nonatomic, assign) SDVIconAnimStyle infoAnim;
@end

@implementation SDVFeatureInfoPopoverController
-(void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;

    UIVisualEffectView *blur = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemMaterial]];
    [self.view addSubview:blur];
    pinAll(blur, self.view, 0);

    UIStackView *root = mkVStack(10);
    UIStackView *hdr = mkHStack(10);
    SDVAnimatedIconBadge *badge = mkAnimatedIconBadge(_infoSymbol ?: @"info.circle.fill", _infoColor ?: kTintBlue, 34, _infoAnim);
    UILabel *tLbl = mkLabel(_infoTitle ?: @"", 15, UIFontWeightSemibold, kInkPrimary);
    tLbl.numberOfLines = 2;
    [hdr addArrangedSubview:badge];
    [hdr addArrangedSubview:tLbl];
    [root addArrangedSubview:hdr];

    UILabel *bLbl = mkLabel(_infoBody ?: @"", 13, UIFontWeightRegular, kInkSecondary);
    bLbl.numberOfLines = 0;
    [root addArrangedSubview:bLbl];

    [blur.contentView addSubview:root];
    pinInsets(root, blur.contentView, UIEdgeInsetsMake(14, 15, 14, 15));

    CGFloat popW = 304.0;
    CGSize fit = [root systemLayoutSizeFittingSize:CGSizeMake(popW - 30.0, UILayoutFittingCompressedSize.height)
                     withHorizontalFittingPriority:UILayoutPriorityRequired
                           verticalFittingPriority:UILayoutPriorityFittingSizeLevel];
    self.preferredContentSize = CGSizeMake(popW, MIN(270.0, MAX(86.0, ceil(fit.height) + 28.0)));
}

-(UIModalPresentationStyle)adaptivePresentationStyleForPresentationController:(UIPresentationController *)controller {
    return UIModalPresentationNone;
}

-(UIModalPresentationStyle)adaptivePresentationStyleForPresentationController:(UIPresentationController *)controller traitCollection:(UITraitCollection *)traitCollection {
    return UIModalPresentationNone;
}
@end

@interface SDVFeatureInfoButton : UIButton
@property(nonatomic, copy) NSString *infoTitle;
@property(nonatomic, copy) NSString *infoBody;
@property(nonatomic, copy) NSString *infoSymbol;
@property(nonatomic, strong) UIColor *infoColor;
@property(nonatomic, assign) SDVIconAnimStyle infoAnim;
@end

@implementation SDVFeatureInfoButton
-(instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.tintColor = kInkTertiary;
        [self setImage:sfIcon(@"info.circle", 15.5, UIImageSymbolWeightMedium) forState:UIControlStateNormal];
        self.translatesAutoresizingMaskIntoConstraints = NO;
        [self.widthAnchor constraintEqualToConstant:28.0].active = YES;
        [self.heightAnchor constraintEqualToConstant:28.0].active = YES;
        [self setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
        [self setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
        [self addTarget:self action:@selector(showInfoTapped) forControlEvents:UIControlEventTouchUpInside];
    }
    return self;
}

-(void)setHighlighted:(BOOL)highlighted {
    [super setHighlighted:highlighted];
    self.tintColor = highlighted ? kTintBlue : kInkTertiary;
    self.transform = highlighted ? CGAffineTransformMakeScale(0.90, 0.90) : CGAffineTransformIdentity;
}

-(void)showInfoTapped {
    if (!_infoBody.length) return;
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    UIViewController *host = sdvNearestViewController(self);
    if (!host || host.presentedViewController) return;
    SDVFeatureInfoPopoverController *pop = [SDVFeatureInfoPopoverController new];
    pop.infoTitle = _infoTitle;
    pop.infoBody = _infoBody;
    pop.infoSymbol = _infoSymbol;
    pop.infoColor = _infoColor;
    pop.infoAnim = _infoAnim;
    pop.modalPresentationStyle = UIModalPresentationPopover;
    UIPopoverPresentationController *ppc = pop.popoverPresentationController;
    ppc.delegate = pop;
    ppc.sourceView = self;
    ppc.sourceRect = self.bounds;
    ppc.permittedArrowDirections = UIPopoverArrowDirectionAny;
    [host presentViewController:pop animated:YES completion:nil];
}
@end

static SDVFeatureInfoButton *mkFeatureInfoButton(NSString *title, NSString *body, NSString *symbol, UIColor *color) {
    SDVFeatureInfoButton *b = [SDVFeatureInfoButton buttonWithType:UIButtonTypeCustom];
    b.infoTitle = title;
    b.infoBody = body;
    b.infoSymbol = symbol;
    b.infoColor = color;
    b.infoAnim = sdvInferIconAnimStyle(symbol);
    return b;
}

// ============================================================================
// FIRST-LAUNCH LANGUAGE PICKER SHEET (English Default · Tiếng Việt Optional)
// ============================================================================
@interface SDVLanguageWelcomeViewController : UIViewController
@property(nonatomic, copy) void (^onComplete)(NSString *selectedLang);
@end

@implementation SDVLanguageWelcomeViewController {
    NSString *_selectedLang;
    UIButton *_enCard;
    UIButton *_viCard;
    UIImageView *_enCheck;
    UIImageView *_viCheck;
    SDVAppleButton *_continueBtn;
    UILabel *_subLbl;
    UIView *_modalCard;
}

-(void)viewDidLoad {
    [super viewDidLoad];
    _selectedLang = sdvCurrentLangCode();
    self.view.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.35];

    UIVisualEffectView *bgBlur = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterial]];
    [self.view addSubview:bgBlur];
    pinAll(bgBlur, self.view, 0);

    SDVAuroraCanvasView *aur = [SDVAuroraCanvasView new];
    aur.alpha = 0.55;
    [bgBlur.contentView addSubview:aur];
    pinAll(aur, bgBlur.contentView, 0);

    _modalCard = [UIView new];
    _modalCard.backgroundColor = sdvDynamicAuroraCardBg();
    _modalCard.layer.cornerRadius = 22.0;
    _modalCard.layer.cornerCurve = kCACornerCurveContinuous;
    _modalCard.layer.borderWidth = 1.0;
    _modalCard.layer.borderColor = sdvDynamicAuroraCardBorder().CGColor;
    _modalCard.layer.shadowColor = UIColor.blackColor.CGColor;
    _modalCard.layer.shadowOpacity = 0.24;
    _modalCard.layer.shadowRadius = 24.0;
    _modalCard.layer.shadowOffset = CGSizeMake(0, 10);
    _modalCard.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:_modalCard];

    NSLayoutConstraint *maxW = [_modalCard.widthAnchor constraintEqualToConstant:430.0];
    maxW.priority = UILayoutPriorityDefaultHigh;
    [NSLayoutConstraint activateConstraints:@[
        [_modalCard.centerXAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.centerXAnchor],
        [_modalCard.centerYAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.centerYAnchor],
        maxW,
        [_modalCard.widthAnchor constraintLessThanOrEqualToAnchor:self.view.safeAreaLayoutGuide.widthAnchor constant:-28.0]
    ]];

    UIStackView *st = mkVStack(14);
    st.alignment = UIStackViewAlignmentFill;

    // Header: Slime Icon + Title + Subtitle
    UIStackView *hdr = mkHStack(12);
    UIImage *appIcon = [UIImage imageNamed:@"AppIcon60x60"] ?: [UIImage imageNamed:@"orchard.png"];
    UIImageView *iv = [[UIImageView alloc] initWithImage:appIcon];
    iv.contentMode = UIViewContentModeScaleAspectFill;
    iv.layer.cornerRadius = 12.0;
    iv.layer.cornerCurve = kCACornerCurveContinuous;
    iv.clipsToBounds = YES;
    iv.translatesAutoresizingMaskIntoConstraints = NO;
    [iv.widthAnchor constraintEqualToConstant:48.0].active = YES;
    [iv.heightAnchor constraintEqualToConstant:48.0].active = YES;

    UIStackView *hdrTxt = mkVStack(2);
    UILabel *titleLbl = mkLabel(@"Garden Launcher", 20, UIFontWeightBold, kInkPrimary);
    _subLbl = mkLabel(@"Choose your language · Chọn ngôn ngữ", 13, UIFontWeightRegular, kInkSecondary);
    [hdrTxt addArrangedSubview:titleLbl];
    [hdrTxt addArrangedSubview:_subLbl];
    [hdr addArrangedSubview:iv];
    [hdr addArrangedSubview:hdrTxt];
    [st addArrangedSubview:hdr];

    // Two side-by-side selectable language cards
    UIStackView *cardsRow = mkHStack(10);
    cardsRow.distribution = UIStackViewDistributionFillEqually;
    cardsRow.alignment = UIStackViewAlignmentFill;

    _enCard = [self buildLangOptionCard:@"EN" title:@"English" subtitle:@"Default · Global" tint:kTintBlue tag:0 checkOut:&_enCheck];
    _viCard = [self buildLangOptionCard:@"VI" title:@"Tiếng Việt" subtitle:@"Vietnamese" tint:kTintRed tag:1 checkOut:&_viCheck];
    [cardsRow addArrangedSubview:_enCard];
    [cardsRow addArrangedSubview:_viCard];
    [st addArrangedSubview:cardsRow];

    _continueBtn = mkIOSButton(@"Continue", @"arrow.right.circle.fill", kTintBlue, UIColor.whiteColor, 15, UIEdgeInsetsMake(12, 16, 12, 16));
    [_continueBtn.heightAnchor constraintEqualToConstant:44.0].active = YES;
    [_continueBtn addTarget:self action:@selector(continueTapped) forControlEvents:UIControlEventTouchUpInside];
    [st addArrangedSubview:_continueBtn];

    [_modalCard addSubview:st];
    pinInsets(st, _modalCard, UIEdgeInsetsMake(20, 20, 20, 20));

    [self refreshSelectionVisuals];
}

-(UIButton *)buildLangOptionCard:(NSString *)code title:(NSString *)title subtitle:(NSString *)sub tint:(UIColor *)tint tag:(NSInteger)tag checkOut:(UIImageView * __strong *)checkOut {
    UIButton *card = [UIButton buttonWithType:UIButtonTypeCustom];
    card.tag = tag;
    card.backgroundColor = kBgCardSubtle;
    card.layer.cornerRadius = 14.0;
    card.layer.cornerCurve = kCACornerCurveContinuous;
    card.layer.borderWidth = 1.5;
    card.layer.borderColor = UIColor.clearColor.CGColor;
    [card addTarget:self action:@selector(langOptionTapped:) forControlEvents:UIControlEventTouchUpInside];

    UIStackView *inner = mkVStack(6);
    inner.userInteractionEnabled = NO;

    UIStackView *top = mkHStack(6);
    UILabel *codeBadge = mkBadgePill(code, [tint colorWithAlphaComponent:0.18], tint, 11.5);
    UIImageView *chk = [[UIImageView alloc] initWithImage:sfIcon(@"checkmark.circle.fill", 18, UIImageSymbolWeightSemibold)];
    chk.tintColor = tint;
    chk.translatesAutoresizingMaskIntoConstraints = NO;
    [top addArrangedSubview:codeBadge];
    [top addArrangedSubview:[UIView new]];
    [top addArrangedSubview:chk];
    [inner addArrangedSubview:top];

    [inner addArrangedSubview:mkLabel(title, 15.5, UIFontWeightSemibold, kInkPrimary)];
    [inner addArrangedSubview:mkLabel(sub, 12, UIFontWeightRegular, kInkSecondary)];

    [card addSubview:inner];
    pinInsets(inner, card, UIEdgeInsetsMake(12, 12, 12, 12));
    if (checkOut) *checkOut = chk;
    return card;
}

-(void)langOptionTapped:(UIButton *)btn {
    _selectedLang = (btn.tag == 1) ? @"vi" : @"en";
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    [UIView animateWithDuration:0.18 animations:^{
        [self refreshSelectionVisuals];
    }];
}

-(void)refreshSelectionVisuals {
    BOOL isVi = [_selectedLang isEqualToString:@"vi"];
    _enCard.layer.borderColor = (!isVi ? kTintBlue : UIColor.clearColor).CGColor;
    _enCard.backgroundColor = !isVi ? [kTintBlue colorWithAlphaComponent:0.11] : kBgCardSubtle;
    _enCheck.alpha = !isVi ? 1.0 : 0.14;

    _viCard.layer.borderColor = (isVi ? kTintRed : UIColor.clearColor).CGColor;
    _viCard.backgroundColor = isVi ? [kTintRed colorWithAlphaComponent:0.11] : kBgCardSubtle;
    _viCheck.alpha = isVi ? 1.0 : 0.14;

    [_continueBtn setTitle:(isVi ? @"Tiếp tục" : @"Continue") forState:UIControlStateNormal];
}

-(void)continueTapped {
    [[[UINotificationFeedbackGenerator alloc] init] notificationOccurred:UINotificationFeedbackTypeSuccess];
    NSString *chosen = _selectedLang ?: @"en";
    sdvSetLauncherLanguage(chosen, YES);
    void (^done)(NSString *) = _onComplete;
    [self dismissViewControllerAnimated:YES completion:^{
        if (done) done(chosen);
    }];
}
@end

// ============================================================================
// v2.0.3 GPU MICRO-ANIMATIONS & COLOR UTILITIES (iOS 14-27+ · ReduceMotion Safe)
// ============================================================================
static inline UIColor *sdvHexToUIColor(NSString *hex, UIColor *fallback) {
    if (![hex isKindOfClass:NSString.class]) return fallback ?: rgb(0x6B4423);
    NSString *s = [[hex stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet] uppercaseString];
    if ([s hasPrefix:@"#"]) s = [s substringFromIndex:1];
    if (s.length != 6) return fallback ?: rgb(0x6B4423);
    unsigned int val = 0;
    NSScanner *sc = [NSScanner scannerWithString:s];
    if (![sc scanHexInt:&val]) return fallback ?: rgb(0x6B4423);
    return rgb((uint32_t)val);
}

static inline BOOL sdvColorIsLight(UIColor *col) {
    if (!col) return NO;
    CGFloat r = 0, g = 0, b = 0, a = 1;
    if (![col getRed:&r green:&g blue:&b alpha:&a]) return NO;
    return (0.299 * r + 0.587 * g + 0.114 * b) > 0.66;
}

@interface SDVShimmerSweepView : UIView
@property(nonatomic, assign) CFTimeInterval sweepDuration;
@end

@implementation SDVShimmerSweepView {
    CAGradientLayer *_sheen;
}
-(instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.userInteractionEnabled = NO;
        self.clipsToBounds = YES;
        _sweepDuration = 2.8;
        _sheen = [CAGradientLayer layer];
        _sheen.colors = @[
            (id)[UIColor colorWithWhite:1.0 alpha:0.0].CGColor,
            (id)[UIColor colorWithWhite:1.0 alpha:0.32].CGColor,
            (id)[UIColor colorWithWhite:1.0 alpha:0.0].CGColor
        ];
        _sheen.locations = @[@(0.0), @(0.5), @(1.0)];
        _sheen.startPoint = CGPointMake(0.0, 0.25);
        _sheen.endPoint = CGPointMake(1.0, 0.75);
        [self.layer addSublayer:_sheen];
    }
    return self;
}
-(void)layoutSubviews {
    [super layoutSubviews];
    CGFloat w = MAX(60.0, self.bounds.size.width);
    CGFloat h = MAX(24.0, self.bounds.size.height);
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _sheen.frame = CGRectMake(-w * 0.85, -h * 0.2, w * 0.75, h * 1.4);
    [CATransaction commit];
    [self updateAnim];
}
-(void)didMoveToWindow {
    [super didMoveToWindow];
    if (self.window) [self updateAnim];
    else [_sheen removeAllAnimations];
}
-(void)updateAnim {
    [_sheen removeAnimationForKey:@"sdvShimmer"];
    if (!self.window || UIAccessibilityIsReduceMotionEnabled() || NSProcessInfo.processInfo.lowPowerModeEnabled) return;
    CGFloat w = MAX(60.0, self.bounds.size.width);
    CAKeyframeAnimation *tx = [CAKeyframeAnimation animationWithKeyPath:@"transform.translation.x"];
    tx.values = @[@(0.0), @(w * 2.25), @(w * 2.25)];
    tx.keyTimes = @[@(0.0), @(0.48), @(1.0)];
    tx.duration = MAX(1.8, _sweepDuration);
    tx.repeatCount = HUGE_VALF;
    tx.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    tx.removedOnCompletion = NO;
    [_sheen addAnimation:tx forKey:@"sdvShimmer"];
}
@end

static void sdvAttachShimmer(UIView *target, CFTimeInterval duration) {
    if (!target) return;
    SDVShimmerSweepView *sv = [SDVShimmerSweepView new];
    sv.sweepDuration = duration;
    [target addSubview:sv];
    pinAll(sv, target, 0);
}

@interface SDVRadarPulseView : UIView
@property(nonatomic, strong) UIColor *ringColor;
@end

@implementation SDVRadarPulseView {
    CAShapeLayer *_r1;
    CAShapeLayer *_r2;
}
-(instancetype)initWithColor:(UIColor *)color {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        self.userInteractionEnabled = NO;
        self.clipsToBounds = NO;
        _ringColor = color ?: kTintTeal;
        _r1 = [CAShapeLayer layer];
        _r1.fillColor = UIColor.clearColor.CGColor;
        _r1.strokeColor = _ringColor.CGColor;
        _r1.lineWidth = 1.6;
        _r1.opacity = 0.0;
        [self.layer addSublayer:_r1];

        _r2 = [CAShapeLayer layer];
        _r2.fillColor = UIColor.clearColor.CGColor;
        _r2.strokeColor = _ringColor.CGColor;
        _r2.lineWidth = 1.4;
        _r2.opacity = 0.0;
        [self.layer addSublayer:_r2];
    }
    return self;
}
-(void)layoutSubviews {
    [super layoutSubviews];
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _r1.frame = self.bounds;
    _r2.frame = self.bounds;
    UIBezierPath *p = [UIBezierPath bezierPathWithRoundedRect:self.bounds cornerRadius:round(self.bounds.size.width * 0.28)];
    _r1.path = p.CGPath;
    _r2.path = p.CGPath;
    [CATransaction commit];
    [self updateAnim];
}
-(void)didMoveToWindow {
    [super didMoveToWindow];
    if (self.window) [self updateAnim];
    else { [_r1 removeAllAnimations]; [_r2 removeAllAnimations]; }
}
-(void)updateAnim {
    [_r1 removeAllAnimations];
    [_r2 removeAllAnimations];
    if (!self.window || UIAccessibilityIsReduceMotionEnabled() || NSProcessInfo.processInfo.lowPowerModeEnabled) return;
    void (^addRing)(CAShapeLayer *, CFTimeInterval) = ^(CAShapeLayer *ly, CFTimeInterval offset) {
        CABasicAnimation *sc = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
        sc.fromValue = @(1.0);
        sc.toValue = @(1.58);
        CABasicAnimation *op = [CABasicAnimation animationWithKeyPath:@"opacity"];
        op.fromValue = @(0.62);
        op.toValue = @(0.0);
        CAAnimationGroup *g = [CAAnimationGroup animation];
        g.animations = @[sc, op];
        g.duration = 2.4;
        g.repeatCount = HUGE_VALF;
        g.beginTime = CACurrentMediaTime() - offset;
        g.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
        g.removedOnCompletion = NO;
        [ly addAnimation:g forKey:@"sdvRadar"];
    };
    addRing(_r1, 0.0);
    addRing(_r2, 1.2);
}
@end

__attribute__((unused)) static void sdvApplyFloatingMotion(UIView *v, CGFloat amplitude, CFTimeInterval duration, CFTimeInterval phase) {
    if (!v || UIAccessibilityIsReduceMotionEnabled() || NSProcessInfo.processInfo.lowPowerModeEnabled) return;
    [v.layer removeAnimationForKey:@"sdvFloatY"];
    CABasicAnimation *ty = [CABasicAnimation animationWithKeyPath:@"transform.translation.y"];
    ty.fromValue = @(-amplitude);
    ty.toValue = @(amplitude);
    ty.duration = MAX(1.4, duration);
    ty.autoreverses = YES;
    ty.repeatCount = HUGE_VALF;
    ty.beginTime = CACurrentMediaTime() - phase;
    ty.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    ty.removedOnCompletion = NO;
    [v.layer addAnimation:ty forKey:@"sdvFloatY"];
}

static UIView *mkLivePulseDot(UIColor *color, CGFloat size, BOOL animate) {
    UIView *dot = [UIView new];
    dot.backgroundColor = color ?: kTintGreen;
    dot.layer.cornerRadius = size * 0.5;
    dot.translatesAutoresizingMaskIntoConstraints = NO;
    [dot.widthAnchor constraintEqualToConstant:size].active = YES;
    [dot.heightAnchor constraintEqualToConstant:size].active = YES;
    if (animate && !UIAccessibilityIsReduceMotionEnabled() && !NSProcessInfo.processInfo.lowPowerModeEnabled) {
        CAKeyframeAnimation *op = [CAKeyframeAnimation animationWithKeyPath:@"opacity"];
        op.values = @[@(1.0), @(0.32), @(1.0)];
        op.duration = 1.6;
        op.repeatCount = HUGE_VALF;
        op.removedOnCompletion = NO;
        [dot.layer addAnimation:op forKey:@"sdvPulseDot"];
    }
    return dot;
}

static void sdvAnimateStaggeredCards(UIStackView *pane) {
    if (!pane || UIAccessibilityIsReduceMotionEnabled()) return;
    NSArray<UIView *> *subs = pane.arrangedSubviews;
    NSUInteger limit = MIN(subs.count, (NSUInteger)8);
    for (NSUInteger i = 0; i < limit; i++) {
        UIView *v = subs[i];
        v.alpha = 0.0;
        v.transform = CGAffineTransformMakeTranslation(0, 8.0);
        [UIView animateWithDuration:0.22
                              delay:(NSTimeInterval)i * 0.022
             usingSpringWithDamping:0.88
              initialSpringVelocity:0.35
                            options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionCurveEaseOut
                         animations:^{
                             v.alpha = 1.0;
                             v.transform = CGAffineTransformIdentity;
                         }
                         completion:nil];
    }
}
