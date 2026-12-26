// Generated from resources.arsc by androidmeta.
pub const Format = struct {
    pub const reference: u32 = 0x00000001;
    pub const string: u32 = 0x00000002;
    pub const integer: u32 = 0x00000004;
    pub const boolean: u32 = 0x00000008;
    pub const color: u32 = 0x00000010;
    pub const float: u32 = 0x00000020;
    pub const dimension: u32 = 0x00000040;
    pub const fraction: u32 = 0x00000080;
    pub const @"enum": u32 = 0x00010000;
    pub const flags: u32 = 0x00020000;
    pub const any: u32 = 0x0000ffff;
};

pub const absListViewStyle = struct {
    pub const id: u32 = 0x0101006a;
    pub const format: u32 = 0x00000001;
};

pub const accessibilityDataSensitive = struct {
    pub const id: u32 = 0x01010677;
    pub const format: u32 = 0x00010004;
    pub const auto: u32 = 0x00000000;
    pub const no: u32 = 0x00000002;
    pub const yes: u32 = 0x00000001;
};

pub const accessibilityEventTypes = struct {
    pub const id: u32 = 0x01010380;
    pub const format: u32 = 0x00020000;
    pub const typeAllMask: u32 = 0xffffffff;
    pub const typeAnnouncement: u32 = 0x00004000;
    pub const typeAssistReadingContext: u32 = 0x01000000;
    pub const typeContextClicked: u32 = 0x00800000;
    pub const typeGestureDetectionEnd: u32 = 0x00080000;
    pub const typeGestureDetectionStart: u32 = 0x00040000;
    pub const typeNotificationStateChanged: u32 = 0x00000040;
    pub const typeTouchExplorationGestureEnd: u32 = 0x00000400;
    pub const typeTouchExplorationGestureStart: u32 = 0x00000200;
    pub const typeTouchInteractionEnd: u32 = 0x00200000;
    pub const typeTouchInteractionStart: u32 = 0x00100000;
    pub const typeViewAccessibilityFocusCleared: u32 = 0x00010000;
    pub const typeViewAccessibilityFocused: u32 = 0x00008000;
    pub const typeViewClicked: u32 = 0x00000001;
    pub const typeViewFocused: u32 = 0x00000008;
    pub const typeViewHoverEnter: u32 = 0x00000080;
    pub const typeViewHoverExit: u32 = 0x00000100;
    pub const typeViewLongClicked: u32 = 0x00000002;
    pub const typeViewScrolled: u32 = 0x00001000;
    pub const typeViewSelected: u32 = 0x00000004;
    pub const typeViewTextChanged: u32 = 0x00000010;
    pub const typeViewTextSelectionChanged: u32 = 0x00002000;
    pub const typeViewTextTraversedAtMovementGranularity: u32 = 0x00020000;
    pub const typeWindowContentChanged: u32 = 0x00000800;
    pub const typeWindowStateChanged: u32 = 0x00000020;
    pub const typeWindowsChanged: u32 = 0x00400000;
};

pub const accessibilityFeedbackType = struct {
    pub const id: u32 = 0x01010382;
    pub const format: u32 = 0x00020000;
    pub const feedbackAllMask: u32 = 0xffffffff;
    pub const feedbackAudible: u32 = 0x00000004;
    pub const feedbackGeneric: u32 = 0x00000010;
    pub const feedbackHaptic: u32 = 0x00000002;
    pub const feedbackSpoken: u32 = 0x00000001;
    pub const feedbackVisual: u32 = 0x00000008;
};

pub const accessibilityFlags = struct {
    pub const id: u32 = 0x01010384;
    pub const format: u32 = 0x00020000;
    pub const flagDefault: u32 = 0x00000001;
    pub const flagEnableAccessibilityVolume: u32 = 0x00000080;
    pub const flagIncludeNotImportantViews: u32 = 0x00000002;
    pub const flagInputMethodEditor: u32 = 0x00008000;
    pub const flagReportViewIds: u32 = 0x00000010;
    pub const flagRequestAccessibilityButton: u32 = 0x00000100;
    pub const flagRequestEnhancedWebAccessibility: u32 = 0x00000008;
    pub const flagRequestFilterKeyEvents: u32 = 0x00000020;
    pub const flagRequestFingerprintGestures: u32 = 0x00000200;
    pub const flagRequestMultiFingerGestures: u32 = 0x00001000;
    pub const flagRequestShortcutWarningDialogSpokenFeedback: u32 = 0x00000400;
    pub const flagRequestTouchExplorationMode: u32 = 0x00000004;
    pub const flagRetrieveInteractiveWindows: u32 = 0x00000040;
    pub const flagSendMotionEvents: u32 = 0x00004000;
    pub const flagServiceHandlesDoubleTap: u32 = 0x00000800;
};

pub const accessibilityHeading = struct {
    pub const id: u32 = 0x01010580;
    pub const format: u32 = 0x00000008;
};

pub const accessibilityLiveRegion = struct {
    pub const id: u32 = 0x010103ee;
    pub const format: u32 = 0x00010004;
    pub const assertive: u32 = 0x00000002;
    pub const none: u32 = 0x00000000;
    pub const polite: u32 = 0x00000001;
};

pub const accessibilityPaneTitle = struct {
    pub const id: u32 = 0x0101057c;
    pub const format: u32 = 0x00000002;
};

pub const accessibilityTraversalAfter = struct {
    pub const id: u32 = 0x010104d2;
    pub const format: u32 = 0x00000004;
};

pub const accessibilityTraversalBefore = struct {
    pub const id: u32 = 0x010104d1;
    pub const format: u32 = 0x00000004;
};

pub const accountPreferences = struct {
    pub const id: u32 = 0x0101029f;
    pub const format: u32 = 0x00000001;
};

pub const accountType = struct {
    pub const id: u32 = 0x0101028f;
    pub const format: u32 = 0x00000002;
};

pub const action = struct {
    pub const id: u32 = 0x0101002d;
    pub const format: u32 = 0x00000002;
};

pub const actionBarDivider = struct {
    pub const id: u32 = 0x0101039b;
    pub const format: u32 = 0x00000001;
};

pub const actionBarItemBackground = struct {
    pub const id: u32 = 0x0101039c;
    pub const format: u32 = 0x00000001;
};

pub const actionBarPopupTheme = struct {
    pub const id: u32 = 0x0101048d;
    pub const format: u32 = 0x00000001;
};

pub const actionBarSize = struct {
    pub const id: u32 = 0x010102eb;
    pub const format: u32 = 0x00010040;
    pub const wrap_content: u32 = 0x00000000;
};

pub const actionBarSplitStyle = struct {
    pub const id: u32 = 0x01010388;
    pub const format: u32 = 0x00000001;
};

pub const actionBarStyle = struct {
    pub const id: u32 = 0x010102ce;
    pub const format: u32 = 0x00000001;
};

pub const actionBarTabBarStyle = struct {
    pub const id: u32 = 0x010102f4;
    pub const format: u32 = 0x00000001;
};

pub const actionBarTabStyle = struct {
    pub const id: u32 = 0x010102f3;
    pub const format: u32 = 0x00000001;
};

pub const actionBarTabTextStyle = struct {
    pub const id: u32 = 0x010102f5;
    pub const format: u32 = 0x00000001;
};

pub const actionBarTheme = struct {
    pub const id: u32 = 0x01010431;
    pub const format: u32 = 0x00000001;
};

pub const actionBarWidgetTheme = struct {
    pub const id: u32 = 0x01010397;
    pub const format: u32 = 0x00000001;
};

pub const actionButtonStyle = struct {
    pub const id: u32 = 0x010102d8;
    pub const format: u32 = 0x00000001;
};

pub const actionDropDownStyle = struct {
    pub const id: u32 = 0x010102d7;
    pub const format: u32 = 0x00000001;
};

pub const actionLayout = struct {
    pub const id: u32 = 0x010102fb;
    pub const format: u32 = 0x00000001;
};

pub const actionMenuTextAppearance = struct {
    pub const id: u32 = 0x01010360;
    pub const format: u32 = 0x00000001;
};

pub const actionMenuTextColor = struct {
    pub const id: u32 = 0x01010361;
    pub const format: u32 = 0x00000011;
};

pub const actionModeBackground = struct {
    pub const id: u32 = 0x010102db;
    pub const format: u32 = 0x00000001;
};

pub const actionModeCloseButtonStyle = struct {
    pub const id: u32 = 0x010102f7;
    pub const format: u32 = 0x00000001;
};

pub const actionModeCloseDrawable = struct {
    pub const id: u32 = 0x010102dc;
    pub const format: u32 = 0x00000001;
};

pub const actionModeCopyDrawable = struct {
    pub const id: u32 = 0x01010312;
    pub const format: u32 = 0x00000001;
};

pub const actionModeCutDrawable = struct {
    pub const id: u32 = 0x01010311;
    pub const format: u32 = 0x00000001;
};

pub const actionModeFindDrawable = struct {
    pub const id: u32 = 0x0101047a;
    pub const format: u32 = 0x00000001;
};

pub const actionModePasteDrawable = struct {
    pub const id: u32 = 0x01010313;
    pub const format: u32 = 0x00000001;
};

pub const actionModeSelectAllDrawable = struct {
    pub const id: u32 = 0x0101037e;
    pub const format: u32 = 0x00000001;
};

pub const actionModeShareDrawable = struct {
    pub const id: u32 = 0x01010479;
    pub const format: u32 = 0x00000001;
};

pub const actionModeSplitBackground = struct {
    pub const id: u32 = 0x0101039d;
    pub const format: u32 = 0x00000001;
};

pub const actionModeStyle = struct {
    pub const id: u32 = 0x01010394;
    pub const format: u32 = 0x00000001;
};

pub const actionModeWebSearchDrawable = struct {
    pub const id: u32 = 0x0101047b;
    pub const format: u32 = 0x00000001;
};

pub const actionOverflowButtonStyle = struct {
    pub const id: u32 = 0x010102f6;
    pub const format: u32 = 0x00000001;
};

pub const actionOverflowMenuStyle = struct {
    pub const id: u32 = 0x01010444;
    pub const format: u32 = 0x00000001;
};

pub const actionProviderClass = struct {
    pub const id: u32 = 0x01010389;
    pub const format: u32 = 0x00000002;
};

pub const actionViewClass = struct {
    pub const id: u32 = 0x010102fc;
    pub const format: u32 = 0x00000002;
};

pub const activatedBackgroundIndicator = struct {
    pub const id: u32 = 0x010102fd;
    pub const format: u32 = 0x00000001;
};

pub const activityCloseEnterAnimation = struct {
    pub const id: u32 = 0x010100ba;
    pub const format: u32 = 0x00000001;
};

pub const activityCloseExitAnimation = struct {
    pub const id: u32 = 0x010100bb;
    pub const format: u32 = 0x00000001;
};

pub const activityOpenEnterAnimation = struct {
    pub const id: u32 = 0x010100b8;
    pub const format: u32 = 0x00000001;
};

pub const activityOpenExitAnimation = struct {
    pub const id: u32 = 0x010100b9;
    pub const format: u32 = 0x00000001;
};

pub const adServiceTypes = struct {
    pub const id: u32 = 0x010106a4;
    pub const format: u32 = 0x00000001;
};

pub const addPrintersActivity = struct {
    pub const id: u32 = 0x010103e6;
    pub const format: u32 = 0x00000002;
};

pub const addStatesFromChildren = struct {
    pub const id: u32 = 0x010100f0;
    pub const format: u32 = 0x00000008;
};

pub const adjustViewBounds = struct {
    pub const id: u32 = 0x0101011e;
    pub const format: u32 = 0x00000008;
};

pub const advancedPrintOptionsActivity = struct {
    pub const id: u32 = 0x010103f1;
    pub const format: u32 = 0x00000002;
};

pub const alertDialogIcon = struct {
    pub const id: u32 = 0x01010355;
    pub const format: u32 = 0x00000001;
};

pub const alertDialogStyle = struct {
    pub const id: u32 = 0x0101005d;
    pub const format: u32 = 0x00000001;
};

pub const alertDialogTheme = struct {
    pub const id: u32 = 0x01010309;
    pub const format: u32 = 0x00000001;
};

pub const alignmentMode = struct {
    pub const id: u32 = 0x0101037a;
    pub const format: u32 = 0x00010000;
    pub const alignBounds: u32 = 0x00000000;
    pub const alignMargins: u32 = 0x00000001;
};

pub const allContactsName = struct {
    pub const id: u32 = 0x010102cc;
    pub const format: u32 = 0x00000002;
};

pub const allow = struct {
    pub const id: u32 = 0x0101068e;
    pub const format: u32 = 0x00000008;
};

pub const allowAudioPlaybackCapture = struct {
    pub const id: u32 = 0x01010601;
    pub const format: u32 = 0x00000008;
};

pub const allowBackup = struct {
    pub const id: u32 = 0x01010280;
    pub const format: u32 = 0x00000008;
};

pub const allowClearUserData = struct {
    pub const id: u32 = 0x01010005;
    pub const format: u32 = 0x00000008;
};

pub const allowClickWhenDisabled = struct {
    pub const id: u32 = 0x01010618;
    pub const format: u32 = 0x00000008;
};

pub const allowCrossUidActivitySwitchFromBelow = struct {
    pub const id: u32 = 0x010106a1;
    pub const format: u32 = 0x00000008;
};

pub const allowEmbedded = struct {
    pub const id: u32 = 0x010103f5;
    pub const format: u32 = 0x00000008;
};

pub const allowGameAngleDriver = struct {
    pub const id: u32 = 0x01010658;
    pub const format: u32 = 0x00000008;
};

pub const allowGameDownscaling = struct {
    pub const id: u32 = 0x01010659;
    pub const format: u32 = 0x00000008;
};

pub const allowGameFpsOverride = struct {
    pub const id: u32 = 0x0101065a;
    pub const format: u32 = 0x00000008;
};

pub const allowNativeHeapPointerTagging = struct {
    pub const id: u32 = 0x01010612;
    pub const format: u32 = 0x00000008;
};

pub const allowParallelSyncs = struct {
    pub const id: u32 = 0x01010332;
    pub const format: u32 = 0x00000008;
};

pub const allowSharedIsolatedProcess = struct {
    pub const id: u32 = 0x0101067d;
    pub const format: u32 = 0x00000008;
};

pub const allowSingleTap = struct {
    pub const id: u32 = 0x01010259;
    pub const format: u32 = 0x00000008;
};

pub const allowTaskReparenting = struct {
    pub const id: u32 = 0x01010204;
    pub const format: u32 = 0x00000008;
};

pub const allowUndo = struct {
    pub const id: u32 = 0x010104df;
    pub const format: u32 = 0x00000008;
};

pub const allowUntrustedActivityEmbedding = struct {
    pub const id: u32 = 0x01010669;
    pub const format: u32 = 0x00000008;
};

pub const allowUpdateOwnership = struct {
    pub const id: u32 = 0x01010680;
    pub const format: u32 = 0x00000008;
};

pub const alpha = struct {
    pub const id: u32 = 0x0101031f;
    pub const format: u32 = 0x00000020;
};

pub const alphabeticModifiers = struct {
    pub const id: u32 = 0x0101054e;
    pub const format: u32 = 0x00020000;
    pub const ALT: u32 = 0x00000002;
    pub const CTRL: u32 = 0x00001000;
    pub const FUNCTION: u32 = 0x00000008;
    pub const META: u32 = 0x00010000;
    pub const SHIFT: u32 = 0x00000001;
    pub const SYM: u32 = 0x00000004;
};

pub const alphabeticShortcut = struct {
    pub const id: u32 = 0x010101e3;
    pub const format: u32 = 0x00000002;
};

pub const alwaysDrawnWithCache = struct {
    pub const id: u32 = 0x010100ef;
    pub const format: u32 = 0x00000008;
};

pub const alwaysRetainTaskState = struct {
    pub const id: u32 = 0x01010203;
    pub const format: u32 = 0x00000008;
};

pub const amPmBackgroundColor = struct {
    pub const id: u32 = 0x010104a5;
    pub const format: u32 = 0x00000010;
};

pub const amPmTextColor = struct {
    pub const id: u32 = 0x010104a4;
    pub const format: u32 = 0x00000010;
};

pub const ambientShadowAlpha = struct {
    pub const id: u32 = 0x010104be;
    pub const format: u32 = 0x00000020;
};

pub const angle = struct {
    pub const id: u32 = 0x010101a0;
    pub const format: u32 = 0x00000020;
};

pub const animateFirstView = struct {
    pub const id: u32 = 0x010102d5;
    pub const format: u32 = 0x00000008;
};

pub const animateLayoutChanges = struct {
    pub const id: u32 = 0x010102f2;
    pub const format: u32 = 0x00000008;
};

pub const animateOnClick = struct {
    pub const id: u32 = 0x0101025c;
    pub const format: u32 = 0x00000008;
};

pub const animatedImageDrawable = struct {
    pub const id: u32 = 0x0101060a;
    pub const format: u32 = 0x00000001;
};

pub const animation = struct {
    pub const id: u32 = 0x010101cd;
    pub const format: u32 = 0x00000001;
};

pub const animationCache = struct {
    pub const id: u32 = 0x010100ed;
    pub const format: u32 = 0x00000008;
};

pub const animationDuration = struct {
    pub const id: u32 = 0x01010112;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const animationOrder = struct {
    pub const id: u32 = 0x010101ce;
    pub const format: u32 = 0x00010000;
    pub const normal: u32 = 0x00000000;
    pub const random: u32 = 0x00000002;
    pub const reverse: u32 = 0x00000001;
};

pub const animationResolution = struct {
    pub const id: u32 = 0x0101031a;
    pub const format: u32 = 0x00000004;
};

pub const antialias = struct {
    pub const id: u32 = 0x0101011a;
    pub const format: u32 = 0x00000008;
};

pub const anyDensity = struct {
    pub const id: u32 = 0x0101026c;
    pub const format: u32 = 0x00000008;
};

pub const apduServiceBanner = struct {
    pub const id: u32 = 0x010103ed;
    pub const format: u32 = 0x00000001;
};

pub const apiKey = struct {
    pub const id: u32 = 0x01010211;
    pub const format: u32 = 0x00000002;
};

pub const appCategory = struct {
    pub const id: u32 = 0x01010545;
    pub const format: u32 = 0x00010000;
    pub const accessibility: u32 = 0x00000008;
    pub const audio: u32 = 0x00000001;
    pub const game: u32 = 0x00000000;
    pub const image: u32 = 0x00000003;
    pub const maps: u32 = 0x00000006;
    pub const news: u32 = 0x00000005;
    pub const productivity: u32 = 0x00000007;
    pub const social: u32 = 0x00000004;
    pub const video: u32 = 0x00000002;
};

pub const appComponentFactory = struct {
    pub const id: u32 = 0x0101057a;
    pub const format: u32 = 0x00000002;
};

pub const attributionTags = struct {
    pub const id: u32 = 0x01010642;
    pub const format: u32 = 0x00000002;
};

pub const attributionsAreUserVisible = struct {
    pub const id: u32 = 0x0101064b;
    pub const format: u32 = 0x00000008;
};

pub const author = struct {
    pub const id: u32 = 0x010102b4;
    pub const format: u32 = 0x00000001;
};

pub const authorities = struct {
    pub const id: u32 = 0x01010018;
    pub const format: u32 = 0x00000002;
};

pub const autoAdvanceViewId = struct {
    pub const id: u32 = 0x0101030f;
    pub const format: u32 = 0x00000001;
};

pub const autoCompleteTextViewStyle = struct {
    pub const id: u32 = 0x0101006b;
    pub const format: u32 = 0x00000001;
};

pub const autoHandwritingEnabled = struct {
    pub const id: u32 = 0x0101065e;
    pub const format: u32 = 0x00000008;
};

pub const autoLink = struct {
    pub const id: u32 = 0x010100b0;
    pub const format: u32 = 0x00020000;
    pub const all: u32 = 0x0000000f;
    pub const email: u32 = 0x00000002;
    pub const map: u32 = 0x00000008;
    pub const none: u32 = 0x00000000;
    pub const phone: u32 = 0x00000004;
    pub const web: u32 = 0x00000001;
};

pub const autoMirrored = struct {
    pub const id: u32 = 0x010103ea;
    pub const format: u32 = 0x00000008;
};

pub const autoRemoveFromRecents = struct {
    pub const id: u32 = 0x01010447;
    pub const format: u32 = 0x00000008;
};

pub const autoRevokePermissions = struct {
    pub const id: u32 = 0x01010613;
    pub const format: u32 = 0x00010000;
    pub const allowed: u32 = 0x00000000;
    pub const disallowed: u32 = 0x00000002;
    pub const discouraged: u32 = 0x00000001;
};

pub const autoSizeMaxTextSize = struct {
    pub const id: u32 = 0x01010546;
    pub const format: u32 = 0x00000040;
};

pub const autoSizeMinTextSize = struct {
    pub const id: u32 = 0x01010538;
    pub const format: u32 = 0x00000040;
};

pub const autoSizePresetSizes = struct {
    pub const id: u32 = 0x01010537;
    pub const format: u32 = 0x0000ffff;
};

pub const autoSizeStepGranularity = struct {
    pub const id: u32 = 0x01010536;
    pub const format: u32 = 0x00000040;
};

pub const autoSizeTextType = struct {
    pub const id: u32 = 0x01010535;
    pub const format: u32 = 0x00010000;
    pub const none: u32 = 0x00000000;
    pub const uniform: u32 = 0x00000001;
};

pub const autoStart = struct {
    pub const id: u32 = 0x010102b5;
    pub const format: u32 = 0x00000008;
};

pub const autoText = struct {
    pub const id: u32 = 0x0101016a;
    pub const format: u32 = 0x00000008;
};

pub const autoTransact = struct {
    pub const id: u32 = 0x01010699;
    pub const format: u32 = 0x00000008;
};

pub const autoUrlDetect = struct {
    pub const id: u32 = 0x0101028c;
    pub const format: u32 = 0x00000008;
};

pub const autoVerify = struct {
    pub const id: u32 = 0x010104ee;
    pub const format: u32 = 0x00000008;
};

pub const autofillHints = struct {
    pub const id: u32 = 0x01010556;
    pub const format: u32 = 0x00000003;
};

pub const autofilledHighlight = struct {
    pub const id: u32 = 0x01010568;
    pub const format: u32 = 0x00000001;
};

pub const backdropColor = struct {
    pub const id: u32 = 0x01010672;
    pub const format: u32 = 0x00000010;
};

pub const background = struct {
    pub const id: u32 = 0x010100d4;
    pub const format: u32 = 0x00000011;
};

pub const backgroundDimAmount = struct {
    pub const id: u32 = 0x01010032;
    pub const format: u32 = 0x00000020;
};

pub const backgroundDimEnabled = struct {
    pub const id: u32 = 0x0101021f;
    pub const format: u32 = 0x00000008;
};

pub const backgroundSplit = struct {
    pub const id: u32 = 0x0101038b;
    pub const format: u32 = 0x00000011;
};

pub const backgroundStacked = struct {
    pub const id: u32 = 0x0101038a;
    pub const format: u32 = 0x00000011;
};

pub const backgroundTint = struct {
    pub const id: u32 = 0x0101046b;
    pub const format: u32 = 0x00000010;
};

pub const backgroundTintMode = struct {
    pub const id: u32 = 0x0101046c;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const backupAgent = struct {
    pub const id: u32 = 0x0101027f;
    pub const format: u32 = 0x00000002;
};

pub const backupInForeground = struct {
    pub const id: u32 = 0x0101051a;
    pub const format: u32 = 0x00000008;
};

pub const banner = struct {
    pub const id: u32 = 0x010103f2;
    pub const format: u32 = 0x00000001;
};

pub const baseline = struct {
    pub const id: u32 = 0x0101031c;
    pub const format: u32 = 0x00000040;
};

pub const baselineAlignBottom = struct {
    pub const id: u32 = 0x01010122;
    pub const format: u32 = 0x00000008;
};

pub const baselineAligned = struct {
    pub const id: u32 = 0x01010126;
    pub const format: u32 = 0x00000008;
};

pub const baselineAlignedChildIndex = struct {
    pub const id: u32 = 0x01010127;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const bitmap = struct {
    pub const id: u32 = 0x01010516;
    pub const format: u32 = 0x00000001;
};

pub const borderlessButtonStyle = struct {
    pub const id: u32 = 0x0101032b;
    pub const format: u32 = 0x00000001;
};

pub const bottom = struct {
    pub const id: u32 = 0x010101b0;
    pub const format: u32 = 0x00000040;
};

pub const bottomBright = struct {
    pub const id: u32 = 0x010100cd;
    pub const format: u32 = 0x00000011;
};

pub const bottomDark = struct {
    pub const id: u32 = 0x010100c9;
    pub const format: u32 = 0x00000011;
};

pub const bottomLeftRadius = struct {
    pub const id: u32 = 0x010101ab;
    pub const format: u32 = 0x00000040;
};

pub const bottomMedium = struct {
    pub const id: u32 = 0x010100ce;
    pub const format: u32 = 0x00000011;
};

pub const bottomOffset = struct {
    pub const id: u32 = 0x01010257;
    pub const format: u32 = 0x00000040;
};

pub const bottomRightRadius = struct {
    pub const id: u32 = 0x010101ac;
    pub const format: u32 = 0x00000040;
};

pub const breadCrumbShortTitle = struct {
    pub const id: u32 = 0x01010304;
    pub const format: u32 = 0x00000002;
};

pub const breadCrumbTitle = struct {
    pub const id: u32 = 0x01010303;
    pub const format: u32 = 0x00000002;
};

pub const breakStrategy = struct {
    pub const id: u32 = 0x010104dd;
    pub const format: u32 = 0x00010000;
    pub const balanced: u32 = 0x00000002;
    pub const high_quality: u32 = 0x00000001;
    pub const simple: u32 = 0x00000000;
};

pub const bufferType = struct {
    pub const id: u32 = 0x0101014e;
    pub const format: u32 = 0x00010000;
    pub const editable: u32 = 0x00000002;
    pub const normal: u32 = 0x00000000;
    pub const spannable: u32 = 0x00000001;
};

pub const button = struct {
    pub const id: u32 = 0x01010107;
    pub const format: u32 = 0x00000001;
};

pub const buttonBarButtonStyle = struct {
    pub const id: u32 = 0x0101032f;
    pub const format: u32 = 0x00000001;
};

pub const buttonBarNegativeButtonStyle = struct {
    pub const id: u32 = 0x0101048b;
    pub const format: u32 = 0x00000001;
};

pub const buttonBarNeutralButtonStyle = struct {
    pub const id: u32 = 0x0101048a;
    pub const format: u32 = 0x00000001;
};

pub const buttonBarPositiveButtonStyle = struct {
    pub const id: u32 = 0x01010489;
    pub const format: u32 = 0x00000001;
};

pub const buttonBarStyle = struct {
    pub const id: u32 = 0x0101032e;
    pub const format: u32 = 0x00000001;
};

pub const buttonCornerRadius = struct {
    pub const id: u32 = 0x01010575;
    pub const format: u32 = 0x00000040;
};

pub const buttonGravity = struct {
    pub const id: u32 = 0x010104fe;
    pub const format: u32 = 0x00020000;
    pub const bottom: u32 = 0x00000050;
    pub const top: u32 = 0x00000030;
};

pub const buttonStyle = struct {
    pub const id: u32 = 0x01010048;
    pub const format: u32 = 0x00000001;
};

pub const buttonStyleInset = struct {
    pub const id: u32 = 0x0101004a;
    pub const format: u32 = 0x00000001;
};

pub const buttonStyleSmall = struct {
    pub const id: u32 = 0x01010049;
    pub const format: u32 = 0x00000001;
};

pub const buttonStyleToggle = struct {
    pub const id: u32 = 0x0101004b;
    pub const format: u32 = 0x00000001;
};

pub const buttonTint = struct {
    pub const id: u32 = 0x0101046f;
    pub const format: u32 = 0x00000010;
};

pub const buttonTintMode = struct {
    pub const id: u32 = 0x01010470;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const cacheColorHint = struct {
    pub const id: u32 = 0x01010101;
    pub const format: u32 = 0x00000010;
};

pub const calendarTextColor = struct {
    pub const id: u32 = 0x0101049b;
    pub const format: u32 = 0x00000010;
};

pub const calendarViewShown = struct {
    pub const id: u32 = 0x0101034c;
    pub const format: u32 = 0x00000008;
};

pub const calendarViewStyle = struct {
    pub const id: u32 = 0x0101035d;
    pub const format: u32 = 0x00000001;
};

pub const canControlMagnification = struct {
    pub const id: u32 = 0x01010507;
    pub const format: u32 = 0x00000008;
};

pub const canDisplayOnRemoteDevices = struct {
    pub const id: u32 = 0x01010650;
    pub const format: u32 = 0x00000008;
};

pub const canPauseRecording = struct {
    pub const id: u32 = 0x0101061a;
    pub const format: u32 = 0x00000008;
};

pub const canPerformGestures = struct {
    pub const id: u32 = 0x0101050d;
    pub const format: u32 = 0x00000008;
};

pub const canRecord = struct {
    pub const id: u32 = 0x0101051c;
    pub const format: u32 = 0x00000008;
};

pub const canRequestEnhancedWebAccessibility = struct {
    pub const id: u32 = 0x010103d8;
    pub const format: u32 = 0x00000008;
};

pub const canRequestFilterKeyEvents = struct {
    pub const id: u32 = 0x010103d9;
    pub const format: u32 = 0x00000008;
};

pub const canRequestFingerprintGestures = struct {
    pub const id: u32 = 0x0101054d;
    pub const format: u32 = 0x00000008;
};

pub const canRequestTouchExplorationMode = struct {
    pub const id: u32 = 0x010103d7;
    pub const format: u32 = 0x00000008;
};

pub const canRetrieveWindowContent = struct {
    pub const id: u32 = 0x01010385;
    pub const format: u32 = 0x00000008;
};

pub const canTakeScreenshot = struct {
    pub const id: u32 = 0x0101060f;
    pub const format: u32 = 0x00000008;
};

pub const candidatesTextStyleSpans = struct {
    pub const id: u32 = 0x01010230;
    pub const format: u32 = 0x00000003;
};

pub const cantSaveState = struct {
    pub const id: u32 = 0x0101056e;
    pub const format: u32 = 0x00000008;
};

pub const capability = struct {
    pub const id: u32 = 0x01010687;
    pub const format: u32 = 0x00000002;
};

pub const capitalize = struct {
    pub const id: u32 = 0x01010169;
    pub const format: u32 = 0x00010000;
    pub const characters: u32 = 0x00000003;
    pub const none: u32 = 0x00000000;
    pub const sentences: u32 = 0x00000001;
    pub const words: u32 = 0x00000002;
};

pub const category = struct {
    pub const id: u32 = 0x010103e8;
    pub const format: u32 = 0x00000002;
};

pub const centerBright = struct {
    pub const id: u32 = 0x010100cc;
    pub const format: u32 = 0x00000011;
};

pub const centerColor = struct {
    pub const id: u32 = 0x0101020b;
    pub const format: u32 = 0x00000010;
};

pub const centerDark = struct {
    pub const id: u32 = 0x010100c8;
    pub const format: u32 = 0x00000011;
};

pub const centerMedium = struct {
    pub const id: u32 = 0x010100cf;
    pub const format: u32 = 0x00000011;
};

pub const centerX = struct {
    pub const id: u32 = 0x010101a2;
    pub const format: u32 = 0x000000a0;
};

pub const centerY = struct {
    pub const id: u32 = 0x010101a3;
    pub const format: u32 = 0x000000a0;
};

pub const certDigest = struct {
    pub const id: u32 = 0x01010548;
    pub const format: u32 = 0x00000002;
};

pub const checkBoxPreferenceStyle = struct {
    pub const id: u32 = 0x0101008f;
    pub const format: u32 = 0x00000001;
};

pub const checkMark = struct {
    pub const id: u32 = 0x01010108;
    pub const format: u32 = 0x00000001;
};

pub const checkMarkTint = struct {
    pub const id: u32 = 0x010104a7;
    pub const format: u32 = 0x00000010;
};

pub const checkMarkTintMode = struct {
    pub const id: u32 = 0x010104a8;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const checkable = struct {
    pub const id: u32 = 0x010101e5;
    pub const format: u32 = 0x00000008;
};

pub const checkableBehavior = struct {
    pub const id: u32 = 0x010101e0;
    pub const format: u32 = 0x00010000;
    pub const all: u32 = 0x00000001;
    pub const none: u32 = 0x00000000;
    pub const single: u32 = 0x00000002;
};

pub const checkboxStyle = struct {
    pub const id: u32 = 0x0101006c;
    pub const format: u32 = 0x00000001;
};

pub const checked = struct {
    pub const id: u32 = 0x01010106;
    pub const format: u32 = 0x00000008;
};

pub const checkedButton = struct {
    pub const id: u32 = 0x01010148;
    pub const format: u32 = 0x00000004;
};

pub const checkedTextViewStyle = struct {
    pub const id: u32 = 0x010103c8;
    pub const format: u32 = 0x00000001;
};

pub const childDivider = struct {
    pub const id: u32 = 0x01010111;
    pub const format: u32 = 0x00000011;
};

pub const childIndicator = struct {
    pub const id: u32 = 0x0101010c;
    pub const format: u32 = 0x00000001;
};

pub const childIndicatorEnd = struct {
    pub const id: u32 = 0x010103d4;
    pub const format: u32 = 0x00000040;
};

pub const childIndicatorLeft = struct {
    pub const id: u32 = 0x0101010f;
    pub const format: u32 = 0x00000040;
};

pub const childIndicatorRight = struct {
    pub const id: u32 = 0x01010110;
    pub const format: u32 = 0x00000040;
};

pub const childIndicatorStart = struct {
    pub const id: u32 = 0x010103d3;
    pub const format: u32 = 0x00000040;
};

pub const choiceMode = struct {
    pub const id: u32 = 0x0101012b;
    pub const format: u32 = 0x00010000;
    pub const multipleChoice: u32 = 0x00000002;
    pub const multipleChoiceModal: u32 = 0x00000003;
    pub const none: u32 = 0x00000000;
    pub const singleChoice: u32 = 0x00000001;
};

pub const classLoader = struct {
    pub const id: u32 = 0x0101056b;
    pub const format: u32 = 0x00000002;
};

pub const clearTaskOnLaunch = struct {
    pub const id: u32 = 0x01010015;
    pub const format: u32 = 0x00000008;
};

pub const clickable = struct {
    pub const id: u32 = 0x010100e5;
    pub const format: u32 = 0x00000008;
};

pub const clipChildren = struct {
    pub const id: u32 = 0x010100ea;
    pub const format: u32 = 0x00000008;
};

pub const clipOrientation = struct {
    pub const id: u32 = 0x0101020a;
    pub const format: u32 = 0x00020000;
    pub const horizontal: u32 = 0x00000001;
    pub const vertical: u32 = 0x00000002;
};

pub const clipToOutline = struct {
    pub const id: u32 = 0x01010628;
    pub const format: u32 = 0x00000008;
};

pub const clipToPadding = struct {
    pub const id: u32 = 0x010100eb;
    pub const format: u32 = 0x00000008;
};

pub const closeIcon = struct {
    pub const id: u32 = 0x01010481;
    pub const format: u32 = 0x00000001;
};

pub const codes = struct {
    pub const id: u32 = 0x01010242;
    pub const format: u32 = 0x00000006;
};

pub const collapseColumns = struct {
    pub const id: u32 = 0x0101014b;
    pub const format: u32 = 0x00000002;
};

pub const collapseContentDescription = struct {
    pub const id: u32 = 0x010104d0;
    pub const format: u32 = 0x00000002;
};

pub const collapseIcon = struct {
    pub const id: u32 = 0x010104ff;
    pub const format: u32 = 0x00000001;
};

pub const color = struct {
    pub const id: u32 = 0x010101a5;
    pub const format: u32 = 0x00000010;
};

pub const colorAccent = struct {
    pub const id: u32 = 0x01010435;
    pub const format: u32 = 0x00000010;
};

pub const colorActivatedHighlight = struct {
    pub const id: u32 = 0x01010390;
    pub const format: u32 = 0x00000010;
};

pub const colorBackground = struct {
    pub const id: u32 = 0x01010031;
    pub const format: u32 = 0x00000010;
};

pub const colorBackgroundCacheHint = struct {
    pub const id: u32 = 0x010102ab;
    pub const format: u32 = 0x00000010;
};

pub const colorBackgroundFloating = struct {
    pub const id: u32 = 0x010104e2;
    pub const format: u32 = 0x00000010;
};

pub const colorButtonNormal = struct {
    pub const id: u32 = 0x0101042b;
    pub const format: u32 = 0x00000010;
};

pub const colorControlActivated = struct {
    pub const id: u32 = 0x0101042a;
    pub const format: u32 = 0x00000010;
};

pub const colorControlHighlight = struct {
    pub const id: u32 = 0x0101042c;
    pub const format: u32 = 0x00000010;
};

pub const colorControlNormal = struct {
    pub const id: u32 = 0x01010429;
    pub const format: u32 = 0x00000010;
};

pub const colorEdgeEffect = struct {
    pub const id: u32 = 0x010104ce;
    pub const format: u32 = 0x00000010;
};

pub const colorError = struct {
    pub const id: u32 = 0x01010543;
    pub const format: u32 = 0x00000011;
};

pub const colorFocusedHighlight = struct {
    pub const id: u32 = 0x0101038f;
    pub const format: u32 = 0x00000010;
};

pub const colorForeground = struct {
    pub const id: u32 = 0x01010030;
    pub const format: u32 = 0x00000010;
};

pub const colorForegroundInverse = struct {
    pub const id: u32 = 0x01010206;
    pub const format: u32 = 0x00000010;
};

pub const colorLongPressedHighlight = struct {
    pub const id: u32 = 0x0101038e;
    pub const format: u32 = 0x00000010;
};

pub const colorMode = struct {
    pub const id: u32 = 0x0101054a;
    pub const format: u32 = 0x00010000;
    pub const default: u32 = 0x00000000;
    pub const hdr: u32 = 0x00000002;
    pub const wideColorGamut: u32 = 0x00000001;
};

pub const colorMultiSelectHighlight = struct {
    pub const id: u32 = 0x01010391;
    pub const format: u32 = 0x00000010;
};

pub const colorPressedHighlight = struct {
    pub const id: u32 = 0x0101038d;
    pub const format: u32 = 0x00000010;
};

pub const colorPrimary = struct {
    pub const id: u32 = 0x01010433;
    pub const format: u32 = 0x00000010;
};

pub const colorPrimaryDark = struct {
    pub const id: u32 = 0x01010434;
    pub const format: u32 = 0x00000010;
};

pub const colorSecondary = struct {
    pub const id: u32 = 0x01010530;
    pub const format: u32 = 0x00000010;
};

pub const columnCount = struct {
    pub const id: u32 = 0x01010377;
    pub const format: u32 = 0x00000004;
};

pub const columnDelay = struct {
    pub const id: u32 = 0x010101cf;
    pub const format: u32 = 0x000000a0;
};

pub const columnOrderPreserved = struct {
    pub const id: u32 = 0x01010378;
    pub const format: u32 = 0x00000008;
};

pub const columnWidth = struct {
    pub const id: u32 = 0x01010117;
    pub const format: u32 = 0x00000040;
};

pub const commitIcon = struct {
    pub const id: u32 = 0x01010485;
    pub const format: u32 = 0x00000001;
};

pub const compatibleWidthLimitDp = struct {
    pub const id: u32 = 0x01010365;
    pub const format: u32 = 0x00000004;
};

pub const completionHint = struct {
    pub const id: u32 = 0x01010172;
    pub const format: u32 = 0x00000002;
};

pub const completionHintView = struct {
    pub const id: u32 = 0x01010173;
    pub const format: u32 = 0x00000001;
};

pub const completionThreshold = struct {
    pub const id: u32 = 0x01010174;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 1;
};

pub const configChanges = struct {
    pub const id: u32 = 0x0101001f;
    pub const format: u32 = 0x00020000;
    pub const assetsPaths: u32 = 0x80000000;
    pub const colorMode: u32 = 0x00004000;
    pub const density: u32 = 0x00001000;
    pub const fontScale: u32 = 0x40000000;
    pub const fontWeightAdjustment: u32 = 0x10000000;
    pub const grammaticalGender: u32 = 0x00008000;
    pub const keyboard: u32 = 0x00000010;
    pub const keyboardHidden: u32 = 0x00000020;
    pub const layoutDirection: u32 = 0x00002000;
    pub const locale: u32 = 0x00000004;
    pub const mcc: u32 = 0x00000001;
    pub const mnc: u32 = 0x00000002;
    pub const navigation: u32 = 0x00000040;
    pub const orientation: u32 = 0x00000080;
    pub const resourcesUnused: u32 = 0x08000000;
    pub const screenLayout: u32 = 0x00000100;
    pub const screenSize: u32 = 0x00000400;
    pub const smallestScreenSize: u32 = 0x00000800;
    pub const touchscreen: u32 = 0x00000008;
    pub const uiMode: u32 = 0x00000200;
};

pub const configure = struct {
    pub const id: u32 = 0x0101025d;
    pub const format: u32 = 0x00000002;
};

pub const constantSize = struct {
    pub const id: u32 = 0x01010196;
    pub const format: u32 = 0x00000008;
};

pub const content = struct {
    pub const id: u32 = 0x0101025b;
    pub const format: u32 = 0x00000001;
};

pub const contentAgeHint = struct {
    pub const id: u32 = 0x010104b9;
    pub const format: u32 = 0x00000004;
};

pub const contentAuthority = struct {
    pub const id: u32 = 0x01010290;
    pub const format: u32 = 0x00000002;
};

pub const contentDescription = struct {
    pub const id: u32 = 0x01010273;
    pub const format: u32 = 0x00000002;
};

pub const contentInsetEnd = struct {
    pub const id: u32 = 0x01010454;
    pub const format: u32 = 0x00000040;
};

pub const contentInsetEndWithActions = struct {
    pub const id: u32 = 0x01010523;
    pub const format: u32 = 0x00000040;
};

pub const contentInsetLeft = struct {
    pub const id: u32 = 0x01010455;
    pub const format: u32 = 0x00000040;
};

pub const contentInsetRight = struct {
    pub const id: u32 = 0x01010456;
    pub const format: u32 = 0x00000040;
};

pub const contentInsetStart = struct {
    pub const id: u32 = 0x01010453;
    pub const format: u32 = 0x00000040;
};

pub const contentInsetStartWithNavigation = struct {
    pub const id: u32 = 0x01010522;
    pub const format: u32 = 0x00000040;
};

pub const contentSensitivity = struct {
    pub const id: u32 = 0x0101069e;
    pub const format: u32 = 0x00010000;
    pub const auto: u32 = 0x00000000;
    pub const notSensitive: u32 = 0x00000002;
    pub const sensitive: u32 = 0x00000001;
};

pub const contextClickable = struct {
    pub const id: u32 = 0x010104e7;
    pub const format: u32 = 0x00000008;
};

pub const contextDescription = struct {
    pub const id: u32 = 0x0101052e;
    pub const format: u32 = 0x00000001;
};

pub const contextPopupMenuStyle = struct {
    pub const id: u32 = 0x01010501;
    pub const format: u32 = 0x00000001;
};

pub const contextUri = struct {
    pub const id: u32 = 0x0101052d;
    pub const format: u32 = 0x00000001;
};

pub const controlX1 = struct {
    pub const id: u32 = 0x010103fc;
    pub const format: u32 = 0x00000020;
};

pub const controlX2 = struct {
    pub const id: u32 = 0x010103fe;
    pub const format: u32 = 0x00000020;
};

pub const controlY1 = struct {
    pub const id: u32 = 0x010103fd;
    pub const format: u32 = 0x00000020;
};

pub const controlY2 = struct {
    pub const id: u32 = 0x010103ff;
    pub const format: u32 = 0x00000020;
};

pub const countDown = struct {
    pub const id: u32 = 0x0101051b;
    pub const format: u32 = 0x00000008;
};

pub const country = struct {
    pub const id: u32 = 0x010104ba;
    pub const format: u32 = 0x00000002;
};

pub const cropToPadding = struct {
    pub const id: u32 = 0x01010123;
    pub const format: u32 = 0x00000008;
};

pub const crossProfile = struct {
    pub const id: u32 = 0x0101060e;
    pub const format: u32 = 0x00000008;
};

pub const cursorVisible = struct {
    pub const id: u32 = 0x01010152;
    pub const format: u32 = 0x00000008;
};

pub const customNavigationLayout = struct {
    pub const id: u32 = 0x010102d2;
    pub const format: u32 = 0x00000001;
};

pub const customTokens = struct {
    pub const id: u32 = 0x0101033b;
    pub const format: u32 = 0x00000008;
};

pub const cycles = struct {
    pub const id: u32 = 0x010101d4;
    pub const format: u32 = 0x00000020;
};

pub const dashGap = struct {
    pub const id: u32 = 0x010101a7;
    pub const format: u32 = 0x00000040;
};

pub const dashWidth = struct {
    pub const id: u32 = 0x010101a6;
    pub const format: u32 = 0x00000040;
};

pub const data = struct {
    pub const id: u32 = 0x0101002e;
    pub const format: u32 = 0x00000002;
};

pub const dataExtractionRules = struct {
    pub const id: u32 = 0x0101063e;
    pub const format: u32 = 0x00000001;
};

pub const datePickerDialogTheme = struct {
    pub const id: u32 = 0x010104ac;
    pub const format: u32 = 0x00000001;
};

pub const datePickerMode = struct {
    pub const id: u32 = 0x010104b3;
    pub const format: u32 = 0x00010000;
    pub const calendar: u32 = 0x00000002;
    pub const spinner: u32 = 0x00000001;
};

pub const datePickerStyle = struct {
    pub const id: u32 = 0x0101035c;
    pub const format: u32 = 0x00000001;
};

pub const dateTextAppearance = struct {
    pub const id: u32 = 0x01010349;
    pub const format: u32 = 0x00000001;
};

pub const dayOfWeekBackground = struct {
    pub const id: u32 = 0x01010494;
    pub const format: u32 = 0x00000010;
};

pub const dayOfWeekTextAppearance = struct {
    pub const id: u32 = 0x01010495;
    pub const format: u32 = 0x00000001;
};

pub const debuggable = struct {
    pub const id: u32 = 0x0101000f;
    pub const format: u32 = 0x00000008;
};

pub const defaultFocusHighlightEnabled = struct {
    pub const id: u32 = 0x01010562;
    pub const format: u32 = 0x00000008;
};

pub const defaultHeight = struct {
    pub const id: u32 = 0x010104f5;
    pub const format: u32 = 0x000000c0;
};

pub const defaultLocale = struct {
    pub const id: u32 = 0x01010688;
    pub const format: u32 = 0x00000002;
};

pub const defaultToDeviceProtectedStorage = struct {
    pub const id: u32 = 0x01010504;
    pub const format: u32 = 0x00000008;
};

pub const defaultValue = struct {
    pub const id: u32 = 0x010101ed;
    pub const format: u32 = 0x0000002f;
};

pub const defaultWidth = struct {
    pub const id: u32 = 0x010104f4;
    pub const format: u32 = 0x000000c0;
};

pub const delay = struct {
    pub const id: u32 = 0x010101cc;
    pub const format: u32 = 0x000000a0;
};

pub const dependency = struct {
    pub const id: u32 = 0x010101ec;
    pub const format: u32 = 0x00000002;
};

pub const descendantFocusability = struct {
    pub const id: u32 = 0x010100f1;
    pub const format: u32 = 0x00010000;
    pub const afterDescendants: u32 = 0x00000001;
    pub const beforeDescendants: u32 = 0x00000000;
    pub const blocksDescendants: u32 = 0x00000002;
};

pub const description = struct {
    pub const id: u32 = 0x01010020;
    pub const format: u32 = 0x00000001;
};

pub const detachWallpaper = struct {
    pub const id: u32 = 0x010102a6;
    pub const format: u32 = 0x00000008;
};

pub const detailColumn = struct {
    pub const id: u32 = 0x010102a3;
    pub const format: u32 = 0x00000002;
};

pub const detailSocialSummary = struct {
    pub const id: u32 = 0x010102a4;
    pub const format: u32 = 0x00000008;
};

pub const detailsElementBackground = struct {
    pub const id: u32 = 0x0101034e;
    pub const format: u32 = 0x00000001;
};

pub const dial = struct {
    pub const id: u32 = 0x01010102;
    pub const format: u32 = 0x00000001;
};

pub const dialTint = struct {
    pub const id: u32 = 0x01010636;
    pub const format: u32 = 0x00000010;
};

pub const dialTintMode = struct {
    pub const id: u32 = 0x01010637;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const dialogCornerRadius = struct {
    pub const id: u32 = 0x01010571;
    pub const format: u32 = 0x00000040;
};

pub const dialogIcon = struct {
    pub const id: u32 = 0x010101f4;
    pub const format: u32 = 0x00000001;
};

pub const dialogLayout = struct {
    pub const id: u32 = 0x010101f7;
    pub const format: u32 = 0x00000001;
};

pub const dialogMessage = struct {
    pub const id: u32 = 0x010101f3;
    pub const format: u32 = 0x00000002;
};

pub const dialogPreferenceStyle = struct {
    pub const id: u32 = 0x01010091;
    pub const format: u32 = 0x00000001;
};

pub const dialogPreferredPadding = struct {
    pub const id: u32 = 0x010104d3;
    pub const format: u32 = 0x00000040;
};

pub const dialogTheme = struct {
    pub const id: u32 = 0x01010308;
    pub const format: u32 = 0x00000001;
};

pub const dialogTitle = struct {
    pub const id: u32 = 0x010101f2;
    pub const format: u32 = 0x00000002;
};

pub const digits = struct {
    pub const id: u32 = 0x01010166;
    pub const format: u32 = 0x00000002;
};

pub const directBootAware = struct {
    pub const id: u32 = 0x01010505;
    pub const format: u32 = 0x00000008;
};

pub const direction = struct {
    pub const id: u32 = 0x010101d1;
    pub const format: u32 = 0x00020000;
    pub const bottom_to_top: u32 = 0x00000002;
    pub const left_to_right: u32 = 0x00000000;
    pub const right_to_left: u32 = 0x00000001;
    pub const top_to_bottom: u32 = 0x00000000;
};

pub const directionDescriptions = struct {
    pub const id: u32 = 0x010103a1;
    pub const format: u32 = 0x00000001;
};

pub const directionPriority = struct {
    pub const id: u32 = 0x010101d2;
    pub const format: u32 = 0x00010000;
    pub const column: u32 = 0x00000001;
    pub const none: u32 = 0x00000000;
    pub const row: u32 = 0x00000002;
};

pub const disableDependentsState = struct {
    pub const id: u32 = 0x010101f1;
    pub const format: u32 = 0x00000008;
};

pub const disabledAlpha = struct {
    pub const id: u32 = 0x01010033;
    pub const format: u32 = 0x00000020;
};

pub const displayOptions = struct {
    pub const id: u32 = 0x010102d0;
    pub const format: u32 = 0x00020000;
    pub const disableHome: u32 = 0x00000020;
    pub const homeAsUp: u32 = 0x00000004;
    pub const none: u32 = 0x00000000;
    pub const showCustom: u32 = 0x00000010;
    pub const showHome: u32 = 0x00000002;
    pub const showTitle: u32 = 0x00000008;
    pub const useLogo: u32 = 0x00000001;
};

pub const dither = struct {
    pub const id: u32 = 0x0101011c;
    pub const format: u32 = 0x00000008;
};

pub const divider = struct {
    pub const id: u32 = 0x01010129;
    pub const format: u32 = 0x00000011;
};

pub const dividerHeight = struct {
    pub const id: u32 = 0x0101012a;
    pub const format: u32 = 0x00000040;
};

pub const dividerHorizontal = struct {
    pub const id: u32 = 0x0101032c;
    pub const format: u32 = 0x00000001;
};

pub const dividerPadding = struct {
    pub const id: u32 = 0x0101032a;
    pub const format: u32 = 0x00000040;
};

pub const dividerVertical = struct {
    pub const id: u32 = 0x0101030a;
    pub const format: u32 = 0x00000001;
};

pub const documentLaunchMode = struct {
    pub const id: u32 = 0x01010445;
    pub const format: u32 = 0x00010000;
    pub const always: u32 = 0x00000002;
    pub const intoExisting: u32 = 0x00000001;
    pub const never: u32 = 0x00000003;
    pub const none: u32 = 0x00000000;
};

pub const drawSelectorOnTop = struct {
    pub const id: u32 = 0x010100fc;
    pub const format: u32 = 0x00000008;
};

pub const drawable = struct {
    pub const id: u32 = 0x01010199;
    pub const format: u32 = 0x00000001;
};

pub const drawableBottom = struct {
    pub const id: u32 = 0x0101016e;
    pub const format: u32 = 0x00000011;
};

pub const drawableEnd = struct {
    pub const id: u32 = 0x01010393;
    pub const format: u32 = 0x00000011;
};

pub const drawableLeft = struct {
    pub const id: u32 = 0x0101016f;
    pub const format: u32 = 0x00000011;
};

pub const drawablePadding = struct {
    pub const id: u32 = 0x01010171;
    pub const format: u32 = 0x00000040;
};

pub const drawableRight = struct {
    pub const id: u32 = 0x01010170;
    pub const format: u32 = 0x00000011;
};

pub const drawableStart = struct {
    pub const id: u32 = 0x01010392;
    pub const format: u32 = 0x00000011;
};

pub const drawableTint = struct {
    pub const id: u32 = 0x010104d6;
    pub const format: u32 = 0x00000010;
};

pub const drawableTintMode = struct {
    pub const id: u32 = 0x010104d7;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const drawableTop = struct {
    pub const id: u32 = 0x0101016d;
    pub const format: u32 = 0x00000011;
};

pub const drawingCacheQuality = struct {
    pub const id: u32 = 0x010100e8;
    pub const format: u32 = 0x00010000;
    pub const auto: u32 = 0x00000000;
    pub const high: u32 = 0x00000002;
    pub const low: u32 = 0x00000001;
};

pub const dropDownAnchor = struct {
    pub const id: u32 = 0x01010263;
    pub const format: u32 = 0x00000001;
};

pub const dropDownHeight = struct {
    pub const id: u32 = 0x01010283;
    pub const format: u32 = 0x00010040;
    pub const fill_parent: u32 = 0xffffffff;
    pub const match_parent: u32 = 0xffffffff;
    pub const wrap_content: u32 = 0xfffffffe;
};

pub const dropDownHintAppearance = struct {
    pub const id: u32 = 0x01010088;
    pub const format: u32 = 0x00000001;
};

pub const dropDownHorizontalOffset = struct {
    pub const id: u32 = 0x010102ac;
    pub const format: u32 = 0x00000040;
};

pub const dropDownItemStyle = struct {
    pub const id: u32 = 0x01010086;
    pub const format: u32 = 0x00000001;
};

pub const dropDownListViewStyle = struct {
    pub const id: u32 = 0x0101006d;
    pub const format: u32 = 0x00000001;
};

pub const dropDownSelector = struct {
    pub const id: u32 = 0x01010175;
    pub const format: u32 = 0x00000011;
};

pub const dropDownSpinnerStyle = struct {
    pub const id: u32 = 0x010102d6;
    pub const format: u32 = 0x00000001;
};

pub const dropDownVerticalOffset = struct {
    pub const id: u32 = 0x010102ad;
    pub const format: u32 = 0x00000040;
};

pub const dropDownWidth = struct {
    pub const id: u32 = 0x01010262;
    pub const format: u32 = 0x00010040;
    pub const fill_parent: u32 = 0xffffffff;
    pub const match_parent: u32 = 0xffffffff;
    pub const wrap_content: u32 = 0xfffffffe;
};

pub const duplicateParentState = struct {
    pub const id: u32 = 0x010100e9;
    pub const format: u32 = 0x00000008;
};

pub const duration = struct {
    pub const id: u32 = 0x01010198;
    pub const format: u32 = 0x00000004;
};

pub const editTextBackground = struct {
    pub const id: u32 = 0x01010352;
    pub const format: u32 = 0x00000001;
};

pub const editTextColor = struct {
    pub const id: u32 = 0x01010351;
    pub const format: u32 = 0x00000011;
};

pub const editTextPreferenceStyle = struct {
    pub const id: u32 = 0x01010092;
    pub const format: u32 = 0x00000001;
};

pub const editTextStyle = struct {
    pub const id: u32 = 0x0101006e;
    pub const format: u32 = 0x00000001;
};

pub const editable = struct {
    pub const id: u32 = 0x0101016b;
    pub const format: u32 = 0x00000008;
};

pub const editorExtras = struct {
    pub const id: u32 = 0x01010224;
    pub const format: u32 = 0x00000001;
};

pub const effectColor = struct {
    pub const id: u32 = 0x01010649;
    pub const format: u32 = 0x00000010;
};

pub const elegantTextHeight = struct {
    pub const id: u32 = 0x0101045d;
    pub const format: u32 = 0x00000008;
};

pub const elevation = struct {
    pub const id: u32 = 0x01010440;
    pub const format: u32 = 0x00000040;
};

pub const ellipsize = struct {
    pub const id: u32 = 0x010100ab;
    pub const format: u32 = 0x00010000;
    pub const end: u32 = 0x00000003;
    pub const marquee: u32 = 0x00000004;
    pub const middle: u32 = 0x00000002;
    pub const none: u32 = 0x00000000;
    pub const start: u32 = 0x00000001;
};

pub const ems = struct {
    pub const id: u32 = 0x01010158;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const enableOnBackInvokedCallback = struct {
    pub const id: u32 = 0x0101066c;
    pub const format: u32 = 0x00000008;
};

pub const enableTextStylingShortcuts = struct {
    pub const id: u32 = 0x01010678;
    pub const format: u32 = 0x00000008;
};

pub const enableVrMode = struct {
    pub const id: u32 = 0x01010525;
    pub const format: u32 = 0x00000002;
};

pub const enabled = struct {
    pub const id: u32 = 0x0101000e;
    pub const format: u32 = 0x00000008;
};

pub const end = struct {
    pub const id: u32 = 0x010104dc;
    pub const format: u32 = 0x00000040;
};

pub const endColor = struct {
    pub const id: u32 = 0x0101019e;
    pub const format: u32 = 0x00000010;
};

pub const endX = struct {
    pub const id: u32 = 0x01010512;
    pub const format: u32 = 0x00000020;
};

pub const endY = struct {
    pub const id: u32 = 0x01010513;
    pub const format: u32 = 0x00000020;
};

pub const endYear = struct {
    pub const id: u32 = 0x0101017d;
    pub const format: u32 = 0x00000004;
};

pub const enforceNavigationBarContrast = struct {
    pub const id: u32 = 0x01010605;
    pub const format: u32 = 0x00000008;
};

pub const enforceStatusBarContrast = struct {
    pub const id: u32 = 0x01010604;
    pub const format: u32 = 0x00000008;
};

pub const enterFadeDuration = struct {
    pub const id: u32 = 0x0101030c;
    pub const format: u32 = 0x00000004;
};

pub const entries = struct {
    pub const id: u32 = 0x010100b2;
    pub const format: u32 = 0x00000001;
};

pub const entryValues = struct {
    pub const id: u32 = 0x010101f8;
    pub const format: u32 = 0x00000001;
};

pub const eventsInterceptionEnabled = struct {
    pub const id: u32 = 0x0101027d;
    pub const format: u32 = 0x00000008;
};

pub const excludeClass = struct {
    pub const id: u32 = 0x01010442;
    pub const format: u32 = 0x00000002;
};

pub const excludeFromRecents = struct {
    pub const id: u32 = 0x01010017;
    pub const format: u32 = 0x00000008;
};

pub const excludeId = struct {
    pub const id: u32 = 0x01010441;
    pub const format: u32 = 0x00000001;
};

pub const excludeName = struct {
    pub const id: u32 = 0x0101044e;
    pub const format: u32 = 0x00000002;
};

pub const exitFadeDuration = struct {
    pub const id: u32 = 0x0101030d;
    pub const format: u32 = 0x00000004;
};

pub const expandableListPreferredChildIndicatorLeft = struct {
    pub const id: u32 = 0x01010052;
    pub const format: u32 = 0x00000040;
};

pub const expandableListPreferredChildIndicatorRight = struct {
    pub const id: u32 = 0x01010053;
    pub const format: u32 = 0x00000040;
};

pub const expandableListPreferredChildPaddingLeft = struct {
    pub const id: u32 = 0x0101004f;
    pub const format: u32 = 0x00000040;
};

pub const expandableListPreferredItemIndicatorLeft = struct {
    pub const id: u32 = 0x01010050;
    pub const format: u32 = 0x00000040;
};

pub const expandableListPreferredItemIndicatorRight = struct {
    pub const id: u32 = 0x01010051;
    pub const format: u32 = 0x00000040;
};

pub const expandableListPreferredItemPaddingLeft = struct {
    pub const id: u32 = 0x0101004e;
    pub const format: u32 = 0x00000040;
};

pub const expandableListViewStyle = struct {
    pub const id: u32 = 0x0101006f;
    pub const format: u32 = 0x00000001;
};

pub const expandableListViewWhiteStyle = struct {
    pub const id: u32 = 0x010102b6;
    pub const format: u32 = 0x00000001;
};

pub const exported = struct {
    pub const id: u32 = 0x01010010;
    pub const format: u32 = 0x00000008;
};

pub const externalService = struct {
    pub const id: u32 = 0x0101050e;
    pub const format: u32 = 0x00000008;
};

pub const extraTension = struct {
    pub const id: u32 = 0x0101026b;
    pub const format: u32 = 0x00000020;
};

pub const extractNativeLibs = struct {
    pub const id: u32 = 0x010104ea;
    pub const format: u32 = 0x00000008;
};

pub const factor = struct {
    pub const id: u32 = 0x010101d3;
    pub const format: u32 = 0x00000020;
};

pub const fadeDuration = struct {
    pub const id: u32 = 0x01010278;
    pub const format: u32 = 0x00000004;
};

pub const fadeEnabled = struct {
    pub const id: u32 = 0x0101027e;
    pub const format: u32 = 0x00000008;
};

pub const fadeOffset = struct {
    pub const id: u32 = 0x01010277;
    pub const format: u32 = 0x00000004;
};

pub const fadeScrollbars = struct {
    pub const id: u32 = 0x010102aa;
    pub const format: u32 = 0x00000008;
};

pub const fadingEdge = struct {
    pub const id: u32 = 0x010100df;
    pub const format: u32 = 0x00020000;
    pub const horizontal: u32 = 0x00001000;
    pub const none: u32 = 0x00000000;
    pub const vertical: u32 = 0x00002000;
};

pub const fadingEdgeLength = struct {
    pub const id: u32 = 0x010100e0;
    pub const format: u32 = 0x00000040;
};

pub const fadingMode = struct {
    pub const id: u32 = 0x010103e1;
    pub const format: u32 = 0x00010000;
    pub const fade_in: u32 = 0x00000001;
    pub const fade_in_out: u32 = 0x00000003;
    pub const fade_out: u32 = 0x00000002;
};

pub const fallbackLineSpacing = struct {
    pub const id: u32 = 0x0101057b;
    pub const format: u32 = 0x00000008;
};

pub const fastScrollAlwaysVisible = struct {
    pub const id: u32 = 0x01010335;
    pub const format: u32 = 0x00000008;
};

pub const fastScrollEnabled = struct {
    pub const id: u32 = 0x01010226;
    pub const format: u32 = 0x00000008;
};

pub const fastScrollOverlayPosition = struct {
    pub const id: u32 = 0x0101033a;
    pub const format: u32 = 0x00010000;
    pub const aboveThumb: u32 = 0x00000002;
    pub const atThumb: u32 = 0x00000001;
    pub const floating: u32 = 0x00000000;
};

pub const fastScrollPreviewBackgroundLeft = struct {
    pub const id: u32 = 0x01010337;
    pub const format: u32 = 0x00000001;
};

pub const fastScrollPreviewBackgroundRight = struct {
    pub const id: u32 = 0x01010338;
    pub const format: u32 = 0x00000001;
};

pub const fastScrollStyle = struct {
    pub const id: u32 = 0x010103f7;
    pub const format: u32 = 0x00000001;
};

pub const fastScrollTextColor = struct {
    pub const id: u32 = 0x01010359;
    pub const format: u32 = 0x00000010;
};

pub const fastScrollThumbDrawable = struct {
    pub const id: u32 = 0x01010336;
    pub const format: u32 = 0x00000001;
};

pub const fastScrollTrackDrawable = struct {
    pub const id: u32 = 0x01010339;
    pub const format: u32 = 0x00000001;
};

pub const fillAfter = struct {
    pub const id: u32 = 0x010101bd;
    pub const format: u32 = 0x00000008;
};

pub const fillAlpha = struct {
    pub const id: u32 = 0x010104cc;
    pub const format: u32 = 0x00000020;
};

pub const fillBefore = struct {
    pub const id: u32 = 0x010101bc;
    pub const format: u32 = 0x00000008;
};

pub const fillColor = struct {
    pub const id: u32 = 0x01010404;
    pub const format: u32 = 0x00000010;
};

pub const fillEnabled = struct {
    pub const id: u32 = 0x0101024f;
    pub const format: u32 = 0x00000008;
};

pub const fillType = struct {
    pub const id: u32 = 0x0101051e;
    pub const format: u32 = 0x00010000;
    pub const evenOdd: u32 = 0x00000001;
    pub const nonZero: u32 = 0x00000000;
};

pub const fillViewport = struct {
    pub const id: u32 = 0x0101017a;
    pub const format: u32 = 0x00000008;
};

pub const filter = struct {
    pub const id: u32 = 0x0101011b;
    pub const format: u32 = 0x00000008;
};

pub const filterTouchesWhenObscured = struct {
    pub const id: u32 = 0x010102c4;
    pub const format: u32 = 0x00000008;
};

pub const fingerprintAuthDrawable = struct {
    pub const id: u32 = 0x010104e8;
    pub const format: u32 = 0x00000001;
};

pub const finishOnCloseSystemDialogs = struct {
    pub const id: u32 = 0x010102a7;
    pub const format: u32 = 0x00000008;
};

pub const finishOnTaskLaunch = struct {
    pub const id: u32 = 0x01010014;
    pub const format: u32 = 0x00000008;
};

pub const firstBaselineToTopHeight = struct {
    pub const id: u32 = 0x0101057d;
    pub const format: u32 = 0x00000040;
};

pub const firstDayOfWeek = struct {
    pub const id: u32 = 0x0101033d;
    pub const format: u32 = 0x00000004;
};

pub const fitsSystemWindows = struct {
    pub const id: u32 = 0x010100dd;
    pub const format: u32 = 0x00000008;
};

pub const flipInterval = struct {
    pub const id: u32 = 0x01010179;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const focusable = struct {
    pub const id: u32 = 0x010100da;
    pub const format: u32 = 0x00010008;
    pub const auto: u32 = 0x00000010;
};

pub const focusableInTouchMode = struct {
    pub const id: u32 = 0x010100db;
    pub const format: u32 = 0x00000008;
};

pub const focusedByDefault = struct {
    pub const id: u32 = 0x01010544;
    pub const format: u32 = 0x00000008;
};

pub const focusedMonthDateColor = struct {
    pub const id: u32 = 0x01010343;
    pub const format: u32 = 0x00000011;
};

pub const focusedSearchResultHighlightColor = struct {
    pub const id: u32 = 0x01010683;
    pub const format: u32 = 0x00000010;
};

pub const font = struct {
    pub const id: u32 = 0x01010532;
    pub const format: u32 = 0x00000001;
};

pub const fontFamily = struct {
    pub const id: u32 = 0x010103ac;
    pub const format: u32 = 0x00000002;
};

pub const fontFeatureSettings = struct {
    pub const id: u32 = 0x010104b7;
    pub const format: u32 = 0x00000002;
};

pub const fontProviderAuthority = struct {
    pub const id: u32 = 0x01010550;
    pub const format: u32 = 0x00000002;
};

pub const fontProviderCerts = struct {
    pub const id: u32 = 0x0101055d;
    pub const format: u32 = 0x00000001;
};

pub const fontProviderPackage = struct {
    pub const id: u32 = 0x01010557;
    pub const format: u32 = 0x00000002;
};

pub const fontProviderQuery = struct {
    pub const id: u32 = 0x01010551;
    pub const format: u32 = 0x00000002;
};

pub const fontProviderSystemFontFamily = struct {
    pub const id: u32 = 0x01010622;
    pub const format: u32 = 0x00000002;
};

pub const fontStyle = struct {
    pub const id: u32 = 0x0101053f;
    pub const format: u32 = 0x00010000;
    pub const italic: u32 = 0x00000001;
    pub const normal: u32 = 0x00000000;
};

pub const fontVariationSettings = struct {
    pub const id: u32 = 0x01010570;
    pub const format: u32 = 0x00000002;
};

pub const fontWeight = struct {
    pub const id: u32 = 0x01010533;
    pub const format: u32 = 0x00000004;
};

pub const footerDividersEnabled = struct {
    pub const id: u32 = 0x0101022f;
    pub const format: u32 = 0x00000008;
};

pub const forceDarkAllowed = struct {
    pub const id: u32 = 0x0101058c;
    pub const format: u32 = 0x00000008;
};

pub const forceHasOverlappingRendering = struct {
    pub const id: u32 = 0x01010521;
    pub const format: u32 = 0x00000008;
};

pub const forceQueryable = struct {
    pub const id: u32 = 0x01010608;
    pub const format: u32 = 0x00000008;
};

pub const forceUriPermissions = struct {
    pub const id: u32 = 0x0101059f;
    pub const format: u32 = 0x00000008;
};

pub const foreground = struct {
    pub const id: u32 = 0x01010109;
    pub const format: u32 = 0x00000011;
};

pub const foregroundGravity = struct {
    pub const id: u32 = 0x01010200;
    pub const format: u32 = 0x00020000;
    pub const bottom: u32 = 0x00000050;
    pub const center: u32 = 0x00000011;
    pub const center_horizontal: u32 = 0x00000001;
    pub const center_vertical: u32 = 0x00000010;
    pub const clip_horizontal: u32 = 0x00000008;
    pub const clip_vertical: u32 = 0x00000080;
    pub const fill: u32 = 0x00000077;
    pub const fill_horizontal: u32 = 0x00000007;
    pub const fill_vertical: u32 = 0x00000070;
    pub const left: u32 = 0x00000003;
    pub const right: u32 = 0x00000005;
    pub const top: u32 = 0x00000030;
};

pub const foregroundServiceType = struct {
    pub const id: u32 = 0x01010599;
    pub const format: u32 = 0x00020000;
    pub const camera: u32 = 0x00000040;
    pub const connectedDevice: u32 = 0x00000010;
    pub const dataSync: u32 = 0x00000001;
    pub const health: u32 = 0x00000100;
    pub const location: u32 = 0x00000008;
    pub const mediaPlayback: u32 = 0x00000002;
    pub const mediaProcessing: u32 = 0x00002000;
    pub const mediaProjection: u32 = 0x00000020;
    pub const microphone: u32 = 0x00000080;
    pub const phoneCall: u32 = 0x00000004;
    pub const remoteMessaging: u32 = 0x00000200;
    pub const shortService: u32 = 0x00000800;
    pub const specialUse: u32 = 0x40000000;
    pub const systemExempted: u32 = 0x00000400;
};

pub const foregroundTint = struct {
    pub const id: u32 = 0x0101046d;
    pub const format: u32 = 0x00000010;
};

pub const foregroundTintMode = struct {
    pub const id: u32 = 0x0101046e;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const format = struct {
    pub const id: u32 = 0x01010105;
    pub const format: u32 = 0x00000002;
};

pub const format12Hour = struct {
    pub const id: u32 = 0x010103ca;
    pub const format: u32 = 0x00000002;
};

pub const format24Hour = struct {
    pub const id: u32 = 0x010103cb;
    pub const format: u32 = 0x00000002;
};

pub const fraction = struct {
    pub const id: u32 = 0x010104d8;
    pub const format: u32 = 0x00000020;
};

pub const fragment = struct {
    pub const id: u32 = 0x010102e3;
    pub const format: u32 = 0x00000002;
};

pub const fragmentAdvancedPattern = struct {
    pub const id: u32 = 0x01010696;
    pub const format: u32 = 0x00000002;
};

pub const fragmentAllowEnterTransitionOverlap = struct {
    pub const id: u32 = 0x010104c8;
    pub const format: u32 = 0x00000001;
};

pub const fragmentAllowReturnTransitionOverlap = struct {
    pub const id: u32 = 0x010104c9;
    pub const format: u32 = 0x00000001;
};

pub const fragmentCloseEnterAnimation = struct {
    pub const id: u32 = 0x010102e7;
    pub const format: u32 = 0x00000001;
};

pub const fragmentCloseExitAnimation = struct {
    pub const id: u32 = 0x010102e8;
    pub const format: u32 = 0x00000001;
};

pub const fragmentEnterTransition = struct {
    pub const id: u32 = 0x010104c3;
    pub const format: u32 = 0x00000001;
};

pub const fragmentExitTransition = struct {
    pub const id: u32 = 0x010104c2;
    pub const format: u32 = 0x00000001;
};

pub const fragmentFadeEnterAnimation = struct {
    pub const id: u32 = 0x010102e9;
    pub const format: u32 = 0x00000001;
};

pub const fragmentFadeExitAnimation = struct {
    pub const id: u32 = 0x010102ea;
    pub const format: u32 = 0x00000001;
};

pub const fragmentOpenEnterAnimation = struct {
    pub const id: u32 = 0x010102e5;
    pub const format: u32 = 0x00000001;
};

pub const fragmentOpenExitAnimation = struct {
    pub const id: u32 = 0x010102e6;
    pub const format: u32 = 0x00000001;
};

pub const fragmentPattern = struct {
    pub const id: u32 = 0x01010695;
    pub const format: u32 = 0x00000002;
};

pub const fragmentPrefix = struct {
    pub const id: u32 = 0x01010694;
    pub const format: u32 = 0x00000002;
};

pub const fragmentReenterTransition = struct {
    pub const id: u32 = 0x010104c7;
    pub const format: u32 = 0x00000001;
};

pub const fragmentReturnTransition = struct {
    pub const id: u32 = 0x010104c5;
    pub const format: u32 = 0x00000001;
};

pub const fragmentSharedElementEnterTransition = struct {
    pub const id: u32 = 0x010104c4;
    pub const format: u32 = 0x00000001;
};

pub const fragmentSharedElementReturnTransition = struct {
    pub const id: u32 = 0x010104c6;
    pub const format: u32 = 0x00000001;
};

pub const fragmentSuffix = struct {
    pub const id: u32 = 0x01010697;
    pub const format: u32 = 0x00000002;
};

pub const freezesText = struct {
    pub const id: u32 = 0x0101016c;
    pub const format: u32 = 0x00000008;
};

pub const fromAlpha = struct {
    pub const id: u32 = 0x010101ca;
    pub const format: u32 = 0x00000020;
};

pub const fromDegrees = struct {
    pub const id: u32 = 0x010101b3;
    pub const format: u32 = 0x00000020;
};

pub const fromExtendBottom = struct {
    pub const id: u32 = 0x01010662;
    pub const format: u32 = 0x000000e0;
};

pub const fromExtendLeft = struct {
    pub const id: u32 = 0x0101065f;
    pub const format: u32 = 0x000000e0;
};

pub const fromExtendRight = struct {
    pub const id: u32 = 0x01010661;
    pub const format: u32 = 0x000000e0;
};

pub const fromExtendTop = struct {
    pub const id: u32 = 0x01010660;
    pub const format: u32 = 0x000000e0;
};

pub const fromId = struct {
    pub const id: u32 = 0x0101044a;
    pub const format: u32 = 0x00000001;
};

pub const fromScene = struct {
    pub const id: u32 = 0x010103dd;
    pub const format: u32 = 0x00000001;
};

pub const fromXDelta = struct {
    pub const id: u32 = 0x010101c6;
    pub const format: u32 = 0x000000e0;
};

pub const fromXScale = struct {
    pub const id: u32 = 0x010101c2;
    pub const format: u32 = 0x000000e0;
};

pub const fromYDelta = struct {
    pub const id: u32 = 0x010101c8;
    pub const format: u32 = 0x000000e0;
};

pub const fromYScale = struct {
    pub const id: u32 = 0x010101c4;
    pub const format: u32 = 0x000000e0;
};

pub const fullBackupContent = struct {
    pub const id: u32 = 0x010104eb;
    pub const format: u32 = 0x00000009;
};

pub const fullBackupOnly = struct {
    pub const id: u32 = 0x01010473;
    pub const format: u32 = 0x00000008;
};

pub const fullBright = struct {
    pub const id: u32 = 0x010100ca;
    pub const format: u32 = 0x00000011;
};

pub const fullDark = struct {
    pub const id: u32 = 0x010100c6;
    pub const format: u32 = 0x00000011;
};

pub const functionalTest = struct {
    pub const id: u32 = 0x01010023;
    pub const format: u32 = 0x00000008;
};

pub const galleryItemBackground = struct {
    pub const id: u32 = 0x0101004c;
    pub const format: u32 = 0x00000001;
};

pub const galleryStyle = struct {
    pub const id: u32 = 0x01010070;
    pub const format: u32 = 0x00000001;
};

pub const gestureColor = struct {
    pub const id: u32 = 0x01010275;
    pub const format: u32 = 0x00000010;
};

pub const gestureStrokeAngleThreshold = struct {
    pub const id: u32 = 0x0101027c;
    pub const format: u32 = 0x00000020;
};

pub const gestureStrokeLengthThreshold = struct {
    pub const id: u32 = 0x0101027a;
    pub const format: u32 = 0x00000020;
};

pub const gestureStrokeSquarenessThreshold = struct {
    pub const id: u32 = 0x0101027b;
    pub const format: u32 = 0x00000020;
};

pub const gestureStrokeType = struct {
    pub const id: u32 = 0x01010279;
    pub const format: u32 = 0x00010000;
    pub const multiple: u32 = 0x00000001;
    pub const single: u32 = 0x00000000;
};

pub const gestureStrokeWidth = struct {
    pub const id: u32 = 0x01010274;
    pub const format: u32 = 0x00000020;
};

pub const glEsVersion = struct {
    pub const id: u32 = 0x01010281;
    pub const format: u32 = 0x00000004;
};

pub const goIcon = struct {
    pub const id: u32 = 0x01010482;
    pub const format: u32 = 0x00000001;
};

pub const gradientRadius = struct {
    pub const id: u32 = 0x010101a4;
    pub const format: u32 = 0x000000e0;
};

pub const grantUriPermissions = struct {
    pub const id: u32 = 0x0101001b;
    pub const format: u32 = 0x00000008;
};

pub const gravity = struct {
    pub const id: u32 = 0x010100af;
    pub const format: u32 = 0x00020000;
    pub const bottom: u32 = 0x00000050;
    pub const center: u32 = 0x00000011;
    pub const center_horizontal: u32 = 0x00000001;
    pub const center_vertical: u32 = 0x00000010;
    pub const clip_horizontal: u32 = 0x00000008;
    pub const clip_vertical: u32 = 0x00000080;
    pub const end: u32 = 0x00800005;
    pub const fill: u32 = 0x00000077;
    pub const fill_horizontal: u32 = 0x00000007;
    pub const fill_vertical: u32 = 0x00000070;
    pub const left: u32 = 0x00000003;
    pub const right: u32 = 0x00000005;
    pub const start: u32 = 0x00800003;
    pub const top: u32 = 0x00000030;
};

pub const gridViewStyle = struct {
    pub const id: u32 = 0x01010071;
    pub const format: u32 = 0x00000001;
};

pub const groupIndicator = struct {
    pub const id: u32 = 0x0101010b;
    pub const format: u32 = 0x00000001;
};

pub const gwpAsanMode = struct {
    pub const id: u32 = 0x01010616;
    pub const format: u32 = 0x00010000;
    pub const always: u32 = 0x00000001;
    pub const default: u32 = 0xffffffff;
    pub const never: u32 = 0x00000000;
};

pub const hand_hour = struct {
    pub const id: u32 = 0x01010103;
    pub const format: u32 = 0x00000001;
};

pub const hand_hourTint = struct {
    pub const id: u32 = 0x01010638;
    pub const format: u32 = 0x00000010;
};

pub const hand_hourTintMode = struct {
    pub const id: u32 = 0x01010639;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const hand_minute = struct {
    pub const id: u32 = 0x01010104;
    pub const format: u32 = 0x00000001;
};

pub const hand_minuteTint = struct {
    pub const id: u32 = 0x0101063a;
    pub const format: u32 = 0x00000010;
};

pub const hand_minuteTintMode = struct {
    pub const id: u32 = 0x0101063b;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const hand_second = struct {
    pub const id: u32 = 0x01010623;
    pub const format: u32 = 0x00000001;
};

pub const hand_secondTint = struct {
    pub const id: u32 = 0x0101063c;
    pub const format: u32 = 0x00000010;
};

pub const hand_secondTintMode = struct {
    pub const id: u32 = 0x0101063d;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const handle = struct {
    pub const id: u32 = 0x0101025a;
    pub const format: u32 = 0x00000001;
};

pub const handleProfiling = struct {
    pub const id: u32 = 0x01010022;
    pub const format: u32 = 0x00000008;
};

pub const handwritingBoundsOffsetBottom = struct {
    pub const id: u32 = 0x01010676;
    pub const format: u32 = 0x00000040;
};

pub const handwritingBoundsOffsetLeft = struct {
    pub const id: u32 = 0x01010673;
    pub const format: u32 = 0x00000040;
};

pub const handwritingBoundsOffsetRight = struct {
    pub const id: u32 = 0x01010675;
    pub const format: u32 = 0x00000040;
};

pub const handwritingBoundsOffsetTop = struct {
    pub const id: u32 = 0x01010674;
    pub const format: u32 = 0x00000040;
};

pub const hapticFeedbackEnabled = struct {
    pub const id: u32 = 0x0101025e;
    pub const format: u32 = 0x00000008;
};

pub const hardwareAccelerated = struct {
    pub const id: u32 = 0x010102d3;
    pub const format: u32 = 0x00000008;
};

pub const hasCode = struct {
    pub const id: u32 = 0x0101000c;
    pub const format: u32 = 0x00000008;
};

pub const hasFragileUserData = struct {
    pub const id: u32 = 0x0101059a;
    pub const format: u32 = 0x00000008;
};

pub const headerAmPmTextAppearance = struct {
    pub const id: u32 = 0x010104a0;
    pub const format: u32 = 0x00000001;
};

pub const headerBackground = struct {
    pub const id: u32 = 0x0101012f;
    pub const format: u32 = 0x00000011;
};

pub const headerDayOfMonthTextAppearance = struct {
    pub const id: u32 = 0x01010497;
    pub const format: u32 = 0x00000001;
};

pub const headerDividersEnabled = struct {
    pub const id: u32 = 0x0101022e;
    pub const format: u32 = 0x00000008;
};

pub const headerMonthTextAppearance = struct {
    pub const id: u32 = 0x01010496;
    pub const format: u32 = 0x00000001;
};

pub const headerTimeTextAppearance = struct {
    pub const id: u32 = 0x0101049f;
    pub const format: u32 = 0x00000001;
};

pub const headerYearTextAppearance = struct {
    pub const id: u32 = 0x01010498;
    pub const format: u32 = 0x00000001;
};

pub const height = struct {
    pub const id: u32 = 0x01010155;
    pub const format: u32 = 0x00000040;
};

pub const hideOnContentScroll = struct {
    pub const id: u32 = 0x01010443;
    pub const format: u32 = 0x00000008;
};

pub const hint = struct {
    pub const id: u32 = 0x01010150;
    pub const format: u32 = 0x00000002;
};

pub const homeAsUpIndicator = struct {
    pub const id: u32 = 0x0101030b;
    pub const format: u32 = 0x00000001;
};

pub const homeLayout = struct {
    pub const id: u32 = 0x0101031d;
    pub const format: u32 = 0x00000001;
};

pub const horizontalDivider = struct {
    pub const id: u32 = 0x0101012d;
    pub const format: u32 = 0x00000001;
};

pub const horizontalGap = struct {
    pub const id: u32 = 0x0101023f;
    pub const format: u32 = 0x000000c0;
};

pub const horizontalScrollViewStyle = struct {
    pub const id: u32 = 0x01010353;
    pub const format: u32 = 0x00000001;
};

pub const horizontalSpacing = struct {
    pub const id: u32 = 0x01010114;
    pub const format: u32 = 0x00000040;
};

pub const host = struct {
    pub const id: u32 = 0x01010028;
    pub const format: u32 = 0x00000002;
};

pub const hotSpotX = struct {
    pub const id: u32 = 0x01010517;
    pub const format: u32 = 0x00000040;
};

pub const hotSpotY = struct {
    pub const id: u32 = 0x01010518;
    pub const format: u32 = 0x00000040;
};

pub const htmlDescription = struct {
    pub const id: u32 = 0x0101060b;
    pub const format: u32 = 0x00000001;
};

pub const hyphenationFrequency = struct {
    pub const id: u32 = 0x010104de;
    pub const format: u32 = 0x00010000;
    pub const full: u32 = 0x00000002;
    pub const fullFast: u32 = 0x00000004;
    pub const none: u32 = 0x00000000;
    pub const normal: u32 = 0x00000001;
    pub const normalFast: u32 = 0x00000003;
};

pub const icon = struct {
    pub const id: u32 = 0x01010002;
    pub const format: u32 = 0x00000001;
};

pub const iconPreview = struct {
    pub const id: u32 = 0x01010249;
    pub const format: u32 = 0x00000001;
};

pub const iconSpaceReserved = struct {
    pub const id: u32 = 0x01010561;
    pub const format: u32 = 0x00000008;
};

pub const iconTint = struct {
    pub const id: u32 = 0x0101055e;
    pub const format: u32 = 0x00000010;
};

pub const iconTintMode = struct {
    pub const id: u32 = 0x0101055f;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const iconifiedByDefault = struct {
    pub const id: u32 = 0x010102fa;
    pub const format: u32 = 0x00000008;
};

pub const id = struct {
    pub const id: u32 = 0x010100d0;
    pub const format: u32 = 0x00000001;
};

pub const identifier = struct {
    pub const id: u32 = 0x01010606;
    pub const format: u32 = 0x00000002;
};

pub const ignoreGravity = struct {
    pub const id: u32 = 0x010101ff;
    pub const format: u32 = 0x00000001;
};

pub const imageButtonStyle = struct {
    pub const id: u32 = 0x01010072;
    pub const format: u32 = 0x00000001;
};

pub const imageWellStyle = struct {
    pub const id: u32 = 0x01010073;
    pub const format: u32 = 0x00000001;
};

pub const imeActionId = struct {
    pub const id: u32 = 0x01010266;
    pub const format: u32 = 0x00000004;
};

pub const imeActionLabel = struct {
    pub const id: u32 = 0x01010265;
    pub const format: u32 = 0x00000002;
};

pub const imeExtractEnterAnimation = struct {
    pub const id: u32 = 0x01010268;
    pub const format: u32 = 0x00000001;
};

pub const imeExtractExitAnimation = struct {
    pub const id: u32 = 0x01010269;
    pub const format: u32 = 0x00000001;
};

pub const imeFullscreenBackground = struct {
    pub const id: u32 = 0x0101022c;
    pub const format: u32 = 0x00000011;
};

pub const imeOptions = struct {
    pub const id: u32 = 0x01010264;
    pub const format: u32 = 0x00020000;
    pub const actionDone: u32 = 0x00000006;
    pub const actionGo: u32 = 0x00000002;
    pub const actionNext: u32 = 0x00000005;
    pub const actionNone: u32 = 0x00000001;
    pub const actionPrevious: u32 = 0x00000007;
    pub const actionSearch: u32 = 0x00000003;
    pub const actionSend: u32 = 0x00000004;
    pub const actionUnspecified: u32 = 0x00000000;
    pub const flagForceAscii: u32 = 0x80000000;
    pub const flagNavigateNext: u32 = 0x08000000;
    pub const flagNavigatePrevious: u32 = 0x04000000;
    pub const flagNoAccessoryAction: u32 = 0x20000000;
    pub const flagNoEnterAction: u32 = 0x40000000;
    pub const flagNoExtractUi: u32 = 0x10000000;
    pub const flagNoFullscreen: u32 = 0x02000000;
    pub const flagNoPersonalizedLearning: u32 = 0x01000000;
    pub const normal: u32 = 0x00000000;
};

pub const imeSubtypeExtraValue = struct {
    pub const id: u32 = 0x010102ee;
    pub const format: u32 = 0x00000002;
};

pub const imeSubtypeLocale = struct {
    pub const id: u32 = 0x010102ec;
    pub const format: u32 = 0x00000002;
};

pub const imeSubtypeMode = struct {
    pub const id: u32 = 0x010102ed;
    pub const format: u32 = 0x00000002;
};

pub const immersive = struct {
    pub const id: u32 = 0x010102c0;
    pub const format: u32 = 0x00000008;
};

pub const importantForAccessibility = struct {
    pub const id: u32 = 0x010103aa;
    pub const format: u32 = 0x00010004;
    pub const auto: u32 = 0x00000000;
    pub const no: u32 = 0x00000002;
    pub const noHideDescendants: u32 = 0x00000004;
    pub const yes: u32 = 0x00000001;
};

pub const importantForAutofill = struct {
    pub const id: u32 = 0x01010558;
    pub const format: u32 = 0x00020000;
    pub const auto: u32 = 0x00000000;
    pub const no: u32 = 0x00000002;
    pub const noExcludeDescendants: u32 = 0x00000008;
    pub const yes: u32 = 0x00000001;
    pub const yesExcludeDescendants: u32 = 0x00000004;
};

pub const importantForContentCapture = struct {
    pub const id: u32 = 0x01010607;
    pub const format: u32 = 0x00020000;
    pub const auto: u32 = 0x00000000;
    pub const no: u32 = 0x00000002;
    pub const noExcludeDescendants: u32 = 0x00000008;
    pub const yes: u32 = 0x00000001;
    pub const yesExcludeDescendants: u32 = 0x00000004;
};

pub const inAnimation = struct {
    pub const id: u32 = 0x01010177;
    pub const format: u32 = 0x00000001;
};

pub const includeFontPadding = struct {
    pub const id: u32 = 0x0101015f;
    pub const format: u32 = 0x00000008;
};

pub const includeInGlobalSearch = struct {
    pub const id: u32 = 0x0101026e;
    pub const format: u32 = 0x00000008;
};

pub const indeterminate = struct {
    pub const id: u32 = 0x01010139;
    pub const format: u32 = 0x00000008;
};

pub const indeterminateBehavior = struct {
    pub const id: u32 = 0x0101013e;
    pub const format: u32 = 0x00010000;
    pub const cycle: u32 = 0x00000002;
    pub const repeat: u32 = 0x00000001;
};

pub const indeterminateDrawable = struct {
    pub const id: u32 = 0x0101013b;
    pub const format: u32 = 0x00000001;
};

pub const indeterminateDuration = struct {
    pub const id: u32 = 0x0101013d;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 1;
};

pub const indeterminateOnly = struct {
    pub const id: u32 = 0x0101013a;
    pub const format: u32 = 0x00000008;
};

pub const indeterminateProgressStyle = struct {
    pub const id: u32 = 0x01010318;
    pub const format: u32 = 0x00000001;
};

pub const indeterminateTint = struct {
    pub const id: u32 = 0x01010469;
    pub const format: u32 = 0x00000010;
};

pub const indeterminateTintMode = struct {
    pub const id: u32 = 0x0101046a;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const indicatorEnd = struct {
    pub const id: u32 = 0x010103d2;
    pub const format: u32 = 0x00000040;
};

pub const indicatorLeft = struct {
    pub const id: u32 = 0x0101010d;
    pub const format: u32 = 0x00000040;
};

pub const indicatorRight = struct {
    pub const id: u32 = 0x0101010e;
    pub const format: u32 = 0x00000040;
};

pub const indicatorStart = struct {
    pub const id: u32 = 0x010103d1;
    pub const format: u32 = 0x00000040;
};

pub const inflatedId = struct {
    pub const id: u32 = 0x010100f3;
    pub const format: u32 = 0x00000001;
};

pub const inheritShowWhenLocked = struct {
    pub const id: u32 = 0x0101059c;
    pub const format: u32 = 0x00000008;
};

pub const initOrder = struct {
    pub const id: u32 = 0x0101001a;
    pub const format: u32 = 0x00000004;
};

pub const initialKeyguardLayout = struct {
    pub const id: u32 = 0x010103c2;
    pub const format: u32 = 0x00000001;
};

pub const initialLayout = struct {
    pub const id: u32 = 0x01010251;
    pub const format: u32 = 0x00000001;
};

pub const innerRadius = struct {
    pub const id: u32 = 0x0101025f;
    pub const format: u32 = 0x00000040;
};

pub const innerRadiusRatio = struct {
    pub const id: u32 = 0x0101019b;
    pub const format: u32 = 0x00000020;
};

pub const inputMethod = struct {
    pub const id: u32 = 0x01010168;
    pub const format: u32 = 0x00000002;
};

pub const inputType = struct {
    pub const id: u32 = 0x01010220;
    pub const format: u32 = 0x00020000;
    pub const date: u32 = 0x00000014;
    pub const datetime: u32 = 0x00000004;
    pub const none: u32 = 0x00000000;
    pub const number: u32 = 0x00000002;
    pub const numberDecimal: u32 = 0x00002002;
    pub const numberPassword: u32 = 0x00000012;
    pub const numberSigned: u32 = 0x00001002;
    pub const phone: u32 = 0x00000003;
    pub const text: u32 = 0x00000001;
    pub const textAutoComplete: u32 = 0x00010001;
    pub const textAutoCorrect: u32 = 0x00008001;
    pub const textCapCharacters: u32 = 0x00001001;
    pub const textCapSentences: u32 = 0x00004001;
    pub const textCapWords: u32 = 0x00002001;
    pub const textEmailAddress: u32 = 0x00000021;
    pub const textEmailSubject: u32 = 0x00000031;
    pub const textEnableTextConversionSuggestions: u32 = 0x00100001;
    pub const textFilter: u32 = 0x000000b1;
    pub const textImeMultiLine: u32 = 0x00040001;
    pub const textLongMessage: u32 = 0x00000051;
    pub const textMultiLine: u32 = 0x00020001;
    pub const textNoSuggestions: u32 = 0x00080001;
    pub const textPassword: u32 = 0x00000081;
    pub const textPersonName: u32 = 0x00000061;
    pub const textPhonetic: u32 = 0x000000c1;
    pub const textPostalAddress: u32 = 0x00000071;
    pub const textShortMessage: u32 = 0x00000041;
    pub const textUri: u32 = 0x00000011;
    pub const textVisiblePassword: u32 = 0x00000091;
    pub const textWebEditText: u32 = 0x000000a1;
    pub const textWebEmailAddress: u32 = 0x000000d1;
    pub const textWebPassword: u32 = 0x000000e1;
    pub const time: u32 = 0x00000024;
};

pub const inset = struct {
    pub const id: u32 = 0x010104b5;
    pub const format: u32 = 0x000000c0;
};

pub const insetBottom = struct {
    pub const id: u32 = 0x010101ba;
    pub const format: u32 = 0x000000c0;
};

pub const insetLeft = struct {
    pub const id: u32 = 0x010101b7;
    pub const format: u32 = 0x000000c0;
};

pub const insetRight = struct {
    pub const id: u32 = 0x010101b8;
    pub const format: u32 = 0x000000c0;
};

pub const insetTop = struct {
    pub const id: u32 = 0x010101b9;
    pub const format: u32 = 0x000000c0;
};

pub const installLocation = struct {
    pub const id: u32 = 0x010102b7;
    pub const format: u32 = 0x00010000;
    pub const auto: u32 = 0x00000000;
    pub const internalOnly: u32 = 0x00000001;
    pub const preferExternal: u32 = 0x00000002;
};

pub const intentMatchingFlags = struct {
    pub const id: u32 = 0x010106a9;
    pub const format: u32 = 0x00020000;
    pub const allowNullAction: u32 = 0x00000004;
    pub const enforceIntentFilter: u32 = 0x00000002;
    pub const none: u32 = 0x00000001;
};

pub const interactiveUiTimeout = struct {
    pub const id: u32 = 0x01010595;
    pub const format: u32 = 0x00000004;
};

pub const interpolator = struct {
    pub const id: u32 = 0x01010141;
    pub const format: u32 = 0x00000001;
};

pub const intro = struct {
    pub const id: u32 = 0x0101066b;
    pub const format: u32 = 0x00000001;
};

pub const isAccessibilityTool = struct {
    pub const id: u32 = 0x01010641;
    pub const format: u32 = 0x00000008;
};

pub const isAlwaysSyncable = struct {
    pub const id: u32 = 0x01010333;
    pub const format: u32 = 0x00000008;
};

pub const isAsciiCapable = struct {
    pub const id: u32 = 0x010103e9;
    pub const format: u32 = 0x00000008;
};

pub const isAuxiliary = struct {
    pub const id: u32 = 0x0101037f;
    pub const format: u32 = 0x00000008;
};

pub const isCredential = struct {
    pub const id: u32 = 0x01010681;
    pub const format: u32 = 0x00000008;
};

pub const isDefault = struct {
    pub const id: u32 = 0x01010221;
    pub const format: u32 = 0x00000008;
};

pub const isFeatureSplit = struct {
    pub const id: u32 = 0x0101055b;
    pub const format: u32 = 0x00000008;
};

pub const isGame = struct {
    pub const id: u32 = 0x010103f4;
    pub const format: u32 = 0x00000008;
};

pub const isIndicator = struct {
    pub const id: u32 = 0x01010147;
    pub const format: u32 = 0x00000008;
};

pub const isLightTheme = struct {
    pub const id: u32 = 0x01010590;
    pub const format: u32 = 0x00000008;
};

pub const isModifier = struct {
    pub const id: u32 = 0x01010246;
    pub const format: u32 = 0x00000008;
};

pub const isRepeatable = struct {
    pub const id: u32 = 0x01010248;
    pub const format: u32 = 0x00000008;
};

pub const isScrollContainer = struct {
    pub const id: u32 = 0x0101024e;
    pub const format: u32 = 0x00000008;
};

pub const isSplitRequired = struct {
    pub const id: u32 = 0x01010591;
    pub const format: u32 = 0x00000008;
};

pub const isStatic = struct {
    pub const id: u32 = 0x0101055a;
    pub const format: u32 = 0x00000008;
};

pub const isSticky = struct {
    pub const id: u32 = 0x01010247;
    pub const format: u32 = 0x00000008;
};

pub const isolatedProcess = struct {
    pub const id: u32 = 0x010103a9;
    pub const format: u32 = 0x00000008;
};

pub const isolatedSplits = struct {
    pub const id: u32 = 0x0101054b;
    pub const format: u32 = 0x00000008;
};

pub const itemBackground = struct {
    pub const id: u32 = 0x01010130;
    pub const format: u32 = 0x00000011;
};

pub const itemIconDisabledAlpha = struct {
    pub const id: u32 = 0x01010131;
    pub const format: u32 = 0x00000020;
};

pub const itemPadding = struct {
    pub const id: u32 = 0x0101032d;
    pub const format: u32 = 0x00000040;
};

pub const itemTextAppearance = struct {
    pub const id: u32 = 0x0101012c;
    pub const format: u32 = 0x00000001;
};

pub const justificationMode = struct {
    pub const id: u32 = 0x01010567;
    pub const format: u32 = 0x00010000;
    pub const inter_character: u32 = 0x00000002;
    pub const inter_word: u32 = 0x00000001;
    pub const none: u32 = 0x00000000;
};

pub const keepScreenOn = struct {
    pub const id: u32 = 0x01010216;
    pub const format: u32 = 0x00000008;
};

pub const key = struct {
    pub const id: u32 = 0x010101e8;
    pub const format: u32 = 0x00000002;
};

pub const keyBackground = struct {
    pub const id: u32 = 0x01010233;
    pub const format: u32 = 0x00000001;
};

pub const keyEdgeFlags = struct {
    pub const id: u32 = 0x01010245;
    pub const format: u32 = 0x00020000;
    pub const left: u32 = 0x00000001;
    pub const right: u32 = 0x00000002;
};

pub const keyHeight = struct {
    pub const id: u32 = 0x0101023e;
    pub const format: u32 = 0x000000c0;
};

pub const keyIcon = struct {
    pub const id: u32 = 0x0101024c;
    pub const format: u32 = 0x00000001;
};

pub const keyLabel = struct {
    pub const id: u32 = 0x0101024b;
    pub const format: u32 = 0x00000002;
};

pub const keyOutputText = struct {
    pub const id: u32 = 0x0101024a;
    pub const format: u32 = 0x00000002;
};

pub const keyPreviewHeight = struct {
    pub const id: u32 = 0x01010239;
    pub const format: u32 = 0x00000040;
};

pub const keyPreviewLayout = struct {
    pub const id: u32 = 0x01010237;
    pub const format: u32 = 0x00000001;
};

pub const keyPreviewOffset = struct {
    pub const id: u32 = 0x01010238;
    pub const format: u32 = 0x00000040;
};

pub const keySet = struct {
    pub const id: u32 = 0x010103db;
    pub const format: u32 = 0x0000ffff;
};

pub const keyTextColor = struct {
    pub const id: u32 = 0x01010236;
    pub const format: u32 = 0x00000010;
};

pub const keyTextSize = struct {
    pub const id: u32 = 0x01010234;
    pub const format: u32 = 0x00000040;
};

pub const keyWidth = struct {
    pub const id: u32 = 0x0101023d;
    pub const format: u32 = 0x000000c0;
};

pub const keyboardLayout = struct {
    pub const id: u32 = 0x010103ab;
    pub const format: u32 = 0x00000001;
};

pub const keyboardLayoutType = struct {
    pub const id: u32 = 0x0101067f;
    pub const format: u32 = 0x00010000;
    pub const azerty: u32 = 0x00000003;
    pub const colemak: u32 = 0x00000005;
    pub const dvorak: u32 = 0x00000004;
    pub const extended: u32 = 0x00000009;
    pub const qwerty: u32 = 0x00000001;
    pub const qwertz: u32 = 0x00000002;
    pub const turkish_f: u32 = 0x00000008;
    pub const turkish_q: u32 = 0x00000007;
    pub const workman: u32 = 0x00000006;
};

pub const keyboardLocale = struct {
    pub const id: u32 = 0x0101067e;
    pub const format: u32 = 0x00000002;
};

pub const keyboardMode = struct {
    pub const id: u32 = 0x0101024d;
    pub const format: u32 = 0x00000001;
};

pub const keyboardNavigationCluster = struct {
    pub const id: u32 = 0x01010540;
    pub const format: u32 = 0x00000008;
};

pub const keycode = struct {
    pub const id: u32 = 0x010100c5;
    pub const format: u32 = 0x00010000;
    pub const KEYCODE_0: u32 = 0x00000007;
    pub const KEYCODE_1: u32 = 0x00000008;
    pub const KEYCODE_11: u32 = 0x000000e3;
    pub const KEYCODE_12: u32 = 0x000000e4;
    pub const KEYCODE_2: u32 = 0x00000009;
    pub const KEYCODE_3: u32 = 0x0000000a;
    pub const KEYCODE_3D_MODE: u32 = 0x000000ce;
    pub const KEYCODE_4: u32 = 0x0000000b;
    pub const KEYCODE_5: u32 = 0x0000000c;
    pub const KEYCODE_6: u32 = 0x0000000d;
    pub const KEYCODE_7: u32 = 0x0000000e;
    pub const KEYCODE_8: u32 = 0x0000000f;
    pub const KEYCODE_9: u32 = 0x00000010;
    pub const KEYCODE_A: u32 = 0x0000001d;
    pub const KEYCODE_ALL_APPS: u32 = 0x0000011c;
    pub const KEYCODE_ALT_LEFT: u32 = 0x00000039;
    pub const KEYCODE_ALT_RIGHT: u32 = 0x0000003a;
    pub const KEYCODE_APOSTROPHE: u32 = 0x0000004b;
    pub const KEYCODE_APP_SWITCH: u32 = 0x000000bb;
    pub const KEYCODE_ASSIST: u32 = 0x000000db;
    pub const KEYCODE_AT: u32 = 0x0000004d;
    pub const KEYCODE_AVR_INPUT: u32 = 0x000000b6;
    pub const KEYCODE_AVR_POWER: u32 = 0x000000b5;
    pub const KEYCODE_B: u32 = 0x0000001e;
    pub const KEYCODE_BACK: u32 = 0x00000004;
    pub const KEYCODE_BACKSLASH: u32 = 0x00000049;
    pub const KEYCODE_BOOKMARK: u32 = 0x000000ae;
    pub const KEYCODE_BREAK: u32 = 0x00000079;
    pub const KEYCODE_BRIGHTNESS_DOWN: u32 = 0x000000dc;
    pub const KEYCODE_BRIGHTNESS_UP: u32 = 0x000000dd;
    pub const KEYCODE_BUTTON_1: u32 = 0x000000bc;
    pub const KEYCODE_BUTTON_10: u32 = 0x000000c5;
    pub const KEYCODE_BUTTON_11: u32 = 0x000000c6;
    pub const KEYCODE_BUTTON_12: u32 = 0x000000c7;
    pub const KEYCODE_BUTTON_13: u32 = 0x000000c8;
    pub const KEYCODE_BUTTON_14: u32 = 0x000000c9;
    pub const KEYCODE_BUTTON_15: u32 = 0x000000ca;
    pub const KEYCODE_BUTTON_16: u32 = 0x000000cb;
    pub const KEYCODE_BUTTON_2: u32 = 0x000000bd;
    pub const KEYCODE_BUTTON_3: u32 = 0x000000be;
    pub const KEYCODE_BUTTON_4: u32 = 0x000000bf;
    pub const KEYCODE_BUTTON_5: u32 = 0x000000c0;
    pub const KEYCODE_BUTTON_6: u32 = 0x000000c1;
    pub const KEYCODE_BUTTON_7: u32 = 0x000000c2;
    pub const KEYCODE_BUTTON_8: u32 = 0x000000c3;
    pub const KEYCODE_BUTTON_9: u32 = 0x000000c4;
    pub const KEYCODE_BUTTON_A: u32 = 0x00000060;
    pub const KEYCODE_BUTTON_B: u32 = 0x00000061;
    pub const KEYCODE_BUTTON_C: u32 = 0x00000062;
    pub const KEYCODE_BUTTON_L1: u32 = 0x00000066;
    pub const KEYCODE_BUTTON_L2: u32 = 0x00000068;
    pub const KEYCODE_BUTTON_MODE: u32 = 0x0000006e;
    pub const KEYCODE_BUTTON_R1: u32 = 0x00000067;
    pub const KEYCODE_BUTTON_R2: u32 = 0x00000069;
    pub const KEYCODE_BUTTON_SELECT: u32 = 0x0000006d;
    pub const KEYCODE_BUTTON_START: u32 = 0x0000006c;
    pub const KEYCODE_BUTTON_THUMBL: u32 = 0x0000006a;
    pub const KEYCODE_BUTTON_THUMBR: u32 = 0x0000006b;
    pub const KEYCODE_BUTTON_X: u32 = 0x00000063;
    pub const KEYCODE_BUTTON_Y: u32 = 0x00000064;
    pub const KEYCODE_BUTTON_Z: u32 = 0x00000065;
    pub const KEYCODE_C: u32 = 0x0000001f;
    pub const KEYCODE_CALCULATOR: u32 = 0x000000d2;
    pub const KEYCODE_CALENDAR: u32 = 0x000000d0;
    pub const KEYCODE_CALL: u32 = 0x00000005;
    pub const KEYCODE_CAMERA: u32 = 0x0000001b;
    pub const KEYCODE_CAPS_LOCK: u32 = 0x00000073;
    pub const KEYCODE_CAPTIONS: u32 = 0x000000af;
    pub const KEYCODE_CHANNEL_DOWN: u32 = 0x000000a7;
    pub const KEYCODE_CHANNEL_UP: u32 = 0x000000a6;
    pub const KEYCODE_CLEAR: u32 = 0x0000001c;
    pub const KEYCODE_COMMA: u32 = 0x00000037;
    pub const KEYCODE_CONTACTS: u32 = 0x000000cf;
    pub const KEYCODE_COPY: u32 = 0x00000116;
    pub const KEYCODE_CTRL_LEFT: u32 = 0x00000071;
    pub const KEYCODE_CTRL_RIGHT: u32 = 0x00000072;
    pub const KEYCODE_CUT: u32 = 0x00000115;
    pub const KEYCODE_D: u32 = 0x00000020;
    pub const KEYCODE_DEL: u32 = 0x00000043;
    pub const KEYCODE_DEMO_APP_1: u32 = 0x0000012d;
    pub const KEYCODE_DEMO_APP_2: u32 = 0x0000012e;
    pub const KEYCODE_DEMO_APP_3: u32 = 0x0000012f;
    pub const KEYCODE_DEMO_APP_4: u32 = 0x00000130;
    pub const KEYCODE_DPAD_CENTER: u32 = 0x00000017;
    pub const KEYCODE_DPAD_DOWN: u32 = 0x00000014;
    pub const KEYCODE_DPAD_DOWN_LEFT: u32 = 0x0000010d;
    pub const KEYCODE_DPAD_DOWN_RIGHT: u32 = 0x0000010f;
    pub const KEYCODE_DPAD_LEFT: u32 = 0x00000015;
    pub const KEYCODE_DPAD_RIGHT: u32 = 0x00000016;
    pub const KEYCODE_DPAD_UP: u32 = 0x00000013;
    pub const KEYCODE_DPAD_UP_LEFT: u32 = 0x0000010c;
    pub const KEYCODE_DPAD_UP_RIGHT: u32 = 0x0000010e;
    pub const KEYCODE_DVR: u32 = 0x000000ad;
    pub const KEYCODE_E: u32 = 0x00000021;
    pub const KEYCODE_EISU: u32 = 0x000000d4;
    pub const KEYCODE_EMOJI_PICKER: u32 = 0x0000013d;
    pub const KEYCODE_ENDCALL: u32 = 0x00000006;
    pub const KEYCODE_ENTER: u32 = 0x00000042;
    pub const KEYCODE_ENVELOPE: u32 = 0x00000041;
    pub const KEYCODE_EQUALS: u32 = 0x00000046;
    pub const KEYCODE_ESCAPE: u32 = 0x0000006f;
    pub const KEYCODE_EXPLORER: u32 = 0x00000040;
    pub const KEYCODE_F: u32 = 0x00000022;
    pub const KEYCODE_F1: u32 = 0x00000083;
    pub const KEYCODE_F10: u32 = 0x0000008c;
    pub const KEYCODE_F11: u32 = 0x0000008d;
    pub const KEYCODE_F12: u32 = 0x0000008e;
    pub const KEYCODE_F2: u32 = 0x00000084;
    pub const KEYCODE_F3: u32 = 0x00000085;
    pub const KEYCODE_F4: u32 = 0x00000086;
    pub const KEYCODE_F5: u32 = 0x00000087;
    pub const KEYCODE_F6: u32 = 0x00000088;
    pub const KEYCODE_F7: u32 = 0x00000089;
    pub const KEYCODE_F8: u32 = 0x0000008a;
    pub const KEYCODE_F9: u32 = 0x0000008b;
    pub const KEYCODE_FEATURED_APP_1: u32 = 0x00000129;
    pub const KEYCODE_FEATURED_APP_2: u32 = 0x0000012a;
    pub const KEYCODE_FEATURED_APP_3: u32 = 0x0000012b;
    pub const KEYCODE_FEATURED_APP_4: u32 = 0x0000012c;
    pub const KEYCODE_FOCUS: u32 = 0x00000050;
    pub const KEYCODE_FORWARD: u32 = 0x0000007d;
    pub const KEYCODE_FORWARD_DEL: u32 = 0x00000070;
    pub const KEYCODE_FUNCTION: u32 = 0x00000077;
    pub const KEYCODE_G: u32 = 0x00000023;
    pub const KEYCODE_GRAVE: u32 = 0x00000044;
    pub const KEYCODE_GUIDE: u32 = 0x000000ac;
    pub const KEYCODE_H: u32 = 0x00000024;
    pub const KEYCODE_HEADSETHOOK: u32 = 0x0000004f;
    pub const KEYCODE_HELP: u32 = 0x00000103;
    pub const KEYCODE_HENKAN: u32 = 0x000000d6;
    pub const KEYCODE_HOME: u32 = 0x00000003;
    pub const KEYCODE_I: u32 = 0x00000025;
    pub const KEYCODE_INFO: u32 = 0x000000a5;
    pub const KEYCODE_INSERT: u32 = 0x0000007c;
    pub const KEYCODE_J: u32 = 0x00000026;
    pub const KEYCODE_K: u32 = 0x00000027;
    pub const KEYCODE_KANA: u32 = 0x000000da;
    pub const KEYCODE_KATAKANA_HIRAGANA: u32 = 0x000000d7;
    pub const KEYCODE_KEYBOARD_BACKLIGHT_DOWN: u32 = 0x00000131;
    pub const KEYCODE_KEYBOARD_BACKLIGHT_TOGGLE: u32 = 0x00000133;
    pub const KEYCODE_KEYBOARD_BACKLIGHT_UP: u32 = 0x00000132;
    pub const KEYCODE_L: u32 = 0x00000028;
    pub const KEYCODE_LANGUAGE_SWITCH: u32 = 0x000000cc;
    pub const KEYCODE_LAST_CHANNEL: u32 = 0x000000e5;
    pub const KEYCODE_LEFT_BRACKET: u32 = 0x00000047;
    pub const KEYCODE_M: u32 = 0x00000029;
    pub const KEYCODE_MACRO_1: u32 = 0x00000139;
    pub const KEYCODE_MACRO_2: u32 = 0x0000013a;
    pub const KEYCODE_MACRO_3: u32 = 0x0000013b;
    pub const KEYCODE_MACRO_4: u32 = 0x0000013c;
    pub const KEYCODE_MANNER_MODE: u32 = 0x000000cd;
    pub const KEYCODE_MEDIA_AUDIO_TRACK: u32 = 0x000000de;
    pub const KEYCODE_MEDIA_CLOSE: u32 = 0x00000080;
    pub const KEYCODE_MEDIA_EJECT: u32 = 0x00000081;
    pub const KEYCODE_MEDIA_FAST_FORWARD: u32 = 0x0000005a;
    pub const KEYCODE_MEDIA_NEXT: u32 = 0x00000057;
    pub const KEYCODE_MEDIA_PAUSE: u32 = 0x0000007f;
    pub const KEYCODE_MEDIA_PLAY: u32 = 0x0000007e;
    pub const KEYCODE_MEDIA_PLAY_PAUSE: u32 = 0x00000055;
    pub const KEYCODE_MEDIA_PREVIOUS: u32 = 0x00000058;
    pub const KEYCODE_MEDIA_RECORD: u32 = 0x00000082;
    pub const KEYCODE_MEDIA_REWIND: u32 = 0x00000059;
    pub const KEYCODE_MEDIA_SKIP_BACKWARD: u32 = 0x00000111;
    pub const KEYCODE_MEDIA_SKIP_FORWARD: u32 = 0x00000110;
    pub const KEYCODE_MEDIA_SLEEP: u32 = 0x000000df;
    pub const KEYCODE_MEDIA_STEP_BACKWARD: u32 = 0x00000113;
    pub const KEYCODE_MEDIA_STEP_FORWARD: u32 = 0x00000112;
    pub const KEYCODE_MEDIA_STOP: u32 = 0x00000056;
    pub const KEYCODE_MEDIA_TOP_MENU: u32 = 0x000000e2;
    pub const KEYCODE_MEDIA_WAKEUP: u32 = 0x000000e0;
    pub const KEYCODE_MENU: u32 = 0x00000052;
    pub const KEYCODE_META_LEFT: u32 = 0x00000075;
    pub const KEYCODE_META_RIGHT: u32 = 0x00000076;
    pub const KEYCODE_MINUS: u32 = 0x00000045;
    pub const KEYCODE_MOVE_END: u32 = 0x0000007b;
    pub const KEYCODE_MOVE_HOME: u32 = 0x0000007a;
    pub const KEYCODE_MUHENKAN: u32 = 0x000000d5;
    pub const KEYCODE_MUSIC: u32 = 0x000000d1;
    pub const KEYCODE_MUTE: u32 = 0x0000005b;
    pub const KEYCODE_N: u32 = 0x0000002a;
    pub const KEYCODE_NAVIGATE_IN: u32 = 0x00000106;
    pub const KEYCODE_NAVIGATE_NEXT: u32 = 0x00000105;
    pub const KEYCODE_NAVIGATE_OUT: u32 = 0x00000107;
    pub const KEYCODE_NAVIGATE_PREVIOUS: u32 = 0x00000104;
    pub const KEYCODE_NOTIFICATION: u32 = 0x00000053;
    pub const KEYCODE_NUM: u32 = 0x0000004e;
    pub const KEYCODE_NUMPAD_0: u32 = 0x00000090;
    pub const KEYCODE_NUMPAD_1: u32 = 0x00000091;
    pub const KEYCODE_NUMPAD_2: u32 = 0x00000092;
    pub const KEYCODE_NUMPAD_3: u32 = 0x00000093;
    pub const KEYCODE_NUMPAD_4: u32 = 0x00000094;
    pub const KEYCODE_NUMPAD_5: u32 = 0x00000095;
    pub const KEYCODE_NUMPAD_6: u32 = 0x00000096;
    pub const KEYCODE_NUMPAD_7: u32 = 0x00000097;
    pub const KEYCODE_NUMPAD_8: u32 = 0x00000098;
    pub const KEYCODE_NUMPAD_9: u32 = 0x00000099;
    pub const KEYCODE_NUMPAD_ADD: u32 = 0x0000009d;
    pub const KEYCODE_NUMPAD_COMMA: u32 = 0x0000009f;
    pub const KEYCODE_NUMPAD_DIVIDE: u32 = 0x0000009a;
    pub const KEYCODE_NUMPAD_DOT: u32 = 0x0000009e;
    pub const KEYCODE_NUMPAD_ENTER: u32 = 0x000000a0;
    pub const KEYCODE_NUMPAD_EQUALS: u32 = 0x000000a1;
    pub const KEYCODE_NUMPAD_LEFT_PAREN: u32 = 0x000000a2;
    pub const KEYCODE_NUMPAD_MULTIPLY: u32 = 0x0000009b;
    pub const KEYCODE_NUMPAD_RIGHT_PAREN: u32 = 0x000000a3;
    pub const KEYCODE_NUMPAD_SUBTRACT: u32 = 0x0000009c;
    pub const KEYCODE_NUM_LOCK: u32 = 0x0000008f;
    pub const KEYCODE_O: u32 = 0x0000002b;
    pub const KEYCODE_P: u32 = 0x0000002c;
    pub const KEYCODE_PAGE_DOWN: u32 = 0x0000005d;
    pub const KEYCODE_PAGE_UP: u32 = 0x0000005c;
    pub const KEYCODE_PAIRING: u32 = 0x000000e1;
    pub const KEYCODE_PASTE: u32 = 0x00000117;
    pub const KEYCODE_PERIOD: u32 = 0x00000038;
    pub const KEYCODE_PICTSYMBOLS: u32 = 0x0000005e;
    pub const KEYCODE_PLUS: u32 = 0x00000051;
    pub const KEYCODE_POUND: u32 = 0x00000012;
    pub const KEYCODE_POWER: u32 = 0x0000001a;
    pub const KEYCODE_PROFILE_SWITCH: u32 = 0x00000120;
    pub const KEYCODE_PROG_BLUE: u32 = 0x000000ba;
    pub const KEYCODE_PROG_GRED: u32 = 0x000000b7;
    pub const KEYCODE_PROG_GREEN: u32 = 0x000000b8;
    pub const KEYCODE_PROG_YELLOW: u32 = 0x000000b9;
    pub const KEYCODE_Q: u32 = 0x0000002d;
    pub const KEYCODE_R: u32 = 0x0000002e;
    pub const KEYCODE_RECENT_APPS: u32 = 0x00000138;
    pub const KEYCODE_REFRESH: u32 = 0x0000011d;
    pub const KEYCODE_RIGHT_BRACKET: u32 = 0x00000048;
    pub const KEYCODE_RO: u32 = 0x000000d9;
    pub const KEYCODE_S: u32 = 0x0000002f;
    pub const KEYCODE_SCREENSHOT: u32 = 0x0000013e;
    pub const KEYCODE_SCROLL_LOCK: u32 = 0x00000074;
    pub const KEYCODE_SEARCH: u32 = 0x00000054;
    pub const KEYCODE_SEMICOLON: u32 = 0x0000004a;
    pub const KEYCODE_SETTINGS: u32 = 0x000000b0;
    pub const KEYCODE_SHIFT_LEFT: u32 = 0x0000003b;
    pub const KEYCODE_SHIFT_RIGHT: u32 = 0x0000003c;
    pub const KEYCODE_SLASH: u32 = 0x0000004c;
    pub const KEYCODE_SOFT_LEFT: u32 = 0x00000001;
    pub const KEYCODE_SOFT_RIGHT: u32 = 0x00000002;
    pub const KEYCODE_SOFT_SLEEP: u32 = 0x00000114;
    pub const KEYCODE_SPACE: u32 = 0x0000003e;
    pub const KEYCODE_STAR: u32 = 0x00000011;
    pub const KEYCODE_STB_INPUT: u32 = 0x000000b4;
    pub const KEYCODE_STB_POWER: u32 = 0x000000b3;
    pub const KEYCODE_STEM_1: u32 = 0x00000109;
    pub const KEYCODE_STEM_2: u32 = 0x0000010a;
    pub const KEYCODE_STEM_3: u32 = 0x0000010b;
    pub const KEYCODE_STEM_PRIMARY: u32 = 0x00000108;
    pub const KEYCODE_STYLUS_BUTTON_PRIMARY: u32 = 0x00000134;
    pub const KEYCODE_STYLUS_BUTTON_SECONDARY: u32 = 0x00000135;
    pub const KEYCODE_STYLUS_BUTTON_TAIL: u32 = 0x00000137;
    pub const KEYCODE_STYLUS_BUTTON_TERTIARY: u32 = 0x00000136;
    pub const KEYCODE_SWITCH_CHARSET: u32 = 0x0000005f;
    pub const KEYCODE_SYM: u32 = 0x0000003f;
    pub const KEYCODE_SYSRQ: u32 = 0x00000078;
    pub const KEYCODE_SYSTEM_NAVIGATION_DOWN: u32 = 0x00000119;
    pub const KEYCODE_SYSTEM_NAVIGATION_LEFT: u32 = 0x0000011a;
    pub const KEYCODE_SYSTEM_NAVIGATION_RIGHT: u32 = 0x0000011b;
    pub const KEYCODE_SYSTEM_NAVIGATION_UP: u32 = 0x00000118;
    pub const KEYCODE_T: u32 = 0x00000030;
    pub const KEYCODE_TAB: u32 = 0x0000003d;
    pub const KEYCODE_THUMBS_DOWN: u32 = 0x0000011f;
    pub const KEYCODE_THUMBS_UP: u32 = 0x0000011e;
    pub const KEYCODE_TV: u32 = 0x000000aa;
    pub const KEYCODE_TV_ANTENNA_CABLE: u32 = 0x000000f2;
    pub const KEYCODE_TV_AUDIO_DESCRIPTION: u32 = 0x000000fc;
    pub const KEYCODE_TV_AUDIO_DESCRIPTION_MIX_DOWN: u32 = 0x000000fe;
    pub const KEYCODE_TV_AUDIO_DESCRIPTION_MIX_UP: u32 = 0x000000fd;
    pub const KEYCODE_TV_CONTENTS_MENU: u32 = 0x00000100;
    pub const KEYCODE_TV_DATA_SERVICE: u32 = 0x000000e6;
    pub const KEYCODE_TV_INPUT: u32 = 0x000000b2;
    pub const KEYCODE_TV_INPUT_COMPONENT_1: u32 = 0x000000f9;
    pub const KEYCODE_TV_INPUT_COMPONENT_2: u32 = 0x000000fa;
    pub const KEYCODE_TV_INPUT_COMPOSITE_1: u32 = 0x000000f7;
    pub const KEYCODE_TV_INPUT_COMPOSITE_2: u32 = 0x000000f8;
    pub const KEYCODE_TV_INPUT_HDMI_1: u32 = 0x000000f3;
    pub const KEYCODE_TV_INPUT_HDMI_2: u32 = 0x000000f4;
    pub const KEYCODE_TV_INPUT_HDMI_3: u32 = 0x000000f5;
    pub const KEYCODE_TV_INPUT_HDMI_4: u32 = 0x000000f6;
    pub const KEYCODE_TV_INPUT_VGA_1: u32 = 0x000000fb;
    pub const KEYCODE_TV_MEDIA_CONTEXT_MENU: u32 = 0x00000101;
    pub const KEYCODE_TV_NETWORK: u32 = 0x000000f1;
    pub const KEYCODE_TV_NUMBER_ENTRY: u32 = 0x000000ea;
    pub const KEYCODE_TV_POWER: u32 = 0x000000b1;
    pub const KEYCODE_TV_RADIO_SERVICE: u32 = 0x000000e8;
    pub const KEYCODE_TV_SATELLITE: u32 = 0x000000ed;
    pub const KEYCODE_TV_SATELLITE_BS: u32 = 0x000000ee;
    pub const KEYCODE_TV_SATELLITE_CS: u32 = 0x000000ef;
    pub const KEYCODE_TV_SATELLITE_SERVICE: u32 = 0x000000f0;
    pub const KEYCODE_TV_TELETEXT: u32 = 0x000000e9;
    pub const KEYCODE_TV_TERRESTRIAL_ANALOG: u32 = 0x000000eb;
    pub const KEYCODE_TV_TERRESTRIAL_DIGITAL: u32 = 0x000000ec;
    pub const KEYCODE_TV_TIMER_PROGRAMMING: u32 = 0x00000102;
    pub const KEYCODE_TV_ZOOM_MODE: u32 = 0x000000ff;
    pub const KEYCODE_U: u32 = 0x00000031;
    pub const KEYCODE_UNKNOWN: u32 = 0x00000000;
    pub const KEYCODE_V: u32 = 0x00000032;
    pub const KEYCODE_VIDEO_APP_1: u32 = 0x00000121;
    pub const KEYCODE_VIDEO_APP_2: u32 = 0x00000122;
    pub const KEYCODE_VIDEO_APP_3: u32 = 0x00000123;
    pub const KEYCODE_VIDEO_APP_4: u32 = 0x00000124;
    pub const KEYCODE_VIDEO_APP_5: u32 = 0x00000125;
    pub const KEYCODE_VIDEO_APP_6: u32 = 0x00000126;
    pub const KEYCODE_VIDEO_APP_7: u32 = 0x00000127;
    pub const KEYCODE_VIDEO_APP_8: u32 = 0x00000128;
    pub const KEYCODE_VOICE_ASSIST: u32 = 0x000000e7;
    pub const KEYCODE_VOLUME_DOWN: u32 = 0x00000019;
    pub const KEYCODE_VOLUME_MUTE: u32 = 0x000000a4;
    pub const KEYCODE_VOLUME_UP: u32 = 0x00000018;
    pub const KEYCODE_W: u32 = 0x00000033;
    pub const KEYCODE_WINDOW: u32 = 0x000000ab;
    pub const KEYCODE_X: u32 = 0x00000034;
    pub const KEYCODE_Y: u32 = 0x00000035;
    pub const KEYCODE_YEN: u32 = 0x000000d8;
    pub const KEYCODE_Z: u32 = 0x00000036;
    pub const KEYCODE_ZENKAKU_HANKAKU: u32 = 0x000000d3;
    pub const KEYCODE_ZOOM_IN: u32 = 0x000000a8;
    pub const KEYCODE_ZOOM_OUT: u32 = 0x000000a9;
};

pub const killAfterRestore = struct {
    pub const id: u32 = 0x0101029c;
    pub const format: u32 = 0x00000008;
};

pub const knownActivityEmbeddingCerts = struct {
    pub const id: u32 = 0x0101066a;
    pub const format: u32 = 0x00000003;
};

pub const knownCerts = struct {
    pub const id: u32 = 0x0101062a;
    pub const format: u32 = 0x00000003;
};

pub const lStar = struct {
    pub const id: u32 = 0x01010647;
    pub const format: u32 = 0x00000020;
};

pub const label = struct {
    pub const id: u32 = 0x01010001;
    pub const format: u32 = 0x00000003;
};

pub const labelFor = struct {
    pub const id: u32 = 0x010103c6;
    pub const format: u32 = 0x00000001;
};

pub const labelTextSize = struct {
    pub const id: u32 = 0x01010235;
    pub const format: u32 = 0x00000040;
};

pub const languageSettingsActivity = struct {
    pub const id: u32 = 0x010106a5;
    pub const format: u32 = 0x00000002;
};

pub const languageTag = struct {
    pub const id: u32 = 0x01010508;
    pub const format: u32 = 0x00000002;
};

pub const largeHeap = struct {
    pub const id: u32 = 0x0101035a;
    pub const format: u32 = 0x00000008;
};

pub const largeScreens = struct {
    pub const id: u32 = 0x01010286;
    pub const format: u32 = 0x00000008;
};

pub const largestWidthLimitDp = struct {
    pub const id: u32 = 0x01010366;
    pub const format: u32 = 0x00000004;
};

pub const lastBaselineToBottomHeight = struct {
    pub const id: u32 = 0x0101057e;
    pub const format: u32 = 0x00000040;
};

pub const launchMode = struct {
    pub const id: u32 = 0x0101001d;
    pub const format: u32 = 0x00010000;
    pub const singleInstance: u32 = 0x00000003;
    pub const singleInstancePerTask: u32 = 0x00000004;
    pub const singleTask: u32 = 0x00000002;
    pub const singleTop: u32 = 0x00000001;
    pub const standard: u32 = 0x00000000;
};

pub const launchTaskBehindSourceAnimation = struct {
    pub const id: u32 = 0x01010492;
    pub const format: u32 = 0x00000001;
};

pub const launchTaskBehindTargetAnimation = struct {
    pub const id: u32 = 0x01010491;
    pub const format: u32 = 0x00000001;
};

pub const layerType = struct {
    pub const id: u32 = 0x01010354;
    pub const format: u32 = 0x00010000;
    pub const hardware: u32 = 0x00000002;
    pub const none: u32 = 0x00000000;
    pub const software: u32 = 0x00000001;
};

pub const layout = struct {
    pub const id: u32 = 0x010100f2;
    pub const format: u32 = 0x00000001;
};

pub const layoutAnimation = struct {
    pub const id: u32 = 0x010100ec;
    pub const format: u32 = 0x00000001;
};

pub const layoutDirection = struct {
    pub const id: u32 = 0x010103b2;
    pub const format: u32 = 0x00010000;
    pub const inherit: u32 = 0x00000002;
    pub const locale: u32 = 0x00000003;
    pub const ltr: u32 = 0x00000000;
    pub const rtl: u32 = 0x00000001;
};

pub const layoutLabel = struct {
    pub const id: u32 = 0x010106aa;
    pub const format: u32 = 0x00000001;
};

pub const layoutMode = struct {
    pub const id: u32 = 0x010103da;
    pub const format: u32 = 0x00010000;
    pub const clipBounds: u32 = 0x00000000;
    pub const opticalBounds: u32 = 0x00000001;
};

pub const layout_above = struct {
    pub const id: u32 = 0x01010184;
    pub const format: u32 = 0x00000001;
};

pub const layout_alignBaseline = struct {
    pub const id: u32 = 0x01010186;
    pub const format: u32 = 0x00000001;
};

pub const layout_alignBottom = struct {
    pub const id: u32 = 0x0101018a;
    pub const format: u32 = 0x00000001;
};

pub const layout_alignEnd = struct {
    pub const id: u32 = 0x010103ba;
    pub const format: u32 = 0x00000001;
};

pub const layout_alignLeft = struct {
    pub const id: u32 = 0x01010187;
    pub const format: u32 = 0x00000001;
};

pub const layout_alignParentBottom = struct {
    pub const id: u32 = 0x0101018e;
    pub const format: u32 = 0x00000008;
};

pub const layout_alignParentEnd = struct {
    pub const id: u32 = 0x010103bc;
    pub const format: u32 = 0x00000008;
};

pub const layout_alignParentLeft = struct {
    pub const id: u32 = 0x0101018b;
    pub const format: u32 = 0x00000008;
};

pub const layout_alignParentRight = struct {
    pub const id: u32 = 0x0101018d;
    pub const format: u32 = 0x00000008;
};

pub const layout_alignParentStart = struct {
    pub const id: u32 = 0x010103bb;
    pub const format: u32 = 0x00000008;
};

pub const layout_alignParentTop = struct {
    pub const id: u32 = 0x0101018c;
    pub const format: u32 = 0x00000008;
};

pub const layout_alignRight = struct {
    pub const id: u32 = 0x01010189;
    pub const format: u32 = 0x00000001;
};

pub const layout_alignStart = struct {
    pub const id: u32 = 0x010103b9;
    pub const format: u32 = 0x00000001;
};

pub const layout_alignTop = struct {
    pub const id: u32 = 0x01010188;
    pub const format: u32 = 0x00000001;
};

pub const layout_alignWithParentIfMissing = struct {
    pub const id: u32 = 0x01010192;
    pub const format: u32 = 0x00000008;
};

pub const layout_below = struct {
    pub const id: u32 = 0x01010185;
    pub const format: u32 = 0x00000001;
};

pub const layout_centerHorizontal = struct {
    pub const id: u32 = 0x01010190;
    pub const format: u32 = 0x00000008;
};

pub const layout_centerInParent = struct {
    pub const id: u32 = 0x0101018f;
    pub const format: u32 = 0x00000008;
};

pub const layout_centerVertical = struct {
    pub const id: u32 = 0x01010191;
    pub const format: u32 = 0x00000008;
};

pub const layout_column = struct {
    pub const id: u32 = 0x0101014c;
    pub const format: u32 = 0x00000004;
};

pub const layout_columnSpan = struct {
    pub const id: u32 = 0x0101037d;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 1;
};

pub const layout_columnWeight = struct {
    pub const id: u32 = 0x01010459;
    pub const format: u32 = 0x00000020;
};

pub const layout_gravity = struct {
    pub const id: u32 = 0x010100b3;
    pub const format: u32 = 0x00020000;
    pub const bottom: u32 = 0x00000050;
    pub const center: u32 = 0x00000011;
    pub const center_horizontal: u32 = 0x00000001;
    pub const center_vertical: u32 = 0x00000010;
    pub const clip_horizontal: u32 = 0x00000008;
    pub const clip_vertical: u32 = 0x00000080;
    pub const end: u32 = 0x00800005;
    pub const fill: u32 = 0x00000077;
    pub const fill_horizontal: u32 = 0x00000007;
    pub const fill_vertical: u32 = 0x00000070;
    pub const left: u32 = 0x00000003;
    pub const right: u32 = 0x00000005;
    pub const start: u32 = 0x00800003;
    pub const top: u32 = 0x00000030;
};

pub const layout_height = struct {
    pub const id: u32 = 0x010100f5;
    pub const format: u32 = 0x00010040;
    pub const fill_parent: u32 = 0xffffffff;
    pub const match_parent: u32 = 0xffffffff;
    pub const wrap_content: u32 = 0xfffffffe;
};

pub const layout_margin = struct {
    pub const id: u32 = 0x010100f6;
    pub const format: u32 = 0x00000040;
};

pub const layout_marginBottom = struct {
    pub const id: u32 = 0x010100fa;
    pub const format: u32 = 0x00000040;
};

pub const layout_marginEnd = struct {
    pub const id: u32 = 0x010103b6;
    pub const format: u32 = 0x00000040;
};

pub const layout_marginHorizontal = struct {
    pub const id: u32 = 0x0101053b;
    pub const format: u32 = 0x00000040;
};

pub const layout_marginLeft = struct {
    pub const id: u32 = 0x010100f7;
    pub const format: u32 = 0x00000040;
};

pub const layout_marginRight = struct {
    pub const id: u32 = 0x010100f9;
    pub const format: u32 = 0x00000040;
};

pub const layout_marginStart = struct {
    pub const id: u32 = 0x010103b5;
    pub const format: u32 = 0x00000040;
};

pub const layout_marginTop = struct {
    pub const id: u32 = 0x010100f8;
    pub const format: u32 = 0x00000040;
};

pub const layout_marginVertical = struct {
    pub const id: u32 = 0x0101053c;
    pub const format: u32 = 0x00000040;
};

pub const layout_row = struct {
    pub const id: u32 = 0x0101037b;
    pub const format: u32 = 0x00000004;
};

pub const layout_rowSpan = struct {
    pub const id: u32 = 0x0101037c;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 1;
};

pub const layout_rowWeight = struct {
    pub const id: u32 = 0x01010458;
    pub const format: u32 = 0x00000020;
};

pub const layout_scale = struct {
    pub const id: u32 = 0x01010193;
    pub const format: u32 = 0x00000020;
};

pub const layout_span = struct {
    pub const id: u32 = 0x0101014d;
    pub const format: u32 = 0x00000004;
};

pub const layout_toEndOf = struct {
    pub const id: u32 = 0x010103b8;
    pub const format: u32 = 0x00000001;
};

pub const layout_toLeftOf = struct {
    pub const id: u32 = 0x01010182;
    pub const format: u32 = 0x00000001;
};

pub const layout_toRightOf = struct {
    pub const id: u32 = 0x01010183;
    pub const format: u32 = 0x00000001;
};

pub const layout_toStartOf = struct {
    pub const id: u32 = 0x010103b7;
    pub const format: u32 = 0x00000001;
};

pub const layout_weight = struct {
    pub const id: u32 = 0x01010181;
    pub const format: u32 = 0x00000020;
};

pub const layout_width = struct {
    pub const id: u32 = 0x010100f4;
    pub const format: u32 = 0x00010040;
    pub const fill_parent: u32 = 0xffffffff;
    pub const match_parent: u32 = 0xffffffff;
    pub const wrap_content: u32 = 0xfffffffe;
};

pub const layout_x = struct {
    pub const id: u32 = 0x0101017f;
    pub const format: u32 = 0x00000040;
};

pub const layout_y = struct {
    pub const id: u32 = 0x01010180;
    pub const format: u32 = 0x00000040;
};

pub const left = struct {
    pub const id: u32 = 0x010101ad;
    pub const format: u32 = 0x00000040;
};

pub const letterSpacing = struct {
    pub const id: u32 = 0x010104b6;
    pub const format: u32 = 0x00000020;
};

pub const level = struct {
    pub const id: u32 = 0x01010500;
    pub const format: u32 = 0x00000004;
};

pub const lineBreakStyle = struct {
    pub const id: u32 = 0x0101066e;
    pub const format: u32 = 0x00010000;
    pub const loose: u32 = 0x00000001;
    pub const none: u32 = 0x00000000;
    pub const normal: u32 = 0x00000002;
    pub const strict: u32 = 0x00000003;
};

pub const lineBreakWordStyle = struct {
    pub const id: u32 = 0x0101066f;
    pub const format: u32 = 0x00010000;
    pub const none: u32 = 0x00000000;
    pub const phrase: u32 = 0x00000001;
};

pub const lineHeight = struct {
    pub const id: u32 = 0x0101057f;
    pub const format: u32 = 0x00000040;
};

pub const lineSpacingExtra = struct {
    pub const id: u32 = 0x01010217;
    pub const format: u32 = 0x00000040;
};

pub const lineSpacingMultiplier = struct {
    pub const id: u32 = 0x01010218;
    pub const format: u32 = 0x00000020;
};

pub const lines = struct {
    pub const id: u32 = 0x01010154;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const linksClickable = struct {
    pub const id: u32 = 0x010100b1;
    pub const format: u32 = 0x00000008;
};

pub const listChoiceBackgroundIndicator = struct {
    pub const id: u32 = 0x010102f0;
    pub const format: u32 = 0x00000001;
};

pub const listChoiceIndicatorMultiple = struct {
    pub const id: u32 = 0x0101021a;
    pub const format: u32 = 0x00000001;
};

pub const listChoiceIndicatorSingle = struct {
    pub const id: u32 = 0x01010219;
    pub const format: u32 = 0x00000001;
};

pub const listDivider = struct {
    pub const id: u32 = 0x01010214;
    pub const format: u32 = 0x00000001;
};

pub const listDividerAlertDialog = struct {
    pub const id: u32 = 0x01010305;
    pub const format: u32 = 0x00000001;
};

pub const listMenuViewStyle = struct {
    pub const id: u32 = 0x010104f2;
    pub const format: u32 = 0x00000001;
};

pub const listPopupWindowStyle = struct {
    pub const id: u32 = 0x010102ff;
    pub const format: u32 = 0x00000001;
};

pub const listPreferredItemHeight = struct {
    pub const id: u32 = 0x0101004d;
    pub const format: u32 = 0x00000040;
};

pub const listPreferredItemHeightLarge = struct {
    pub const id: u32 = 0x01010386;
    pub const format: u32 = 0x00000040;
};

pub const listPreferredItemHeightSmall = struct {
    pub const id: u32 = 0x01010387;
    pub const format: u32 = 0x00000040;
};

pub const listPreferredItemPaddingEnd = struct {
    pub const id: u32 = 0x010103be;
    pub const format: u32 = 0x00000040;
};

pub const listPreferredItemPaddingLeft = struct {
    pub const id: u32 = 0x010103a3;
    pub const format: u32 = 0x00000040;
};

pub const listPreferredItemPaddingRight = struct {
    pub const id: u32 = 0x010103a4;
    pub const format: u32 = 0x00000040;
};

pub const listPreferredItemPaddingStart = struct {
    pub const id: u32 = 0x010103bd;
    pub const format: u32 = 0x00000040;
};

pub const listSelector = struct {
    pub const id: u32 = 0x010100fb;
    pub const format: u32 = 0x00000011;
};

pub const listSeparatorTextViewStyle = struct {
    pub const id: u32 = 0x01010208;
    pub const format: u32 = 0x00000001;
};

pub const listViewStyle = struct {
    pub const id: u32 = 0x01010074;
    pub const format: u32 = 0x00000001;
};

pub const listViewWhiteStyle = struct {
    pub const id: u32 = 0x01010075;
    pub const format: u32 = 0x00000001;
};

pub const localeConfig = struct {
    pub const id: u32 = 0x0101065b;
    pub const format: u32 = 0x00000001;
};

pub const lockTaskMode = struct {
    pub const id: u32 = 0x010104ed;
    pub const format: u32 = 0x00010000;
    pub const always: u32 = 0x00000002;
    pub const if_whitelisted: u32 = 0x00000003;
    pub const never: u32 = 0x00000001;
    pub const normal: u32 = 0x00000000;
};

pub const logo = struct {
    pub const id: u32 = 0x010102be;
    pub const format: u32 = 0x00000001;
};

pub const logoDescription = struct {
    pub const id: u32 = 0x010104e9;
    pub const format: u32 = 0x00000002;
};

pub const longClickable = struct {
    pub const id: u32 = 0x010100e6;
    pub const format: u32 = 0x00000008;
};

pub const loopViews = struct {
    pub const id: u32 = 0x01010307;
    pub const format: u32 = 0x00000008;
};

pub const manageSpaceActivity = struct {
    pub const id: u32 = 0x01010004;
    pub const format: u32 = 0x00000002;
};

pub const mapViewStyle = struct {
    pub const id: u32 = 0x0101008a;
    pub const format: u32 = 0x00000001;
};

pub const marqueeRepeatLimit = struct {
    pub const id: u32 = 0x0101021d;
    pub const format: u32 = 0x00010004;
    pub const marquee_forever: u32 = 0xffffffff;
};

pub const matchOrder = struct {
    pub const id: u32 = 0x0101044f;
    pub const format: u32 = 0x00000002;
};

pub const max = struct {
    pub const id: u32 = 0x01010136;
    pub const format: u32 = 0x00000004;
};

pub const maxAspectRatio = struct {
    pub const id: u32 = 0x01010560;
    pub const format: u32 = 0x00000020;
};

pub const maxButtonHeight = struct {
    pub const id: u32 = 0x010104fd;
    pub const format: u32 = 0x00000040;
};

pub const maxDate = struct {
    pub const id: u32 = 0x01010340;
    pub const format: u32 = 0x00000002;
};

pub const maxEms = struct {
    pub const id: u32 = 0x01010157;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const maxHeight = struct {
    pub const id: u32 = 0x01010120;
    pub const format: u32 = 0x00000040;
};

pub const maxItemsPerRow = struct {
    pub const id: u32 = 0x01010134;
    pub const format: u32 = 0x00000004;
};

pub const maxLength = struct {
    pub const id: u32 = 0x01010160;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const maxLevel = struct {
    pub const id: u32 = 0x010101b2;
    pub const format: u32 = 0x00000004;
};

pub const maxLines = struct {
    pub const id: u32 = 0x01010153;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const maxLongVersionCode = struct {
    pub const id: u32 = 0x01010583;
    pub const format: u32 = 0x00000002;
};

pub const maxRecents = struct {
    pub const id: u32 = 0x01010446;
    pub const format: u32 = 0x00000004;
};

pub const maxResizeHeight = struct {
    pub const id: u32 = 0x01010633;
    pub const format: u32 = 0x00000040;
};

pub const maxResizeWidth = struct {
    pub const id: u32 = 0x01010632;
    pub const format: u32 = 0x00000040;
};

pub const maxRows = struct {
    pub const id: u32 = 0x01010133;
    pub const format: u32 = 0x00000004;
};

pub const maxSdkVersion = struct {
    pub const id: u32 = 0x01010271;
    pub const format: u32 = 0x00000004;
};

pub const maxWidth = struct {
    pub const id: u32 = 0x0101011f;
    pub const format: u32 = 0x00000040;
};

pub const maximumAngle = struct {
    pub const id: u32 = 0x0101047f;
    pub const format: u32 = 0x00000020;
};

pub const measureAllChildren = struct {
    pub const id: u32 = 0x0101010a;
    pub const format: u32 = 0x00000008;
};

pub const measureWithLargestChild = struct {
    pub const id: u32 = 0x010102d4;
    pub const format: u32 = 0x00000008;
};

pub const mediaRouteButtonStyle = struct {
    pub const id: u32 = 0x010103ad;
    pub const format: u32 = 0x00000001;
};

pub const mediaRouteTypes = struct {
    pub const id: u32 = 0x010103ae;
    pub const format: u32 = 0x00010004;
    pub const liveAudio: u32 = 0x00000001;
    pub const user: u32 = 0x00800000;
};

pub const memtagMode = struct {
    pub const id: u32 = 0x01010624;
    pub const format: u32 = 0x00010000;
    pub const async: u32 = 0x00000001;
    pub const default: u32 = 0xffffffff;
    pub const off: u32 = 0x00000000;
    pub const sync: u32 = 0x00000002;
};

pub const menuCategory = struct {
    pub const id: u32 = 0x010101de;
    pub const format: u32 = 0x00010000;
    pub const alternative: u32 = 0x00040000;
    pub const container: u32 = 0x00010000;
    pub const secondary: u32 = 0x00030000;
    pub const system: u32 = 0x00020000;
};

pub const mimeGroup = struct {
    pub const id: u32 = 0x01010615;
    pub const format: u32 = 0x00000002;
};

pub const mimeType = struct {
    pub const id: u32 = 0x01010026;
    pub const format: u32 = 0x00000002;
};

pub const min = struct {
    pub const id: u32 = 0x01010539;
    pub const format: u32 = 0x00000004;
};

pub const minAspectRatio = struct {
    pub const id: u32 = 0x0101059b;
    pub const format: u32 = 0x00000020;
};

pub const minDate = struct {
    pub const id: u32 = 0x0101033f;
    pub const format: u32 = 0x00000002;
};

pub const minEms = struct {
    pub const id: u32 = 0x0101015a;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const minHeight = struct {
    pub const id: u32 = 0x01010140;
    pub const format: u32 = 0x00000040;
};

pub const minLevel = struct {
    pub const id: u32 = 0x010101b1;
    pub const format: u32 = 0x00000004;
};

pub const minLines = struct {
    pub const id: u32 = 0x01010156;
    pub const format: u32 = 0x00000004;
    pub const min: i32 = 0;
};

pub const minResizeHeight = struct {
    pub const id: u32 = 0x01010396;
    pub const format: u32 = 0x00000040;
};

pub const minResizeWidth = struct {
    pub const id: u32 = 0x01010395;
    pub const format: u32 = 0x00000040;
};

pub const minSdkVersion = struct {
    pub const id: u32 = 0x0101020c;
    pub const format: u32 = 0x00000006;
};

pub const minWidth = struct {
    pub const id: u32 = 0x0101013f;
    pub const format: u32 = 0x00000040;
};

pub const minimumHorizontalAngle = struct {
    pub const id: u32 = 0x0101047d;
    pub const format: u32 = 0x00000020;
};

pub const minimumVerticalAngle = struct {
    pub const id: u32 = 0x0101047e;
    pub const format: u32 = 0x00000020;
};

pub const mipMap = struct {
    pub const id: u32 = 0x010103cd;
    pub const format: u32 = 0x00000008;
};

pub const mirrorForRtl = struct {
    pub const id: u32 = 0x010103ce;
    pub const format: u32 = 0x00000008;
};

pub const mode = struct {
    pub const id: u32 = 0x0101017e;
    pub const format: u32 = 0x00010000;
    pub const collapsing: u32 = 0x00000002;
    pub const oneLine: u32 = 0x00000001;
    pub const twoLine: u32 = 0x00000003;
};

pub const moreIcon = struct {
    pub const id: u32 = 0x01010135;
    pub const format: u32 = 0x00000001;
};

pub const multiArch = struct {
    pub const id: u32 = 0x0101048e;
    pub const format: u32 = 0x00000008;
};

pub const multiprocess = struct {
    pub const id: u32 = 0x01010013;
    pub const format: u32 = 0x00000008;
};

pub const name = struct {
    pub const id: u32 = 0x01010003;
    pub const format: u32 = 0x00000002;
};

pub const nativeHeapZeroInitialized = struct {
    pub const id: u32 = 0x01010625;
    pub const format: u32 = 0x00000008;
};

pub const navigationBarColor = struct {
    pub const id: u32 = 0x01010452;
    pub const format: u32 = 0x00000010;
};

pub const navigationBarDividerColor = struct {
    pub const id: u32 = 0x0101056d;
    pub const format: u32 = 0x00000010;
};

pub const navigationContentDescription = struct {
    pub const id: u32 = 0x010104c1;
    pub const format: u32 = 0x00000002;
};

pub const navigationIcon = struct {
    pub const id: u32 = 0x010104c0;
    pub const format: u32 = 0x00000001;
};

pub const navigationMode = struct {
    pub const id: u32 = 0x010102cf;
    pub const format: u32 = 0x00010000;
    pub const listMode: u32 = 0x00000001;
    pub const normal: u32 = 0x00000000;
    pub const tabMode: u32 = 0x00000002;
};

pub const negativeButtonText = struct {
    pub const id: u32 = 0x010101f6;
    pub const format: u32 = 0x00000002;
};

pub const nestedScrollingEnabled = struct {
    pub const id: u32 = 0x01010436;
    pub const format: u32 = 0x00000008;
};

pub const networkSecurityConfig = struct {
    pub const id: u32 = 0x01010527;
    pub const format: u32 = 0x00000001;
};

pub const nextClusterForward = struct {
    pub const id: u32 = 0x01010542;
    pub const format: u32 = 0x00000001;
};

pub const nextFocusDown = struct {
    pub const id: u32 = 0x010100e4;
    pub const format: u32 = 0x00000001;
};

pub const nextFocusForward = struct {
    pub const id: u32 = 0x0101033c;
    pub const format: u32 = 0x00000001;
};

pub const nextFocusLeft = struct {
    pub const id: u32 = 0x010100e1;
    pub const format: u32 = 0x00000001;
};

pub const nextFocusRight = struct {
    pub const id: u32 = 0x010100e2;
    pub const format: u32 = 0x00000001;
};

pub const nextFocusUp = struct {
    pub const id: u32 = 0x010100e3;
    pub const format: u32 = 0x00000001;
};

pub const noHistory = struct {
    pub const id: u32 = 0x0101022d;
    pub const format: u32 = 0x00000008;
};

pub const nonInteractiveUiTimeout = struct {
    pub const id: u32 = 0x0101058f;
    pub const format: u32 = 0x00000004;
};

pub const normalScreens = struct {
    pub const id: u32 = 0x01010285;
    pub const format: u32 = 0x00000008;
};

pub const notificationTimeout = struct {
    pub const id: u32 = 0x01010383;
    pub const format: u32 = 0x00000004;
};

pub const numColumns = struct {
    pub const id: u32 = 0x01010118;
    pub const format: u32 = 0x00010004;
    pub const min: i32 = 0;
    pub const auto_fit: u32 = 0xffffffff;
};

pub const numStars = struct {
    pub const id: u32 = 0x01010144;
    pub const format: u32 = 0x00000004;
};

pub const numberPickerStyle = struct {
    pub const id: u32 = 0x01010524;
    pub const format: u32 = 0x00000001;
};

pub const numbersBackgroundColor = struct {
    pub const id: u32 = 0x010104a2;
    pub const format: u32 = 0x00000010;
};

pub const numbersInnerTextColor = struct {
    pub const id: u32 = 0x010104e1;
    pub const format: u32 = 0x00000010;
};

pub const numbersSelectorColor = struct {
    pub const id: u32 = 0x010104a3;
    pub const format: u32 = 0x00000010;
};

pub const numbersTextColor = struct {
    pub const id: u32 = 0x010104a1;
    pub const format: u32 = 0x00000010;
};

pub const numeric = struct {
    pub const id: u32 = 0x01010165;
    pub const format: u32 = 0x00020000;
    pub const decimal: u32 = 0x00000005;
    pub const integer: u32 = 0x00000001;
    pub const signed: u32 = 0x00000003;
};

pub const numericModifiers = struct {
    pub const id: u32 = 0x0101054f;
    pub const format: u32 = 0x00020000;
    pub const ALT: u32 = 0x00000002;
    pub const CTRL: u32 = 0x00001000;
    pub const FUNCTION: u32 = 0x00000008;
    pub const META: u32 = 0x00010000;
    pub const SHIFT: u32 = 0x00000001;
    pub const SYM: u32 = 0x00000004;
};

pub const numericShortcut = struct {
    pub const id: u32 = 0x010101e4;
    pub const format: u32 = 0x00000002;
};

pub const offset = struct {
    pub const id: u32 = 0x01010514;
    pub const format: u32 = 0x00000020;
};

pub const onClick = struct {
    pub const id: u32 = 0x0101026f;
    pub const format: u32 = 0x00000002;
};

pub const oneshot = struct {
    pub const id: u32 = 0x01010197;
    pub const format: u32 = 0x00000008;
};

pub const opacity = struct {
    pub const id: u32 = 0x0101031e;
    pub const format: u32 = 0x00010000;
    pub const @"opaque": u32 = 0xffffffff;
    pub const translucent: u32 = 0xfffffffd;
    pub const transparent: u32 = 0xfffffffe;
};

pub const opticalInsetBottom = struct {
    pub const id: u32 = 0x0101058b;
    pub const format: u32 = 0x00000040;
};

pub const opticalInsetLeft = struct {
    pub const id: u32 = 0x01010588;
    pub const format: u32 = 0x00000040;
};

pub const opticalInsetRight = struct {
    pub const id: u32 = 0x0101058a;
    pub const format: u32 = 0x00000040;
};

pub const opticalInsetTop = struct {
    pub const id: u32 = 0x01010589;
    pub const format: u32 = 0x00000040;
};

pub const order = struct {
    pub const id: u32 = 0x010101ea;
    pub const format: u32 = 0x00000004;
};

pub const orderInCategory = struct {
    pub const id: u32 = 0x010101df;
    pub const format: u32 = 0x00000004;
};

pub const ordering = struct {
    pub const id: u32 = 0x010102e2;
    pub const format: u32 = 0x00010000;
    pub const sequentially: u32 = 0x00000001;
    pub const together: u32 = 0x00000000;
};

pub const orderingFromXml = struct {
    pub const id: u32 = 0x010101e7;
    pub const format: u32 = 0x00000008;
};

pub const orientation = struct {
    pub const id: u32 = 0x010100c4;
    pub const format: u32 = 0x00010000;
    pub const horizontal: u32 = 0x00000000;
    pub const vertical: u32 = 0x00000001;
};

pub const outAnimation = struct {
    pub const id: u32 = 0x01010178;
    pub const format: u32 = 0x00000001;
};

pub const outlineAmbientShadowColor = struct {
    pub const id: u32 = 0x01010582;
    pub const format: u32 = 0x00000010;
};

pub const outlineProvider = struct {
    pub const id: u32 = 0x010104b8;
    pub const format: u32 = 0x00010000;
    pub const background: u32 = 0x00000000;
    pub const bounds: u32 = 0x00000002;
    pub const none: u32 = 0x00000001;
    pub const paddedBounds: u32 = 0x00000003;
};

pub const outlineSpotShadowColor = struct {
    pub const id: u32 = 0x01010581;
    pub const format: u32 = 0x00000010;
};

pub const overScrollFooter = struct {
    pub const id: u32 = 0x010102c3;
    pub const format: u32 = 0x00000011;
};

pub const overScrollHeader = struct {
    pub const id: u32 = 0x010102c2;
    pub const format: u32 = 0x00000011;
};

pub const overScrollMode = struct {
    pub const id: u32 = 0x010102c1;
    pub const format: u32 = 0x00010000;
    pub const always: u32 = 0x00000000;
    pub const ifContentScrolls: u32 = 0x00000001;
    pub const never: u32 = 0x00000002;
};

pub const overlapAnchor = struct {
    pub const id: u32 = 0x01010462;
    pub const format: u32 = 0x00000008;
};

pub const overridesImplicitlyEnabledSubtype = struct {
    pub const id: u32 = 0x010103a2;
    pub const format: u32 = 0x00000008;
};

pub const packageNames = struct {
    pub const id: u32 = 0x01010381;
    pub const format: u32 = 0x00000002;
};

pub const packageType = struct {
    pub const id: u32 = 0x01010587;
    pub const format: u32 = 0x00000002;
};

pub const padding = struct {
    pub const id: u32 = 0x010100d5;
    pub const format: u32 = 0x00000040;
};

pub const paddingBottom = struct {
    pub const id: u32 = 0x010100d9;
    pub const format: u32 = 0x00000040;
};

pub const paddingEnd = struct {
    pub const id: u32 = 0x010103b4;
    pub const format: u32 = 0x00000040;
};

pub const paddingHorizontal = struct {
    pub const id: u32 = 0x0101053d;
    pub const format: u32 = 0x00000040;
};

pub const paddingLeft = struct {
    pub const id: u32 = 0x010100d6;
    pub const format: u32 = 0x00000040;
};

pub const paddingMode = struct {
    pub const id: u32 = 0x01010457;
    pub const format: u32 = 0x00010000;
    pub const nest: u32 = 0x00000000;
    pub const stack: u32 = 0x00000001;
};

pub const paddingRight = struct {
    pub const id: u32 = 0x010100d8;
    pub const format: u32 = 0x00000040;
};

pub const paddingStart = struct {
    pub const id: u32 = 0x010103b3;
    pub const format: u32 = 0x00000040;
};

pub const paddingTop = struct {
    pub const id: u32 = 0x010100d7;
    pub const format: u32 = 0x00000040;
};

pub const paddingVertical = struct {
    pub const id: u32 = 0x0101053e;
    pub const format: u32 = 0x00000040;
};

pub const pageSizeCompat = struct {
    pub const id: u32 = 0x010106ab;
    pub const format: u32 = 0x00010000;
    pub const disabled: u32 = 0x00000040;
    pub const enabled: u32 = 0x00000020;
};

pub const panelBackground = struct {
    pub const id: u32 = 0x0101005e;
    pub const format: u32 = 0x00000011;
};

pub const panelColorBackground = struct {
    pub const id: u32 = 0x01010061;
    pub const format: u32 = 0x00000011;
};

pub const panelColorForeground = struct {
    pub const id: u32 = 0x01010060;
    pub const format: u32 = 0x00000011;
};

pub const panelFullBackground = struct {
    pub const id: u32 = 0x0101005f;
    pub const format: u32 = 0x00000011;
};

pub const panelTextAppearance = struct {
    pub const id: u32 = 0x01010062;
    pub const format: u32 = 0x00000001;
};

pub const parentActivityName = struct {
    pub const id: u32 = 0x010103a7;
    pub const format: u32 = 0x00000002;
};

pub const password = struct {
    pub const id: u32 = 0x0101015c;
    pub const format: u32 = 0x00000008;
};

pub const passwordsActivity = struct {
    pub const id: u32 = 0x0101063f;
    pub const format: u32 = 0x00000002;
};

pub const path = struct {
    pub const id: u32 = 0x0101002a;
    pub const format: u32 = 0x00000002;
};

pub const pathAdvancedPattern = struct {
    pub const id: u32 = 0x01010620;
    pub const format: u32 = 0x00000002;
};

pub const pathData = struct {
    pub const id: u32 = 0x01010405;
    pub const format: u32 = 0x00000002;
};

pub const pathPattern = struct {
    pub const id: u32 = 0x0101002c;
    pub const format: u32 = 0x00000002;
};

pub const pathPrefix = struct {
    pub const id: u32 = 0x0101002b;
    pub const format: u32 = 0x00000002;
};

pub const pathSuffix = struct {
    pub const id: u32 = 0x0101061e;
    pub const format: u32 = 0x00000002;
};

pub const patternPathData = struct {
    pub const id: u32 = 0x010104ca;
    pub const format: u32 = 0x00000002;
};

pub const permission = struct {
    pub const id: u32 = 0x01010006;
    pub const format: u32 = 0x00000002;
};

pub const permissionFlags = struct {
    pub const id: u32 = 0x010103c7;
    pub const format: u32 = 0x00020000;
    pub const costsMoney: u32 = 0x00000001;
    pub const hardRestricted: u32 = 0x00000004;
    pub const immutablyRestricted: u32 = 0x00000010;
    pub const installerExemptIgnored: u32 = 0x00000020;
    pub const removed: u32 = 0x00000002;
    pub const softRestricted: u32 = 0x00000008;
};

pub const permissionGroup = struct {
    pub const id: u32 = 0x0101000a;
    pub const format: u32 = 0x00000002;
};

pub const permissionGroupFlags = struct {
    pub const id: u32 = 0x010103c5;
    pub const format: u32 = 0x00020000;
    pub const personalInfo: u32 = 0x00000001;
};

pub const persistableMode = struct {
    pub const id: u32 = 0x0101042d;
    pub const format: u32 = 0x00010000;
    pub const persistAcrossReboots: u32 = 0x00000002;
    pub const persistNever: u32 = 0x00000001;
    pub const persistRootOnly: u32 = 0x00000000;
};

pub const persistent = struct {
    pub const id: u32 = 0x0101000d;
    pub const format: u32 = 0x00000008;
};

pub const persistentDrawingCache = struct {
    pub const id: u32 = 0x010100ee;
    pub const format: u32 = 0x00020000;
    pub const all: u32 = 0x00000003;
    pub const animation: u32 = 0x00000001;
    pub const none: u32 = 0x00000000;
    pub const scrolling: u32 = 0x00000002;
};

pub const persistentWhenFeatureAvailable = struct {
    pub const id: u32 = 0x01010563;
    pub const format: u32 = 0x00000002;
};

pub const phoneNumber = struct {
    pub const id: u32 = 0x01010167;
    pub const format: u32 = 0x00000008;
};

pub const physicalKeyboardHintLanguageTag = struct {
    pub const id: u32 = 0x0101067b;
    pub const format: u32 = 0x00000002;
};

pub const physicalKeyboardHintLayoutType = struct {
    pub const id: u32 = 0x0101067c;
    pub const format: u32 = 0x00000002;
};

pub const pivotX = struct {
    pub const id: u32 = 0x010101b5;
    pub const format: u32 = 0x000000a0;
};

pub const pivotY = struct {
    pub const id: u32 = 0x010101b6;
    pub const format: u32 = 0x000000a0;
};

pub const pointerIcon = struct {
    pub const id: u32 = 0x01010509;
    pub const format: u32 = 0x00010000;
    pub const alias: u32 = 0x000003f2;
    pub const all_scroll: u32 = 0x000003f5;
    pub const arrow: u32 = 0x000003e8;
    pub const cell: u32 = 0x000003ee;
    pub const context_menu: u32 = 0x000003e9;
    pub const copy: u32 = 0x000003f3;
    pub const crosshair: u32 = 0x000003ef;
    pub const grab: u32 = 0x000003fc;
    pub const grabbing: u32 = 0x000003fd;
    pub const hand: u32 = 0x000003ea;
    pub const handwriting: u32 = 0x000003fe;
    pub const help: u32 = 0x000003eb;
    pub const horizontal_double_arrow: u32 = 0x000003f6;
    pub const no_drop: u32 = 0x000003f4;
    pub const none: u32 = 0x00000000;
    pub const text: u32 = 0x000003f0;
    pub const top_left_diagonal_double_arrow: u32 = 0x000003f9;
    pub const top_right_diagonal_double_arrow: u32 = 0x000003f8;
    pub const vertical_double_arrow: u32 = 0x000003f7;
    pub const vertical_text: u32 = 0x000003f1;
    pub const wait: u32 = 0x000003ec;
    pub const zoom_in: u32 = 0x000003fa;
    pub const zoom_out: u32 = 0x000003fb;
};

pub const popupAnimationStyle = struct {
    pub const id: u32 = 0x010102c9;
    pub const format: u32 = 0x00000001;
};

pub const popupBackground = struct {
    pub const id: u32 = 0x01010176;
    pub const format: u32 = 0x00000011;
};

pub const popupCharacters = struct {
    pub const id: u32 = 0x01010244;
    pub const format: u32 = 0x00000002;
};

pub const popupElevation = struct {
    pub const id: u32 = 0x0101048c;
    pub const format: u32 = 0x00000040;
};

pub const popupEnterTransition = struct {
    pub const id: u32 = 0x0101051f;
    pub const format: u32 = 0x00000001;
};

pub const popupExitTransition = struct {
    pub const id: u32 = 0x01010520;
    pub const format: u32 = 0x00000001;
};

pub const popupKeyboard = struct {
    pub const id: u32 = 0x01010243;
    pub const format: u32 = 0x00000001;
};

pub const popupLayout = struct {
    pub const id: u32 = 0x0101023b;
    pub const format: u32 = 0x00000001;
};

pub const popupMenuStyle = struct {
    pub const id: u32 = 0x01010300;
    pub const format: u32 = 0x00000001;
};

pub const popupTheme = struct {
    pub const id: u32 = 0x010104a9;
    pub const format: u32 = 0x00000001;
};

pub const popupWindowStyle = struct {
    pub const id: u32 = 0x01010076;
    pub const format: u32 = 0x00000001;
};

pub const port = struct {
    pub const id: u32 = 0x01010029;
    pub const format: u32 = 0x00000002;
};

pub const positiveButtonText = struct {
    pub const id: u32 = 0x010101f5;
    pub const format: u32 = 0x00000002;
};

pub const preferKeepClear = struct {
    pub const id: u32 = 0x0101065d;
    pub const format: u32 = 0x00000008;
};

pub const preferMinimalPostProcessing = struct {
    pub const id: u32 = 0x0101060c;
    pub const format: u32 = 0x00000008;
};

pub const preferenceCategoryStyle = struct {
    pub const id: u32 = 0x0101008c;
    pub const format: u32 = 0x00000001;
};

pub const preferenceFragmentStyle = struct {
    pub const id: u32 = 0x01010506;
    pub const format: u32 = 0x00000001;
};

pub const preferenceInformationStyle = struct {
    pub const id: u32 = 0x0101008d;
    pub const format: u32 = 0x00000001;
};

pub const preferenceLayoutChild = struct {
    pub const id: u32 = 0x01010094;
    pub const format: u32 = 0x00000001;
};

pub const preferenceScreenStyle = struct {
    pub const id: u32 = 0x0101008b;
    pub const format: u32 = 0x00000001;
};

pub const preferenceStyle = struct {
    pub const id: u32 = 0x0101008e;
    pub const format: u32 = 0x00000001;
};

pub const presentationTheme = struct {
    pub const id: u32 = 0x010103c0;
    pub const format: u32 = 0x00000001;
};

pub const preserveLegacyExternalStorage = struct {
    pub const id: u32 = 0x01010614;
    pub const format: u32 = 0x00000008;
};

pub const previewImage = struct {
    pub const id: u32 = 0x010102da;
    pub const format: u32 = 0x00000001;
};

pub const previewLayout = struct {
    pub const id: u32 = 0x01010627;
    pub const format: u32 = 0x00000001;
};

pub const primaryContentAlpha = struct {
    pub const id: u32 = 0x01010552;
    pub const format: u32 = 0x00000020;
};

pub const priority = struct {
    pub const id: u32 = 0x0101001c;
    pub const format: u32 = 0x00000004;
};

pub const privateImeOptions = struct {
    pub const id: u32 = 0x01010223;
    pub const format: u32 = 0x00000002;
};

pub const process = struct {
    pub const id: u32 = 0x01010011;
    pub const format: u32 = 0x00000002;
};

pub const progress = struct {
    pub const id: u32 = 0x01010137;
    pub const format: u32 = 0x00000004;
};

pub const progressBackgroundTint = struct {
    pub const id: u32 = 0x01010465;
    pub const format: u32 = 0x00000010;
};

pub const progressBackgroundTintMode = struct {
    pub const id: u32 = 0x01010466;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const progressBarPadding = struct {
    pub const id: u32 = 0x01010319;
    pub const format: u32 = 0x00000040;
};

pub const progressBarStyle = struct {
    pub const id: u32 = 0x01010077;
    pub const format: u32 = 0x00000001;
};

pub const progressBarStyleHorizontal = struct {
    pub const id: u32 = 0x01010078;
    pub const format: u32 = 0x00000001;
};

pub const progressBarStyleInverse = struct {
    pub const id: u32 = 0x01010287;
    pub const format: u32 = 0x00000001;
};

pub const progressBarStyleLarge = struct {
    pub const id: u32 = 0x0101007a;
    pub const format: u32 = 0x00000001;
};

pub const progressBarStyleLargeInverse = struct {
    pub const id: u32 = 0x01010289;
    pub const format: u32 = 0x00000001;
};

pub const progressBarStyleSmall = struct {
    pub const id: u32 = 0x01010079;
    pub const format: u32 = 0x00000001;
};

pub const progressBarStyleSmallInverse = struct {
    pub const id: u32 = 0x01010288;
    pub const format: u32 = 0x00000001;
};

pub const progressBarStyleSmallTitle = struct {
    pub const id: u32 = 0x0101020f;
    pub const format: u32 = 0x00000001;
};

pub const progressDrawable = struct {
    pub const id: u32 = 0x0101013c;
    pub const format: u32 = 0x00000001;
};

pub const progressTint = struct {
    pub const id: u32 = 0x01010463;
    pub const format: u32 = 0x00000010;
};

pub const progressTintMode = struct {
    pub const id: u32 = 0x01010464;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const prompt = struct {
    pub const id: u32 = 0x0101017b;
    pub const format: u32 = 0x00000001;
};

pub const propertyName = struct {
    pub const id: u32 = 0x010102e1;
    pub const format: u32 = 0x00000002;
};

pub const propertyXName = struct {
    pub const id: u32 = 0x01010474;
    pub const format: u32 = 0x00000002;
};

pub const propertyYName = struct {
    pub const id: u32 = 0x01010475;
    pub const format: u32 = 0x00000002;
};

pub const protectionLevel = struct {
    pub const id: u32 = 0x01010009;
    pub const format: u32 = 0x00020000;
    pub const appPredictor: u32 = 0x00200000;
    pub const appop: u32 = 0x00000040;
    pub const companion: u32 = 0x00800000;
    pub const configurator: u32 = 0x00080000;
    pub const dangerous: u32 = 0x00000001;
    pub const development: u32 = 0x00000020;
    pub const incidentReportApprover: u32 = 0x00100000;
    pub const installer: u32 = 0x00000100;
    pub const instant: u32 = 0x00001000;
    pub const internal: u32 = 0x00000004;
    pub const knownSigner: u32 = 0x08000000;
    pub const module: u32 = 0x00400000;
    pub const normal: u32 = 0x00000000;
    pub const oem: u32 = 0x00004000;
    pub const pre23: u32 = 0x00000080;
    pub const preinstalled: u32 = 0x00000400;
    pub const privileged: u32 = 0x00000010;
    pub const recents: u32 = 0x02000000;
    pub const retailDemo: u32 = 0x01000000;
    pub const role: u32 = 0x04000000;
    pub const runtime: u32 = 0x00002000;
    pub const setup: u32 = 0x00000800;
    pub const signature: u32 = 0x00000002;
    pub const signatureOrSystem: u32 = 0x00000003;
    pub const system: u32 = 0x00000010;
    pub const textClassifier: u32 = 0x00010000;
    pub const vendorPrivileged: u32 = 0x00008000;
    pub const verifier: u32 = 0x00000200;
};

pub const publicKey = struct {
    pub const id: u32 = 0x010103a6;
    pub const format: u32 = 0x00000002;
};

pub const query = struct {
    pub const id: u32 = 0x0101068f;
    pub const format: u32 = 0x00000002;
};

pub const queryActionMsg = struct {
    pub const id: u32 = 0x010101db;
    pub const format: u32 = 0x00000002;
};

pub const queryAdvancedPattern = struct {
    pub const id: u32 = 0x01010692;
    pub const format: u32 = 0x00000002;
};

pub const queryAfterZeroResults = struct {
    pub const id: u32 = 0x01010282;
    pub const format: u32 = 0x00000008;
};

pub const queryBackground = struct {
    pub const id: u32 = 0x01010487;
    pub const format: u32 = 0x00000001;
};

pub const queryHint = struct {
    pub const id: u32 = 0x01010358;
    pub const format: u32 = 0x00000002;
};

pub const queryPattern = struct {
    pub const id: u32 = 0x01010691;
    pub const format: u32 = 0x00000002;
};

pub const queryPrefix = struct {
    pub const id: u32 = 0x01010690;
    pub const format: u32 = 0x00000002;
};

pub const querySuffix = struct {
    pub const id: u32 = 0x01010693;
    pub const format: u32 = 0x00000002;
};

pub const quickContactBadgeStyleSmallWindowLarge = struct {
    pub const id: u32 = 0x010102b3;
    pub const format: u32 = 0x00000001;
};

pub const quickContactBadgeStyleSmallWindowMedium = struct {
    pub const id: u32 = 0x010102b2;
    pub const format: u32 = 0x00000001;
};

pub const quickContactBadgeStyleSmallWindowSmall = struct {
    pub const id: u32 = 0x010102b1;
    pub const format: u32 = 0x00000001;
};

pub const quickContactBadgeStyleWindowLarge = struct {
    pub const id: u32 = 0x010102b0;
    pub const format: u32 = 0x00000001;
};

pub const quickContactBadgeStyleWindowMedium = struct {
    pub const id: u32 = 0x010102af;
    pub const format: u32 = 0x00000001;
};

pub const quickContactBadgeStyleWindowSmall = struct {
    pub const id: u32 = 0x010102ae;
    pub const format: u32 = 0x00000001;
};

pub const radioButtonStyle = struct {
    pub const id: u32 = 0x0101007e;
    pub const format: u32 = 0x00000001;
};

pub const radius = struct {
    pub const id: u32 = 0x010101a8;
    pub const format: u32 = 0x00000040;
};

pub const rating = struct {
    pub const id: u32 = 0x01010145;
    pub const format: u32 = 0x00000020;
};

pub const ratingBarStyle = struct {
    pub const id: u32 = 0x0101007c;
    pub const format: u32 = 0x00000001;
};

pub const ratingBarStyleIndicator = struct {
    pub const id: u32 = 0x01010210;
    pub const format: u32 = 0x00000001;
};

pub const ratingBarStyleSmall = struct {
    pub const id: u32 = 0x0101007d;
    pub const format: u32 = 0x00000001;
};

pub const readPermission = struct {
    pub const id: u32 = 0x01010007;
    pub const format: u32 = 0x00000002;
};

pub const recognitionService = struct {
    pub const id: u32 = 0x0101049c;
    pub const format: u32 = 0x00000002;
};

pub const recreateOnConfigChanges = struct {
    pub const id: u32 = 0x01010547;
    pub const format: u32 = 0x00020000;
    pub const mcc: u32 = 0x00000001;
    pub const mnc: u32 = 0x00000002;
};

pub const recycleEnabled = struct {
    pub const id: u32 = 0x01010559;
    pub const format: u32 = 0x00000008;
};

pub const relinquishTaskIdentity = struct {
    pub const id: u32 = 0x01010476;
    pub const format: u32 = 0x00000008;
};

pub const reparent = struct {
    pub const id: u32 = 0x010104bc;
    pub const format: u32 = 0x00000008;
};

pub const reparentWithOverlay = struct {
    pub const id: u32 = 0x010104bd;
    pub const format: u32 = 0x00000008;
};

pub const repeatCount = struct {
    pub const id: u32 = 0x010101bf;
    pub const format: u32 = 0x00010004;
    pub const infinite: u32 = 0xffffffff;
};

pub const repeatMode = struct {
    pub const id: u32 = 0x010101c0;
    pub const format: u32 = 0x00010000;
    pub const restart: u32 = 0x00000001;
    pub const reverse: u32 = 0x00000002;
};

pub const reqFiveWayNav = struct {
    pub const id: u32 = 0x01010232;
    pub const format: u32 = 0x00000008;
};

pub const reqHardKeyboard = struct {
    pub const id: u32 = 0x01010229;
    pub const format: u32 = 0x00000008;
};

pub const reqKeyboardType = struct {
    pub const id: u32 = 0x01010228;
    pub const format: u32 = 0x00010000;
    pub const nokeys: u32 = 0x00000001;
    pub const qwerty: u32 = 0x00000002;
    pub const twelvekey: u32 = 0x00000003;
    pub const @"undefined": u32 = 0x00000000;
};

pub const reqNavigation = struct {
    pub const id: u32 = 0x0101022a;
    pub const format: u32 = 0x00010000;
    pub const dpad: u32 = 0x00000002;
    pub const nonav: u32 = 0x00000001;
    pub const trackball: u32 = 0x00000003;
    pub const @"undefined": u32 = 0x00000000;
    pub const wheel: u32 = 0x00000004;
};

pub const reqTouchScreen = struct {
    pub const id: u32 = 0x01010227;
    pub const format: u32 = 0x00010000;
    pub const finger: u32 = 0x00000003;
    pub const notouch: u32 = 0x00000001;
    pub const stylus: u32 = 0x00000002;
    pub const @"undefined": u32 = 0x00000000;
};

pub const requestLegacyExternalStorage = struct {
    pub const id: u32 = 0x01010603;
    pub const format: u32 = 0x00000008;
};

pub const requestRawExternalStorageAccess = struct {
    pub const id: u32 = 0x01010645;
    pub const format: u32 = 0x00000008;
};

pub const requireContentUriPermissionFromCaller = struct {
    pub const id: u32 = 0x0101069b;
    pub const format: u32 = 0x00010002;
    pub const none: u32 = 0x00000000;
    pub const read: u32 = 0x00000001;
    pub const readAndWrite: u32 = 0x00000004;
    pub const readOrWrite: u32 = 0x00000003;
    pub const write: u32 = 0x00000002;
};

pub const requireDeviceScreenOn = struct {
    pub const id: u32 = 0x0101061d;
    pub const format: u32 = 0x00000008;
};

pub const requireDeviceUnlock = struct {
    pub const id: u32 = 0x010103ec;
    pub const format: u32 = 0x00000008;
};

pub const required = struct {
    pub const id: u32 = 0x0101028e;
    pub const format: u32 = 0x00000008;
};

pub const requiredAccountType = struct {
    pub const id: u32 = 0x010103d6;
    pub const format: u32 = 0x00000002;
};

pub const requiredDisplayCategory = struct {
    pub const id: u32 = 0x01010679;
    pub const format: u32 = 0x00000002;
};

pub const requiredFeature = struct {
    pub const id: u32 = 0x01010554;
    pub const format: u32 = 0x00000002;
};

pub const requiredForAllUsers = struct {
    pub const id: u32 = 0x010103d0;
    pub const format: u32 = 0x00000008;
};

pub const requiredNotFeature = struct {
    pub const id: u32 = 0x01010555;
    pub const format: u32 = 0x00000002;
};

pub const requiredSplitTypes = struct {
    pub const id: u32 = 0x0101064e;
    pub const format: u32 = 0x00000002;
};

pub const requiresFadingEdge = struct {
    pub const id: u32 = 0x010103a5;
    pub const format: u32 = 0x00020000;
    pub const horizontal: u32 = 0x00001000;
    pub const none: u32 = 0x00000000;
    pub const vertical: u32 = 0x00002000;
};

pub const requiresSmallestWidthDp = struct {
    pub const id: u32 = 0x01010364;
    pub const format: u32 = 0x00000004;
};

pub const resetEnabledSettingsOnAppDataCleared = struct {
    pub const id: u32 = 0x01010652;
    pub const format: u32 = 0x00000008;
};

pub const resizeClip = struct {
    pub const id: u32 = 0x010104cf;
    pub const format: u32 = 0x00000008;
};

pub const resizeMode = struct {
    pub const id: u32 = 0x01010363;
    pub const format: u32 = 0x00020004;
    pub const horizontal: u32 = 0x00000001;
    pub const none: u32 = 0x00000000;
    pub const vertical: u32 = 0x00000002;
};

pub const resizeable = struct {
    pub const id: u32 = 0x0101028d;
    pub const format: u32 = 0x00000008;
};

pub const resizeableActivity = struct {
    pub const id: u32 = 0x010104f6;
    pub const format: u32 = 0x00000008;
};

pub const resource = struct {
    pub const id: u32 = 0x01010025;
    pub const format: u32 = 0x00000001;
};

pub const resourcesMap = struct {
    pub const id: u32 = 0x01010609;
    pub const format: u32 = 0x00000001;
};

pub const restoreAnyVersion = struct {
    pub const id: u32 = 0x010102ba;
    pub const format: u32 = 0x00000008;
};

pub const restoreNeedsApplication = struct {
    pub const id: u32 = 0x0101029d;
    pub const format: u32 = 0x00000008;
};

pub const restrictedAccountType = struct {
    pub const id: u32 = 0x010103d5;
    pub const format: u32 = 0x00000002;
};

pub const restrictionType = struct {
    pub const id: u32 = 0x01010493;
    pub const format: u32 = 0x00010000;
    pub const @"bool": u32 = 0x00000001;
    pub const bundle: u32 = 0x00000007;
    pub const bundle_array: u32 = 0x00000008;
    pub const choice: u32 = 0x00000002;
    pub const hidden: u32 = 0x00000000;
    pub const integer: u32 = 0x00000005;
    pub const @"multi-select": u32 = 0x00000004;
    pub const string: u32 = 0x00000006;
};

pub const resumeWhilePausing = struct {
    pub const id: u32 = 0x010104b2;
    pub const format: u32 = 0x00000008;
};

pub const reversible = struct {
    pub const id: u32 = 0x0101044b;
    pub const format: u32 = 0x00000008;
};

pub const revisionCode = struct {
    pub const id: u32 = 0x010104d5;
    pub const format: u32 = 0x00000004;
};

pub const right = struct {
    pub const id: u32 = 0x010101af;
    pub const format: u32 = 0x00000040;
};

pub const ringtonePreferenceStyle = struct {
    pub const id: u32 = 0x01010093;
    pub const format: u32 = 0x00000001;
};

pub const ringtoneType = struct {
    pub const id: u32 = 0x010101f9;
    pub const format: u32 = 0x00020000;
    pub const alarm: u32 = 0x00000004;
    pub const all: u32 = 0x00000007;
    pub const notification: u32 = 0x00000002;
    pub const ringtone: u32 = 0x00000001;
};

pub const rollbackDataPolicy = struct {
    pub const id: u32 = 0x01010617;
    pub const format: u32 = 0x00010000;
    pub const restore: u32 = 0x00000000;
    pub const retain: u32 = 0x00000002;
    pub const wipe: u32 = 0x00000001;
};

pub const rotation = struct {
    pub const id: u32 = 0x01010326;
    pub const format: u32 = 0x00000020;
};

pub const rotationAnimation = struct {
    pub const id: u32 = 0x0101053a;
    pub const format: u32 = 0x00020000;
    pub const crossfade: u32 = 0x00000001;
    pub const jumpcut: u32 = 0x00000002;
    pub const rotate: u32 = 0x00000000;
    pub const seamless: u32 = 0x00000003;
};

pub const rotationX = struct {
    pub const id: u32 = 0x01010327;
    pub const format: u32 = 0x00000020;
};

pub const rotationY = struct {
    pub const id: u32 = 0x01010328;
    pub const format: u32 = 0x00000020;
};

pub const roundIcon = struct {
    pub const id: u32 = 0x0101052c;
    pub const format: u32 = 0x00000001;
};

pub const rowCount = struct {
    pub const id: u32 = 0x01010375;
    pub const format: u32 = 0x00000004;
};

pub const rowDelay = struct {
    pub const id: u32 = 0x010101d0;
    pub const format: u32 = 0x000000a0;
};

pub const rowEdgeFlags = struct {
    pub const id: u32 = 0x01010241;
    pub const format: u32 = 0x00020000;
    pub const bottom: u32 = 0x00000008;
    pub const top: u32 = 0x00000004;
};

pub const rowHeight = struct {
    pub const id: u32 = 0x01010132;
    pub const format: u32 = 0x00000040;
};

pub const rowOrderPreserved = struct {
    pub const id: u32 = 0x01010376;
    pub const format: u32 = 0x00000008;
};

pub const saveEnabled = struct {
    pub const id: u32 = 0x010100e7;
    pub const format: u32 = 0x00000008;
};

pub const scaleGravity = struct {
    pub const id: u32 = 0x010101fe;
    pub const format: u32 = 0x00020000;
    pub const bottom: u32 = 0x00000050;
    pub const center: u32 = 0x00000011;
    pub const center_horizontal: u32 = 0x00000001;
    pub const center_vertical: u32 = 0x00000010;
    pub const clip_horizontal: u32 = 0x00000008;
    pub const clip_vertical: u32 = 0x00000080;
    pub const end: u32 = 0x00800005;
    pub const fill: u32 = 0x00000077;
    pub const fill_horizontal: u32 = 0x00000007;
    pub const fill_vertical: u32 = 0x00000070;
    pub const left: u32 = 0x00000003;
    pub const right: u32 = 0x00000005;
    pub const start: u32 = 0x00800003;
    pub const top: u32 = 0x00000030;
};

pub const scaleHeight = struct {
    pub const id: u32 = 0x010101fd;
    pub const format: u32 = 0x00000002;
};

pub const scaleType = struct {
    pub const id: u32 = 0x0101011d;
    pub const format: u32 = 0x00010000;
    pub const center: u32 = 0x00000005;
    pub const centerCrop: u32 = 0x00000006;
    pub const centerInside: u32 = 0x00000007;
    pub const fitCenter: u32 = 0x00000003;
    pub const fitEnd: u32 = 0x00000004;
    pub const fitStart: u32 = 0x00000002;
    pub const fitXY: u32 = 0x00000001;
    pub const matrix: u32 = 0x00000000;
};

pub const scaleWidth = struct {
    pub const id: u32 = 0x010101fc;
    pub const format: u32 = 0x00000002;
};

pub const scaleX = struct {
    pub const id: u32 = 0x01010324;
    pub const format: u32 = 0x00000020;
};

pub const scaleY = struct {
    pub const id: u32 = 0x01010325;
    pub const format: u32 = 0x00000020;
};

pub const scheme = struct {
    pub const id: u32 = 0x01010027;
    pub const format: u32 = 0x00000002;
};

pub const screenDensity = struct {
    pub const id: u32 = 0x010102cb;
    pub const format: u32 = 0x00010004;
    pub const hdpi: u32 = 0x000000f0;
    pub const ldpi: u32 = 0x00000078;
    pub const mdpi: u32 = 0x000000a0;
    pub const xhdpi: u32 = 0x00000140;
    pub const xxhdpi: u32 = 0x000001e0;
    pub const xxxhdpi: u32 = 0x00000280;
};

pub const screenOrientation = struct {
    pub const id: u32 = 0x0101001e;
    pub const format: u32 = 0x00010000;
    pub const behind: u32 = 0x00000003;
    pub const fullSensor: u32 = 0x0000000a;
    pub const fullUser: u32 = 0x0000000d;
    pub const landscape: u32 = 0x00000000;
    pub const locked: u32 = 0x0000000e;
    pub const nosensor: u32 = 0x00000005;
    pub const portrait: u32 = 0x00000001;
    pub const reverseLandscape: u32 = 0x00000008;
    pub const reversePortrait: u32 = 0x00000009;
    pub const sensor: u32 = 0x00000004;
    pub const sensorLandscape: u32 = 0x00000006;
    pub const sensorPortrait: u32 = 0x00000007;
    pub const unspecified: u32 = 0xffffffff;
    pub const user: u32 = 0x00000002;
    pub const userLandscape: u32 = 0x0000000b;
    pub const userPortrait: u32 = 0x0000000c;
};

pub const screenReaderFocusable = struct {
    pub const id: u32 = 0x01010574;
    pub const format: u32 = 0x00000008;
};

pub const screenSize = struct {
    pub const id: u32 = 0x010102ca;
    pub const format: u32 = 0x00010000;
    pub const large: u32 = 0x00000190;
    pub const normal: u32 = 0x0000012c;
    pub const small: u32 = 0x000000c8;
    pub const xlarge: u32 = 0x000001f4;
};

pub const scrollHorizontally = struct {
    pub const id: u32 = 0x0101015b;
    pub const format: u32 = 0x00000008;
};

pub const scrollIndicators = struct {
    pub const id: u32 = 0x010104e6;
    pub const format: u32 = 0x00020000;
    pub const bottom: u32 = 0x00000002;
    pub const end: u32 = 0x00000020;
    pub const left: u32 = 0x00000004;
    pub const none: u32 = 0x00000000;
    pub const right: u32 = 0x00000008;
    pub const start: u32 = 0x00000010;
    pub const top: u32 = 0x00000001;
};

pub const scrollViewStyle = struct {
    pub const id: u32 = 0x01010080;
    pub const format: u32 = 0x00000001;
};

pub const scrollX = struct {
    pub const id: u32 = 0x010100d2;
    pub const format: u32 = 0x00000040;
};

pub const scrollY = struct {
    pub const id: u32 = 0x010100d3;
    pub const format: u32 = 0x00000040;
};

pub const scrollbarAlwaysDrawHorizontalTrack = struct {
    pub const id: u32 = 0x01010068;
    pub const format: u32 = 0x00000008;
};

pub const scrollbarAlwaysDrawVerticalTrack = struct {
    pub const id: u32 = 0x01010069;
    pub const format: u32 = 0x00000008;
};

pub const scrollbarDefaultDelayBeforeFade = struct {
    pub const id: u32 = 0x010102a9;
    pub const format: u32 = 0x00000004;
};

pub const scrollbarFadeDuration = struct {
    pub const id: u32 = 0x010102a8;
    pub const format: u32 = 0x00000004;
};

pub const scrollbarSize = struct {
    pub const id: u32 = 0x01010063;
    pub const format: u32 = 0x00000040;
};

pub const scrollbarStyle = struct {
    pub const id: u32 = 0x0101007f;
    pub const format: u32 = 0x00010000;
    pub const insideInset: u32 = 0x01000000;
    pub const insideOverlay: u32 = 0x00000000;
    pub const outsideInset: u32 = 0x03000000;
    pub const outsideOverlay: u32 = 0x02000000;
};

pub const scrollbarThumbHorizontal = struct {
    pub const id: u32 = 0x01010064;
    pub const format: u32 = 0x00000001;
};

pub const scrollbarThumbVertical = struct {
    pub const id: u32 = 0x01010065;
    pub const format: u32 = 0x00000001;
};

pub const scrollbarTrackHorizontal = struct {
    pub const id: u32 = 0x01010066;
    pub const format: u32 = 0x00000001;
};

pub const scrollbarTrackVertical = struct {
    pub const id: u32 = 0x01010067;
    pub const format: u32 = 0x00000001;
};

pub const scrollbars = struct {
    pub const id: u32 = 0x010100de;
    pub const format: u32 = 0x00020000;
    pub const horizontal: u32 = 0x00000100;
    pub const none: u32 = 0x00000000;
    pub const vertical: u32 = 0x00000200;
};

pub const scrollingCache = struct {
    pub const id: u32 = 0x010100fe;
    pub const format: u32 = 0x00000008;
};

pub const searchButtonText = struct {
    pub const id: u32 = 0x01010205;
    pub const format: u32 = 0x00000002;
};

pub const searchHintIcon = struct {
    pub const id: u32 = 0x010104d4;
    pub const format: u32 = 0x00000001;
};

pub const searchIcon = struct {
    pub const id: u32 = 0x01010483;
    pub const format: u32 = 0x00000001;
};

pub const searchMode = struct {
    pub const id: u32 = 0x010101d5;
    pub const format: u32 = 0x00020000;
    pub const queryRewriteFromData: u32 = 0x00000010;
    pub const queryRewriteFromText: u32 = 0x00000020;
    pub const showSearchIconAsBadge: u32 = 0x00000008;
    pub const showSearchLabelAsBadge: u32 = 0x00000004;
};

pub const searchResultHighlightColor = struct {
    pub const id: u32 = 0x01010682;
    pub const format: u32 = 0x00000010;
};

pub const searchSettingsDescription = struct {
    pub const id: u32 = 0x0101028a;
    pub const format: u32 = 0x00000002;
};

pub const searchSuggestAuthority = struct {
    pub const id: u32 = 0x010101d6;
    pub const format: u32 = 0x00000002;
};

pub const searchSuggestIntentAction = struct {
    pub const id: u32 = 0x010101d9;
    pub const format: u32 = 0x00000002;
};

pub const searchSuggestIntentData = struct {
    pub const id: u32 = 0x010101da;
    pub const format: u32 = 0x00000002;
};

pub const searchSuggestPath = struct {
    pub const id: u32 = 0x010101d7;
    pub const format: u32 = 0x00000002;
};

pub const searchSuggestSelection = struct {
    pub const id: u32 = 0x010101d8;
    pub const format: u32 = 0x00000002;
};

pub const searchSuggestThreshold = struct {
    pub const id: u32 = 0x0101026d;
    pub const format: u32 = 0x00000004;
};

pub const searchViewStyle = struct {
    pub const id: u32 = 0x01010480;
    pub const format: u32 = 0x00000001;
};

pub const secondaryContentAlpha = struct {
    pub const id: u32 = 0x01010553;
    pub const format: u32 = 0x00000020;
};

pub const secondaryProgress = struct {
    pub const id: u32 = 0x01010138;
    pub const format: u32 = 0x00000004;
};

pub const secondaryProgressTint = struct {
    pub const id: u32 = 0x01010467;
    pub const format: u32 = 0x00000010;
};

pub const secondaryProgressTintMode = struct {
    pub const id: u32 = 0x01010468;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const secureElementName = struct {
    pub const id: u32 = 0x01010602;
    pub const format: u32 = 0x00000002;
};

pub const seekBarStyle = struct {
    pub const id: u32 = 0x0101007b;
    pub const format: u32 = 0x00000001;
};

pub const segmentedButtonStyle = struct {
    pub const id: u32 = 0x01010330;
    pub const format: u32 = 0x00000001;
};

pub const selectAllOnFocus = struct {
    pub const id: u32 = 0x0101015e;
    pub const format: u32 = 0x00000008;
};

pub const selectable = struct {
    pub const id: u32 = 0x010101e6;
    pub const format: u32 = 0x00000008;
};

pub const selectableAsDefault = struct {
    pub const id: u32 = 0x01010640;
    pub const format: u32 = 0x00000008;
};

pub const selectableItemBackground = struct {
    pub const id: u32 = 0x0101030e;
    pub const format: u32 = 0x00000001;
};

pub const selectableItemBackgroundBorderless = struct {
    pub const id: u32 = 0x0101045c;
    pub const format: u32 = 0x00000001;
};

pub const selectedDateVerticalBar = struct {
    pub const id: u32 = 0x01010347;
    pub const format: u32 = 0x00000001;
};

pub const selectedWeekBackgroundColor = struct {
    pub const id: u32 = 0x01010342;
    pub const format: u32 = 0x00000011;
};

pub const selectionDividerHeight = struct {
    pub const id: u32 = 0x01010598;
    pub const format: u32 = 0x00000040;
};

pub const sessionService = struct {
    pub const id: u32 = 0x0101043d;
    pub const format: u32 = 0x00000002;
};

pub const settingsActivity = struct {
    pub const id: u32 = 0x01010225;
    pub const format: u32 = 0x00000002;
};

pub const settingsSliceUri = struct {
    pub const id: u32 = 0x01010593;
    pub const format: u32 = 0x00000002;
};

pub const settingsSubtitle = struct {
    pub const id: u32 = 0x01010686;
    pub const format: u32 = 0x00000002;
};

pub const setupActivity = struct {
    pub const id: u32 = 0x010103f6;
    pub const format: u32 = 0x00000002;
};

pub const shadowColor = struct {
    pub const id: u32 = 0x01010161;
    pub const format: u32 = 0x00000010;
};

pub const shadowDx = struct {
    pub const id: u32 = 0x01010162;
    pub const format: u32 = 0x00000020;
};

pub const shadowDy = struct {
    pub const id: u32 = 0x01010163;
    pub const format: u32 = 0x00000020;
};

pub const shadowRadius = struct {
    pub const id: u32 = 0x01010164;
    pub const format: u32 = 0x00000020;
};

pub const shape = struct {
    pub const id: u32 = 0x0101019a;
    pub const format: u32 = 0x00010000;
    pub const arc: u32 = 0x00000004;
    pub const line: u32 = 0x00000002;
    pub const oval: u32 = 0x00000001;
    pub const rectangle: u32 = 0x00000000;
    pub const ring: u32 = 0x00000003;
};

pub const shareInterpolator = struct {
    pub const id: u32 = 0x010101bb;
    pub const format: u32 = 0x00000008;
};

pub const sharedUserId = struct {
    pub const id: u32 = 0x0101000b;
    pub const format: u32 = 0x00000002;
};

pub const sharedUserLabel = struct {
    pub const id: u32 = 0x01010261;
    pub const format: u32 = 0x00000001;
};

pub const sharedUserMaxSdkVersion = struct {
    pub const id: u32 = 0x0101064d;
    pub const format: u32 = 0x00000004;
};

pub const shell = struct {
    pub const id: u32 = 0x01010594;
    pub const format: u32 = 0x00000008;
};

pub const shiftDrawingOffsetForStartOverhang = struct {
    pub const id: u32 = 0x010106a2;
    pub const format: u32 = 0x00000008;
};

pub const shortcutDisabledMessage = struct {
    pub const id: u32 = 0x0101052b;
    pub const format: u32 = 0x00000001;
};

pub const shortcutId = struct {
    pub const id: u32 = 0x01010528;
    pub const format: u32 = 0x00000002;
};

pub const shortcutLongLabel = struct {
    pub const id: u32 = 0x0101052a;
    pub const format: u32 = 0x00000001;
};

pub const shortcutShortLabel = struct {
    pub const id: u32 = 0x01010529;
    pub const format: u32 = 0x00000001;
};

pub const shouldDefaultToObserveMode = struct {
    pub const id: u32 = 0x010106a0;
    pub const format: u32 = 0x00000008;
};

pub const shouldDisableView = struct {
    pub const id: u32 = 0x010101ee;
    pub const format: u32 = 0x00000008;
};

pub const shouldUseDefaultUnfoldTransition = struct {
    pub const id: u32 = 0x0101064c;
    pub const format: u32 = 0x00000008;
};

pub const showAsAction = struct {
    pub const id: u32 = 0x010102d9;
    pub const format: u32 = 0x00020000;
    pub const always: u32 = 0x00000002;
    pub const collapseActionView: u32 = 0x00000008;
    pub const ifRoom: u32 = 0x00000001;
    pub const never: u32 = 0x00000000;
    pub const withText: u32 = 0x00000004;
};

pub const showBackdrop = struct {
    pub const id: u32 = 0x0101065c;
    pub const format: u32 = 0x00000008;
};

pub const showClockAndComplications = struct {
    pub const id: u32 = 0x01010654;
    pub const format: u32 = 0x00000008;
};

pub const showDefault = struct {
    pub const id: u32 = 0x010101fa;
    pub const format: u32 = 0x00000008;
};

pub const showDividers = struct {
    pub const id: u32 = 0x01010329;
    pub const format: u32 = 0x00020000;
    pub const beginning: u32 = 0x00000001;
    pub const end: u32 = 0x00000004;
    pub const middle: u32 = 0x00000002;
    pub const none: u32 = 0x00000000;
};

pub const showForAllUsers = struct {
    pub const id: u32 = 0x010104ef;
    pub const format: u32 = 0x00000008;
};

pub const showInInputMethodPicker = struct {
    pub const id: u32 = 0x01010648;
    pub const format: u32 = 0x00000008;
};

pub const showMetadataInPreview = struct {
    pub const id: u32 = 0x0101052f;
    pub const format: u32 = 0x00000008;
};

pub const showOnLockScreen = struct {
    pub const id: u32 = 0x010103c9;
    pub const format: u32 = 0x00000008;
};

pub const showSilent = struct {
    pub const id: u32 = 0x010101fb;
    pub const format: u32 = 0x00000008;
};

pub const showText = struct {
    pub const id: u32 = 0x010104ad;
    pub const format: u32 = 0x00000008;
};

pub const showWeekNumber = struct {
    pub const id: u32 = 0x0101033e;
    pub const format: u32 = 0x00000008;
};

pub const showWhenLocked = struct {
    pub const id: u32 = 0x01010569;
    pub const format: u32 = 0x00000008;
};

pub const shownWeekCount = struct {
    pub const id: u32 = 0x01010341;
    pub const format: u32 = 0x00000004;
};

pub const shrinkColumns = struct {
    pub const id: u32 = 0x0101014a;
    pub const format: u32 = 0x00000002;
};

pub const singleLine = struct {
    pub const id: u32 = 0x0101015d;
    pub const format: u32 = 0x00000008;
};

pub const singleLineTitle = struct {
    pub const id: u32 = 0x0101055c;
    pub const format: u32 = 0x00000008;
};

pub const singleUser = struct {
    pub const id: u32 = 0x010103bf;
    pub const format: u32 = 0x00000008;
};

pub const slideEdge = struct {
    pub const id: u32 = 0x01010430;
    pub const format: u32 = 0x00010000;
    pub const bottom: u32 = 0x00000050;
    pub const end: u32 = 0x00800005;
    pub const left: u32 = 0x00000003;
    pub const right: u32 = 0x00000005;
    pub const start: u32 = 0x00800003;
    pub const top: u32 = 0x00000030;
};

pub const smallIcon = struct {
    pub const id: u32 = 0x0101029e;
    pub const format: u32 = 0x00000001;
};

pub const smallScreens = struct {
    pub const id: u32 = 0x01010284;
    pub const format: u32 = 0x00000008;
};

pub const smoothScrollbar = struct {
    pub const id: u32 = 0x01010231;
    pub const format: u32 = 0x00000008;
};

pub const soundEffectsEnabled = struct {
    pub const id: u32 = 0x01010215;
    pub const format: u32 = 0x00000008;
};

pub const spacing = struct {
    pub const id: u32 = 0x01010113;
    pub const format: u32 = 0x00000040;
};

pub const spinnerDropDownItemStyle = struct {
    pub const id: u32 = 0x01010087;
    pub const format: u32 = 0x00000001;
};

pub const spinnerItemStyle = struct {
    pub const id: u32 = 0x01010089;
    pub const format: u32 = 0x00000001;
};

pub const spinnerMode = struct {
    pub const id: u32 = 0x010102f1;
    pub const format: u32 = 0x00010000;
    pub const dialog: u32 = 0x00000000;
    pub const dropdown: u32 = 0x00000001;
};

pub const spinnerStyle = struct {
    pub const id: u32 = 0x01010081;
    pub const format: u32 = 0x00000001;
};

pub const spinnersShown = struct {
    pub const id: u32 = 0x0101034b;
    pub const format: u32 = 0x00000008;
};

pub const splashScreenTheme = struct {
    pub const id: u32 = 0x01010631;
    pub const format: u32 = 0x00000001;
};

pub const splitMotionEvents = struct {
    pub const id: u32 = 0x010102ef;
    pub const format: u32 = 0x00000008;
};

pub const splitName = struct {
    pub const id: u32 = 0x01010549;
    pub const format: u32 = 0x00000002;
};

pub const splitTrack = struct {
    pub const id: u32 = 0x0101044c;
    pub const format: u32 = 0x00000008;
};

pub const splitTypes = struct {
    pub const id: u32 = 0x0101064f;
    pub const format: u32 = 0x00000002;
};

pub const spotShadowAlpha = struct {
    pub const id: u32 = 0x010104bf;
    pub const format: u32 = 0x00000020;
};

pub const src = struct {
    pub const id: u32 = 0x01010119;
    pub const format: u32 = 0x00000011;
};

pub const ssp = struct {
    pub const id: u32 = 0x010103e3;
    pub const format: u32 = 0x00000002;
};

pub const sspAdvancedPattern = struct {
    pub const id: u32 = 0x01010621;
    pub const format: u32 = 0x00000002;
};

pub const sspPattern = struct {
    pub const id: u32 = 0x010103e5;
    pub const format: u32 = 0x00000002;
};

pub const sspPrefix = struct {
    pub const id: u32 = 0x010103e4;
    pub const format: u32 = 0x00000002;
};

pub const sspSuffix = struct {
    pub const id: u32 = 0x0101061f;
    pub const format: u32 = 0x00000002;
};

pub const stackFromBottom = struct {
    pub const id: u32 = 0x010100fd;
    pub const format: u32 = 0x00000008;
};

pub const stackViewStyle = struct {
    pub const id: u32 = 0x0101043e;
    pub const format: u32 = 0x00000001;
};

pub const starStyle = struct {
    pub const id: u32 = 0x01010082;
    pub const format: u32 = 0x00000001;
};

pub const start = struct {
    pub const id: u32 = 0x010104db;
    pub const format: u32 = 0x00000040;
};

pub const startColor = struct {
    pub const id: u32 = 0x0101019d;
    pub const format: u32 = 0x00000010;
};

pub const startDelay = struct {
    pub const id: u32 = 0x010103e2;
    pub const format: u32 = 0x00000004;
};

pub const startOffset = struct {
    pub const id: u32 = 0x010101be;
    pub const format: u32 = 0x00000004;
};

pub const startX = struct {
    pub const id: u32 = 0x01010510;
    pub const format: u32 = 0x00000020;
};

pub const startY = struct {
    pub const id: u32 = 0x01010511;
    pub const format: u32 = 0x00000020;
};

pub const startYear = struct {
    pub const id: u32 = 0x0101017c;
    pub const format: u32 = 0x00000004;
};

pub const stateListAnimator = struct {
    pub const id: u32 = 0x01010448;
    pub const format: u32 = 0x00000001;
};

pub const stateNotNeeded = struct {
    pub const id: u32 = 0x01010016;
    pub const format: u32 = 0x00000008;
};

pub const state_above_anchor = struct {
    pub const id: u32 = 0x010100aa;
    pub const format: u32 = 0x00000008;
};

pub const state_accelerated = struct {
    pub const id: u32 = 0x0101031b;
    pub const format: u32 = 0x00000008;
};

pub const state_activated = struct {
    pub const id: u32 = 0x010102fe;
    pub const format: u32 = 0x00000008;
};

pub const state_active = struct {
    pub const id: u32 = 0x010100a2;
    pub const format: u32 = 0x00000008;
};

pub const state_checkable = struct {
    pub const id: u32 = 0x0101009f;
    pub const format: u32 = 0x00000008;
};

pub const state_checked = struct {
    pub const id: u32 = 0x010100a0;
    pub const format: u32 = 0x00000008;
};

pub const state_drag_can_accept = struct {
    pub const id: u32 = 0x01010368;
    pub const format: u32 = 0x00000008;
};

pub const state_drag_hovered = struct {
    pub const id: u32 = 0x01010369;
    pub const format: u32 = 0x00000008;
};

pub const state_empty = struct {
    pub const id: u32 = 0x010100a9;
    pub const format: u32 = 0x00000008;
};

pub const state_enabled = struct {
    pub const id: u32 = 0x0101009e;
    pub const format: u32 = 0x00000008;
};

pub const state_expanded = struct {
    pub const id: u32 = 0x010100a8;
    pub const format: u32 = 0x00000008;
};

pub const state_first = struct {
    pub const id: u32 = 0x010100a4;
    pub const format: u32 = 0x00000008;
};

pub const state_focused = struct {
    pub const id: u32 = 0x0101009c;
    pub const format: u32 = 0x00000008;
};

pub const state_hovered = struct {
    pub const id: u32 = 0x01010367;
    pub const format: u32 = 0x00000008;
};

pub const state_last = struct {
    pub const id: u32 = 0x010100a6;
    pub const format: u32 = 0x00000008;
};

pub const state_long_pressable = struct {
    pub const id: u32 = 0x0101023c;
    pub const format: u32 = 0x00000008;
};

pub const state_middle = struct {
    pub const id: u32 = 0x010100a5;
    pub const format: u32 = 0x00000008;
};

pub const state_multiline = struct {
    pub const id: u32 = 0x0101034d;
    pub const format: u32 = 0x00000008;
};

pub const state_pressed = struct {
    pub const id: u32 = 0x010100a7;
    pub const format: u32 = 0x00000008;
};

pub const state_selected = struct {
    pub const id: u32 = 0x010100a1;
    pub const format: u32 = 0x00000008;
};

pub const state_single = struct {
    pub const id: u32 = 0x010100a3;
    pub const format: u32 = 0x00000008;
};

pub const state_window_focused = struct {
    pub const id: u32 = 0x0101009d;
    pub const format: u32 = 0x00000008;
};

pub const staticWallpaperPreview = struct {
    pub const id: u32 = 0x01010331;
    pub const format: u32 = 0x00000001;
};

pub const statusBarColor = struct {
    pub const id: u32 = 0x01010451;
    pub const format: u32 = 0x00000010;
};

pub const stepSize = struct {
    pub const id: u32 = 0x01010146;
    pub const format: u32 = 0x00000020;
};

pub const stopWithTask = struct {
    pub const id: u32 = 0x0101036a;
    pub const format: u32 = 0x00000008;
};

pub const streamType = struct {
    pub const id: u32 = 0x01010209;
    pub const format: u32 = 0x00010000;
    pub const alarm: u32 = 0x00000004;
    pub const music: u32 = 0x00000003;
    pub const ring: u32 = 0x00000002;
    pub const system: u32 = 0x00000001;
    pub const voice: u32 = 0x00000000;
};

pub const stretchColumns = struct {
    pub const id: u32 = 0x01010149;
    pub const format: u32 = 0x00000002;
};

pub const stretchMode = struct {
    pub const id: u32 = 0x01010116;
    pub const format: u32 = 0x00010000;
    pub const columnWidth: u32 = 0x00000002;
    pub const none: u32 = 0x00000000;
    pub const spacingWidth: u32 = 0x00000001;
    pub const spacingWidthUniform: u32 = 0x00000003;
};

pub const strokeAlpha = struct {
    pub const id: u32 = 0x010104cb;
    pub const format: u32 = 0x00000020;
};

pub const strokeColor = struct {
    pub const id: u32 = 0x01010406;
    pub const format: u32 = 0x00000010;
};

pub const strokeLineCap = struct {
    pub const id: u32 = 0x0101040b;
    pub const format: u32 = 0x00010000;
    pub const butt: u32 = 0x00000000;
    pub const round: u32 = 0x00000001;
    pub const square: u32 = 0x00000002;
};

pub const strokeLineJoin = struct {
    pub const id: u32 = 0x0101040c;
    pub const format: u32 = 0x00010000;
    pub const bevel: u32 = 0x00000002;
    pub const miter: u32 = 0x00000000;
    pub const round: u32 = 0x00000001;
};

pub const strokeMiterLimit = struct {
    pub const id: u32 = 0x0101040d;
    pub const format: u32 = 0x00000020;
};

pub const strokeWidth = struct {
    pub const id: u32 = 0x01010407;
    pub const format: u32 = 0x00000020;
};

pub const stylusHandwritingSettingsActivity = struct {
    pub const id: u32 = 0x01010684;
    pub const format: u32 = 0x00000002;
};

pub const subMenuArrow = struct {
    pub const id: u32 = 0x010104f3;
    pub const format: u32 = 0x00000001;
};

pub const submitBackground = struct {
    pub const id: u32 = 0x01010488;
    pub const format: u32 = 0x00000001;
};

pub const subtitle = struct {
    pub const id: u32 = 0x010102d1;
    pub const format: u32 = 0x00000002;
};

pub const subtitleTextAppearance = struct {
    pub const id: u32 = 0x0101042f;
    pub const format: u32 = 0x00000001;
};

pub const subtitleTextColor = struct {
    pub const id: u32 = 0x010104e4;
    pub const format: u32 = 0x00000010;
};

pub const subtitleTextStyle = struct {
    pub const id: u32 = 0x010102f9;
    pub const format: u32 = 0x00000001;
};

pub const subtypeExtraValue = struct {
    pub const id: u32 = 0x0101039a;
    pub const format: u32 = 0x00000002;
};

pub const subtypeId = struct {
    pub const id: u32 = 0x010103c1;
    pub const format: u32 = 0x00000004;
};

pub const subtypeLocale = struct {
    pub const id: u32 = 0x01010399;
    pub const format: u32 = 0x00000002;
};

pub const suggestActionMsg = struct {
    pub const id: u32 = 0x010101dc;
    pub const format: u32 = 0x00000002;
};

pub const suggestActionMsgColumn = struct {
    pub const id: u32 = 0x010101dd;
    pub const format: u32 = 0x00000002;
};

pub const suggestionRowLayout = struct {
    pub const id: u32 = 0x01010486;
    pub const format: u32 = 0x00000001;
};

pub const summary = struct {
    pub const id: u32 = 0x010101e9;
    pub const format: u32 = 0x00000002;
};

pub const summaryColumn = struct {
    pub const id: u32 = 0x010102a2;
    pub const format: u32 = 0x00000002;
};

pub const summaryOff = struct {
    pub const id: u32 = 0x010101f0;
    pub const format: u32 = 0x00000002;
};

pub const summaryOn = struct {
    pub const id: u32 = 0x010101ef;
    pub const format: u32 = 0x00000002;
};

pub const supplementalDescription = struct {
    pub const id: u32 = 0x010106a8;
    pub const format: u32 = 0x00000002;
};

pub const supportedTypes = struct {
    pub const id: u32 = 0x01010651;
    pub const format: u32 = 0x00000001;
};

pub const supportsAssist = struct {
    pub const id: u32 = 0x010104f0;
    pub const format: u32 = 0x00000008;
};

pub const supportsBatteryGameMode = struct {
    pub const id: u32 = 0x01010656;
    pub const format: u32 = 0x00000008;
};

pub const supportsConnectionlessStylusHandwriting = struct {
    pub const id: u32 = 0x0101069f;
    pub const format: u32 = 0x00000008;
};

pub const supportsInlineSuggestions = struct {
    pub const id: u32 = 0x0101060d;
    pub const format: u32 = 0x00000008;
};

pub const supportsInlineSuggestionsWithTouchExploration = struct {
    pub const id: u32 = 0x0101066d;
    pub const format: u32 = 0x00000008;
};

pub const supportsLaunchVoiceAssistFromKeyguard = struct {
    pub const id: u32 = 0x010104f1;
    pub const format: u32 = 0x00000008;
};

pub const supportsLocalInteraction = struct {
    pub const id: u32 = 0x0101050f;
    pub const format: u32 = 0x00000008;
};

pub const supportsMultipleDisplays = struct {
    pub const id: u32 = 0x01010596;
    pub const format: u32 = 0x00000008;
};

pub const supportsPerformanceGameMode = struct {
    pub const id: u32 = 0x01010657;
    pub const format: u32 = 0x00000008;
};

pub const supportsPictureInPicture = struct {
    pub const id: u32 = 0x010104f7;
    pub const format: u32 = 0x00000008;
};

pub const supportsRtl = struct {
    pub const id: u32 = 0x010103af;
    pub const format: u32 = 0x00000008;
};

pub const supportsStylusHandwriting = struct {
    pub const id: u32 = 0x01010653;
    pub const format: u32 = 0x00000008;
};

pub const supportsSwitchingToNextInputMethod = struct {
    pub const id: u32 = 0x010103eb;
    pub const format: u32 = 0x00000008;
};

pub const supportsUploading = struct {
    pub const id: u32 = 0x0101029b;
    pub const format: u32 = 0x00000008;
};

pub const suppressesSpellChecker = struct {
    pub const id: u32 = 0x01010643;
    pub const format: u32 = 0x00000008;
};

pub const switchMinWidth = struct {
    pub const id: u32 = 0x01010370;
    pub const format: u32 = 0x00000040;
};

pub const switchPadding = struct {
    pub const id: u32 = 0x01010371;
    pub const format: u32 = 0x00000040;
};

pub const switchPreferenceStyle = struct {
    pub const id: u32 = 0x0101036d;
    pub const format: u32 = 0x00000001;
};

pub const switchStyle = struct {
    pub const id: u32 = 0x0101043f;
    pub const format: u32 = 0x00000001;
};

pub const switchTextAppearance = struct {
    pub const id: u32 = 0x0101036e;
    pub const format: u32 = 0x00000001;
};

pub const switchTextOff = struct {
    pub const id: u32 = 0x0101036c;
    pub const format: u32 = 0x00000002;
};

pub const switchTextOn = struct {
    pub const id: u32 = 0x0101036b;
    pub const format: u32 = 0x00000002;
};

pub const syncable = struct {
    pub const id: u32 = 0x01010019;
    pub const format: u32 = 0x00000008;
};

pub const systemUserOnly = struct {
    pub const id: u32 = 0x0101068d;
    pub const format: u32 = 0x00000008;
};

pub const tabStripEnabled = struct {
    pub const id: u32 = 0x010102bd;
    pub const format: u32 = 0x00000008;
};

pub const tabStripLeft = struct {
    pub const id: u32 = 0x010102bb;
    pub const format: u32 = 0x00000001;
};

pub const tabStripRight = struct {
    pub const id: u32 = 0x010102bc;
    pub const format: u32 = 0x00000001;
};

pub const tabWidgetStyle = struct {
    pub const id: u32 = 0x01010083;
    pub const format: u32 = 0x00000001;
};

pub const tag = struct {
    pub const id: u32 = 0x010100d1;
    pub const format: u32 = 0x00000002;
};

pub const targetActivity = struct {
    pub const id: u32 = 0x01010202;
    pub const format: u32 = 0x00000002;
};

pub const targetCellHeight = struct {
    pub const id: u32 = 0x01010635;
    pub const format: u32 = 0x00000004;
};

pub const targetCellWidth = struct {
    pub const id: u32 = 0x01010634;
    pub const format: u32 = 0x00000004;
};

pub const targetClass = struct {
    pub const id: u32 = 0x0101002f;
    pub const format: u32 = 0x00000002;
};

pub const targetDescriptions = struct {
    pub const id: u32 = 0x010103a0;
    pub const format: u32 = 0x00000001;
};

pub const targetId = struct {
    pub const id: u32 = 0x010103dc;
    pub const format: u32 = 0x00000001;
};

pub const targetName = struct {
    pub const id: u32 = 0x0101044d;
    pub const format: u32 = 0x00000002;
};

pub const targetPackage = struct {
    pub const id: u32 = 0x01010021;
    pub const format: u32 = 0x00000002;
};

pub const targetProcesses = struct {
    pub const id: u32 = 0x01010541;
    pub const format: u32 = 0x00000002;
};

pub const targetSandboxVersion = struct {
    pub const id: u32 = 0x0101054c;
    pub const format: u32 = 0x00000004;
};

pub const targetSdkVersion = struct {
    pub const id: u32 = 0x01010270;
    pub const format: u32 = 0x00000006;
};

pub const taskAffinity = struct {
    pub const id: u32 = 0x01010012;
    pub const format: u32 = 0x00000002;
};

pub const taskCloseEnterAnimation = struct {
    pub const id: u32 = 0x010100be;
    pub const format: u32 = 0x00000001;
};

pub const taskCloseExitAnimation = struct {
    pub const id: u32 = 0x010100bf;
    pub const format: u32 = 0x00000001;
};

pub const taskOpenEnterAnimation = struct {
    pub const id: u32 = 0x010100bc;
    pub const format: u32 = 0x00000001;
};

pub const taskOpenExitAnimation = struct {
    pub const id: u32 = 0x010100bd;
    pub const format: u32 = 0x00000001;
};

pub const taskToBackEnterAnimation = struct {
    pub const id: u32 = 0x010100c2;
    pub const format: u32 = 0x00000001;
};

pub const taskToBackExitAnimation = struct {
    pub const id: u32 = 0x010100c3;
    pub const format: u32 = 0x00000001;
};

pub const taskToFrontEnterAnimation = struct {
    pub const id: u32 = 0x010100c0;
    pub const format: u32 = 0x00000001;
};

pub const taskToFrontExitAnimation = struct {
    pub const id: u32 = 0x010100c1;
    pub const format: u32 = 0x00000001;
};

pub const tension = struct {
    pub const id: u32 = 0x0101026a;
    pub const format: u32 = 0x00000020;
};

pub const testOnly = struct {
    pub const id: u32 = 0x01010272;
    pub const format: u32 = 0x00000008;
};

pub const text = struct {
    pub const id: u32 = 0x0101014f;
    pub const format: u32 = 0x00000002;
};

pub const textAlignment = struct {
    pub const id: u32 = 0x010103b1;
    pub const format: u32 = 0x00010004;
    pub const center: u32 = 0x00000004;
    pub const gravity: u32 = 0x00000001;
    pub const inherit: u32 = 0x00000000;
    pub const textEnd: u32 = 0x00000003;
    pub const textStart: u32 = 0x00000002;
    pub const viewEnd: u32 = 0x00000006;
    pub const viewStart: u32 = 0x00000005;
};

pub const textAllCaps = struct {
    pub const id: u32 = 0x0101038c;
    pub const format: u32 = 0x00000008;
};

pub const textAppearance = struct {
    pub const id: u32 = 0x01010034;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceButton = struct {
    pub const id: u32 = 0x01010207;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceInverse = struct {
    pub const id: u32 = 0x01010035;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceLarge = struct {
    pub const id: u32 = 0x01010040;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceLargeInverse = struct {
    pub const id: u32 = 0x01010043;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceLargePopupMenu = struct {
    pub const id: u32 = 0x01010301;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceListItem = struct {
    pub const id: u32 = 0x0101039e;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceListItemSecondary = struct {
    pub const id: u32 = 0x01010432;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceListItemSmall = struct {
    pub const id: u32 = 0x0101039f;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceMedium = struct {
    pub const id: u32 = 0x01010041;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceMediumInverse = struct {
    pub const id: u32 = 0x01010044;
    pub const format: u32 = 0x00000001;
};

pub const textAppearancePopupMenuHeader = struct {
    pub const id: u32 = 0x01010502;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceSearchResultSubtitle = struct {
    pub const id: u32 = 0x010102a0;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceSearchResultTitle = struct {
    pub const id: u32 = 0x010102a1;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceSmall = struct {
    pub const id: u32 = 0x01010042;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceSmallInverse = struct {
    pub const id: u32 = 0x01010045;
    pub const format: u32 = 0x00000001;
};

pub const textAppearanceSmallPopupMenu = struct {
    pub const id: u32 = 0x01010302;
    pub const format: u32 = 0x00000001;
};

pub const textCheckMark = struct {
    pub const id: u32 = 0x01010046;
    pub const format: u32 = 0x00000001;
};

pub const textCheckMarkInverse = struct {
    pub const id: u32 = 0x01010047;
    pub const format: u32 = 0x00000001;
};

pub const textColor = struct {
    pub const id: u32 = 0x01010098;
    pub const format: u32 = 0x00000011;
};

pub const textColorAlertDialogListItem = struct {
    pub const id: u32 = 0x01010306;
    pub const format: u32 = 0x00000011;
};

pub const textColorHighlight = struct {
    pub const id: u32 = 0x01010099;
    pub const format: u32 = 0x00000011;
};

pub const textColorHighlightInverse = struct {
    pub const id: u32 = 0x0101034f;
    pub const format: u32 = 0x00000011;
};

pub const textColorHint = struct {
    pub const id: u32 = 0x0101009a;
    pub const format: u32 = 0x00000011;
};

pub const textColorHintInverse = struct {
    pub const id: u32 = 0x0101003f;
    pub const format: u32 = 0x00000011;
};

pub const textColorLink = struct {
    pub const id: u32 = 0x0101009b;
    pub const format: u32 = 0x00000011;
};

pub const textColorLinkInverse = struct {
    pub const id: u32 = 0x01010350;
    pub const format: u32 = 0x00000011;
};

pub const textColorPrimary = struct {
    pub const id: u32 = 0x01010036;
    pub const format: u32 = 0x00000011;
};

pub const textColorPrimaryDisableOnly = struct {
    pub const id: u32 = 0x01010037;
    pub const format: u32 = 0x00000011;
};

pub const textColorPrimaryInverse = struct {
    pub const id: u32 = 0x01010039;
    pub const format: u32 = 0x00000011;
};

pub const textColorPrimaryInverseDisableOnly = struct {
    pub const id: u32 = 0x0101028b;
    pub const format: u32 = 0x00000011;
};

pub const textColorPrimaryInverseNoDisable = struct {
    pub const id: u32 = 0x0101003d;
    pub const format: u32 = 0x00000011;
};

pub const textColorPrimaryNoDisable = struct {
    pub const id: u32 = 0x0101003b;
    pub const format: u32 = 0x00000011;
};

pub const textColorSecondary = struct {
    pub const id: u32 = 0x01010038;
    pub const format: u32 = 0x00000011;
};

pub const textColorSecondaryInverse = struct {
    pub const id: u32 = 0x0101003a;
    pub const format: u32 = 0x00000011;
};

pub const textColorSecondaryInverseNoDisable = struct {
    pub const id: u32 = 0x0101003e;
    pub const format: u32 = 0x00000011;
};

pub const textColorSecondaryNoDisable = struct {
    pub const id: u32 = 0x0101003c;
    pub const format: u32 = 0x00000011;
};

pub const textColorTertiary = struct {
    pub const id: u32 = 0x01010212;
    pub const format: u32 = 0x00000011;
};

pub const textColorTertiaryInverse = struct {
    pub const id: u32 = 0x01010213;
    pub const format: u32 = 0x00000011;
};

pub const textCursorDrawable = struct {
    pub const id: u32 = 0x01010362;
    pub const format: u32 = 0x00000001;
};

pub const textDirection = struct {
    pub const id: u32 = 0x010103b0;
    pub const format: u32 = 0x00010004;
    pub const anyRtl: u32 = 0x00000002;
    pub const firstStrong: u32 = 0x00000001;
    pub const firstStrongLtr: u32 = 0x00000006;
    pub const firstStrongRtl: u32 = 0x00000007;
    pub const inherit: u32 = 0x00000000;
    pub const locale: u32 = 0x00000005;
    pub const ltr: u32 = 0x00000003;
    pub const rtl: u32 = 0x00000004;
};

pub const textEditNoPasteWindowLayout = struct {
    pub const id: u32 = 0x01010315;
    pub const format: u32 = 0x00000001;
};

pub const textEditPasteWindowLayout = struct {
    pub const id: u32 = 0x01010314;
    pub const format: u32 = 0x00000001;
};

pub const textEditSideNoPasteWindowLayout = struct {
    pub const id: u32 = 0x0101035f;
    pub const format: u32 = 0x00000001;
};

pub const textEditSidePasteWindowLayout = struct {
    pub const id: u32 = 0x0101035e;
    pub const format: u32 = 0x00000001;
};

pub const textEditSuggestionItemLayout = struct {
    pub const id: u32 = 0x01010374;
    pub const format: u32 = 0x00000001;
};

pub const textFilterEnabled = struct {
    pub const id: u32 = 0x010100ff;
    pub const format: u32 = 0x00000008;
};

pub const textFontWeight = struct {
    pub const id: u32 = 0x01010585;
    pub const format: u32 = 0x00000004;
};

pub const textIsSelectable = struct {
    pub const id: u32 = 0x01010316;
    pub const format: u32 = 0x00000008;
};

pub const textLocale = struct {
    pub const id: u32 = 0x01010592;
    pub const format: u32 = 0x00000002;
};

pub const textOff = struct {
    pub const id: u32 = 0x01010125;
    pub const format: u32 = 0x00000002;
};

pub const textOn = struct {
    pub const id: u32 = 0x01010124;
    pub const format: u32 = 0x00000002;
};

pub const textScaleX = struct {
    pub const id: u32 = 0x01010151;
    pub const format: u32 = 0x00000020;
};

pub const textSelectHandle = struct {
    pub const id: u32 = 0x010102c7;
    pub const format: u32 = 0x00000001;
};

pub const textSelectHandleLeft = struct {
    pub const id: u32 = 0x010102c5;
    pub const format: u32 = 0x00000001;
};

pub const textSelectHandleRight = struct {
    pub const id: u32 = 0x010102c6;
    pub const format: u32 = 0x00000001;
};

pub const textSelectHandleWindowStyle = struct {
    pub const id: u32 = 0x010102c8;
    pub const format: u32 = 0x00000001;
};

pub const textSize = struct {
    pub const id: u32 = 0x01010095;
    pub const format: u32 = 0x00000040;
};

pub const textStyle = struct {
    pub const id: u32 = 0x01010097;
    pub const format: u32 = 0x00020000;
    pub const bold: u32 = 0x00000001;
    pub const italic: u32 = 0x00000002;
    pub const normal: u32 = 0x00000000;
};

pub const textSuggestionsWindowStyle = struct {
    pub const id: u32 = 0x01010373;
    pub const format: u32 = 0x00000001;
};

pub const textViewStyle = struct {
    pub const id: u32 = 0x01010084;
    pub const format: u32 = 0x00000001;
};

pub const theme = struct {
    pub const id: u32 = 0x01010000;
    pub const format: u32 = 0x00000001;
};

pub const thickness = struct {
    pub const id: u32 = 0x01010260;
    pub const format: u32 = 0x00000040;
};

pub const thicknessRatio = struct {
    pub const id: u32 = 0x0101019c;
    pub const format: u32 = 0x00000020;
};

pub const thumb = struct {
    pub const id: u32 = 0x01010142;
    pub const format: u32 = 0x00000001;
};

pub const thumbOffset = struct {
    pub const id: u32 = 0x01010143;
    pub const format: u32 = 0x00000040;
};

pub const thumbPosition = struct {
    pub const id: u32 = 0x010104e5;
    pub const format: u32 = 0x00010000;
    pub const inside: u32 = 0x00000001;
    pub const midpoint: u32 = 0x00000000;
};

pub const thumbTextPadding = struct {
    pub const id: u32 = 0x01010372;
    pub const format: u32 = 0x00000040;
};

pub const thumbTint = struct {
    pub const id: u32 = 0x01010471;
    pub const format: u32 = 0x00000010;
};

pub const thumbTintMode = struct {
    pub const id: u32 = 0x01010472;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const thumbnail = struct {
    pub const id: u32 = 0x010102a5;
    pub const format: u32 = 0x00000001;
};

pub const tickMark = struct {
    pub const id: u32 = 0x0101050a;
    pub const format: u32 = 0x00000001;
};

pub const tickMarkTint = struct {
    pub const id: u32 = 0x0101050b;
    pub const format: u32 = 0x00000010;
};

pub const tickMarkTintMode = struct {
    pub const id: u32 = 0x0101050c;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const tileMode = struct {
    pub const id: u32 = 0x01010201;
    pub const format: u32 = 0x00010000;
    pub const clamp: u32 = 0x00000000;
    pub const disabled: u32 = 0xffffffff;
    pub const mirror: u32 = 0x00000002;
    pub const repeat: u32 = 0x00000001;
};

pub const tileModeX = struct {
    pub const id: u32 = 0x01010477;
    pub const format: u32 = 0x00010000;
    pub const clamp: u32 = 0x00000000;
    pub const disabled: u32 = 0xffffffff;
    pub const mirror: u32 = 0x00000002;
    pub const repeat: u32 = 0x00000001;
};

pub const tileModeY = struct {
    pub const id: u32 = 0x01010478;
    pub const format: u32 = 0x00010000;
    pub const clamp: u32 = 0x00000000;
    pub const disabled: u32 = 0xffffffff;
    pub const mirror: u32 = 0x00000002;
    pub const repeat: u32 = 0x00000001;
};

pub const tileService = struct {
    pub const id: u32 = 0x01010667;
    pub const format: u32 = 0x00000002;
};

pub const timePickerDialogTheme = struct {
    pub const id: u32 = 0x0101049e;
    pub const format: u32 = 0x00000001;
};

pub const timePickerMode = struct {
    pub const id: u32 = 0x010104b4;
    pub const format: u32 = 0x00010000;
    pub const clock: u32 = 0x00000002;
    pub const spinner: u32 = 0x00000001;
};

pub const timePickerStyle = struct {
    pub const id: u32 = 0x0101049d;
    pub const format: u32 = 0x00000001;
};

pub const timeZone = struct {
    pub const id: u32 = 0x010103cc;
    pub const format: u32 = 0x00000002;
};

pub const tint = struct {
    pub const id: u32 = 0x01010121;
    pub const format: u32 = 0x00000010;
};

pub const tintMode = struct {
    pub const id: u32 = 0x010103fb;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const title = struct {
    pub const id: u32 = 0x010101e1;
    pub const format: u32 = 0x00000002;
};

pub const titleCondensed = struct {
    pub const id: u32 = 0x010101e2;
    pub const format: u32 = 0x00000002;
};

pub const titleMargin = struct {
    pub const id: u32 = 0x010104f8;
    pub const format: u32 = 0x00000040;
};

pub const titleMarginBottom = struct {
    pub const id: u32 = 0x010104fc;
    pub const format: u32 = 0x00000040;
};

pub const titleMarginEnd = struct {
    pub const id: u32 = 0x010104fa;
    pub const format: u32 = 0x00000040;
};

pub const titleMarginStart = struct {
    pub const id: u32 = 0x010104f9;
    pub const format: u32 = 0x00000040;
};

pub const titleMarginTop = struct {
    pub const id: u32 = 0x010104fb;
    pub const format: u32 = 0x00000040;
};

pub const titleTextAppearance = struct {
    pub const id: u32 = 0x0101042e;
    pub const format: u32 = 0x00000001;
};

pub const titleTextColor = struct {
    pub const id: u32 = 0x010104e3;
    pub const format: u32 = 0x00000010;
};

pub const titleTextStyle = struct {
    pub const id: u32 = 0x010102f8;
    pub const format: u32 = 0x00000001;
};

pub const toAlpha = struct {
    pub const id: u32 = 0x010101cb;
    pub const format: u32 = 0x00000020;
};

pub const toDegrees = struct {
    pub const id: u32 = 0x010101b4;
    pub const format: u32 = 0x00000020;
};

pub const toExtendBottom = struct {
    pub const id: u32 = 0x01010666;
    pub const format: u32 = 0x000000e0;
};

pub const toExtendLeft = struct {
    pub const id: u32 = 0x01010663;
    pub const format: u32 = 0x000000e0;
};

pub const toExtendRight = struct {
    pub const id: u32 = 0x01010665;
    pub const format: u32 = 0x000000e0;
};

pub const toExtendTop = struct {
    pub const id: u32 = 0x01010664;
    pub const format: u32 = 0x000000e0;
};

pub const toId = struct {
    pub const id: u32 = 0x01010449;
    pub const format: u32 = 0x00000001;
};

pub const toScene = struct {
    pub const id: u32 = 0x010103de;
    pub const format: u32 = 0x00000001;
};

pub const toXDelta = struct {
    pub const id: u32 = 0x010101c7;
    pub const format: u32 = 0x000000e0;
};

pub const toXScale = struct {
    pub const id: u32 = 0x010101c3;
    pub const format: u32 = 0x000000e0;
};

pub const toYDelta = struct {
    pub const id: u32 = 0x010101c9;
    pub const format: u32 = 0x000000e0;
};

pub const toYScale = struct {
    pub const id: u32 = 0x010101c5;
    pub const format: u32 = 0x000000e0;
};

pub const toolbarStyle = struct {
    pub const id: u32 = 0x010104aa;
    pub const format: u32 = 0x00000001;
};

pub const tooltipText = struct {
    pub const id: u32 = 0x01010534;
    pub const format: u32 = 0x00000002;
};

pub const top = struct {
    pub const id: u32 = 0x010101ae;
    pub const format: u32 = 0x00000040;
};

pub const topBright = struct {
    pub const id: u32 = 0x010100cb;
    pub const format: u32 = 0x00000011;
};

pub const topDark = struct {
    pub const id: u32 = 0x010100c7;
    pub const format: u32 = 0x00000011;
};

pub const topLeftRadius = struct {
    pub const id: u32 = 0x010101a9;
    pub const format: u32 = 0x00000040;
};

pub const topOffset = struct {
    pub const id: u32 = 0x01010258;
    pub const format: u32 = 0x00000040;
};

pub const topRightRadius = struct {
    pub const id: u32 = 0x010101aa;
    pub const format: u32 = 0x00000040;
};

pub const touchscreenBlocksFocus = struct {
    pub const id: u32 = 0x0101048f;
    pub const format: u32 = 0x00000008;
};

pub const track = struct {
    pub const id: u32 = 0x0101036f;
    pub const format: u32 = 0x00000001;
};

pub const trackTint = struct {
    pub const id: u32 = 0x010104d9;
    pub const format: u32 = 0x00000010;
};

pub const trackTintMode = struct {
    pub const id: u32 = 0x010104da;
    pub const format: u32 = 0x00010000;
    pub const add: u32 = 0x00000010;
    pub const multiply: u32 = 0x0000000e;
    pub const screen: u32 = 0x0000000f;
    pub const src_atop: u32 = 0x00000009;
    pub const src_in: u32 = 0x00000005;
    pub const src_over: u32 = 0x00000003;
};

pub const transcriptMode = struct {
    pub const id: u32 = 0x01010100;
    pub const format: u32 = 0x00010000;
    pub const alwaysScroll: u32 = 0x00000002;
    pub const disabled: u32 = 0x00000000;
    pub const normal: u32 = 0x00000001;
};

pub const transformPivotX = struct {
    pub const id: u32 = 0x01010320;
    pub const format: u32 = 0x00000040;
};

pub const transformPivotY = struct {
    pub const id: u32 = 0x01010321;
    pub const format: u32 = 0x00000040;
};

pub const transition = struct {
    pub const id: u32 = 0x010103df;
    pub const format: u32 = 0x00000001;
};

pub const transitionGroup = struct {
    pub const id: u32 = 0x01010401;
    pub const format: u32 = 0x00000008;
};

pub const transitionName = struct {
    pub const id: u32 = 0x01010400;
    pub const format: u32 = 0x00000002;
};

pub const transitionOrdering = struct {
    pub const id: u32 = 0x010103e0;
    pub const format: u32 = 0x00010000;
    pub const sequential: u32 = 0x00000001;
    pub const together: u32 = 0x00000000;
};

pub const transitionVisibilityMode = struct {
    pub const id: u32 = 0x0101047c;
    pub const format: u32 = 0x00020000;
    pub const mode_in: u32 = 0x00000001;
    pub const mode_out: u32 = 0x00000002;
};

pub const translateX = struct {
    pub const id: u32 = 0x0101045a;
    pub const format: u32 = 0x00000020;
};

pub const translateY = struct {
    pub const id: u32 = 0x0101045b;
    pub const format: u32 = 0x00000020;
};

pub const translationX = struct {
    pub const id: u32 = 0x01010322;
    pub const format: u32 = 0x00000040;
};

pub const translationY = struct {
    pub const id: u32 = 0x01010323;
    pub const format: u32 = 0x00000040;
};

pub const translationZ = struct {
    pub const id: u32 = 0x010103fa;
    pub const format: u32 = 0x00000040;
};

pub const trimPathEnd = struct {
    pub const id: u32 = 0x01010409;
    pub const format: u32 = 0x00000020;
};

pub const trimPathOffset = struct {
    pub const id: u32 = 0x0101040a;
    pub const format: u32 = 0x00000020;
};

pub const trimPathStart = struct {
    pub const id: u32 = 0x01010408;
    pub const format: u32 = 0x00000020;
};

pub const ttcIndex = struct {
    pub const id: u32 = 0x0101056f;
    pub const format: u32 = 0x00000004;
};

pub const tunerCount = struct {
    pub const id: u32 = 0x0101051d;
    pub const format: u32 = 0x00000004;
};

pub const turnScreenOn = struct {
    pub const id: u32 = 0x0101056a;
    pub const format: u32 = 0x00000008;
};

pub const @"type" = struct {
    pub const id: u32 = 0x010101a1;
    pub const format: u32 = 0x00010000;
    pub const linear: u32 = 0x00000000;
    pub const radial: u32 = 0x00000001;
    pub const sweep: u32 = 0x00000002;
};

pub const typeface = struct {
    pub const id: u32 = 0x01010096;
    pub const format: u32 = 0x00010000;
    pub const monospace: u32 = 0x00000003;
    pub const normal: u32 = 0x00000000;
    pub const sans: u32 = 0x00000001;
    pub const serif: u32 = 0x00000002;
};

pub const uiOptions = struct {
    pub const id: u32 = 0x01010398;
    pub const format: u32 = 0x00020000;
    pub const none: u32 = 0x00000000;
    pub const splitActionBarWhenNarrow: u32 = 0x00000001;
};

pub const uncertainGestureColor = struct {
    pub const id: u32 = 0x01010276;
    pub const format: u32 = 0x00000010;
};

pub const unfocusedMonthDateColor = struct {
    pub const id: u32 = 0x01010344;
    pub const format: u32 = 0x00000011;
};

pub const unselectedAlpha = struct {
    pub const id: u32 = 0x0101020e;
    pub const format: u32 = 0x00000020;
};

pub const updatePeriodMillis = struct {
    pub const id: u32 = 0x01010250;
    pub const format: u32 = 0x00000004;
};

pub const use32bitAbi = struct {
    pub const id: u32 = 0x01010515;
    pub const format: u32 = 0x0000ffff;
};

pub const useAppZygote = struct {
    pub const id: u32 = 0x01010597;
    pub const format: u32 = 0x00000008;
};

pub const useBoundsForWidth = struct {
    pub const id: u32 = 0x01010698;
    pub const format: u32 = 0x00000008;
};

pub const useDefaultMargins = struct {
    pub const id: u32 = 0x01010379;
    pub const format: u32 = 0x00000008;
};

pub const useEmbeddedDex = struct {
    pub const id: u32 = 0x0101059e;
    pub const format: u32 = 0x00000008;
};

pub const useIntrinsicSizeAsMinimum = struct {
    pub const id: u32 = 0x01010310;
    pub const format: u32 = 0x00000008;
};

pub const useLevel = struct {
    pub const id: u32 = 0x0101019f;
    pub const format: u32 = 0x00000008;
};

pub const useLocalePreferredLineHeightForMinimum = struct {
    pub const id: u32 = 0x0101069d;
    pub const format: u32 = 0x00000008;
};

pub const userVisible = struct {
    pub const id: u32 = 0x01010291;
    pub const format: u32 = 0x00000008;
};

pub const usesCleartextTraffic = struct {
    pub const id: u32 = 0x010104ec;
    pub const format: u32 = 0x00000008;
};

pub const usesPermissionFlags = struct {
    pub const id: u32 = 0x01010644;
    pub const format: u32 = 0x00020000;
    pub const neverForLocation: u32 = 0x00010000;
};

pub const value = struct {
    pub const id: u32 = 0x01010024;
    pub const format: u32 = 0x0000003e;
};

pub const valueFrom = struct {
    pub const id: u32 = 0x010102de;
    pub const format: u32 = 0x00000076;
};

pub const valueTo = struct {
    pub const id: u32 = 0x010102df;
    pub const format: u32 = 0x00000076;
};

pub const valueType = struct {
    pub const id: u32 = 0x010102e0;
    pub const format: u32 = 0x00010000;
    pub const colorType: u32 = 0x00000003;
    pub const floatType: u32 = 0x00000000;
    pub const intType: u32 = 0x00000001;
    pub const pathType: u32 = 0x00000002;
};

pub const variablePadding = struct {
    pub const id: u32 = 0x01010195;
    pub const format: u32 = 0x00000008;
};

pub const vendor = struct {
    pub const id: u32 = 0x010103e7;
    pub const format: u32 = 0x00000002;
};

pub const version = struct {
    pub const id: u32 = 0x01010519;
    pub const format: u32 = 0x00000004;
};

pub const versionCode = struct {
    pub const id: u32 = 0x0101021b;
    pub const format: u32 = 0x00000004;
};

pub const versionCodeMajor = struct {
    pub const id: u32 = 0x01010576;
    pub const format: u32 = 0x00000004;
};

pub const versionMajor = struct {
    pub const id: u32 = 0x01010577;
    pub const format: u32 = 0x00000004;
};

pub const versionName = struct {
    pub const id: u32 = 0x0101021c;
    pub const format: u32 = 0x00000002;
};

pub const verticalCorrection = struct {
    pub const id: u32 = 0x0101023a;
    pub const format: u32 = 0x00000040;
};

pub const verticalDivider = struct {
    pub const id: u32 = 0x0101012e;
    pub const format: u32 = 0x00000001;
};

pub const verticalGap = struct {
    pub const id: u32 = 0x01010240;
    pub const format: u32 = 0x000000c0;
};

pub const verticalScrollbarPosition = struct {
    pub const id: u32 = 0x01010334;
    pub const format: u32 = 0x00010000;
    pub const defaultPosition: u32 = 0x00000000;
    pub const left: u32 = 0x00000001;
    pub const right: u32 = 0x00000002;
};

pub const verticalSpacing = struct {
    pub const id: u32 = 0x01010115;
    pub const format: u32 = 0x00000040;
};

pub const viewportHeight = struct {
    pub const id: u32 = 0x01010403;
    pub const format: u32 = 0x00000020;
};

pub const viewportWidth = struct {
    pub const id: u32 = 0x01010402;
    pub const format: u32 = 0x00000020;
};

pub const visibility = struct {
    pub const id: u32 = 0x010100dc;
    pub const format: u32 = 0x00010000;
    pub const gone: u32 = 0x00000002;
    pub const invisible: u32 = 0x00000001;
    pub const visible: u32 = 0x00000000;
};

pub const visible = struct {
    pub const id: u32 = 0x01010194;
    pub const format: u32 = 0x00000008;
};

pub const visibleToInstantApps = struct {
    pub const id: u32 = 0x01010531;
    pub const format: u32 = 0x00000008;
};

pub const vmSafeMode = struct {
    pub const id: u32 = 0x010102b8;
    pub const format: u32 = 0x00000008;
};

pub const voiceIcon = struct {
    pub const id: u32 = 0x01010484;
    pub const format: u32 = 0x00000001;
};

pub const voiceLanguage = struct {
    pub const id: u32 = 0x01010255;
    pub const format: u32 = 0x00000002;
};

pub const voiceLanguageModel = struct {
    pub const id: u32 = 0x01010253;
    pub const format: u32 = 0x00000002;
};

pub const voiceMaxResults = struct {
    pub const id: u32 = 0x01010256;
    pub const format: u32 = 0x00000004;
};

pub const voicePromptText = struct {
    pub const id: u32 = 0x01010254;
    pub const format: u32 = 0x00000002;
};

pub const voiceSearchMode = struct {
    pub const id: u32 = 0x01010252;
    pub const format: u32 = 0x00020000;
    pub const launchRecognizer: u32 = 0x00000004;
    pub const launchWebSearch: u32 = 0x00000002;
    pub const showVoiceSearchButton: u32 = 0x00000001;
};

pub const wallpaperCloseEnterAnimation = struct {
    pub const id: u32 = 0x01010295;
    pub const format: u32 = 0x00000001;
};

pub const wallpaperCloseExitAnimation = struct {
    pub const id: u32 = 0x01010296;
    pub const format: u32 = 0x00000001;
};

pub const wallpaperIntraCloseEnterAnimation = struct {
    pub const id: u32 = 0x01010299;
    pub const format: u32 = 0x00000001;
};

pub const wallpaperIntraCloseExitAnimation = struct {
    pub const id: u32 = 0x0101029a;
    pub const format: u32 = 0x00000001;
};

pub const wallpaperIntraOpenEnterAnimation = struct {
    pub const id: u32 = 0x01010297;
    pub const format: u32 = 0x00000001;
};

pub const wallpaperIntraOpenExitAnimation = struct {
    pub const id: u32 = 0x01010298;
    pub const format: u32 = 0x00000001;
};

pub const wallpaperOpenEnterAnimation = struct {
    pub const id: u32 = 0x01010293;
    pub const format: u32 = 0x00000001;
};

pub const wallpaperOpenExitAnimation = struct {
    pub const id: u32 = 0x01010294;
    pub const format: u32 = 0x00000001;
};

pub const wantsRoleHolderPriority = struct {
    pub const id: u32 = 0x010106ac;
    pub const format: u32 = 0x00000008;
};

pub const webTextViewStyle = struct {
    pub const id: u32 = 0x010102b9;
    pub const format: u32 = 0x00000001;
};

pub const webViewStyle = struct {
    pub const id: u32 = 0x01010085;
    pub const format: u32 = 0x00000001;
};

pub const weekDayTextAppearance = struct {
    pub const id: u32 = 0x01010348;
    pub const format: u32 = 0x00000001;
};

pub const weekNumberColor = struct {
    pub const id: u32 = 0x01010345;
    pub const format: u32 = 0x00000011;
};

pub const weekSeparatorLineColor = struct {
    pub const id: u32 = 0x01010346;
    pub const format: u32 = 0x00000011;
};

pub const weightSum = struct {
    pub const id: u32 = 0x01010128;
    pub const format: u32 = 0x00000020;
};

pub const widgetCategory = struct {
    pub const id: u32 = 0x010103c4;
    pub const format: u32 = 0x00020004;
    pub const home_screen: u32 = 0x00000001;
    pub const keyguard: u32 = 0x00000002;
    pub const not_keyguard: u32 = 0x00000008;
    pub const searchbox: u32 = 0x00000004;
};

pub const widgetFeatures = struct {
    pub const id: u32 = 0x01010579;
    pub const format: u32 = 0x00020004;
    pub const configuration_optional: u32 = 0x00000004;
    pub const hide_from_picker: u32 = 0x00000002;
    pub const reconfigurable: u32 = 0x00000001;
};

pub const widgetLayout = struct {
    pub const id: u32 = 0x010101eb;
    pub const format: u32 = 0x00000001;
};

pub const width = struct {
    pub const id: u32 = 0x01010159;
    pub const format: u32 = 0x00000040;
};

pub const windowActionBar = struct {
    pub const id: u32 = 0x010102cd;
    pub const format: u32 = 0x00000008;
};

pub const windowActionBarOverlay = struct {
    pub const id: u32 = 0x010102e4;
    pub const format: u32 = 0x00000008;
};

pub const windowActionModeOverlay = struct {
    pub const id: u32 = 0x010102dd;
    pub const format: u32 = 0x00000008;
};

pub const windowActivityTransitions = struct {
    pub const id: u32 = 0x010104cd;
    pub const format: u32 = 0x00000008;
};

pub const windowAllowEnterTransitionOverlap = struct {
    pub const id: u32 = 0x0101043c;
    pub const format: u32 = 0x00000008;
};

pub const windowAllowReturnTransitionOverlap = struct {
    pub const id: u32 = 0x0101043b;
    pub const format: u32 = 0x00000008;
};

pub const windowAnimationStyle = struct {
    pub const id: u32 = 0x010100ae;
    pub const format: u32 = 0x00000001;
};

pub const windowBackground = struct {
    pub const id: u32 = 0x01010054;
    pub const format: u32 = 0x00000011;
};

pub const windowBackgroundBlurRadius = struct {
    pub const id: u32 = 0x0101062b;
    pub const format: u32 = 0x00000040;
};

pub const windowBackgroundFallback = struct {
    pub const id: u32 = 0x01010503;
    pub const format: u32 = 0x00000011;
};

pub const windowBlurBehindEnabled = struct {
    pub const id: u32 = 0x0101061c;
    pub const format: u32 = 0x00000008;
};

pub const windowBlurBehindRadius = struct {
    pub const id: u32 = 0x0101061b;
    pub const format: u32 = 0x00000040;
};

pub const windowClipToOutline = struct {
    pub const id: u32 = 0x010104ab;
    pub const format: u32 = 0x00000008;
};

pub const windowCloseOnTouchOutside = struct {
    pub const id: u32 = 0x0101035b;
    pub const format: u32 = 0x00000008;
};

pub const windowContentOverlay = struct {
    pub const id: u32 = 0x01010059;
    pub const format: u32 = 0x00000001;
};

pub const windowContentTransitionManager = struct {
    pub const id: u32 = 0x010103f9;
    pub const format: u32 = 0x00000001;
};

pub const windowContentTransitions = struct {
    pub const id: u32 = 0x010103f8;
    pub const format: u32 = 0x00000008;
};

pub const windowDisablePreview = struct {
    pub const id: u32 = 0x01010222;
    pub const format: u32 = 0x00000008;
};

pub const windowDrawsSystemBarBackgrounds = struct {
    pub const id: u32 = 0x01010450;
    pub const format: u32 = 0x00000008;
};

pub const windowElevation = struct {
    pub const id: u32 = 0x01010490;
    pub const format: u32 = 0x00000040;
};

pub const windowEnableSplitTouch = struct {
    pub const id: u32 = 0x01010317;
    pub const format: u32 = 0x00000008;
};

pub const windowEnterAnimation = struct {
    pub const id: u32 = 0x010100b4;
    pub const format: u32 = 0x00000001;
};

pub const windowEnterTransition = struct {
    pub const id: u32 = 0x01010437;
    pub const format: u32 = 0x00000001;
};

pub const windowExitAnimation = struct {
    pub const id: u32 = 0x010100b5;
    pub const format: u32 = 0x00000001;
};

pub const windowExitTransition = struct {
    pub const id: u32 = 0x01010438;
    pub const format: u32 = 0x00000001;
};

pub const windowFrame = struct {
    pub const id: u32 = 0x01010055;
    pub const format: u32 = 0x00000001;
};

pub const windowFullscreen = struct {
    pub const id: u32 = 0x0101020d;
    pub const format: u32 = 0x00000008;
};

pub const windowHideAnimation = struct {
    pub const id: u32 = 0x010100b7;
    pub const format: u32 = 0x00000001;
};

pub const windowIsFloating = struct {
    pub const id: u32 = 0x01010057;
    pub const format: u32 = 0x00000008;
};

pub const windowIsFrameRatePowerSavingsBalanced = struct {
    pub const id: u32 = 0x010106a3;
    pub const format: u32 = 0x00000008;
};

pub const windowIsTranslucent = struct {
    pub const id: u32 = 0x01010058;
    pub const format: u32 = 0x00000008;
};

pub const windowLayoutAffinity = struct {
    pub const id: u32 = 0x01010619;
    pub const format: u32 = 0x00000002;
};

pub const windowLayoutInDisplayCutoutMode = struct {
    pub const id: u32 = 0x01010586;
    pub const format: u32 = 0x00010000;
    pub const always: u32 = 0x00000003;
    pub const default: u32 = 0x00000000;
    pub const never: u32 = 0x00000002;
    pub const shortEdges: u32 = 0x00000001;
};

pub const windowLightNavigationBar = struct {
    pub const id: u32 = 0x0101056c;
    pub const format: u32 = 0x00000008;
};

pub const windowLightStatusBar = struct {
    pub const id: u32 = 0x010104e0;
    pub const format: u32 = 0x00000008;
};

pub const windowMinWidthMajor = struct {
    pub const id: u32 = 0x01010356;
    pub const format: u32 = 0x000000c0;
};

pub const windowMinWidthMinor = struct {
    pub const id: u32 = 0x01010357;
    pub const format: u32 = 0x000000c0;
};

pub const windowNoDisplay = struct {
    pub const id: u32 = 0x0101021e;
    pub const format: u32 = 0x00000008;
};

pub const windowNoMoveAnimation = struct {
    pub const id: u32 = 0x01010685;
    pub const format: u32 = 0x00000008;
};

pub const windowNoTitle = struct {
    pub const id: u32 = 0x01010056;
    pub const format: u32 = 0x00000008;
};

pub const windowOptOutEdgeToEdgeEnforcement = struct {
    pub const id: u32 = 0x0101069a;
    pub const format: u32 = 0x00000008;
};

pub const windowOverscan = struct {
    pub const id: u32 = 0x010103cf;
    pub const format: u32 = 0x00000008;
};

pub const windowReenterTransition = struct {
    pub const id: u32 = 0x010104af;
    pub const format: u32 = 0x00000001;
};

pub const windowReturnTransition = struct {
    pub const id: u32 = 0x010104ae;
    pub const format: u32 = 0x00000001;
};

pub const windowSharedElementEnterTransition = struct {
    pub const id: u32 = 0x01010439;
    pub const format: u32 = 0x00000001;
};

pub const windowSharedElementExitTransition = struct {
    pub const id: u32 = 0x0101043a;
    pub const format: u32 = 0x00000001;
};

pub const windowSharedElementReenterTransition = struct {
    pub const id: u32 = 0x010104b1;
    pub const format: u32 = 0x00000001;
};

pub const windowSharedElementReturnTransition = struct {
    pub const id: u32 = 0x010104b0;
    pub const format: u32 = 0x00000001;
};

pub const windowSharedElementsUseOverlay = struct {
    pub const id: u32 = 0x010104bb;
    pub const format: u32 = 0x00000008;
};

pub const windowShowAnimation = struct {
    pub const id: u32 = 0x010100b6;
    pub const format: u32 = 0x00000001;
};

pub const windowShowWallpaper = struct {
    pub const id: u32 = 0x01010292;
    pub const format: u32 = 0x00000008;
};

pub const windowSoftInputMode = struct {
    pub const id: u32 = 0x0101022b;
    pub const format: u32 = 0x00020000;
    pub const adjustNothing: u32 = 0x00000030;
    pub const adjustPan: u32 = 0x00000020;
    pub const adjustResize: u32 = 0x00000010;
    pub const adjustUnspecified: u32 = 0x00000000;
    pub const stateAlwaysHidden: u32 = 0x00000003;
    pub const stateAlwaysVisible: u32 = 0x00000005;
    pub const stateHidden: u32 = 0x00000002;
    pub const stateUnchanged: u32 = 0x00000001;
    pub const stateUnspecified: u32 = 0x00000000;
    pub const stateVisible: u32 = 0x00000004;
};

pub const windowSplashScreenAnimatedIcon = struct {
    pub const id: u32 = 0x0101062d;
    pub const format: u32 = 0x00000001;
};

pub const windowSplashScreenAnimationDuration = struct {
    pub const id: u32 = 0x0101062e;
    pub const format: u32 = 0x00000004;
};

pub const windowSplashScreenBackground = struct {
    pub const id: u32 = 0x0101062c;
    pub const format: u32 = 0x00000010;
};

pub const windowSplashScreenBehavior = struct {
    pub const id: u32 = 0x01010668;
    pub const format: u32 = 0x00010000;
    pub const default: u32 = 0x00000000;
    pub const icon_preferred: u32 = 0x00000001;
};

pub const windowSplashScreenBrandingImage = struct {
    pub const id: u32 = 0x0101062f;
    pub const format: u32 = 0x00000001;
};

pub const windowSplashScreenIconBackgroundColor = struct {
    pub const id: u32 = 0x01010630;
    pub const format: u32 = 0x00000010;
};

pub const windowSplashscreenContent = struct {
    pub const id: u32 = 0x01010564;
    pub const format: u32 = 0x00000001;
};

pub const windowSwipeToDismiss = struct {
    pub const id: u32 = 0x010103f3;
    pub const format: u32 = 0x00000008;
};

pub const windowTitleBackgroundStyle = struct {
    pub const id: u32 = 0x0101005c;
    pub const format: u32 = 0x00000001;
};

pub const windowTitleSize = struct {
    pub const id: u32 = 0x0101005a;
    pub const format: u32 = 0x00000040;
};

pub const windowTitleStyle = struct {
    pub const id: u32 = 0x0101005b;
    pub const format: u32 = 0x00000001;
};

pub const windowTransitionBackgroundFadeDuration = struct {
    pub const id: u32 = 0x01010461;
    pub const format: u32 = 0x00000004;
};

pub const windowTranslucentNavigation = struct {
    pub const id: u32 = 0x010103f0;
    pub const format: u32 = 0x00000008;
};

pub const windowTranslucentStatus = struct {
    pub const id: u32 = 0x010103ef;
    pub const format: u32 = 0x00000008;
};

pub const writePermission = struct {
    pub const id: u32 = 0x01010008;
    pub const format: u32 = 0x00000002;
};

pub const x = struct {
    pub const id: u32 = 0x010100ac;
    pub const format: u32 = 0x00000040;
};

pub const xlargeScreens = struct {
    pub const id: u32 = 0x010102bf;
    pub const format: u32 = 0x00000008;
};

pub const y = struct {
    pub const id: u32 = 0x010100ad;
    pub const format: u32 = 0x00000040;
};

pub const yearListItemTextAppearance = struct {
    pub const id: u32 = 0x01010499;
    pub const format: u32 = 0x00000001;
};

pub const yearListSelectorColor = struct {
    pub const id: u32 = 0x0101049a;
    pub const format: u32 = 0x00000010;
};

pub const yesNoPreferenceStyle = struct {
    pub const id: u32 = 0x01010090;
    pub const format: u32 = 0x00000001;
};

pub const zAdjustment = struct {
    pub const id: u32 = 0x010101c1;
    pub const format: u32 = 0x00010000;
    pub const bottom: u32 = 0xffffffff;
    pub const normal: u32 = 0x00000000;
    pub const top: u32 = 0x00000001;
};

pub const zygotePreloadName = struct {
    pub const id: u32 = 0x0101059d;
    pub const format: u32 = 0x00000002;
};
