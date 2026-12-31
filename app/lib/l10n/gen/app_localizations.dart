import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('ja'),
    Locale('ko'),
    Locale('ru'),
    Locale('zh'),
  ];

  /// **'自动恢复无障碍'**
  String get a11yRestoreTitle;

  /// **'无障碍,恢复,重连,自动恢复,掉线,授权,ADB,Shizuku,Sui,root'**
  String get searchKwA11yRestore;

  /// **'需要授权'**
  String get a11yRestoreNeedsGrant;

  /// **'服务从启用列表中消失时，应用会尝试补回自己的无障碍服务，不改系统总开关。要关闭手机操控，请在 DSH Go 里关。'**
  String get a11yRestoreNotice;

  /// **'被强制停止后，重新打开 DSH Go 才能恢复。'**
  String get a11yRestoreForceStop;

  /// **'授权并开启'**
  String get a11yRestoreGrant;

  /// **'通过 Shizuku 授予'**
  String get a11yRestoreGrantShizuku;

  /// **'先授权 Shizuku，再授予权限'**
  String get a11yRestoreGrantShizukuPermission;

  /// **'通过自连 ADB 授予'**
  String get a11yRestoreGrantAdb;

  /// **'通过已授权的 root 连接，只授予这一项权限。'**
  String get a11yRestoreRootNote;

  /// **'配置 Shizuku 或无线调试'**
  String get a11yRestoreSetup;

  /// **'请在 Shizuku 中允许授权'**
  String get a11yRestoreWaiting;

  /// **'请在 Sui 中允许授权'**
  String get a11yRestoreWaitingSui;

  /// **'也可以连接电脑，执行一次：'**
  String get a11yRestoreComputer;

  /// **'复制授权命令'**
  String get a11yRestoreCopy;

  /// **'授权命令已复制'**
  String get a11yRestoreCopied;

  /// **'在这里配置 Shizuku 或配对自连 ADB，无需打开 Android Shell。完成后返回「自动恢复无障碍」，再点按授权。'**
  String get a11yRestoreIndependentSetup;

  /// **'停用 DSH 无障碍并暂停恢复'**
  String get a11yRestorePause;

  /// **'已暂停自动恢复'**
  String get a11yRestorePaused;

  /// **'恢复 DSH 无障碍'**
  String get a11yRestoreResume;

  /// **'会停止依赖此服务的操控任务。其他无障碍服务不受影响。要恢复时，请回到这里手动开启。'**
  String get a11yRestorePauseHint;

  /// **'当前 Android 用户为 {userId}。授权只对当前用户生效。如果列表中没有“DSH 手机操控”，请检查此空间是否允许使用无障碍服务。'**
  String a11yRestoreProfile(int userId);

  /// **'自动恢复已获授权，系统尚未启用 DSH 无障碍服务。'**
  String get a11yRestoreUnlisted;

  /// **'自动恢复权限已撤销。解除暂停后，请在系统设置中手动启用 DSH 无障碍服务。'**
  String get a11yRestoreManualResume;

  /// **'想让 DSH Go 帮你做哪些事'**
  String get accessPickTitle;

  /// **'选好后逐项开启'**
  String get accessPickMessage;

  /// **'开启所选'**
  String get accessPickConfirm;

  /// **'跳过'**
  String get accessSkip;

  /// **'读写手机里的文件'**
  String get accessFeatureFiles;

  /// **'需要文件访问权限'**
  String get accessFeatureFilesNeeds;

  /// **'桌宠与悬浮窗'**
  String get accessFeaturePet;

  /// **'需要悬浮窗权限'**
  String get accessFeaturePetNeeds;

  /// **'手机操控'**
  String get accessFeaturePhone;

  /// **'需要无障碍和通知权限'**
  String get accessFeaturePhoneNeeds;

  /// **'后台持续运行'**
  String get accessFeatureBackground;

  /// **'任务跑完通知你，需要通知和后台权限'**
  String get accessFeatureBackgroundNeeds;

  /// **'语音输入'**
  String get accessFeatureVoice;

  /// **'需要麦克风权限'**
  String get accessFeatureVoiceNeeds;

  /// **'回复提醒'**
  String get accessFeatureAlerts;

  /// **'需要通知权限'**
  String get accessFeatureAlertsNeeds;

  /// **'离线识别，需下载约 {size} MB 语音模型'**
  String accessVoiceModel(int size);

  /// **'当前是移动数据，下载会消耗流量'**
  String get accessVoiceMetered;

  /// **'AI 能读取和修改相册、下载、文档等手机文件。'**
  String get accessFilesRiskBody;

  /// **'{index} / {total}'**
  String accessStepCount(int index, int total);

  /// **'去开启'**
  String get accessTurnOn;

  /// **'去设置'**
  String get accessOpenSettings;

  /// **'设好了'**
  String get accessItsSet;

  /// **'再去一次'**
  String get accessOpenAgain;

  /// **'已开启'**
  String get accessIsOn;

  /// **'还没开启'**
  String get accessNotOnYet;

  /// **'在那一页打开了吗？'**
  String get accessDidYouSet;

  /// **'位置：{path}'**
  String accessWhere(String path);

  /// **'没能打开系统设置'**
  String get accessOpenFailed;

  /// **'允许使用麦克风'**
  String get accessMicTitle;

  /// **'语音输入要用到'**
  String get accessMicWhy;

  /// **'允许访问文件'**
  String get accessStorageTitle;

  /// **'让 AI 读写相册、下载和文档'**
  String get accessStorageWhy;

  /// **'允许通知'**
  String get accessNotifyTitle;

  /// **'任务跑完、需要确认时提醒你'**
  String get accessNotifyWhy;

  /// **'允许在后台运行'**
  String get accessBatteryTitle;

  /// **'切到别的 App 时任务照常跑'**
  String get accessBatteryWhy;

  /// **'锁屏或切走后，不被系统断网、清理'**
  String get accessVendorBackgroundWhy;

  /// **'允许自启动'**
  String get accessAutostartTitle;

  /// **'被系统清理后能自己恢复'**
  String get accessAutostartWhy;

  /// **'权限管理 › 自启动 › {app}'**
  String accessVivoAutostartPath(String app);

  /// **'应用管理 › {app} › 自启动'**
  String accessXiaomiAutostartPath(String app);

  /// **'打开无障碍'**
  String get accessA11yTitle;

  /// **'手机操控靠它看屏幕、点按'**
  String get accessA11yWhy;

  /// **'允许后台弹出界面'**
  String get accessPopupTitle;

  /// **'手机操控做完能回到 DSH Go'**
  String get accessPopupWhy;

  /// **'权限管理 › {app} › 后台弹出界面'**
  String accessVivoPopupPath(String app);

  /// **'应用管理 › {app} › 其他权限 › 后台弹出界面'**
  String accessXiaomiPopupPath(String app);

  /// **'允许显示在其他应用上层'**
  String get accessOverlayTitle;

  /// **'宠物才能出现在别的 App 上'**
  String get accessOverlayWhy;

  /// **'开关是灰的？'**
  String get accessOverlayGreyed;

  /// **'先允许受限制的设置'**
  String get accessRestrictedTitle;

  /// **'在无障碍里点一下「DSH 手机操控」，出现「受限制的设置」时点确定'**
  String get accessRestrictedTap;

  /// **'在应用信息里点右上角的三个点，选「允许受限制的设置」'**
  String get accessRestrictedMenu;

  /// **'在应用信息的「高级设置」里打开「允许受限制的设置」'**
  String get accessRestrictedAdvanced;

  /// **'回到无障碍，打开「DSH 手机操控」'**
  String get accessRestrictedBack;

  /// **'看图示'**
  String get accessRestrictedHelp;

  /// **'去无障碍'**
  String get accessOpenA11y;

  /// **'去应用信息'**
  String get accessOpenAppInfo;

  /// **'已开启'**
  String get accessStateOn;

  /// **'未开启'**
  String get accessStateOff;

  /// **'已去设置'**
  String get accessStateVisited;

  /// **'去设置'**
  String get accessStateUnknown;

  /// **'都开好了'**
  String get accessSummaryAllSet;

  /// **'还有 {count} 项没开'**
  String accessSummaryLeft(int count);

  /// **'随时可在「设置 › 通用 › 系统权限」补开'**
  String get accessSummaryMessage;

  /// **'没能完成设置'**
  String get accessFinishFailed;

  /// **'语音模型（约 {size} MB）会在引擎就绪后开始下载，进度在「设置 › 通用 › 语音输入」里查看'**
  String accessVoiceDownload(int size);

  /// **'系统权限'**
  String get accessPageTitle;

  /// **'各项功能用到的系统权限'**
  String get accessPageSubtitle;

  /// **'HyperOS 4 在应用信息的 ⋮ 里允许受限制的设置，HyperOS 3 在「权限管理 → ⋮」里允许应用获取权限。旧版 MIUI 请点「看图示」。'**
  String get accessRestrictedXiaomi;

  /// **'嗯…让我捋捋'**
  String get activityThinkingUntangle;

  /// **'盘一下盘一下'**
  String get activityThinkingWorkThrough;

  /// **'大脑转起来了'**
  String get activityThinkingGears;

  /// **'给我一秒'**
  String get activityThinkingSecond;

  /// **'脑子在冒烟'**
  String get activityThinkingSmoking;

  /// **'想呢想呢'**
  String get activityThinkingOnIt;

  /// **'别催别催'**
  String get activityThinkingNoRush;

  /// **'让我琢磨下'**
  String get activityThinkingPonder;

  /// **'理一理逻辑'**
  String get activityThinkingLogic;

  /// **'小脑瓜动一下'**
  String get activityThinkingBrain;

  /// **'让我理理'**
  String get activityThinkingSort;

  /// **'翻翻脑子'**
  String get activityThinkingMemory;

  /// **'脑内风暴中'**
  String get activityThinkingStorm;

  /// **'嗯…让我品品'**
  String get activityThinkingSavor;

  /// **'稍等，在想'**
  String get activityThinkingMoment;

  /// **'挠头…'**
  String get activityThinkingHeadScratch;

  /// **'让子弹飞一会儿'**
  String get activityThinkingPlayOut;

  /// **'思路加载中'**
  String get activityThinkingLoading;

  /// **'琢磨中'**
  String get activityThinkingMulling;

  /// **'嗯…让我拆一下'**
  String get activityThinkingBreakDown;

  /// **'脑内跑火车'**
  String get activityThinkingTrain;

  /// **'嗯…有点东西'**
  String get activityThinkingSomething;

  /// **'小跑一下思路'**
  String get activityThinkingJog;

  /// **'等下，有画面了'**
  String get activityThinkingPicture;

  /// **'思考泡泡'**
  String get activityThinkingBubbles;

  /// **'脑电波传输中'**
  String get activityThinkingWaves;

  /// **'脑子在煮咖啡'**
  String get activityThinkingCoffee;

  /// **'我打个腹稿'**
  String get activityThinkingDraft;

  /// **'嗯，来了来了'**
  String get activityThinkingComing;

  /// **'脑子冒泡泡'**
  String get activityThinkingBubbling;

  /// **'冲了，拿下它'**
  String get activityThinkingTackle;

  /// **'闪个思路'**
  String get activityThinkingSpark;

  /// **'先捋一下逻辑'**
  String get activityThinkingLogicFirst;

  /// **'定位一下'**
  String get activityThinkingLocate;

  /// **'排查一下'**
  String get activityThinkingInvestigate;

  /// **'思考.gif'**
  String get activityThinkingGif;

  /// **'让我康康'**
  String get activityThinkingLook;

  /// **'嗯…有点意思'**
  String get activityThinkingInteresting;

  /// **'搓搓手想想'**
  String get activityThinkingHands;

  /// **'5 分钟，大工程'**
  String get activityThinkingFiveMinutes;

  /// **'这把我得认真'**
  String get activityThinkingSerious;

  /// **'确实有点绕'**
  String get activityThinkingTricky;

  /// **'我在修仙'**
  String get activityThinkingAscend;

  /// **'快好了，真的'**
  String get activityThinkingAlmostPromise;

  /// **'绕了地球一圈'**
  String get activityThinkingLongWay;

  /// **'在收尾了'**
  String get activityThinkingWrapping;

  /// **'给我一首歌的时间'**
  String get activityThinkingSong;

  /// **'憋大招中'**
  String get activityThinkingBigMove;

  /// **'这个需求很简单（不是）'**
  String get activityThinkingSimple;

  /// **'1 分钟，还在想'**
  String get activityThinkingOneMinute;

  /// **'这题有点东西'**
  String get activityThinkingChallenge;

  /// **'让我再钻研下'**
  String get activityThinkingDig;

  /// **'问题不简单'**
  String get activityThinkingNotSimple;

  /// **'越挖越深了'**
  String get activityThinkingDeep;

  /// **'脑细胞在燃烧'**
  String get activityThinkingBurning;

  /// **'快拨云见日了'**
  String get activityThinkingNearlyClear;

  /// **'这个有点绕…'**
  String get activityThinkingTwisty;

  /// **'烧脑中…'**
  String get activityThinkingWorkout;

  /// **'别走，快了'**
  String get activityThinkingStay;

  /// **'嗯，让我细想想'**
  String get activityThinkingCloser;

  /// **'30 秒了，稳住别慌'**
  String get activityThinkingThirtySeconds;

  /// **'别急，快出结果了'**
  String get activityThinkingSoon;

  /// **'让我再捋一捋'**
  String get activityThinkingAnotherPass;

  /// **'稳住，思路在线'**
  String get activityThinkingTrack;

  /// **'有眉目了'**
  String get activityThinkingLead;

  /// **'转圈圈…'**
  String get activityThinkingCircles;

  /// **'马上马上'**
  String get activityThinkingAnyMoment;

  /// **'还在定位'**
  String get activityThinkingStillLocate;

  /// **'呼叫模型…'**
  String get activityWaitingCall;

  /// **'模型在路上了'**
  String get activityWaitingOnWay;

  /// **'等它开口…'**
  String get activityWaitingSpeak;

  /// **'它在组织语言'**
  String get activityWaitingWords;

  /// **'叫醒模型中…'**
  String get activityWaitingAwake;

  /// **'等它伸懒腰'**
  String get activityWaitingStretch;

  /// **'它打了个哈欠'**
  String get activityWaitingYawn;

  /// **'模型：来了来了'**
  String get activityWaitingComing;

  /// **'等它出字'**
  String get activityWaitingText;

  /// **'还在排队'**
  String get activityWaitingQueue;

  /// **'它在酝酿'**
  String get activityWaitingBrew;

  /// **'模型在喝水'**
  String get activityWaitingWater;

  /// **'等它热身'**
  String get activityWaitingWarmup;

  /// **'模型在冥想'**
  String get activityWaitingMeditate;

  /// **'等它眨个眼'**
  String get activityWaitingBlink;

  /// **'它说稍等'**
  String get activityWaitingMoment;

  /// **'组织语言中'**
  String get activityWritingWords;

  /// **'码字中'**
  String get activityWritingTyping;

  /// **'下笔如有神'**
  String get activityWritingInspired;

  /// **'在写了在写了'**
  String get activityWritingOnIt;

  /// **'字斟句酌'**
  String get activityWritingCareful;

  /// **'一气呵成'**
  String get activityWritingFlow;

  /// **'整理成人话'**
  String get activityWritingPlain;

  /// **'把想法写下来'**
  String get activityWritingIdeas;

  /// **'敲字中'**
  String get activityWritingKeys;

  /// **'马上写完'**
  String get activityWritingAlmost;

  /// **'娓娓道来'**
  String get activityWritingTell;

  /// **'奋笔疾书'**
  String get activityWritingFast;

  /// **'笔下生风'**
  String get activityWritingBreeze;

  /// **'排个版'**
  String get activityWritingFormat;

  /// **'修仙中…'**
  String get activityNightAscend;

  /// **'深夜冒泡'**
  String get activityNightHello;

  /// **'你也是夜猫子呀'**
  String get activityNightOwl;

  /// **'月亮不睡我不睡'**
  String get activityNightMoon;

  /// **'夜里脑子慢，谅解'**
  String get activityNightSlow;

  /// **'熬夜冠军上线'**
  String get activityNightChampion;

  /// **'困了，但能行'**
  String get activityNightSleepy;

  /// **'过了零点照样肝'**
  String get activityNightMidnight;

  /// **'深夜档营业'**
  String get activityNightOpen;

  /// **'星星都睡了'**
  String get activityNightStars;

  /// **'凌晨还在死磕'**
  String get activityNightDawn;

  /// **'周末摸鱼中'**
  String get activityWeekendChill;

  /// **'周末也在！'**
  String get activityWeekendHere;

  /// **'放假也陪你'**
  String get activityWeekendCompany;

  /// **'周末不关机'**
  String get activityWeekendOnline;

  /// **'周末偷着卷'**
  String get activityWeekendSneak;

  /// **'周末也在卷？'**
  String get activityWeekendWorking;

  /// **'周末模式 ON'**
  String get activityWeekendMode;

  /// **'周末在修 bug'**
  String get activityWeekendBugs;

  /// **'周末限定皮肤'**
  String get activityWeekendSkin;

  /// **'新年快乐！'**
  String get activityNewYearCheers;

  /// **'元旦快乐'**
  String get activityNewYearDay;

  /// **'新的一年，新的 bug'**
  String get activityNewYearBugs;

  /// **'新年第一行代码'**
  String get activityNewYearFirstLine;

  /// **'开工大吉'**
  String get activityNewYearWork;

  /// **'情人节也在敲代码'**
  String get activityValentineCode;

  /// **'代码才是真爱'**
  String get activityValentineLove;

  /// **'今天不约会？'**
  String get activityValentineDate;

  /// **'键盘就是玫瑰'**
  String get activityValentineKeyboard;

  /// **'π 节快乐'**
  String get activityPiDay;

  /// **'今天的圆格外圆'**
  String get activityPiCircle;

  /// **'愚人节快乐'**
  String get activityAprilFools;

  /// **'这个 bug 是假的吧'**
  String get activityAprilBug;

  /// **'小心假报错'**
  String get activityAprilErrors;

  /// **'骗你的，没报错'**
  String get activityAprilKidding;

  /// **'劳动节还在卷'**
  String get activityLaborWorking;

  /// **'劳动最光荣'**
  String get activityLaborPride;

  /// **'打工人打工魂'**
  String get activityLaborSpirit;

  /// **'儿童节快乐'**
  String get activityChildrenDay;

  /// **'谁还不是个宝宝'**
  String get activityChildrenHeart;

  /// **'今天代码要写得可爱'**
  String get activityChildrenCode;

  /// **'1024 程序员节快乐'**
  String get activityProgrammerCheers;

  /// **'今天是程序员节'**
  String get activityProgrammerDay;

  /// **'1024，节日快乐'**
  String get activityProgrammer1024;

  /// **'程序员节也在写代码'**
  String get activityProgrammerCode;

  /// **'万圣节快乐'**
  String get activityHalloween;

  /// **'不给糖就捣蛋'**
  String get activityHalloweenTreat;

  /// **'代码也会吓人'**
  String get activityHalloweenCode;

  /// **'平安夜快乐'**
  String get activityChristmasEve;

  /// **'平安夜还在肝'**
  String get activityChristmasEveThinking;

  /// **'今晚写代码有礼物'**
  String get activityChristmasEveGift;

  /// **'圣诞快乐'**
  String get activityChristmas;

  /// **'圣诞也陪你'**
  String get activityChristmasCompany;

  /// **'圣诞限定彩蛋'**
  String get activityChristmasEgg;

  /// **'麋鹿送代码来了'**
  String get activityChristmasReindeer;

  /// **'跨年夜'**
  String get activityYearEndEve;

  /// **'今年最后一把'**
  String get activityYearEndLast;

  /// **'准备跨年'**
  String get activityYearEndReady;

  /// **'明年见！'**
  String get activityYearEndSeeYou;

  /// **'鼠'**
  String get activityZodiacRat;

  /// **'牛'**
  String get activityZodiacOx;

  /// **'虎'**
  String get activityZodiacTiger;

  /// **'兔'**
  String get activityZodiacRabbit;

  /// **'龙'**
  String get activityZodiacDragon;

  /// **'蛇'**
  String get activityZodiacSnake;

  /// **'马'**
  String get activityZodiacHorse;

  /// **'羊'**
  String get activityZodiacGoat;

  /// **'猴'**
  String get activityZodiacMonkey;

  /// **'鸡'**
  String get activityZodiacRooster;

  /// **'狗'**
  String get activityZodiacDog;

  /// **'猪'**
  String get activityZodiacPig;

  /// **'春节快乐！'**
  String get activityLunarCheers;

  /// **'过年还在写代码'**
  String get activityLunarCode;

  /// **'红包拿来'**
  String get activityLunarEnvelope;

  /// **'新春快乐'**
  String get activityLunarSpring;

  /// **'过年好'**
  String get activityLunarGreeting;

  /// **'代码也拜个年'**
  String get activityLunarCodeGreeting;

  /// **'SSR！稀有彩蛋'**
  String get activityRareSsr;

  /// **'UR 掉落'**
  String get activityRareUr;

  /// **'金色传说！'**
  String get activityRareLegend;

  /// **'出金了！'**
  String get activityRareOrange;

  /// **'彩蛋砸脸'**
  String get activityRareEgg;

  /// **'天选时刻'**
  String get activityRareChosen;

  /// **'你发现了隐藏款'**
  String get activityRareHidden;

  /// **'触发隐藏对话'**
  String get activityRareChat;

  /// **'稀有度 MAX'**
  String get activityRareMax;

  /// **'欧皇降临'**
  String get activityRareLucky;

  /// **'暴击了'**
  String get activityRareCritical;

  /// **'这波在大气层'**
  String get activityRareNextLevel;

  /// **'翻车了'**
  String get activityFailCrash;

  /// **'哎呀'**
  String get activityFailOops;

  /// **'没跑通'**
  String get activityFailRun;

  /// **'摔了一跤'**
  String get activityFailTrip;

  /// **'这不对'**
  String get activityFailWrong;

  /// **'出岔子了'**
  String get activityFailHiccup;

  /// **'不灵了'**
  String get activityFailBroken;

  /// **'我本地能跑啊'**
  String get activityFailLocal;

  /// **'昨天还能跑'**
  String get activityFailYesterday;

  /// **'难绷'**
  String get activityFailTough;

  /// **'裂开'**
  String get activityFailCrack;

  /// **'血压上来了'**
  String get activityFailPressure;

  /// **'这波大意了'**
  String get activityFailCareless;

  /// **'手滑'**
  String get activityFailSlip;

  /// **'换个姿势再来'**
  String get activityFailTryAgain;

  /// **'再给我一次机会'**
  String get activityFailChance;

  /// **'测试全绿'**
  String get activityTestGreen;

  /// **'全绿，舒服'**
  String get activityTestAllGreen;

  /// **'一次过！'**
  String get activityTestFirstTry;

  /// **'没报错'**
  String get activityTestNoErrors;

  /// **'过了过了'**
  String get activityTestPassed;

  /// **'稳了'**
  String get activityTestSolid;

  /// **'红了，看看哪挂了'**
  String get activityTestRed;

  /// **'测试挂了，排查一下'**
  String get activityTestInvestigate;

  /// **'有个用例不服'**
  String get activityTestStubborn;

  /// **'红灯，再改改'**
  String get activityTestFix;

  /// **'提交了，存个档'**
  String get activityGitCommitSave;

  /// **'存档成功'**
  String get activityGitSaved;

  /// **'commit 一下，安心'**
  String get activityGitCommitRelief;

  /// **'推上去了'**
  String get activityGitPushed;

  /// **'push 完成，起飞'**
  String get activityGitPushDone;

  /// **'代码出门了'**
  String get activityGitCodeOut;

  /// **'依赖装好了'**
  String get activityInstallDone;

  /// **'下载了半个互联网'**
  String get activityInstallInternet;

  /// **'包都到齐了'**
  String get activityInstallPackages;

  /// **'工具 x5，手感来了'**
  String get activityMilestoneFive;

  /// **'工具连击 x10'**
  String get activityMilestoneTen;

  /// **'工具 x20，停不下来'**
  String get activityMilestoneTwenty;

  /// **'工具 x50，劳模本模'**
  String get activityMilestoneFifty;

  /// **'稍等，重试中'**
  String get activityRetryWait;

  /// **'刚被拒了，退避一下'**
  String get activityRetryBackoff;

  /// **'再敲一次门'**
  String get activityRetryKnock;

  /// **'被限流了，缓缓再试'**
  String get activityRateLimited;

  /// **'429 了，歇口气再来'**
  String get activityRate429;

  /// **'排队的人有点多'**
  String get activityRateQueue;

  /// **'收拾一下上下文…'**
  String get activityCompactContext;

  /// **'整理背包中…'**
  String get activityCompactBag;

  /// **'腾地方中'**
  String get activityCompactSpace;

  /// **'给记忆瘦个身'**
  String get activityCompactMemory;

  /// **'打包旧对话'**
  String get activityCompactChats;

  /// **'半小时了，喝口水？'**
  String get activityReminderWater;

  /// **'10 分钟了，这活不小'**
  String get activityReminderTenMinutes;

  /// **'本轮改动'**
  String get activityDiffTitle;

  /// **'已复制补丁'**
  String get activityDiffCopied;

  /// **'不换行'**
  String get activityDiffNoWrap;

  /// **'自动换行'**
  String get activityDiffWrap;

  /// **'复制补丁'**
  String get activityDiffCopy;

  /// **'空文件，没有可显示的改动'**
  String get activityDiffEmpty;

  /// **'新建文件'**
  String get activityDiffNewFile;

  /// **'行号未知'**
  String get activityDiffUnknownLines;

  /// **'复制路径'**
  String get activityDiffCopyPath;

  /// **'思考'**
  String get activityThinking;

  /// **'回复（已中断）'**
  String get activityReplyInterrupted;

  /// **'等待确认'**
  String get activityWaitingApproval;

  /// **'等待回答'**
  String get activityWaitingAnswer;

  /// **'写回复中'**
  String get activityWriting;

  /// **'思考中'**
  String get activityThinkingNow;

  /// **'重试中'**
  String get activityRetrying;

  /// **'压缩上下文'**
  String get activityCompacting;

  /// **'跑'**
  String get activityVerbRun;

  /// **'写'**
  String get activityVerbWrite;

  /// **'改'**
  String get activityVerbEdit;

  /// **'看图'**
  String get activityVerbImage;

  /// **'读'**
  String get activityVerbRead;

  /// **'找'**
  String get activityVerbFind;

  /// **'搜'**
  String get activityVerbSearch;

  /// **'搜网页'**
  String get activityVerbWebSearch;

  /// **'看网页'**
  String get activityVerbWebView;

  /// **'派子代理'**
  String get activityVerbSubagent;

  /// **'更新待办'**
  String get activityVerbTodo;

  /// **'隐藏密钥'**
  String get activitySecretHide;

  /// **'显示密钥'**
  String get activitySecretShow;

  /// **'没有匹配的指令，按普通消息发送'**
  String get activitySlashNoMatch;

  /// **'指令'**
  String get activitySlashCommands;

  /// **'输入参数后发送'**
  String get activitySlashEnterArgs;

  /// **'命令 · 执行'**
  String get activitySlashRunIntent;

  /// **'命令 · 填入'**
  String get activitySlashInsertIntent;

  /// **'会话创建后会读取技能列表。也可直接输入 /技能名 和任务。'**
  String get activitySlashSkillsAfterCreate;

  /// **'技能 · 填入'**
  String get activitySlashSkillIntent;

  /// **'步骤详情'**
  String get activityStepTitle;

  /// **'这一步不在已加载的记录里'**
  String get activityStepMissing;

  /// **'提问'**
  String get activityStepQuestion;

  /// **'成功'**
  String get activityStepSuccess;

  /// **'结果不全'**
  String get activityStepIncomplete;

  /// **'需要授权'**
  String get activityStepNeedsPermission;

  /// **'工具'**
  String get activityTools;

  /// **'发出'**
  String get activityStepDispatched;

  /// **'执行'**
  String get activityStepExecution;

  /// **'所在'**
  String get activityStepLocation;

  /// **'参数'**
  String get activityStepArguments;

  /// **'改动'**
  String get activityStepChanges;

  /// **'全屏查看'**
  String get activityStepFullScreen;

  /// **'读到的内容'**
  String get activityStepReadContent;

  /// **'写入的内容'**
  String get activityStepWrittenContent;

  /// **'错误'**
  String get activityStepError;

  /// **'输出'**
  String get activityOutput;

  /// **'结果'**
  String get activityStepResult;

  /// **'你拒绝了这次调用'**
  String get activityStepDeclined;

  /// **'没有输出'**
  String get activityStepNoOutput;

  /// **'开始'**
  String get activityStepStart;

  /// **'用时'**
  String get activityDuration;

  /// **'首字'**
  String get activityFirstToken;

  /// **'生成'**
  String get activityStepGeneration;

  /// **'速度'**
  String get activityStepSpeed;

  /// **'模型'**
  String get activityModel;

  /// **'计时'**
  String get activityStepTiming;

  /// **'用量'**
  String get activityUsage;

  /// **'输入'**
  String get activityInput;

  /// **'  命中缓存'**
  String get activityStepCacheHit;

  /// **'  未命中'**
  String get activityStepCacheMiss;

  /// **'  写入缓存'**
  String get activityStepCacheWrite;

  /// **'  推理'**
  String get activityStepReasoning;

  /// **'  回答'**
  String get activityStepAnswer;

  /// **'思考过程'**
  String get activityStepThinking;

  /// **'说明'**
  String get activityStepExplanation;

  /// **'本步调用的工具'**
  String get activityStepToolCalls;

  /// **'模型正在处理'**
  String get activityStepProcessing;

  /// **'允许了'**
  String get activityApprovalAllowed;

  /// **'无人确认'**
  String get activityApprovalUnanswered;

  /// **'已答复'**
  String get activityApprovalAnswered;

  /// **'读取'**
  String get activityToolRead;

  /// **'写入'**
  String get activityToolWrite;

  /// **'调用工具'**
  String get activityToolCall;

  /// **'本轮轨迹'**
  String get activityTraceTitle;

  /// **'本轮记录尚未加载'**
  String get activityTraceNotLoaded;

  /// **'输出达到上限'**
  String get activityTraceOutputLimit;

  /// **'本轮已中断'**
  String get activityTraceEngineRestarted;

  /// **'已被拦截'**
  String get activityTraceBlocked;

  /// **'本轮轨迹  '**
  String get activityTraceHeading;

  /// **'等你'**
  String get activityTraceWaiting;

  /// **'本轮没有可计时的步骤'**
  String get activityTraceNoSteps;

  /// **'输入含缓存命中'**
  String get activityUsageInputIncludesCache;

  /// **'缓存命中'**
  String get activityCacheHit;

  /// **'更新了待办'**
  String get activitySummaryTodo;

  /// **'DeepSeek 余额'**
  String get activityUsageBalance;

  /// **'上下文'**
  String get activityUsageContext;

  /// **'本对话'**
  String get activityUsageChat;

  /// **'发送消息后显示'**
  String get activityUsageAfterMessage;

  /// **'等待上下文用量数据'**
  String get activityUsageWaiting;

  /// **'预计下次请求'**
  String get activityUsageProjected;

  /// **'上次请求'**
  String get activityUsageLastRequest;

  /// **'分项单独估算，合计可能略有出入'**
  String get activityUsageBreakdownEstimate;

  /// **'累计输入'**
  String get activityUsageCumulativeInput;

  /// **'上下文将满。可以继续发送，或新建对话。'**
  String get activityUsageContextFull;

  /// **'0 秒'**
  String get activitySpanZero;

  /// **'<0.1 秒'**
  String get activitySpanTiny;

  /// **'{value} 万'**
  String activityTokensTenThousands(String value);

  /// **'{value} 亿'**
  String activityTokensHundredMillions(String value);

  /// **'上下文已用 {percent}，查看用量'**
  String activityUsageContextSemantics(String percent);

  /// **'系统 {tokens}'**
  String activityUsageSystemTokens(String tokens);

  /// **'工具 {tokens}'**
  String activityUsageToolTokens(String tokens);

  /// **'消息 {tokens}'**
  String activityUsageMessageTokens(String tokens);

  /// **'共 {count} 轮'**
  String activityUsageTurns(int count);

  /// **'写入缓存 {tokens}'**
  String activityUsageCacheWriteTokens(String tokens);

  /// **'执行 {count} 条命令'**
  String activitySummaryCommands(int count);

  /// **'改了 {count} 个文件'**
  String activitySummaryEditedFiles(int count);

  /// **'读了 {count} 个文件'**
  String activitySummaryReadFiles(int count);

  /// **'搜索 {count} 次'**
  String activitySummarySearches(int count);

  /// **'联网 {count} 次'**
  String activitySummaryWeb(int count);

  /// **'调用子代理 {count} 次'**
  String activitySummarySubagents(int count);

  /// **'其他工具 {count} 次'**
  String activitySummaryOther(int count);

  /// **'使用了 {count} 个工具'**
  String activitySummaryTotal(int count);

  /// **'@@ 第 {index}/{total} 处修改 @@'**
  String activityDiffBlockMarker(int index, int total);

  /// **'第 {index} 次修改（共 {total} 次）'**
  String activityDiffEditMarker(int index, int total);

  /// **'{title} {detail}，用时 {duration}'**
  String activityTraceSpanSemantics(String title, String detail, String duration);

  /// **'{label}，用时 {duration}'**
  String activityTraceGroupSemantics(String label, String duration);

  /// **'{cost}（按官方单价估算）'**
  String activityTraceEstimatedCost(String cost);

  /// **'其中推理 {tokens}'**
  String activityTraceReasoningTokens(String tokens);

  /// **'第 {turn} 轮 · 第 {step} 步'**
  String activityStepPosition(int turn, Object step);

  /// **'{speed} tokens/秒'**
  String activityStepTokenSpeed(String speed);

  /// **'{count} 次'**
  String activityStepRetryCount(int count);

  /// **'{text}\n…（仅展示前 {count}k 字，点复制看全文）'**
  String activityStepTruncated(String text, int count);

  /// **'{elapsed} · 进行中{suffix}'**
  String activityStepLiveElapsed(String elapsed, String suffix);

  /// **'复制{title}'**
  String activityStepCopySection(String title);

  /// **'已复制{title}'**
  String activityStepCopiedSection(String title);

  /// **'{description} · 输入参数后发送'**
  String activitySlashDescriptionArgs(String description);

  /// **'{seconds} 秒'**
  String activitySpanSecondsText(String seconds);

  /// **'{seconds} 秒'**
  String activitySpanSeconds(int seconds);

  /// **'{minutes} 分 {seconds} 秒'**
  String activitySpanMinutesSeconds(int minutes, String seconds);

  /// **'{hours} 小时 {minutes} 分'**
  String activitySpanHoursMinutes(int hours, String minutes);

  /// **'不到 {symbol}0.01'**
  String activityCostUnderCent(String symbol);

  /// **'约 {symbol}{amount}'**
  String activityCostApprox(String symbol, String amount);

  /// **'重试 {count} 次'**
  String activitySpanRetries(int count);

  /// **'决定调用 {count} 个工具'**
  String activitySpanToolCalls(int count);

  /// **'等 {count} 项'**
  String activityRunningItems(int count);

  /// **'第 {count} 次'**
  String activityRetryAttempt(int count);

  /// **'{count} 个文件'**
  String activityDiffFileCount(int count);

  /// **'{path}，新增 {added} 行，删除 {removed} 行'**
  String activityDiffFileSemantics(String path, int added, int removed);

  /// **'第 {edit} 次修改'**
  String activityDiffEditNumber(int edit);

  /// **'第 {index} 处'**
  String activityDiffHunkNumber(int index);

  /// **'第 {line} 行起'**
  String activityDiffFromLine(int line);

  /// **'修改 {count} 次'**
  String activityDiffEditCount(int count);

  /// **'{animal}年大吉'**
  String activityLunarZodiac(String animal);

  /// **'已经连续干了 {hours} 小时，歇会儿？'**
  String activityReminderHours(int hours);

  /// **'一次模型请求'**
  String get activityStepModelRequest;

  /// **'一次模型请求 · {detail}'**
  String activityStepModelRequestDetail(String detail);

  /// **'约 {symbol}{amount}'**
  String activityUsageEstimatedCost(String symbol, String amount);

  /// **'{label}，/{name}'**
  String activitySlashCommandSemantics(String label, String name);

  /// **'订阅额度'**
  String get activityQuotaTitle;

  /// **'刷新额度'**
  String get activityQuotaRefresh;

  /// **'当前订阅无权查额度'**
  String get activityQuotaPermissionDenied;

  /// **'登录过期或无权限，请重登订阅账号'**
  String get activityQuotaAuthError;

  /// **'网络连接失败，请稍后重试'**
  String get activityQuotaNetworkError;

  /// **'查询过于频繁，请稍后重试'**
  String get activityQuotaRateLimited;

  /// **'正在查询订阅额度…'**
  String get activityQuotaLoading;

  /// **'暂时查不到额度，稍后再试'**
  String get activityQuotaUnavailable;

  /// **'这台主机暂不支持查额度'**
  String get activityQuotaUnsupported;

  /// **'订阅未登录'**
  String get activityQuotaSignedOut;

  /// **'主要额度'**
  String get activityQuotaPrimary;

  /// **'次要额度'**
  String get activityQuotaSecondary;

  /// **'5 小时'**
  String get activityQuotaFiveHour;

  /// **'7 天'**
  String get activityQuotaSevenDay;

  /// **'7 天 · Sonnet'**
  String get activityQuotaSevenDaySonnet;

  /// **'7 天 · Opus'**
  String get activityQuotaSevenDayOpus;

  /// **'已使用 {value}'**
  String activityQuotaUsed(String value);

  /// **'重置时间：{time}'**
  String activityQuotaReset(String time);

  /// **'、'**
  String get activityToolListSeparator;

  /// **'点一下胶囊，能看本轮完整轨迹'**
  String get activityTipTapTrace;

  /// **'长按胶囊，可看实时出字速度'**
  String get activityTipHoldSpeed;

  /// **'AI 干活时直接发消息就能插话'**
  String get activityTipSteer;

  /// **'长按发送键，可选排队或中断'**
  String get activityTipSendModes;

  /// **'输入 / 呼出全部快捷指令'**
  String get activityTipSlash;

  /// **'输入 @ 可引用文件或旧对话'**
  String get activityTipMention;

  /// **'发 /compact 可压缩当前上下文'**
  String get activityTipCompact;

  /// **'发 /plan 切换先规划再动手模式'**
  String get activityTipPlan;

  /// **'发 /goal 给长任务定个明确目标'**
  String get activityTipGoal;

  /// **'发 /export 把整段对话打包导出'**
  String get activityTipExport;

  /// **'聊天页左滑，拉出信息与快捷面板'**
  String get activityTipSwipePanel;

  /// **'长按设置齿轮，直接搜设置项'**
  String get activityTipHoldSettings;

  /// **'长按回复，可分叉或重新回答'**
  String get activityTipFork;

  /// **'长按已发消息，可编辑后重发'**
  String get activityTipEditResend;

  /// **'点「+」开语音通话，随时插话'**
  String get activityTipVoiceCall;

  /// **'回复下方点朗读，边听边忙活'**
  String get activityTipReadAloud;

  /// **'分享的对话链接可回放并续聊'**
  String get activityTipShareReplay;

  /// **'已归档对话能在搜索里找回'**
  String get activityTipArchiveRestore;

  /// **'在设置里搜「全部功能」可直达'**
  String get activityTipAllFeatures;

  /// **'宠物能左右拖动，长按可换宠'**
  String get activityTipPetDrag;

  /// **'去伙伴小屋摸头互动，不花 token'**
  String get activityTipCompanionPat;

  /// **'酒馆可导入角色卡，直接用 Key 聊'**
  String get activityTipTavern;

  /// **'创意工坊里可换新主题与宠物'**
  String get activityTipWorkshop;

  /// **'定时任务能让 AI 按时自动干活'**
  String get activityTipSchedules;

  /// **'开宠物悬浮窗，切出 App 也提醒'**
  String get activityTipAndroidFloatPet;

  /// **'长按悬浮宠物，可一键截图提问'**
  String get activityTipAndroidSnapAsk;

  /// **'双击悬浮宠物，直达待处理对话'**
  String get activityTipAndroidPetJump;

  /// **'开手机操控，AI 能帮你点屏干活'**
  String get activityTipAndroidPhoneControl;

  /// **'开启实时活动，灵动岛能看进度'**
  String get activityTipIosLiveActivity;

  /// **'开宠物画中画，切后台也能看状态'**
  String get activityTipIosPetPip;

  /// **'本机引擎可装 Alpine Linux 环境'**
  String get activityTipIosLinux;

  /// **'手机操控支持本机开发者连接'**
  String get activityTipIosPhoneControl;

  /// **'开启系统操作，可帮开应用设日程'**
  String get activityTipOhosSystemActions;

  /// **'设置可开 Linux 环境，跑命令行'**
  String get activityTipOhosLinux;

  /// **'加伙伴小屋桌面卡片，一键进小屋'**
  String get activityTipOhosWidget;

  /// **'此渠道暂不支持查询余额'**
  String get activityChannelQuotaUnsupported;

  /// **'设置估算单价'**
  String get activityTokenPricing;

  /// **'每百万 tokens 的固定单价，仅保存在本机。按当前单价估算历史用量，不含搜索等额外费用。实际费用以服务商账单为准。'**
  String get activityTokenPricingHint;

  /// **'未命中缓存的输入'**
  String get activityTokenPriceMiss;

  /// **'请输入非负数'**
  String get activityTokenPriceInvalid;

  /// **'对比缓存用量'**
  String get activityCacheCompare;

  /// **'仅对比本对话已加载的同一模型请求，从本次起往前最多 5 次。用量无法说明未命中的原因。不会发起新请求。'**
  String get activityCacheCompareHint;

  /// **'未上报'**
  String get activityCacheUnreported;

  /// **'正文首字'**
  String get activityStepFirstText;

  /// **'输出分块'**
  String get activityStepChunks;

  /// **'{count} 段 · {elapsed}'**
  String activityStepChunkSpan(int count, String elapsed);

  /// **'累计'**
  String get activityCumulativeCost;

  /// **'已加载累计'**
  String get activityLoadedCost;

  /// **'用账号登录'**
  String get agentApiKeyUseAccount;

  /// **'已登录'**
  String get agentApiKeyAccountSignedIn;

  /// **'用浏览器登录 ChatGPT 账号'**
  String get agentApiKeyAccountBrowser;

  /// **'用 API Key'**
  String get agentApiKeyUse;

  /// **'Anthropic 官方，或 DeepSeek、Kimi、智谱等兼容服务'**
  String get agentApiKeyClaudeHint;

  /// **'OpenAI 官方，或兼容 Responses 接口的服务'**
  String get agentApiKeyCodexHint;

  /// **'用 Gemini API Key'**
  String get agentApiKeyUseGemini;

  /// **'在 Google AI Studio 创建的 Key'**
  String get agentApiKeyGeminiHint;

  /// **'在 Google AI Studio 创建；只保存在主机上，保存后不会再显示'**
  String get agentApiKeyGeminiHelper;

  /// **'换了以后，新开的对话才会用；已经开着的对话不变。'**
  String get agentApiKeyNewChatsOnly;

  /// **'之后新开的对话会用 {name} 的 API Key'**
  String agentApiKeySwitched(String name);

  /// **'没能切换：{reason}'**
  String agentApiKeySwitchFailed(String reason);

  /// **'删除 {name} 的 API Key？'**
  String agentApiKeyRemoveTitle(String name);

  /// **'主机上保存的 Key 会一起删掉，已经开着的对话不受影响。'**
  String get agentApiKeyRemoveBody;

  /// **'服务'**
  String get agentApiKeyProvider;

  /// **'官方'**
  String get agentApiKeyOfficial;

  /// **'自定义'**
  String get agentApiKeyCustom;

  /// **'兼容 Anthropic 接口的地址'**
  String get agentApiKeyCustomClaudeHint;

  /// **'兼容 OpenAI Responses 接口的地址'**
  String get agentApiKeyCustomCodexHint;

  /// **'地址要以 https:// 开头，不能带账号、查询参数或 Key'**
  String get agentApiKeyUrlInvalid;

  /// **'填一下 API Key'**
  String get agentApiKeyMissing;

  /// **'Key 里不能有空格或中文字符'**
  String get agentApiKeyInvalid;

  /// **'只保存在主机上，保存后不会再显示'**
  String get agentApiKeyStaysOnHost;

  /// **'会替换已保存的 Key（{tail}）'**
  String agentApiKeyReplaces(String tail);

  /// **'模型（可选）'**
  String get agentApiKeyModel;

  /// **'留空用服务的默认模型'**
  String get agentApiKeyModelHint;

  /// **'正在保存…'**
  String get agentApiKeySaving;

  /// **'没能保存：{reason}'**
  String agentApiKeySaveFailed(String reason);

  /// **'Agent 引擎'**
  String get agentBackendGroup;

  /// **'DSH'**
  String get agentBackendDsh;

  /// **'DSH Go 自带'**
  String get agentBackendDshSubtitle;

  /// **'正在检测这台主机上的 Agent…'**
  String get agentBackendDetecting;

  /// **'可用'**
  String get agentBackendReady;

  /// **'需要登录'**
  String get agentBackendNeedsLogin;

  /// **'未安装'**
  String get agentBackendNotInstalled;

  /// **'点按安装组件'**
  String get agentBackendInstallComponent;

  /// **'正在安装…'**
  String get agentBackendInstalling;

  /// **'安装失败：{detail}'**
  String agentBackendInstallFailed(String detail);

  /// **'{name} 已就绪'**
  String agentBackendInstalled(String name);

  /// **'版本过旧'**
  String get agentBackendStale;

  /// **'ACP'**
  String get agentBackendAcp;

  /// **'在这台主机上安装 {name}'**
  String agentBackendHowToInstall(String name);

  /// **'{name} 还没登录。在主机上运行它登录一次，或者开始对话后按它的提示登录。'**
  String agentBackendLoginHint(String name);

  /// **'上一条还在处理，等它结束再发'**
  String get agentBackendBusy;

  /// **'和主机的连接断了，正在重连'**
  String get agentBackendOffline;

  /// **'正在启动 {name}…'**
  String agentBackendStarting(String name);

  /// **'运行中'**
  String get agentBackendRunning;

  /// **'给 {name} 发消息…'**
  String agentBackendPlaceholder(String name);

  /// **'对话在主机上由 {name} 运行，离开这里它也会接着做完。'**
  String agentBackendEmptyHint(String name);

  /// **'历史会话'**
  String get agentBackendHistory;

  /// **'{name} 的历史会话'**
  String agentBackendHistoryTitle(String name);

  /// **'还没有能继续的会话'**
  String get agentBackendHistoryEmpty;

  /// **'读不到历史会话'**
  String get agentBackendHistoryFailed;

  /// **'检测失败，点按重试'**
  String get agentBackendDetectFailed;

  /// **'更多 Agent'**
  String get agentBackendMore;

  /// **'仍然使用'**
  String get agentBackendUseAnyway;

  /// **'主机上同时运行的 Agent 会话满了，先结束一个'**
  String get agentOpenTooMany;

  /// **'主机上还没装好 {name}，装好再试'**
  String agentOpenNotInstalled(String name);

  /// **'{name} 还没登录，登录后再试'**
  String agentOpenSignIn(String name);

  /// **'主机迟迟没有回应，稍后再试'**
  String get agentOpenTimeout;

  /// **'不确定这条消息有没有送到。先看一下对话里有没有它，没有再发一次'**
  String get agentSubmitUnsure;

  /// **'还没有连接任何模型服务'**
  String get agentProvidersNone;

  /// **'已连接 {count} 个服务'**
  String agentProvidersReadyCount(int count);

  /// **'已连接'**
  String get agentProvidersConnected;

  /// **'用账号登录'**
  String get agentProvidersAccounts;

  /// **'用你已经订阅的套餐，不另外按量计费'**
  String get agentProvidersPlan;

  /// **'用 API Key'**
  String get agentProvidersKeys;

  /// **'全部服务商（{count}）'**
  String agentProvidersAll(int count);

  /// **'自定义地址'**
  String get agentProvidersCustom;

  /// **'填 URL 和 Key，接兼容 OpenAI 或 Anthropic 接口的服务'**
  String get agentProvidersCustomHint;

  /// **'登录和 Key 都保存在主机上，新对话生效'**
  String get agentProvidersNote;

  /// **'账号'**
  String get agentProvidersViaAccount;

  /// **'由主机配置'**
  String get agentProvidersViaHost;

  /// **'来自主机的 {source}'**
  String agentProvidersFromHost(String source);

  /// **'断开 {name}？'**
  String agentProvidersDisconnectTitle(String name);

  /// **'会删掉主机上为它保存的登录或 Key。'**
  String get agentProvidersDisconnectBody;

  /// **'读不到 {name} 的登录信息，先在 Agent 页安装或更新它'**
  String agentProvidersUnavailable(String name);

  /// **'连接 {name}'**
  String agentProviderLoginTitle(String name);

  /// **'正在准备…'**
  String get agentProviderStarting;

  /// **'正在处理…'**
  String get agentProviderWorking;

  /// **'打开登录页'**
  String get agentProviderOpen;

  /// **'打开登录页，输入这串代码'**
  String get agentProviderDeviceHint;

  /// **'在浏览器里完成登录，然后回到这里'**
  String get agentProviderBrowserHint;

  /// **'登录完成后，把浏览器地址栏里的地址或页面给的代码粘贴到这里'**
  String get agentProviderPasteHint;

  /// **'{name} 已连接'**
  String agentProviderDone(String name);

  /// **'没连上'**
  String get agentProviderFailed;

  /// **'自定义地址'**
  String get agentEndpointsTitle;

  /// **'已添加的地址'**
  String get agentEndpointsSaved;

  /// **'添加地址'**
  String get agentEndpointsAdd;

  /// **'编辑地址'**
  String get agentEndpointsEdit;

  /// **'兼容 OpenAI 或 Anthropic 接口的服务：填地址、Key 和模型名'**
  String get agentEndpointsHint;

  /// **'保存后，它的模型会出现在新对话的模型列表里'**
  String get agentEndpointsNote;

  /// **'名称'**
  String get agentEndpointName;

  /// **'接口类型'**
  String get agentEndpointProtocol;

  /// **'模型'**
  String get agentEndpointModels;

  /// **'服务商文档里的模型名；多个用逗号隔开'**
  String get agentEndpointModelsHint;

  /// **'至少填一个模型名'**
  String get agentEndpointModelsMissing;

  /// **'已保存 {name}'**
  String agentEndpointSaved(String name);

  /// **'模型渠道'**
  String get modelChannelsTitle;

  /// **'Key 只填一次，能用它的 Agent 共用'**
  String get modelChannelsSubtitle;

  /// **'{name} 的模型渠道'**
  String modelChannelsOf(String name);

  /// **'新对话走账号，或下面的一条渠道'**
  String get modelChannelsOneHint;

  /// **'可以同时挂多条渠道，模型在对话里选'**
  String get modelChannelsManyHint;

  /// **'API 渠道'**
  String get modelChannelsKeys;

  /// **'添加渠道'**
  String get modelChannelsAdd;

  /// **'填一个服务商的 Key，或自己的地址和 Key'**
  String get modelChannelsAddHint;

  /// **'还没有 Agent 在用'**
  String get modelChannelsUnused;

  /// **'各 Agent 走哪条路'**
  String get modelChannelsAccounts;

  /// **'账号登录是各家自己的，不能共用；点一下去登录或换渠道。'**
  String get modelChannelsAccountsNote;

  /// **'账号登录'**
  String get modelChannelsAccount;

  /// **'管理全部渠道'**
  String get modelChannelsAll;

  /// **'DSH 自己的渠道和订阅'**
  String get modelChannelsDshHint;

  /// **'走 {name} 渠道'**
  String modelChannelsRunsOn(String name);

  /// **'{count} 条渠道'**
  String modelChannelsCount(int count);

  /// **'读不到模型渠道'**
  String get modelChannelsLoadFailed;

  /// **'这台主机还不支持模型渠道，先更新它'**
  String get modelChannelsUnsupported;

  /// **'地址'**
  String get modelChannelAddresses;

  /// **'官方地址'**
  String get modelChannelOfficial;

  /// **'留空用 Google 官方地址'**
  String get modelChannelGeminiUrlHint;

  /// **'留空保持现在的 Key（{tail}）；填新的会同步给正在用它的 Agent'**
  String modelChannelKeyKeep(String tail);

  /// **'给谁用'**
  String get modelChannelUsers;

  /// **'按现在填的，还没有 Agent 能用这条渠道'**
  String get modelChannelNoUsers;

  /// **'打开后，它的新对话改走这条渠道'**
  String get modelChannelSwitches;

  /// **'DSH 自己保管 Key：要打开，先在上面再填一次这个 Key'**
  String get modelChannelDshNote;

  /// **'给 DSH 用需要再填一次这个 Key'**
  String get modelChannelDshNeedsKey;

  /// **'渠道已保存，但没能交给 {names}'**
  String modelChannelGiveFailed(String names);

  /// **'填好地址和 Key 后自动获取'**
  String get modelChannelModelsWait;

  /// **'找到 {count} 个模型，点「选择」挑要用的'**
  String modelChannelModelsFound(int count);

  /// **'选择'**
  String get modelChannelModelsChoose;

  /// **'用这 {count} 个'**
  String modelChannelModelsUse(int count);

  /// **'亮着的是默认模型，点别的可以换'**
  String get modelChannelModelsDefaultHint;

  /// **'没能自动获取（{reason}），可以手动填模型名，多个用逗号隔开'**
  String modelChannelModelsManual(String reason);

  /// **'选一下要用的模型'**
  String get modelChannelModelsPick;

  /// **'删除渠道'**
  String get modelChannelRemove;

  /// **'会从正在用它的 Agent 那里一并拿走，它们回到账号登录。'**
  String get modelChannelRemoveBody;

  /// **'模型渠道'**
  String get agentSettingsChannels;

  /// **'这个会话在主机上已经不在了，开个新对话吧'**
  String get agentOpenGone;

  /// **'这个会话在主机上停了，再发消息会接着它继续'**
  String get agentSessionEnded;

  /// **'正在打开会话'**
  String get agentOpeningSession;

  /// **'已休眠'**
  String get agentAsleep;

  /// **'唤醒会话'**
  String get agentWake;

  /// **'正在唤醒'**
  String get agentWaking;

  /// **'登录 {name}'**
  String agentLoginTitle(String name);

  /// **'正在查看登录状态…'**
  String get agentLoginChecking;

  /// **'{name} 已在这台主机上登录'**
  String agentLoginSignedIn(String name);

  /// **'正在获取登录码…'**
  String get agentLoginStarting;

  /// **'在浏览器里登录，然后输入这串代码'**
  String get agentLoginEnterCode;

  /// **'点按复制'**
  String get agentLoginTapToCopy;

  /// **'打开登录页'**
  String get agentLoginOpenPage;

  /// **'{name} 要在主机上登录：在主机的终端里运行这条命令。'**
  String agentLoginOnHost(String name);

  /// **'另一个登录还没结束'**
  String get agentLoginBusy;

  /// **'登录码过期了，再试一次吧'**
  String get agentLoginExpired;

  /// **'这次没能登录'**
  String get agentLoginFailed;

  /// **'正在检测…'**
  String get agentBackendChecking;

  /// **'检测异常'**
  String get agentBackendBroken;

  /// **'已找到 CLI · 需装组件'**
  String get agentBackendNeedsComponent;

  /// **'重新扫描'**
  String get agentScanRescan;

  /// **'正在扫描…'**
  String get agentScanRescanning;

  /// **'CLI 与路径'**
  String get agentScanCliGroup;

  /// **'程序路径'**
  String get agentScanExecutablePath;

  /// **'自定义路径'**
  String get agentScanSourceOverride;

  /// **'环境变量'**
  String get agentScanSourceEnv;

  /// **'官方安装'**
  String get agentScanSourceNative;

  /// **'不在 PATH 中'**
  String get agentScanOffPathTag;

  /// **'这个 CLI 在本机常见工具目录中找到，但不在当前终端的 PATH 中。DSH Go 可以直接调用它。'**
  String get agentScanOffPathHint;

  /// **'已检测到本机 {name} CLI，补装运行组件后即可在 DSH Go 中使用。'**
  String agentScanNeedsComponentHint(String name);

  /// **'安装运行组件'**
  String get agentScanInstallComponent;

  /// **'找到了程序，但检查版本或启动时出错。可以重试扫描，或在下方指定正确的可执行路径。'**
  String get agentScanBrokenFallback;

  /// **'自定义 CLI 路径'**
  String get agentScanCustomPath;

  /// **'自动检测'**
  String get agentScanAutoDetect;

  /// **'填入可执行文件的完整路径，留空将恢复自动检测。'**
  String get agentScanCustomPathHint;

  /// **'选择文件'**
  String get agentScanBrowseFile;

  /// **'保存并检测'**
  String get agentScanSaveAndCheck;

  /// **'恢复自动检测'**
  String get agentScanResetAuto;

  /// **'已更新 CLI 路径'**
  String get agentScanPathSaved;

  /// **'已恢复自动检测'**
  String get agentScanPathReset;

  /// **'手动配置引擎路径'**
  String get agentScanManualConfig;

  /// **'为 Claude、Codex 等指定主机上的可执行文件路径'**
  String get agentScanManualConfigHint;

  /// **'WSL 环境'**
  String get agentWslTitle;

  /// **'扫描 WSL 中的 CLI'**
  String get agentWslScanToggle;

  /// **'仅扫描正在运行的发行版；休眠中的发行版显示上次快照，不会自动唤醒。'**
  String get agentWslNoAutoWake;

  /// **'运行中'**
  String get agentWslRunning;

  /// **'休眠中 · 快照'**
  String get agentWslAsleep;

  /// **'未发现 Agent CLI'**
  String get agentWslNoClis;

  /// **'未检测到可扫描的 WSL 发行版'**
  String get agentWslNoDistros;

  /// **'WSL 中已安装'**
  String get agentWslFoundIn;

  /// **'切换失败：{detail}'**
  String agentWslToggleFailed(String detail);

  /// **'默认启动项'**
  String get agentStartupTitle;

  /// **'打开应用时直接进入的引擎'**
  String get agentStartupSubtitle;

  /// **'按主机单独保存；临时切换聊天或打开历史会话不会覆盖此设置。'**
  String get agentStartupNote;

  /// **'跟随上次'**
  String get agentStartupLastUsed;

  /// **'启动时回到上次使用的引擎'**
  String get agentStartupLastUsedSubtitle;

  /// **'当前未检测到，可保留或重新选择'**
  String get agentStartupUnavailable;

  /// **'主机上的工作目录不存在或无法访问。请恢复目录后重试。'**
  String get agentOpenCwdMissing;

  /// **'卸载 {name} 的 npm 组件'**
  String agentRemoveNpm(String name);

  /// **'只卸载 DSH Go 在这台主机上安装的全局 npm 包。其他应用和设备也会失去这些命令。独立安装的组件、登录信息和历史会话都会保留。'**
  String get agentRemoveNpmConfirm;

  /// **'官方登录'**
  String get channelOfficial;

  /// **'官方登录（OAuth）'**
  String get channelOfficialTitle;

  /// **'用 Agent 自家的账号或订阅'**
  String get channelOfficialHint;

  /// **'官方登录'**
  String get channelOfficialGroup;

  /// **'自定义与第三方渠道'**
  String get channelCustomGroup;

  /// **'已登录'**
  String get channelOauthSignedIn;

  /// **'未登录'**
  String get channelOauthMissing;

  /// **'状态未知'**
  String get channelOauthUnknown;

  /// **'使用中'**
  String get channelInUse;

  /// **'网关'**
  String get channelTransportGateway;

  /// **'本地网关（推荐）'**
  String get channelTransportGatewayLong;

  /// **'直连'**
  String get channelTransportDirect;

  /// **'请填写 HTTPS 地址。本地网关也支持本机和内网 IP 的 HTTP 地址。请勿在地址中填写账号、查询参数或密钥。'**
  String get channelGatewayUrlInvalid;

  /// **'经主机本地网关转发：能跨协议互转、切换不用重启、可设故障转移'**
  String get channelTransportGatewayHint;

  /// **'把地址和 Key 直接写进 Agent 配置；只给协议对得上的 Agent 用，切换要重启会话'**
  String get channelTransportDirectHint;

  /// **'协议转译'**
  String get channelTranslated;

  /// **'经本地网关转译'**
  String get channelTranslatedNote;

  /// **'更多操作'**
  String get channelActions;

  /// **'编辑'**
  String get channelEdit;

  /// **'测速'**
  String get channelProbe;

  /// **'看看现在能不能连上、要多久'**
  String get channelProbeHint;

  /// **'测试连接'**
  String get channelProbeTitle;

  /// **'测试'**
  String get channelProbeRun;

  /// **'保存前先试一下能不能连上'**
  String get channelProbeIdle;

  /// **'正在连接…'**
  String get channelProbing;

  /// **'连接正常'**
  String get channelProbeOk;

  /// **'对话探活'**
  String get channelProbeChat;

  /// **'/models 返回 {count} 个模型'**
  String channelProbeModels(int count);

  /// **'连不上'**
  String get channelProbeFailed;

  /// **'填一个服务商或中转站的 Key，给 {agent} 换条路'**
  String channelAddForAgent(String agent);

  /// **'走网关的渠道切换后下条消息就生效；直连或从官方登录切过来，正在进行的会话要重启才换。'**
  String get channelAgentNote;

  /// **'官方登录和下面的渠道，点一下就切换'**
  String get channelAgentSubtitle;

  /// **'全部渠道'**
  String get channelAllView;

  /// **'官方登录是各家自己的，不能共用；点一下 Agent 看它的全部选择。'**
  String get channelAccountsNote;

  /// **'{count} 种协议'**
  String channelProtocolCount(int count);

  /// **'本地网关'**
  String get channelGateway;

  /// **'没在运行 · 有 Agent 走网关渠道时自动启动'**
  String get channelGatewayOff;

  /// **'{count} 条路由'**
  String channelGatewayRoutes(int count);

  /// **'跨协议 {count}'**
  String channelGatewayTranslated(int count);

  /// **'故障转移 {count} 次'**
  String channelGatewayFailovers(int count);

  /// **'{count} 次请求'**
  String channelGatewayRequests(int count);

  /// **'还没有 Agent 经过网关'**
  String get channelGatewayIdle;

  /// **'已切到 {name}，下条消息生效'**
  String channelSwitchedHot(String name);

  /// **'已切到 {name}，新对话生效'**
  String channelSwitchedNewChats(String name);

  /// **'Codex 输入上限（token）'**
  String get channelCodexWindow;

  /// **'点选自定义模型，填写服务商确认的可用输入量。留空自动读取，重启对话后生效。'**
  String get channelCodexWindowHint;

  /// **'请填写正整数，留空可恢复自动读取'**
  String get channelCodexWindowInvalid;

  /// **'请先检查下方附加环境变量中的 DSH_GO_CODEX_MODEL_WINDOWS，值应为 JSON 对象。'**
  String get channelCodexWindowRaw;

  /// **'网关已切换，模型窗口待更新'**
  String get channelCatalogRestartTitle;

  /// **'网关上的新请求已走「{name}」。运行中的 Codex 仍使用启动时的上下文上限。重启后会重新读取模型目录，保留对话记录和工作目录。'**
  String channelCatalogRestartBody(String name);

  /// **'网关已切换，重启 Codex 对话后更新上下文上限'**
  String get channelCatalogRestartHint;

  /// **'正在进行的会话还走旧的路'**
  String get channelRestartTitle;

  /// **'{agent} 有会话正在运行。现在重启，它们会改走「{name}」，对话记录和工作目录都保留；也可以只让新对话生效。'**
  String channelRestartBody(String agent, String name);

  /// **'仅新对话生效'**
  String get channelRestartLater;

  /// **'立即重启当前会话'**
  String get channelRestartNow;

  /// **'会话已重启，改走 {name}'**
  String channelRestarted(String name);

  /// **'渠道已保存；正在进行的会话重启后改走它'**
  String get channelSavedRestartHint;

  /// **'切换渠道'**
  String get channelSheetTitle;

  /// **'{agent} 走哪条路'**
  String channelSheetTitleOf(String agent);

  /// **'管理与新增渠道'**
  String get channelManage;

  /// **'当前渠道'**
  String get channelCurrent;

  /// **'当前渠道：{label}，点按切换'**
  String channelCurrentLabel(String label);

  /// **'切换渠道'**
  String get channelSlashLabel;

  /// **'在官方登录和自定义渠道之间切换'**
  String get channelSlashHint;

  /// **'自定义渠道 / API Key'**
  String get channelSignInRow;

  /// **'第三方中转、聚合站或自己的 Key，和官方登录随时切换'**
  String get channelSignInRowHint;

  /// **'快捷预设'**
  String get channelPreset;

  /// **'点一下填好地址和模型，所有内容都还能改'**
  String get channelPresetHint;

  /// **'备注（可选）'**
  String get channelNote;

  /// **'比如：公司账号、按量计费'**
  String get channelNoteHint;

  /// **'接口地址'**
  String get channelEndpoints;

  /// **'{protocol} 地址'**
  String channelEndpointOf(String protocol);

  /// **'添加其他协议地址'**
  String get channelEndpointAdd;

  /// **'聚合中转站可以同时填几种协议，同一把 Key 给多个 Agent 复用'**
  String get channelEndpointAddHint;

  /// **'点「拉取模型」从服务商获取，或在下面手动添加'**
  String get channelModelsHint;

  /// **'拉取模型'**
  String get channelModelsFetch;

  /// **'还没有模型'**
  String get channelModelsEmpty;

  /// **'手动添加模型名，回车添加'**
  String get channelModelTypeHint;

  /// **'添加模型'**
  String get channelModelAdd;

  /// **'至少要一个模型：拉取或手动添加'**
  String get channelModelsMissing;

  /// **'先填好地址和 Key'**
  String get channelNeedsAddressAndKey;

  /// **'高级配置'**
  String get channelAdvanced;

  /// **'接入方式、分档模型、鉴权头、故障转移、请求头'**
  String get channelAdvancedHint;

  /// **'接入方式'**
  String get channelTransport;

  /// **'分档模型（Claude Code）'**
  String get channelSlots;

  /// **'Claude Code 按档位要模型时各用哪个；留空用默认模型'**
  String get channelSlotsHint;

  /// **'子代理'**
  String get channelSlotSubagent;

  /// **'快速'**
  String get channelSlotFast;

  /// **'登录凭据在本机配置文件里'**
  String get channelOauthFromFile;

  /// **'登录令牌来自环境变量'**
  String get channelOauthFromEnv;

  /// **'登录凭据在系统钥匙串里'**
  String get channelOauthFromKeychain;

  /// **'登录状态由 CLI 报告'**
  String get channelOauthFromCli;

  /// **'主机上找不到这条渠道的 Key，请重新填写'**
  String get channelKeyLost;

  /// **'缺少 API Key'**
  String get channelKeyLostShort;

  /// **'鉴权头'**
  String get channelAuthHeader;

  /// **'自动'**
  String get channelAuthAuto;

  /// **'故障转移备选'**
  String get channelFallback;

  /// **'这条连不上时网关依次改用它们，最多 {count} 条'**
  String channelFallbackHint(int count);

  /// **'自定义请求头'**
  String get channelHeaders;

  /// **'随每个请求发给服务商'**
  String get channelHeadersHint;

  /// **'附加环境变量'**
  String get channelExtraEnv;

  /// **'启动自定义 ACP 或 CLI Agent 时额外带上'**
  String get channelExtraEnvHint;

  /// **'添加'**
  String get channelPairAdd;

  /// **'值'**
  String get channelPairValue;

  /// **'启用到哪些 Agent'**
  String get channelUsers;

  /// **'开着的 Agent 新对话走这条渠道；走网关时协议不同的 Agent 也能用。'**
  String get channelUsersNote;

  /// **'服务端声明'**
  String get channelModelDeclared;

  /// **'支持工具调用'**
  String get channelModelTools;

  /// **'不支持工具调用'**
  String get channelModelNoTools;

  /// **'输出类型'**
  String get channelModelOutputType;

  /// **'插话中'**
  String get agentSendSteer;

  /// **'排队中'**
  String get agentQueued;

  /// **'已压缩：{before} → {after} tokens'**
  String agentCompactedTokens(int before, int after);

  /// **'计划'**
  String get agentPlansTitle;

  /// **'待确认'**
  String get agentPlanOpen;

  /// **'往来消息'**
  String get agentRelaysTitle;

  /// **'主 Agent'**
  String get agentRelayMain;

  /// **'已发出'**
  String get agentRelaySent;

  /// **'已送达'**
  String get agentRelayDelivered;

  /// **'暂存中'**
  String get agentRelayHeld;

  /// **'被拒收'**
  String get agentRelayRefused;

  /// **'已过期'**
  String get agentRelayExpired;

  /// **'暂停'**
  String get agentGoalPause;

  /// **'更早的内容'**
  String get agentLaneEarlier;

  /// **'重新连接'**
  String get agentMcpReconnect;

  /// **'启用'**
  String get agentMcpEnable;

  /// **'停用'**
  String get agentMcpDisable;

  /// **'没能完成：{reason}'**
  String agentMcpActionFailed(String reason);

  /// **'工具'**
  String get agentContextTools;

  /// **'看明细'**
  String get agentContextDetail;

  /// **'另外 {count} 项'**
  String agentContextMore(int count);

  /// **'生成中 · 发送后排队'**
  String get agentRunningHintQueue;

  /// **'生成中 · 发送会打断它'**
  String get agentRunningHintInterrupt;

  /// **'生成中 · 长按发送可打断'**
  String get agentRunningHintBusy;

  /// **'计划待确认'**
  String get agentPlanReviewTitle;

  /// **'展开全部计划'**
  String get agentPlanReviewExpand;

  /// **'收起'**
  String get agentPlanReviewCollapse;

  /// **'想让它怎么改（可不填）'**
  String get agentPlanReviewNoteHint;

  /// **'继续规划'**
  String get agentPlanReviewSendNote;

  /// **'需要登录'**
  String get agentAuthTitle;

  /// **'打开登录页'**
  String get agentAuthOpenLink;

  /// **'粘贴到这里'**
  String get agentAuthInputHint;

  /// **'提交'**
  String get agentAuthSubmit;

  /// **'子 Agent'**
  String get agentLaneTitle;

  /// **'进行中'**
  String get agentLaneRunning;

  /// **'已完成'**
  String get agentLaneDone;

  /// **'失败'**
  String get agentLaneFailed;

  /// **'已停止'**
  String get agentLaneCancelled;

  /// **'等待开始'**
  String get agentLaneUnknown;

  /// **'{count} 次工具'**
  String agentLaneTools(int count);

  /// **'{count} tokens'**
  String agentLaneTokens(int count);

  /// **'开一段新对话，原来的留在主机上'**
  String get agentSlashNewHint;

  /// **'登录这个 Agent 的账号'**
  String get agentSlashLoginHint;

  /// **'清空'**
  String get agentSlashClearLabel;

  /// **'登录'**
  String get agentSlashLoginLabel;

  /// **'切换这个 Agent 的工作模式'**
  String get agentSlashModeHint;

  /// **'初始化'**
  String get agentSlashInitLabel;

  /// **'让 Agent 读一遍项目，写下给自己的说明'**
  String get agentSlashInitHint;

  /// **'上下文'**
  String get agentSlashContextLabel;

  /// **'看看上下文用了多少'**
  String get agentSlashContextHint;

  /// **'换个 Agent 接着做'**
  String get agentHandoffTitle;

  /// **'选一个接手的 Agent。会先给你看要带过去的内容，你确认后才发出去。'**
  String get agentHandoffIntro;

  /// **'这台主机上还没有别的可用 Agent。'**
  String get agentHandoffNone;

  /// **'交给 {name}'**
  String agentHandoffTo(String name);

  /// **'会作为第一条消息放进新对话的输入框，你可以改完再发。'**
  String get agentHandoffPreview;

  /// **'在 {name} 里开始'**
  String agentHandoffStart(String name);

  /// **'换一个'**
  String get agentHandoffBack;

  /// **'没取到这次会话的记录，稍后再试。'**
  String get agentHandoffFailed;

  /// **'我们之前在 {source} 里做到一半，请接着做。下面是那边会话里原样记下的内容：'**
  String agentHandoffLead(String source);

  /// **'目标：'**
  String get agentHandoffGoal;

  /// **'我提过的要求：'**
  String get agentHandoffAsked;

  /// **'已完成：'**
  String get agentHandoffDone;

  /// **'还没做：'**
  String get agentHandoffTodo;

  /// **'改过的文件：'**
  String get agentHandoffFiles;

  /// **'跑过的命令：'**
  String get agentHandoffChecks;

  /// **'退出码 {code}'**
  String agentHandoffExit(int code);

  /// **'先看看现在的状态，再告诉我你打算怎么继续。'**
  String get agentHandoffAsk;

  /// **'已经在另一台设备上允许了'**
  String get agentAlreadyAllowed;

  /// **'已经在另一台设备上拒绝了'**
  String get agentAlreadyRefused;

  /// **'分叉会话'**
  String get agentForkSession;

  /// **'已创建分叉，可在历史会话中查看。'**
  String get agentForkCreated;

  /// **'模型'**
  String get agentControlModel;

  /// **'权限模式'**
  String get agentControlMode;

  /// **'权限模式：{mode}'**
  String agentControlModeSemantics(String mode);

  /// **'改文件、跑命令前都先问你'**
  String get agentControlModeDefault;

  /// **'文件改动直接接受，其他操作仍会问你'**
  String get agentControlModeAcceptEdits;

  /// **'只读，先拿出方案，你同意后再动手'**
  String get agentControlModePlan;

  /// **'自己判断哪些操作可以直接做，拿不准再问你'**
  String get agentControlModeAuto;

  /// **'没有事先允许的操作一律拒绝，不再问你'**
  String get agentControlModeDontAsk;

  /// **'跳过所有权限确认，请谨慎使用'**
  String get agentControlModeBypass;

  /// **'只能读文件，跑命令和改动都要你同意'**
  String get agentControlModeReadOnly;

  /// **'可以改工作区，出工作区或联网要你同意'**
  String get agentControlModeWorkspace;

  /// **'不受沙箱限制，也不再请求同意，请谨慎使用'**
  String get agentControlModeFullAccess;

  /// **'先调研和规划，沿用当前的权限'**
  String get agentControlModeCodexPlan;

  /// **'沿用配置文件里的沙箱和审批设置'**
  String get agentControlModeCustom;

  /// **'手机无沙箱，运行命令仍会询问；免确认请选「完全访问」'**
  String get agentControlModeCodexPhone;

  /// **'当前对话休眠中，切换仅在本对话唤醒后生效'**
  String get agentControlModeAsleepHint;

  /// **'当前由主机自动放行工具权限，提问与方案确认仍会由你决定。'**
  String get agentControlModeSyntheticNote;

  /// **'关闭全部放行'**
  String get agentControlModeResetBypass;

  /// **'压缩上下文'**
  String get agentControlCompact;

  /// **'把之前的对话总结成摘要，腾出空间'**
  String get agentControlCompactHint;

  /// **'压缩上下文？'**
  String get agentControlCompactTitle;

  /// **'之前的对话会换成一段摘要，之后模型只看得到这段摘要。'**
  String get agentControlCompactBody;

  /// **'压缩'**
  String get agentControlCompactConfirm;

  /// **'正在压缩上下文…'**
  String get agentControlCompacting;

  /// **'用量限制'**
  String get agentControlLimits;

  /// **'5 小时'**
  String get agentControlWindowFiveHour;

  /// **'7 天'**
  String get agentControlWindowWeekly;

  /// **'7 天 · Opus'**
  String get agentControlWindowWeeklyOpus;

  /// **'7 天 · Sonnet'**
  String get agentControlWindowWeeklySonnet;

  /// **'重置于 {time}'**
  String agentControlLimitResets(String time);

  /// **'{window}额度已用 {percent}'**
  String agentControlLimitUsed(String window, String percent);

  /// **'{window}额度已用完'**
  String agentControlLimitReached(String window);

  /// **'本会话花费'**
  String get agentControlCost;

  /// **'账号'**
  String get agentControlAccount;

  /// **'正在读取账号信息…'**
  String get agentControlAccountLoading;

  /// **'读不到账号信息'**
  String get agentControlAccountUnavailable;

  /// **'组织'**
  String get agentControlAccountOrganization;

  /// **'订阅'**
  String get agentControlAccountPlan;

  /// **'服务方'**
  String get agentControlAccountProvider;

  /// **'登录方式'**
  String get agentControlAccountSignIn;

  /// **'API Key 来源'**
  String get agentControlAccountApiKey;

  /// **'生成 {file}'**
  String agentControlInit(String file);

  /// **'后台任务'**
  String get agentControlTasks;

  /// **'{count} 个后台任务运行中'**
  String agentControlTasksRunning(int count);

  /// **'{count} 个后台任务已结束'**
  String agentControlTasksEnded(int count);

  /// **'等待中'**
  String get agentControlTaskPending;

  /// **'已用 {used} / {budget} tokens'**
  String agentControlGoalBudget(String used, String budget);

  /// **'未送达'**
  String get agentControlQueuedDropped;

  /// **'重发'**
  String get agentControlResend;

  /// **'API Key'**
  String get agentAccountViaKey;

  /// **'API Key · {name}'**
  String agentAccountViaKeyNamed(String name);

  /// **'账号登录'**
  String get agentAccountViaAccount;

  /// **'系统提示词'**
  String get agentContextSystemPrompt;

  /// **'系统工具'**
  String get agentContextSystemTools;

  /// **'MCP 工具'**
  String get agentContextMcpTools;

  /// **'自定义 Agent'**
  String get agentContextCustomAgents;

  /// **'记忆文件'**
  String get agentContextMemoryFiles;

  /// **'技能'**
  String get agentContextSkills;

  /// **'消息'**
  String get agentContextMessages;

  /// **'自动压缩预留'**
  String get agentContextAutocompact;

  /// **'剩余空间'**
  String get agentContextFree;

  /// **'{name}（按需加载）'**
  String agentContextDeferred(String name);

  /// **'默认模型'**
  String get agentModelDefault;

  /// **'刷新可用模型'**
  String get agentModelsRefresh;

  /// **'已读取当前会话提供的模型列表'**
  String get agentModelsRefreshed;

  /// **'未能刷新模型，已保留原列表'**
  String get agentModelsRefreshFailed;

  /// **'当前会话没有返回可选模型'**
  String get agentModelsRefreshEmpty;

  /// **'启动空会话并读取模型'**
  String get agentModelStartEmpty;

  /// **'发消息前就能选择主机提供的模型和思考深度。启动会话不会发送草稿或附件。'**
  String get agentModelStartHint;

  /// **'开一次对话后，这里会列出 {name} 能用的模型和思考深度。在那之前，新对话用它自己的默认设置。'**
  String agentModelLater(String name);

  /// **'{name} 没有给出可选的模型，用的是它自己的设置。'**
  String agentModelOwn(String name);

  /// **'Pi 目前只列出了 DSH Go 渠道模型。若要使用 Pi 原生模型，请检查主机上 Pi 的登录状态和 API 密钥配置。'**
  String get agentPiChannelModels;

  /// **'此会话使用主机上的 DSH acp 配置方案。网页模型设置通常只修改 web 配置方案，两边可用的模型可能不同。'**
  String get agentDshAcpModels;

  /// **'可选模型和思考档位由 Antigravity 的 ACP 服务提供。切换网关不会自动添加渠道模型。若缺少模型，请检查主机上的 ACP 网关配置，再重新打开会话。'**
  String get agentAgyGatewayModels;

  /// **'{name} 这个对话收不了图片'**
  String agentImagesUnsupported(String name);

  /// **'图片太多太大，一次发不过去，少放几张再发'**
  String get agentImagesTooLarge;

  /// **'未匹配时使用的网关模型'**
  String get agentGatewayFallback;

  /// **'Pi 没有返回这个渠道模型的思考档位。可在主机的 Pi models.json 中检查模型的推理设置。'**
  String get agentPiNoLevels;

  /// **'自定义 Agent'**
  String get agentCustomTitle;

  /// **'任何支持 ACP 的命令行 agent 都能加进来，在这台主机上运行。'**
  String get agentCustomIntro;

  /// **'还没有自定义 Agent'**
  String get agentCustomEmpty;

  /// **'添加 Agent'**
  String get agentCustomAdd;

  /// **'正在添加…'**
  String get agentCustomAdding;

  /// **'没能读取自定义 Agent'**
  String get agentCustomLoadFailed;

  /// **'常用'**
  String get agentCustomPresets;

  /// **'命令'**
  String get agentCustomCommand;

  /// **'使用主机 MCP 服务'**
  String get agentCustomHostMcp;

  /// **'主机可为这个 Agent 提供协作等工具。如果命令只支持 ACP，请关闭此项。'**
  String get agentCustomHostMcpHint;

  /// **'已关闭主机 MCP 服务'**
  String get agentCustomHostMcpOff;

  /// **'在主机上运行，要先在主机上装好它。'**
  String get agentCustomCommandHelper;

  /// **'将运行'**
  String get agentCustomRuns;

  /// **'选择头像（仅本机）'**
  String get agentCustomAvatarPick;

  /// **'恢复默认头像'**
  String get agentCustomAvatarReset;

  /// **'没能更新头像，请重试。'**
  String get agentCustomAvatarFailed;

  /// **'复制命令'**
  String get agentCustomCopyCommand;

  /// **'删除「{name}」？'**
  String agentCustomRemoveTitle(String name);

  /// **'只是从这台主机的 Agent 列表里拿掉，不会卸载程序。'**
  String get agentCustomRemoveBody;

  /// **'没能删除：{detail}'**
  String agentCustomRemoveFailed(String detail);

  /// **'加一个支持 ACP 的命令行 agent'**
  String get agentCustomEntryHint;

  /// **'在这台电脑上运行 Agent'**
  String get agentHostUse;

  /// **'Claude、Codex 等直接在电脑上工作，手机断开也会接着做'**
  String get agentHostUseHint;

  /// **'电脑上的 Agent 服务'**
  String get agentHostTitle;

  /// **'正在安装到电脑…'**
  String get agentHostInstalling;

  /// **'正在启动…'**
  String get agentHostStarting;

  /// **'正在停止…'**
  String get agentHostStopping;

  /// **'正在移除…'**
  String get agentHostRemoving;

  /// **'运行中 · {version}'**
  String agentHostRunning(String version);

  /// **'新版已装好，Agent 空闲时换上'**
  String get agentHostUpdating;

  /// **'新版没能启动，继续用 {version}'**
  String agentHostRolledBack(String version);

  /// **'开机自动启动'**
  String get agentHostAutostart;

  /// **'电脑重启后自己运行'**
  String get agentHostAutostartHint;

  /// **'登录电脑后启动，退出登录时停止'**
  String get agentHostAutostartLogin;

  /// **'这台电脑不支持自动启动'**
  String get agentHostAutostartUnsupported;

  /// **'自动更新'**
  String get agentHostAutoUpdate;

  /// **'跟随 DSH Go，Agent 空闲时换上新版'**
  String get agentHostAutoUpdateHint;

  /// **'从电脑上移除'**
  String get agentHostRemove;

  /// **'从电脑上移除 Agent 服务？'**
  String get agentHostRemoveTitle;

  /// **'正在运行的 Agent 会停止，程序和自动启动会删掉。对话记录、渠道和设置留在电脑上。'**
  String get agentHostRemoveBody;

  /// **'移除'**
  String get agentHostRemoveAction;

  /// **'停止电脑上的 Agent？'**
  String get agentHostStopTitle;

  /// **'有 Agent 还在工作，停止后这一轮不会做完。对话记录会留着。'**
  String get agentHostStopBody;

  /// **'停止'**
  String get agentHostStopAction;

  /// **'电脑上没找到 Node.js，装好 22 或更新的版本再试'**
  String get agentHostNoNode;

  /// **'电脑上的 Node.js 是 {version}，需要 22 或更新的版本'**
  String agentHostOldNode(String version);

  /// **'在电脑上运行不了命令'**
  String get agentHostNoShell;

  /// **'没能在电脑上运行 Agent 服务'**
  String get agentHostFailed;

  /// **'没能改：{reason}'**
  String agentHostChangeFailed(String reason);

  /// **'仅列出 DSH Go 提供的 MCP 服务，连接状态未知。尚未读取命令行工具自身的 MCP、技能、子代理和指令配置。'**
  String get agentInventoryAcpNote;

  /// **'未读取'**
  String get agentInventoryUnread;

  /// **'已提供'**
  String get agentMcpSupplied;

  /// **'扩展与指令'**
  String get agentInventoryGroup;

  /// **'MCP 服务器'**
  String get agentInventoryMcp;

  /// **'技能与子代理'**
  String get agentInventorySkills;

  /// **'指令文件'**
  String get agentInventoryInstructions;

  /// **'MCP 服务器、技能和指令文件'**
  String get agentInventoryAll;

  /// **'开一次对话后可看'**
  String get agentInventoryLater;

  /// **'需要更新主机'**
  String get agentInventoryUpdateHost;

  /// **'更新主机上的 DSH Go 后就能看到'**
  String get agentInventoryUpdateHostHint;

  /// **'没读到'**
  String get agentInventoryFailed;

  /// **'{count, plural, other{{count} 个}}'**
  String agentInventoryCount(int count);

  /// **'没有'**
  String get agentInventoryNone;

  /// **'没有连上 MCP 服务器'**
  String get agentInventoryNoMcp;

  /// **'没有技能和子代理'**
  String get agentInventoryNoSkills;

  /// **'没有指令文件'**
  String get agentInventoryNoInstructions;

  /// **'这次对话里 {name} 加载的内容。'**
  String agentInventoryNote(String name);

  /// **'已连接'**
  String get agentMcpConnected;

  /// **'连接失败'**
  String get agentMcpFailed;

  /// **'连接中'**
  String get agentMcpPending;

  /// **'需要登录'**
  String get agentMcpNeedsAuth;

  /// **'已停用'**
  String get agentMcpDisabled;

  /// **'{count, plural, other{{count} 个工具}}'**
  String agentMcpTools(int count);

  /// **'项目'**
  String get agentScopeProject;

  /// **'用户'**
  String get agentScopeUser;

  /// **'本地'**
  String get agentScopeLocal;

  /// **'还没有，保存后创建'**
  String get agentInstructionNew;

  /// **'写给 Agent 的说明，比如构建方式和约定'**
  String get agentInstructionPlaceholder;

  /// **'没读到这个文件'**
  String get agentInstructionLoadFailed;

  /// **'没保存上：{error}'**
  String agentInstructionSaveFailed(String error);

  /// **'看看有哪些 Agent'**
  String get peersToolList;

  /// **'发给别的 Agent'**
  String get peersToolSend;

  /// **'等回复'**
  String get peersToolWait;

  /// **'看对话'**
  String get peersToolRead;

  /// **'问 {agent}'**
  String peersAsk(String agent);

  /// **'留言给 {agent}'**
  String peersTell(String agent);

  /// **'回答'**
  String get peersReply;

  /// **'撤回提问'**
  String get peersWithdraw;

  /// **'问'**
  String get peersAsks;

  /// **'回答'**
  String get peersAnswers;

  /// **'留言'**
  String get peersNotes;

  /// **'没有答复'**
  String get peersSilent;

  /// **'和 {agents} 商量'**
  String peersTalk(String agents);

  /// **'等 {agents} 回复'**
  String peersWaiting(String agents);

  /// **'{agent}：{text}'**
  String peersSays(String agent, String text);

  /// **'回答 {agent}'**
  String peersReplyTo(String agent);

  /// **'后面还有 {count} 字，在 {agent} 的对话里'**
  String peersCut(int count, String agent);

  /// **'看原文 · {count} 字'**
  String peersWhole(int count);

  /// **'拉了一个群'**
  String get peersWorkOpen;

  /// **'做完一件事'**
  String get peersWorkDone;

  /// **'请你决定'**
  String get peersWorkAsk;

  /// **'放下一件事'**
  String get peersWorkDrop;

  /// **'认领一件事'**
  String get peersWorkTake;

  /// **'列出要做的事'**
  String get peersWorkAdd;

  /// **'报了进度'**
  String get peersWorkStep;

  /// **'看看群里的任务'**
  String get peersWorkLook;

  /// **'Agent 设置'**
  String get agentSettingsTitle;

  /// **'登录、API Key 和新对话默认值'**
  String get agentSettingsEntryHint;

  /// **'账号与登录'**
  String get agentSettingsSignInGroup;

  /// **'登录'**
  String get agentSettingsSignIn;

  /// **'API 配置'**
  String get agentSettingsApi;

  /// **'{count, plural, other{已保存 {count} 个 Key}}'**
  String agentSettingsKeysSaved(int count);

  /// **'新对话默认值'**
  String get agentSettingsDefaults;

  /// **'模型、思考深度和权限模式'**
  String get agentSettingsDefaultsUnknown;

  /// **'开一次对话后可选'**
  String get agentSettingsDefaultsLater;

  /// **'只对之后新开的对话生效；「默认」就是用 {name} 自己的设置。'**
  String agentSettingsDefaultsHint(String name);

  /// **'用 {name} 自己的设置'**
  String agentSettingsDefaultChoice(String name);

  /// **'更新'**
  String get agentSettingsUpdate;

  /// **'这个版本太旧，更新到 DSH Go 适配的版本'**
  String get agentSettingsUpdateHint;

  /// **'正在更新…'**
  String get agentSettingsUpdating;

  /// **'安装'**
  String get agentSettingsInstall;

  /// **'Codex 缺少当前平台的程序包。请检查 npm 源是否提供这个包，再到 Agent 设置里重新探测，或在「自定义 CLI 路径」中指定可用的 Codex。'**
  String get agentCodexPackageMissing;

  /// **'重新安装 Codex'**
  String get agentCodexReinstall;

  /// **'将在本机用 npm 全局安装 @openai/codex@{version}，替换现有的全局版本。如果 npm 源缺少平台包，安装后仍可能无法启动。'**
  String agentCodexReinstallConfirm(String version);

  /// **'这台主机上没法自动更新 {name}'**
  String agentSettingsUpdateUnsupported(String name);

  /// **'这台主机上已经没有这个 Agent'**
  String get agentSettingsGone;

  /// **'这台主机跑不了外部 Agent'**
  String get agentSettingsUnavailable;

  /// **'已用账号登录'**
  String get agentSignInAccount;

  /// **'还没登录'**
  String get agentSignInMissing;

  /// **'需要时，对话里会提示登录'**
  String get agentSignInUnknown;

  /// **'登录方式'**
  String get agentSignInMethods;

  /// **'在主机上运行 {command}'**
  String agentSignInRunOnHost(String command);

  /// **'换个账号'**
  String get agentSignInSwitchAccount;

  /// **'先退出现在的账号，再用浏览器登录新的'**
  String get agentSignInSwitchCodex;

  /// **'换个账号？'**
  String get agentSignInSwitchTitle;

  /// **'{name} 会先退出现在的账号；新账号没登录完之前，主机上它就没有账号可用。'**
  String agentSignInSwitchBody(String name);

  /// **'换账号'**
  String get agentSignInSwitchConfirm;

  /// **'在主机的终端里运行这条命令，登录另一个账号。'**
  String get agentSignInSwitchOnHost;

  /// **'在主机的终端登录'**
  String get agentSignInTerminal;

  /// **'登录一次，之后的对话都能用'**
  String get agentSignInTerminalOnce;

  /// **'{name} 只能在主机上登录：在主机的终端里运行这条命令，按提示登录后再开始对话。'**
  String agentSignInTerminalHint(String name);

  /// **'用 Google 账号登录'**
  String get agentSignInGoogle;

  /// **'在浏览器里登录，再把授权码带回来'**
  String get agentSignInGoogleHint;

  /// **'在浏览器里登录后，复制页面上的授权码，回到这里'**
  String get agentSignInGooglePaste;

  /// **'授权码或回调网址'**
  String get agentSignInGoogleCode;

  /// **'重新打开浏览器'**
  String get agentSignInGoogleReopen;

  /// **'这不像授权码，复制页面上的那一串再试'**
  String get agentSignInGoogleCodeInvalid;

  /// **'在主机的终端里运行这条命令，按提示登录。'**
  String get agentSignInTerminalRun;

  /// **'详细信息'**
  String get agentSignInDetails;

  /// **'改回用账号'**
  String get agentSignInBackToAccount;

  /// **'新开的对话用 {name} 自己的登录'**
  String agentSignInBackToAccountHint(String name);

  /// **'之后新开的对话会用账号登录'**
  String get agentSignInUsesAccount;

  /// **'已保存的 Key'**
  String get agentApiKeysSaved;

  /// **'添加 API Key'**
  String get agentApiKeysAdd;

  /// **'编辑 API Key'**
  String get agentApiKeysEdit;

  /// **'新开的对话用 {name}'**
  String agentApiKeysUses(String name);

  /// **'读不到保存的 Key'**
  String get agentApiKeysLoadFailed;

  /// **'这台主机还不支持 API Key，更新主机上的 DSH Go 后再试'**
  String get agentApiKeysUnsupported;

  /// **'Agent'**
  String get agentsTitle;

  /// **'{count, plural, other{{count} 个可用}}'**
  String agentsReady(int count);

  /// **'使用中'**
  String get agentsInUse;

  /// **'用它聊天'**
  String get agentsUse;

  /// **'编程 Agent 在这台主机上运行，各用自己的账号或 API Key。'**
  String get agentsNote;

  /// **'管理 Agent'**
  String get agentsManage;

  /// **'安装、登录、API Key 和默认设置'**
  String get agentsManageHint;

  /// **'把 {name} 装到这台主机上'**
  String agentsInstallHint(String name);

  /// **'用 Claude 账号登录'**
  String get agentSignInClaude;

  /// **'授权码'**
  String get agentSignInCode;

  /// **'用浏览器登录另一个账号'**
  String get agentSignInSwitchPaste;

  /// **'接受编辑'**
  String get agentModeAcceptEdits;

  /// **'计划模式'**
  String get agentModePlan;

  /// **'跳过权限'**
  String get agentModeBypass;

  /// **'只读'**
  String get agentModeReadOnly;

  /// **'自动'**
  String get agentModeAuto;

  /// **'完全访问'**
  String get agentModeFullAccess;

  /// **'改文件直接做，跑命令前先问你'**
  String get agentControlModeAgyDefault;

  /// **'大多数操作直接做，不可逆的仍会问你'**
  String get agentControlModeAgyAuto;

  /// **'模型和思考深度'**
  String get agentSettingsDefaultsUnknownModels;

  /// **'装好以后，在这里登录、配置 API Key，并设置新对话用的模型和权限。'**
  String get agentsAfterInstall;

  /// **'选择 Agent'**
  String get agentsPick;

  /// **'正在运行'**
  String get agentLiveTitle;

  /// **'等你确认'**
  String get agentLiveWaiting;

  /// **'空闲'**
  String get agentLiveIdle;

  /// **'结束'**
  String get agentLiveEnd;

  /// **'全部结束'**
  String get agentLiveEndAll;

  /// **'结束会话'**
  String get agentLiveEndSession;

  /// **'结束这个会话？'**
  String get agentLiveEndTitle;

  /// **'{count, plural, other{结束这 {count} 个会话？}}'**
  String agentLiveEndAllTitle(int count);

  /// **'它还在工作，结束后这一轮不会做完。对话记录会留着，之后发消息可以接着聊。'**
  String get agentLiveEndBody;

  /// **'没能结束：{detail}'**
  String agentLiveEndFailed(String detail);

  /// **'Agent 只在对话用到时启动，空闲一阵后自动结束。结束后记录还在，发消息会接着它继续。'**
  String get agentLiveNote;

  /// **'现在打不开终端'**
  String get terminalOpenFailed;

  /// **'在终端运行'**
  String get terminalRunThere;

  /// **'在这个对话的文件夹里打开终端'**
  String get terminalCommandHint;

  /// **'{minutes, plural, other{空闲 {minutes} 分钟}}'**
  String agentLiveIdleFor(int minutes);

  /// **'运行与回收'**
  String get agentLimitsTitle;

  /// **'空闲多久后结束'**
  String get agentLimitsIdle;

  /// **'立即'**
  String get agentLimitsIdleNow;

  /// **'{minutes, plural, other{{minutes} 分钟}}'**
  String agentLimitsIdleMinutes(int minutes);

  /// **'最多同时运行'**
  String get agentLimitsMax;

  /// **'只有空闲、而且没有打开着的会话才会被结束；正在工作或等你确认的不会。'**
  String get agentLimitsNote;

  /// **'没能改：{detail}'**
  String agentLimitsFailed(String detail);

  /// **'Codex 服务进程崩溃了（SIGSEGV / 139）。请在主机上核对 CLI 版本和启动环境，反馈时附上崩溃时间。'**
  String get agentCodexServerCrash;

  /// **'卸载组件'**
  String get agentRemoveComponent;

  /// **'卸载 Claude SDK'**
  String get agentRemoveSdk;

  /// **'只移除这台主机上由 DSH Go 安装的 Claude SDK 和随附程序。独立安装的 CLI、登录信息、渠道和历史会话都会保留。之后可以重新安装。'**
  String get agentRemoveSdkConfirm;

  /// **'组件正在使用中。请先关闭相关会话，等登录或安装结束后再试。'**
  String get agentComponentBusy;

  /// **'卸载 Antigravity CLI'**
  String get agentRemoveAgy;

  /// **'只移除 DSH Go 下载到这台主机的 agy 程序。保留登录信息和历史对话。其他设备也要等重新安装后才能再用它。'**
  String get agentRemoveAgyConfirm;

  /// **'App'**
  String get agentSlashGroupApp;

  /// **'换模型和思考深度'**
  String get agentSlashModelHint;

  /// **'详情'**
  String get agentSlashDetailsLabel;

  /// **'进度、子代理和改动'**
  String get agentSlashDetailsHint;

  /// **'接着做之前的会话'**
  String get agentSlashHistoryHint;

  /// **'花费'**
  String get agentCmdCost;

  /// **'看看这次会话花了多少'**
  String get agentCmdCostHint;

  /// **'用量'**
  String get agentCmdUsage;

  /// **'看看额度用了多少'**
  String get agentCmdUsageHint;

  /// **'审查'**
  String get agentCmdReview;

  /// **'审查改动，找出问题'**
  String get agentCmdReviewHint;

  /// **'安全审查'**
  String get agentCmdSecurityReview;

  /// **'检查改动里的安全问题'**
  String get agentCmdSecurityReviewHint;

  /// **'PR 评论'**
  String get agentCmdPrComments;

  /// **'读一下 PR 上的评论'**
  String get agentCmdPrCommentsHint;

  /// **'MCP'**
  String get agentCmdMcp;

  /// **'看看连上的 MCP 服务器'**
  String get agentCmdMcpHint;

  /// **'子代理'**
  String get agentCmdAgents;

  /// **'看看派出去的子代理'**
  String get agentCmdAgentsHint;

  /// **'记忆'**
  String get agentCmdMemory;

  /// **'编辑写给它的长期说明'**
  String get agentCmdMemoryHint;

  /// **'待办'**
  String get agentCmdTodos;

  /// **'看看现在的待办'**
  String get agentCmdTodosHint;

  /// **'导出'**
  String get agentCmdExport;

  /// **'把这次对话导出成文本'**
  String get agentCmdExportHint;

  /// **'钩子'**
  String get agentCmdHooks;

  /// **'工具调用前后自动跑的命令'**
  String get agentCmdHooksHint;

  /// **'插件'**
  String get agentCmdPlugin;

  /// **'安装和管理插件'**
  String get agentCmdPluginHint;

  /// **'添加目录'**
  String get agentCmdAddDir;

  /// **'再给它一个能访问的目录'**
  String get agentCmdAddDirHint;

  /// **'改动'**
  String get agentCmdDiff;

  /// **'看看工作区里还没提交的改动'**
  String get agentCmdDiffHint;

  /// **'计划'**
  String get agentCmdPlan;

  /// **'先出方案，再动手'**
  String get agentCmdPlanHint;

  /// **'提及文件'**
  String get agentCmdMention;

  /// **'把一个文件加进对话'**
  String get agentCmdMentionHint;

  /// **'撤销'**
  String get agentCmdUndo;

  /// **'撤回上一轮的改动'**
  String get agentCmdUndoHint;

  /// **'目标'**
  String get agentCmdGoal;

  /// **'定个目标，一直做到完成'**
  String get agentCmdGoalHint;

  /// **'定时'**
  String get agentCmdSchedule;

  /// **'安排一个定时任务'**
  String get agentCmdScheduleHint;

  /// **'浏览器'**
  String get agentCmdBrowser;

  /// **'用浏览器打开和查看网页'**
  String get agentCmdBrowserHint;

  /// **'正在启动…'**
  String get agentWelcomeStarting;

  /// **'由 Claude 驱动的编程 Agent'**
  String get agentIntroClaude;

  /// **'OpenAI 的编程 Agent'**
  String get agentIntroCodex;

  /// **'Google 的编程 Agent'**
  String get agentIntroAgy;

  /// **'轻量的开源编程 Agent'**
  String get agentIntroPi;

  /// **'点顶部的标题，看进度、子代理和改动'**
  String get agentTipDetails;

  /// **'之前的会话在侧栏里，点一下就能接着做'**
  String get agentTipHistory;

  /// **'讲讲这个项目'**
  String get agentSuggestExplain;

  /// **'结构、入口和运行'**
  String get agentSuggestExplainHint;

  /// **'读一下当前目录里的项目，讲讲它是做什么的、代码怎么组织、入口在哪，以及怎么在本地跑起来。'**
  String get agentSuggestExplainPrompt;

  /// **'找个 bug 修掉'**
  String get agentSuggestFix;

  /// **'复现、修好再验证'**
  String get agentSuggestFixHint;

  /// **'在这个项目里找一个真实存在的 bug：先说明怎么复现，再修好它，最后跑相关的测试或检查，确认已经修好。'**
  String get agentSuggestFixPrompt;

  /// **'补几个测试'**
  String get agentSuggestTests;

  /// **'挑最缺测试的地方'**
  String get agentSuggestTestsHint;

  /// **'找出这个项目里最重要、又最缺测试的一处逻辑，给它补上测试并跑通。'**
  String get agentSuggestTestsPrompt;

  /// **'看看最近的改动'**
  String get agentSuggestChanges;

  /// **'提交和本地修改'**
  String get agentSuggestChangesHint;

  /// **'看看这个仓库最近的提交和还没提交的改动，概括一下在做什么，指出明显的问题。'**
  String get agentSuggestChangesPrompt;

  /// **'Android Shell'**
  String get androidShellTitle;

  /// **'独立的系统命令通道，默认关闭'**
  String get androidShellEntryHint;

  /// **'通过所选通道在本机执行 Android 系统命令，独立于 Ubuntu 的 bash。'**
  String get androidShellSubtitle;

  /// **'允许 Android Shell'**
  String get androidShellEnable;

  /// **'独立开关，不随不打扰模式或屏幕免确认联动。\n\n仅新增 Android 命令通道，不影响 Ubuntu 的 bash / run_code，可同时使用。'**
  String get androidShellEnableHint;

  /// **'命令可能修改系统和文件。默认逐条确认。选「本轮允许」后，本轮同一通道、同一 UID 的后续命令不再询问。'**
  String get androidShellConfirmationNote;

  /// **'先在上一页打开「手机操控」。'**
  String get androidShellMasterOff;

  /// **'允许执行 Android 系统命令？'**
  String get androidShellRiskTitle;

  /// **'命令按所选通道的实际 UID 执行，可修改应用、系统设置和共享文件。屏幕操控的应用名单无法限制所有命令。\n\n请核对命令和身份。选「本轮允许」后，本轮同一通道、同一 UID 的后续命令不再询问。'**
  String get androidShellRiskBody;

  /// **'允许 Android Shell'**
  String get androidShellRiskAction;

  /// **'连接方式'**
  String get androidShellBackend;

  /// **'详情'**
  String get androidShellDetails;

  /// **'已连接'**
  String get androidShellReady;

  /// **'使用已启动的 Shizuku（需单独授权），不要求 Android 14、无障碍或不打扰模式。'**
  String get androidShellShizukuHint;

  /// **'自连 ADB'**
  String get androidShellAdb;

  /// **'连本机无线调试，用 App 私有 ADB 身份，不连其他设备。'**
  String get androidShellAdbHint;

  /// **'Shizuku 已安装'**
  String get androidShellInstalled;

  /// **'Shizuku 正在运行'**
  String get androidShellRunning;

  /// **'Shizuku 已授权'**
  String get androidShellGranted;

  /// **'ADB 已配对'**
  String get androidShellPaired;

  /// **'ADB 已连接'**
  String get androidShellConnected;

  /// **'申请 Shizuku 授权'**
  String get androidShellAuthorize;

  /// **'先安装并启动 Shizuku，再点此授权 dsh-Go；打开或刷新本页不会自动弹窗。'**
  String get androidShellAuthorizeHint;

  /// **'执行状态'**
  String get androidShellStatus;

  /// **'实际 UID'**
  String get androidShellUid;

  /// **'尚未报告'**
  String get androidShellUidUnknown;

  /// **'刷新状态'**
  String get androidShellRefresh;

  /// **'停止 Android Shell'**
  String get androidShellStop;

  /// **'取消当前命令并停用独立 Shell，不影响屏幕操控。'**
  String get androidShellStopHint;

  /// **'在「开发者选项 → 无线调试」中点「使用配对码配对设备」。配对码仅本次有效，不保存、不写入日志。'**
  String get androidShellPairingGuide;

  /// **'打开配对引导'**
  String get androidShellStartPairing;

  /// **'输入配对码'**
  String get androidShellPair;

  /// **'配对'**
  String get androidShellPairSubmit;

  /// **'六位配对码'**
  String get androidShellPairCode;

  /// **'配对端口（可选）'**
  String get androidShellPairPort;

  /// **'填配对弹窗里的端口（非无线调试主页的连接端口），留空则自动发现。'**
  String get androidShellPairPortHint;

  /// **'连接 ADB'**
  String get androidShellConnect;

  /// **'连接所选通道'**
  String get androidShellConnectChannel;

  /// **'连接端口（可选）'**
  String get androidShellConnectPort;

  /// **'填无线调试主页「IP 地址和端口」里的端口（非配对端口）。仅连本机，留空则自动发现。'**
  String get androidShellConnectPortHint;

  /// **'错误码：{code}'**
  String androidShellErrorCode(String code);

  /// **'单次最长 {seconds} 秒，输出最多 {bytes} 字节'**
  String androidShellLimits(int seconds, int bytes);

  /// **'Android Shell 已关闭。'**
  String get androidShellErrorDisabled;

  /// **'所选通道尚未连接。'**
  String get androidShellErrorNotConnected;

  /// **'请先安装 Shizuku。'**
  String get androidShellErrorShizukuMissing;

  /// **'请先启动 Shizuku，再刷新状态。'**
  String get androidShellErrorShizukuStopped;

  /// **'需要你在 Shizuku 中明确授权。'**
  String get androidShellErrorPermissionRequired;

  /// **'请先完成本机无线调试配对，再连接 ADB。'**
  String get androidShellErrorAdbNotPaired;

  /// **'无法连接到所选通道。请确认对应服务正在运行后重试。'**
  String get androidShellErrorServiceConnectFailed;

  /// **'连接失败。请核对所选通道和无线调试连接端口后重试。'**
  String get androidShellErrorConnectFailed;

  /// **'通道身份已改变，请停止后重新授权或连接。'**
  String get androidShellErrorIdentityChanged;

  /// **'Android Shell 辅助进程未能启动，命令未执行。'**
  String get androidShellErrorHelperStartFailed;

  /// **'有操作正在进行，请稍后重试或先停止 Android Shell。'**
  String get androidShellErrorBusy;

  /// **'格式不对：配对码需为 6 位数字，端口范围 1–65535。'**
  String get androidShellErrorInvalidArguments;

  /// **'操作已取消。'**
  String get androidShellErrorCancelled;

  /// **'操作超时。先核实结果；已派发的命令不要自动重试。'**
  String get androidShellErrorTimeout;

  /// **'未获准执行命令。'**
  String get androidShellErrorConfirmationDenied;

  /// **'Shizuku 旧连接清理未完成。请确认服务已运行并授权，再点连接重试。'**
  String get androidShellErrorShizukuCleanup;

  /// **'停止清理未完成，请重试停止，暂勿执行新命令。'**
  String get androidShellErrorCleanupFailed;

  /// **'手机已锁定，请解锁后重试。'**
  String get androidShellErrorLocked;

  /// **'当前无法显示原生确认，请回到 App 并检查通知权限。'**
  String get androidShellErrorConfirmationUnavailable;

  /// **'通道已断开。先核实结果，切勿自动重试已派发命令；需要时重连。'**
  String get androidShellErrorTransportLost;

  /// **'当前版本不支持此 Shell 协议，请更新 App。'**
  String get androidShellErrorProtocolMismatch;

  /// **'此构建的 Android Shell 原生模块不可用。'**
  String get androidShellErrorNativeUnavailable;

  /// **'没有收到有效的原生状态，请刷新或更新 App。'**
  String get androidShellErrorInvalidResponse;

  /// **'本轮已结束或暂停，请重新开启后再试。'**
  String get androidShellErrorStopped;

  /// **'未确认已停止，请刷新状态并重试停止。'**
  String get androidShellErrorStopFailed;

  /// **'未能确认操作结果。先核实结果；已派发的命令不要自动重试。'**
  String get androidShellErrorUnknown;

  /// **'等待确认超时，命令未执行。仍需执行时请重新发起请求。'**
  String get androidShellErrorConfirmationTimeout;

  /// **'等待 Shizuku 启动 Android Shell 用户服务超时。若服务已运行且已授权，反复超时可能与系统兼容性有关。'**
  String get androidShellErrorShizukuBindTimeout;

  /// **'未能向 Shizuku 发出授权请求。请确认服务正在运行后重试。'**
  String get androidShellErrorShizukuRequestFailed;

  /// **'增强保活'**
  String get androidBackgroundProtectionTitle;

  /// **'本机任务退到后台时播放静音音频保活，略增耗电。'**
  String get androidBackgroundProtectionAudioHint;

  /// **'借粗略定位保活，略增耗电，不存也不发坐标。关闭只停定位，不撤回系统权限。'**
  String get androidBackgroundProtectionLocationHint;

  /// **'还没给位置权限。点此去系统设置 ›「权限」里打开。'**
  String get androidBackgroundProtectionNeedsLocation;

  /// **'后台定位还没生效。点此去系统设置 ›「权限」将位置改为「始终允许」。'**
  String get androidBackgroundProtectionNeedsAlways;

  /// **'默认关闭。仅在本机跑任务且切到后台时生效，但系统仍可能强行暂停。'**
  String get backgroundProtectionDescription;

  /// **'静音音频保护'**
  String get backgroundProtectionAudio;

  /// **'任务期间后台播静音保活，会增加耗电；不影响录音、通话和朗读。'**
  String get backgroundProtectionAudioHint;

  /// **'后台定位保护'**
  String get backgroundProtectionLocation;

  /// **'需「始终允许」位置权限，会增加耗电并涉及位置隐私，但绝不保存坐标。'**
  String get backgroundProtectionLocationHint;

  /// **'连续任务保护'**
  String get backgroundProtectionTask;

  /// **'仅在本机任务期间申请系统长时任务，能否生效视版本和系统许可而定。'**
  String get backgroundProtectionTaskHint;

  /// **'当前状态'**
  String get backgroundProtectionStatus;

  /// **'未开启增强保护'**
  String get backgroundProtectionOff;

  /// **'已开启，待命中（有本机任务切后台时自动启动）。'**
  String get backgroundProtectionReady;

  /// **'静音音频保护正在运行'**
  String get backgroundProtectionAudioActive;

  /// **'后台定位保护正在运行'**
  String get backgroundProtectionLocationActive;

  /// **'静音音频与后台定位保护正在运行'**
  String get backgroundProtectionBothActive;

  /// **'系统连续任务保护正在运行'**
  String get backgroundProtectionTaskActive;

  /// **'系统限制了定位权限，无法开启。长任务建议留前台或用远程主机。'**
  String get backgroundProtectionLocationRestricted;

  /// **'定位保护还没生效。点此去系统设置将位置改为「始终允许」。'**
  String get backgroundProtectionNeedsAlways;

  /// **'系统定位开关没开，点此去检查。'**
  String get backgroundProtectionLocationServicesOff;

  /// **'当前版本不支持系统连续任务。长任务建议留前台或用远程主机。'**
  String get backgroundProtectionTaskUnavailable;

  /// **'保活暂不可用，回 App 再试；长任务建议留前台或用远程主机。'**
  String get backgroundProtectionUnavailable;

  /// **'上次后台保护正在收尾，稍等片刻。'**
  String get backgroundProtectionCleanup;

  /// **'后台保护更新失败，请查看状态后重试。'**
  String get backgroundProtectionUpdateFailed;

  /// **'这个文件夹已经不在了'**
  String get botsFolderGone;

  /// **'没能读取这个文件夹'**
  String get botsFolderReadFailed;

  /// **'打不开这个文件夹'**
  String get botsFolderOpenFailed;

  /// **'{count} 个文件夹'**
  String botsFolderCount(int count);

  /// **'工作目录'**
  String get botsWorkingFolder;

  /// **'团队工作区'**
  String get botsFolderTeamDefault;

  /// **'每位 Bot 各自的目录'**
  String get botsFolderRoomDefault;

  /// **'目录位于已连接的主机。'**
  String get botsFolderHint;

  /// **'当前目录'**
  String get botsFolderCurrent;

  /// **'连接或目录已变化，请重新打开。'**
  String get botsFolderUnavailable;

  /// **'主机上暂无其他目录。'**
  String get botsFolderNoChoices;

  /// **'使用此工作目录？'**
  String get botsFolderConfirm;

  /// **'主机拒绝了此目录：它可能已不存在、无法访问或受保护。请另选目录或重试。'**
  String get botsFolderRefused;

  /// **'{count} 个下级'**
  String botsChildCount(int count);

  /// **'当前对话'**
  String get botsCurrentChat;

  /// **'{count} 个子代理'**
  String botsSubagentCount(int count);

  /// **'{count} 个运行中'**
  String botsRunningCount(int count);

  /// **'{count} 个出错'**
  String botsFailedCount(int count);

  /// **'含 {count} 个下级'**
  String botsNestedCount(int count);

  /// **'返回「{title}」'**
  String botsBackToParent(String title);

  /// **'智能体团队，{count} 位成员'**
  String botsTeamMemberCount(int count);

  /// **'创建对话并设置团队'**
  String get botsCreateChatForTeam;

  /// **'智能体团队'**
  String get botsAgentTeam;

  /// **'{count} 个子代理，{running} 个运行中'**
  String botsSubagentRunningCount(int count, int running);

  /// **'子代理'**
  String get botsSubagents;

  /// **'没有派出子代理'**
  String get botsNoSubagents;

  /// **'先打开一个对话'**
  String get botsOpenChatFirst;

  /// **'没能读到团队'**
  String get botsTeamReadFailed;

  /// **'这台主机没有智能体团队'**
  String get botsNoTeamOnHost;

  /// **'智能体团队未开启'**
  String get botsTeamNotEnabled;

  /// **'多个智能体分工协作，共用一块任务板'**
  String get botsTeamDescription;

  /// **'正在开启…'**
  String get botsTeamEnabling;

  /// **'开启团队'**
  String get botsTeamEnable;

  /// **'{count} 位成员在工作'**
  String botsMembersWorking(int count);

  /// **'都在待命'**
  String get botsTeamStandby;

  /// **'成员'**
  String get botsMembers;

  /// **'任务'**
  String get botsTasks;

  /// **'团队记录有一条读不出来'**
  String get botsTeamRecordUnreadable;

  /// **'消息'**
  String get botsMessages;

  /// **'负责人'**
  String get botsOwner;

  /// **'在对话里请 AI 组建团队'**
  String get botsTeamCreateHint;

  /// **'当前'**
  String get botsCurrent;

  /// **'还没有任务'**
  String get botsNoTasks;

  /// **'待办'**
  String get botsTodo;

  /// **'未分配'**
  String get botsUnassigned;

  /// **'等 {dependencies}'**
  String botsTaskWaitingFor(String dependencies);

  /// **'写入范围重叠'**
  String get botsWriteOverlap;

  /// **'等依赖'**
  String get botsWaitingDependencies;

  /// **'可开始'**
  String get botsReadyToStart;

  /// **'编号'**
  String get botsTaskId;

  /// **'依赖'**
  String get botsDependencies;

  /// **'写入范围'**
  String get botsWriteScopes;

  /// **'没能读到消息'**
  String get botsMessagesReadFailed;

  /// **'成员之间还没有消息'**
  String get botsNoMemberMessages;

  /// **'部分成员的消息没能读到 · 重试'**
  String get botsMessagesIncomplete;

  /// **'{date} {time}'**
  String botsDateTime(String date, String time);

  /// **'查看详情'**
  String get botsViewDetails;

  /// **'管理员'**
  String get botsAdmin;

  /// **'对话已变化'**
  String get botsFullTextChanged;

  /// **'请重新打开这条消息'**
  String get botsFullTextReopen;

  /// **'没能读取全文'**
  String get botsFullTextReadFailed;

  /// **'显示全部'**
  String get botsShowAll;

  /// **'［图片］'**
  String get botsImagePlaceholder;

  /// **'发送中'**
  String get botsSending;

  /// **'自己写'**
  String get botsWriteOwn;

  /// **'提交'**
  String get botsSubmit;

  /// **'给 {name} 选一个模型'**
  String botsChooseModelFor(String name);

  /// **'选好后它就会打招呼'**
  String get botsModelGreeting;

  /// **'选择模型'**
  String get botsChooseModel;

  /// **'不回答'**
  String get botsSkipAnswer;

  /// **'这个 Bot 已不在'**
  String get botsBotGone;

  /// **'等你选模型'**
  String get botsWaitingModel;

  /// **'正在思考'**
  String get botsThinking;

  /// **'主 Bot'**
  String get botsMainBot;

  /// **'空闲'**
  String get botsIdle;

  /// **'你回答了它的问题'**
  String get botsAnsweredQuestion;

  /// **'更早的部分'**
  String get botsEarlierMessages;

  /// **'给 {name} 发消息…'**
  String botsComposerHint(String name);

  /// **'删除「{name}」？'**
  String botsDeleteNamed(String name);

  /// **'它的对话还在，记忆会移到归档里。'**
  String get botsDeleteBotBody;

  /// **'24 小时 tokens'**
  String get botsTokensToday;

  /// **'条记忆'**
  String get botsMemoryUnit;

  /// **'个群聊'**
  String get botsRoomUnit;

  /// **'资料'**
  String get botsProfile;

  /// **'模型'**
  String get botsModel;

  /// **'名字'**
  String get botsBotName;

  /// **'角色'**
  String get botsRole;

  /// **'比如：写手'**
  String get botsWriterExample;

  /// **'说明'**
  String get botsInstructions;

  /// **'它该怎么做事'**
  String get botsInstructionsHint;

  /// **'颜色'**
  String get botsColor;

  /// **'用量'**
  String get botsUsage;

  /// **'正在统计历史对话，数据稍后补全。'**
  String get botsUsageScanning;

  /// **'刷新'**
  String get botsUsageRefresh;

  /// **'近 24 小时'**
  String get botsToday;

  /// **'近 7 天'**
  String get botsLastWeek;

  /// **'近 30 天'**
  String get botsLastMonth;

  /// **'近 30 天 · {count} 次调用'**
  String botsMonthCalls(int count);

  /// **'完整记录'**
  String get botsFullRecord;

  /// **'每一步工具调用'**
  String get botsEveryToolCall;

  /// **'取消主 Bot'**
  String get botsUnsetMain;

  /// **'设为主 Bot'**
  String get botsSetMain;

  /// **'删除 Bot'**
  String get botsDeleteBot;

  /// **'不思考'**
  String get botsEffortOff;

  /// **'极少'**
  String get botsEffortMinimal;

  /// **'低'**
  String get botsEffortLow;

  /// **'中'**
  String get botsEffortMedium;

  /// **'高'**
  String get botsEffortHigh;

  /// **'最高'**
  String get botsEffortMax;

  /// **'{name} · 完整记录'**
  String botsNamedRecord(String name);

  /// **'正在整理笔记'**
  String get botsOrganizingNotes;

  /// **'运行命令'**
  String get botsToolRun;

  /// **'查看文件'**
  String get botsToolRead;

  /// **'修改文件'**
  String get botsToolEdit;

  /// **'联网搜索'**
  String get botsToolSearch;

  /// **'看网页'**
  String get botsToolBrowse;

  /// **'联系其他 Bot'**
  String get botsToolMessage;

  /// **'在群里沟通'**
  String get botsToolGroup;

  /// **'整理记忆'**
  String get botsToolMemory;

  /// **'翻看记录'**
  String get botsToolRecall;

  /// **'安排团队'**
  String get botsToolTeam;

  /// **'准备问你'**
  String get botsToolAsk;

  /// **'干活'**
  String get botsToolWork;

  /// **'刚刚'**
  String get botsJustNow;

  /// **'{value} 亿'**
  String botsCountHundredMillion(String value);

  /// **'{value} 万'**
  String botsCountTenThousand(String value);

  /// **'未选择'**
  String get botsModelNotSelected;

  /// **'你：{preview}'**
  String botsYourPreview(String preview);

  /// **'{name} 开始干活'**
  String botsEventWorking(String name);

  /// **'{name} 在等你批准'**
  String botsEventApproval(String name);

  /// **'{name} 完成了工作'**
  String botsEventDone(String name);

  /// **'你停下了 {name} 的工作'**
  String botsEventStopped(String name);

  /// **'{name} 没能回答'**
  String botsEventFailed(String name);

  /// **'{name} 没有及时回应'**
  String botsEventMissed(String name);

  /// **'{name} 翻看了自己的聊天'**
  String botsEventLookup(String name);

  /// **'{name} 在自己的聊天里找「{query}」'**
  String botsEventLookupQuery(String name, String query);

  /// **'{name} 重启后接着干'**
  String botsEventResumed(String name);

  /// **'{name} 又被重启打断，停下了'**
  String botsEventCut(String name);

  /// **'定时任务'**
  String get botsAutomation;

  /// **'定时任务：{text}'**
  String botsAutomationText(String text);

  /// **'其他 Bot'**
  String get botsOtherBot;

  /// **'来自 {name} 的消息'**
  String botsMessageFrom(String name);

  /// **'{name} 回复了'**
  String botsEventReplied(String name);

  /// **'群里有了回复'**
  String get botsGroupReplied;

  /// **'「{name}」里有了回复'**
  String botsNamedGroupReplied(String name);

  /// **'{name} 叫停了工作'**
  String botsEventCalledStop(String name);

  /// **'选择成员'**
  String get botsChooseMember;

  /// **'提到成员'**
  String get botsMentionMember;

  /// **'经中转连接时用不了 Bot'**
  String get botsRelayUnavailable;

  /// **'用 SSH 连接这台电脑即可使用'**
  String get botsUseSsh;

  /// **'没能读取 Bot 团队'**
  String get botsTeamLoadFailed;

  /// **'{count} 个 Bot'**
  String botsBotCount(int count);

  /// **'{count} 个群聊'**
  String botsRoomCount(int count);

  /// **'新建 Bot'**
  String get botsNewBot;

  /// **'群聊'**
  String get botsGroupChat;

  /// **'新建群聊'**
  String get botsNewGroup;

  /// **'已复制，稍后会出现在列表中。'**
  String get botsDuplicateCreated;

  /// **'复制 Bot'**
  String get botsDuplicate;

  /// **'沿用设置，对话与记忆从头开始'**
  String get botsDuplicateHint;

  /// **'复制 {name}？'**
  String botsDuplicateNamed(String name);

  /// **'新 Bot 沿用职责、指令和模型设置，对话与个人记忆从头开始，名称由主机分配。模型可用时，它会先发送一句问候。'**
  String get botsDuplicateBody;

  /// **'选一个模型开始'**
  String get botsChooseModelStart;

  /// **'还没有对话'**
  String get botsNoChats;

  /// **'{count} 条未读'**
  String botsUnreadCount(int count);

  /// **'主'**
  String get botsMainTag;

  /// **'有成员等你批准'**
  String get botsMemberNeedsApproval;

  /// **'{name} 正在干活'**
  String botsNamedWorking(String name);

  /// **'{names} 正在干活'**
  String botsNamesWorking(String names);

  /// **'{count} 位成员'**
  String botsMemberCount(int count);

  /// **'DS Bot 需要更新'**
  String get botsUpdateRequired;

  /// **'安装 DS Bot'**
  String get botsInstall;

  /// **'新版才能在手机上用'**
  String get botsUpdateForPhone;

  /// **'一组长期在线的 Bot，各有记忆和分工'**
  String get botsInstallDescription;

  /// **'在{host}上装好后就能用'**
  String botsInstallOnHost(String host);

  /// **'在{host}上运行'**
  String botsRunsOnHost(String host);

  /// **'正在安装'**
  String get botsInstalling;

  /// **'记忆'**
  String get botsMemory;

  /// **'编辑记忆'**
  String get botsEditMemory;

  /// **'添加记忆'**
  String get botsAddMemory;

  /// **'比如：回复尽量简短'**
  String get botsMemoryReplyExample;

  /// **'比如：周五前交初稿'**
  String get botsMemoryDraftExample;

  /// **'记忆 · {count}'**
  String botsMemoryCount(int count);

  /// **'没能读取记忆'**
  String get botsMemoryReadFailed;

  /// **'概要'**
  String get botsSummary;

  /// **'还没有记忆'**
  String get botsNoMemory;

  /// **'团队'**
  String get botsTeam;

  /// **'自己'**
  String get botsSelf;

  /// **'你写的'**
  String get botsWrittenByYou;

  /// **'起个名字'**
  String get botsNameRequired;

  /// **'一句话说它是做什么的'**
  String get botsRoleHint;

  /// **'它该怎么做事，有什么要注意的'**
  String get botsNewInstructionsHint;

  /// **'外观'**
  String get botsAppearance;

  /// **'正在创建'**
  String get botsCreating;

  /// **'群名（可不填）'**
  String get botsGroupNameOptional;

  /// **'成员 · 已选 {count}'**
  String botsMembersSelected(int count);

  /// **'至少选两个 Bot'**
  String get botsPickTwoBots;

  /// **'全文'**
  String get botsFullText;

  /// **'仅显示前 {count} 个字符'**
  String botsTextPartial(String count);

  /// **'无法确认是否为完整内容'**
  String get botsTextCompletenessUnknown;

  /// **'这个群聊已不在'**
  String get botsRoomGone;

  /// **'{name} 正在发言'**
  String botsNamedSpeaking(String name);

  /// **'{name} {activity}'**
  String botsNamedActivity(String name, String activity);

  /// **'正在干活'**
  String get botsWorking;

  /// **'正在讨论'**
  String get botsDiscussing;

  /// **'正在输入'**
  String get botsTyping;

  /// **'给大家发消息…'**
  String get botsGroupComposerHint;

  /// **'拒绝'**
  String get botsDecline;

  /// **'允许本次'**
  String get botsAllowOnce;

  /// **'私聊'**
  String get botsPrivateChat;

  /// **'设为管理员'**
  String get botsSetAdmin;

  /// **'移出群聊'**
  String get botsRemoveMember;

  /// **'群里的记录还在，群记忆会移到归档里。'**
  String get botsDeleteRoomBody;

  /// **'管理员 {name}'**
  String botsNamedAdmin(String name);

  /// **'{count} 位在干活'**
  String botsRoomWorkingCount(int count);

  /// **'成员 · {count}'**
  String botsMembersCountTitle(int count);

  /// **'停下'**
  String get botsStopMember;

  /// **'添加成员'**
  String get botsAddMember;

  /// **'谁先回答'**
  String get botsWhoAnswers;

  /// **'管理员先答'**
  String get botsAdminFirst;

  /// **'全员轮流'**
  String get botsEveryoneInTurn;

  /// **'群名'**
  String get botsGroupName;

  /// **'群公告'**
  String get botsGroupNotice;

  /// **'每个成员发言前都会看到'**
  String get botsGroupNoticeHint;

  /// **'删除群聊'**
  String get botsDeleteGroup;

  /// **'放弃修改？'**
  String get botsDiscardTitle;

  /// **'继续编辑'**
  String get botsKeepEditing;

  /// **'放弃'**
  String get botsDiscard;

  /// **'进度'**
  String get botsProgress;

  /// **'运行'**
  String get botsGlyphRun;

  /// **'查看后台任务'**
  String get botsGlyphJobOutput;

  /// **'后台任务'**
  String get botsGlyphJobs;

  /// **'停止后台任务'**
  String get botsGlyphStopJob;

  /// **'读取'**
  String get botsGlyphRead;

  /// **'查看图片'**
  String get botsGlyphImage;

  /// **'交付文件'**
  String get botsGlyphDeliver;

  /// **'写入'**
  String get botsGlyphWrite;

  /// **'搜索'**
  String get botsGlyphSearch;

  /// **'查找文件'**
  String get botsGlyphFindFiles;

  /// **'打开网页'**
  String get botsGlyphOpenWeb;

  /// **'发消息给子代理'**
  String get botsGlyphMessageAgent;

  /// **'打断子代理'**
  String get botsGlyphInterruptAgent;

  /// **'列出子代理模型'**
  String get botsGlyphListModels;

  /// **'工作流'**
  String get botsGlyphWorkflow;

  /// **'循环任务'**
  String get botsGlyphLoop;

  /// **'使用技能'**
  String get botsGlyphSkill;

  /// **'更新待办'**
  String get botsGlyphTodo;

  /// **'设定目标'**
  String get botsGlyphSetGoal;

  /// **'查看目标'**
  String get botsGlyphViewGoal;

  /// **'更新目标'**
  String get botsGlyphUpdateGoal;

  /// **'提问'**
  String get botsGlyphAsk;

  /// **'暂时没有内容'**
  String get botsCommunityEmpty;

  /// **'交流群'**
  String get botsCommunityGroups;

  /// **'社区'**
  String get botsCommunity;

  /// **'论坛'**
  String get botsForum;

  /// **'提问、分享、找同好'**
  String get botsForumSubtitle;

  /// **'DSH Go 项目主页'**
  String get botsProjectHome;

  /// **'开源项目'**
  String get botsOpenSource;

  /// **'插件目录没打开'**
  String get botsPluginCatalogFailed;

  /// **'点一下重试'**
  String get botsTapRetry;

  /// **'精选插件'**
  String get botsFeaturedPlugins;

  /// **'插件信息来自 {source}'**
  String botsPluginSource(String source);

  /// **'玩法'**
  String get botsPromptIdeas;

  /// **'更新动态'**
  String get botsUpdates;

  /// **'链接'**
  String get botsLink;

  /// **'没能打开 {host}'**
  String botsLinkOpenFailed(String host);

  /// **'{year}年{month}月'**
  String botsYearMonth(int year, String month);

  /// **'复制群号'**
  String get botsCopyGroupNumber;

  /// **'{title}二维码'**
  String botsQrCodeLabel(String title);

  /// **'文件'**
  String get botsFiles;

  /// **'（空）'**
  String get botsEmptyCell;

  /// **'昨天 {time}'**
  String botsYesterdayTime(String time);

  /// **'不在工作区里'**
  String get botsOutsideWorkspace;

  /// **'这不是文件夹'**
  String get botsNotFolder;

  /// **'找不到这个对话'**
  String get botsChatNotFound;

  /// **'这个连接不支持浏览文件'**
  String get botsBrowseUnsupported;

  /// **'工作区'**
  String get botsWorkspace;

  /// **'搜索文件'**
  String get botsSearchFiles;

  /// **'回到上一级'**
  String get botsGoUp;

  /// **'空文件夹'**
  String get botsEmptyFolder;

  /// **'{count} 个文件'**
  String botsFileCount(int count);

  /// **'只列出了前 {count} 项'**
  String botsTruncatedItems(int count);

  /// **'更多操作'**
  String get botsMoreActions;

  /// **'没能搜索'**
  String get botsSearchFailed;

  /// **'没有找到'**
  String get botsNoResults;

  /// **'复制路径'**
  String get botsCopyPath;

  /// **'App 外显示'**
  String get botsPetOutsideApp;

  /// **'未授权'**
  String get botsPetNotAuthorized;

  /// **'显示时机'**
  String get botsPetDisplayWhen;

  /// **'有事时显示'**
  String get botsPetWhenActive;

  /// **'一直显示'**
  String get botsPetAlways;

  /// **'截图追加到当前对话'**
  String get botsPetScreenshotHere;

  /// **'用桌宠截图提问时，先放进当前对话的草稿。没有当前对话时新建草稿，不会自动发送。'**
  String get botsPetScreenshotHereHint;

  /// **'悬浮不透明度'**
  String get botsPetOverlayOpacity;

  /// **'闲着时变淡'**
  String get botsPetFadeIdle;

  /// **'没事时宠物和伙伴会淡一些，少挡屏幕'**
  String get botsPetFadeIdleHint;

  /// **'悬浮窗里显示'**
  String get botsPetOverlayShows;

  /// **'像素宠物'**
  String get botsPetOverlayPixel;

  /// **'小屋里的她'**
  String get botsPetOverlayCompanion;

  /// **'小屋里的{name}'**
  String botsPetOverlayCompanionNamed(String name);

  /// **'先去伙伴小屋里请一位角色'**
  String get botsPetOverlayNoPack;

  /// **'角色包不完整，去伙伴小屋里重新导入'**
  String get botsPetOverlayPackBroken;

  /// **'这台手机暂时请不出她'**
  String get botsPetOverlayUnavailable;

  /// **'点一下和她互动，连点两下打开对话。比像素宠物更耗电，熄屏和隐藏时会停下来'**
  String get botsPetOverlayCompanionHint;

  /// **'正在请她出来…'**
  String get botsPetOverlayLoading;

  /// **'她没能出来，先由像素宠物顶班'**
  String get botsPetOverlayFallback;

  /// **'取景'**
  String get botsPetOverlayFraming;

  /// **'全身'**
  String get botsPetOverlayFramingFull;

  /// **'半身'**
  String get botsPetOverlayFramingHalf;

  /// **'换取景会重新加载她'**
  String get botsPetOverlayFramingHint;

  /// **'开关点不动'**
  String get botsPetSwitchDisabled;

  /// **'允许受限制的设置'**
  String get botsPetRestrictedSettings;

  /// **'今天不再显示'**
  String get botsPetHiddenToday;

  /// **'恢复'**
  String get botsPetRestore;

  /// **'换宠物'**
  String get botsPetChange;

  /// **'藏起来 1 小时'**
  String get botsPetHideHour;

  /// **'宠物设置'**
  String get botsPetSettings;

  /// **'Deepy 小鲸鱼'**
  String get botsPetDeepy;

  /// **'鲸娘'**
  String get botsPetWhaleGirl;

  /// **'小粉鱼'**
  String get botsPetPinkFish;

  /// **'不显示'**
  String get botsPetNone;

  /// **'宠物'**
  String get botsPets;

  /// **'来自 DSH-TUI'**
  String get botsPetSource;

  /// **'导入'**
  String get botsPetImport;

  /// **'导入你自己的像素宠物：一个 zip，里面是 pack.json 和序列帧 PNG，格式见仓库里的 docs/design/pets.md。长按导入的宠物可以删除。'**
  String get botsPetImportHint;

  /// **'让 AI 做一只宠物'**
  String get botsPetMake;

  /// **'把 GIF、表情包或主题转成宠物包'**
  String get botsPetMakeSubtitle;

  /// **'「{name}」来了'**
  String botsPetImportDone(String name);

  /// **'「{name}」是从 Codex 宠物转过来的'**
  String botsPetCodexTitle(String name);

  /// **'大部分照原样，有几处不完全一样：'**
  String get botsPetCodexBody;

  /// **'知道了'**
  String get botsPetCodexOk;

  /// **'动作会一直循环到状态变化，不像 Codex 里跑几遍就回到待机'**
  String get botsPetCodexLoops;

  /// **'往左走用的是往右走那一行的镜像'**
  String get botsPetCodexRoamLeft;

  /// **'拖着它时一律用朝右的那一行'**
  String get botsPetCodexDrag;

  /// **'睡觉时用待机的第一帧'**
  String get botsPetCodexSleep;

  /// **'看向不同方向的那些格子没用上'**
  String get botsPetCodexLook;

  /// **'WebP 图转成了 PNG'**
  String get botsPetCodexWebp;

  /// **'自定义的动作行没接到任何状态上'**
  String get botsPetCodexCustomTracks;

  /// **'帧率换算成毫秒时取了整'**
  String get botsPetCodexFps;

  /// **'只播一次的动作，播完回到哪里由 DSH 决定'**
  String get botsPetCodexOneShot;

  /// **'包里没写作者'**
  String get botsPetCodexMissingAuthor;

  /// **'包里没写授权'**
  String get botsPetCodexMissingLicense;

  /// **'包里没写来源'**
  String get botsPetCodexMissingSource;

  /// **'「{name}」换成了新的'**
  String botsPetImportReplaced(String name);

  /// **'这不是 zip 文件'**
  String get botsPetImportNotZip;

  /// **'zip 里没有 pack.json'**
  String get botsPetImportNoPack;

  /// **'pack.json 有问题：{detail}'**
  String botsPetImportBadPack(String detail);

  /// **'zip 里少了序列帧图 {name}'**
  String botsPetImportMissingSheet(String name);

  /// **'序列帧图不对：{name}（要完整的 PNG，每边不超过 4096 像素，每一帧都在图内）'**
  String botsPetImportBadSheet(String name);

  /// **'这个宠物包太大了'**
  String get botsPetImportTooLarge;

  /// **'没能存到手机上，再试一次'**
  String get botsPetImportStorage;

  /// **'删除「{name}」？'**
  String botsPetRemoveTitle(String name);

  /// **'删除后可以再导入。'**
  String get botsPetRemoveBody;

  /// **'没能删除「{name}」，再试一次'**
  String botsPetRemoveFailed(String name);

  /// **'大小'**
  String get botsPetSize;

  /// **'自定义大小'**
  String get botsPetCustomSize;

  /// **'安静模式'**
  String get botsPetQuiet;

  /// **'只做动作，不冒气泡'**
  String get botsPetQuietSubtitle;

  /// **'立即显示'**
  String get botsPetShowNow;

  /// **'藏到 {time}'**
  String botsPetHiddenUntil(String time);

  /// **'发送 Esc'**
  String get botsKeyEsc;

  /// **'发送 Tab'**
  String get botsKeyTab;

  /// **'左'**
  String get botsKeyLeft;

  /// **'上'**
  String get botsKeyUp;

  /// **'下'**
  String get botsKeyDown;

  /// **'右'**
  String get botsKeyRight;

  /// **'竖线'**
  String get botsKeyPipe;

  /// **'波浪号'**
  String get botsKeyTilde;

  /// **'斜杠'**
  String get botsKeySlash;

  /// **'短横线'**
  String get botsKeyDash;

  /// **'终端'**
  String get botsTerminal;

  /// **'唤起键盘'**
  String get botsTerminalShowKeyboard;

  /// **'重命名终端'**
  String get botsTerminalRename;

  /// **'终端名称'**
  String get botsTerminalName;

  /// **'没能重命名'**
  String get botsTerminalRenameFailed;

  /// **'关闭「{title}」？'**
  String botsTerminalCloseNamed(String title);

  /// **'里面的进程会结束'**
  String get botsTerminalCloseBody;

  /// **'这个连接用不了终端'**
  String get botsTerminalUnsupported;

  /// **'在本机、SSH 主机或 Remote 电脑上可用'**
  String get botsTerminalSupportedHosts;

  /// **'正在打开终端…'**
  String get botsTerminalOpening;

  /// **'没有打开的终端'**
  String get botsTerminalNone;

  /// **'新建终端'**
  String get botsTerminalNew;

  /// **'关闭终端'**
  String get botsTerminalClose;

  /// **'选择 Shell'**
  String get botsTerminalChooseShell;

  /// **'没能读取 Shell'**
  String get botsTerminalShellFailed;

  /// **'正在读取…'**
  String get botsTerminalReading;

  /// **'默认 Shell'**
  String get botsTerminalDefaultShell;

  /// **'其他设备正在输入'**
  String get botsTerminalOtherDevice;

  /// **'接管'**
  String get botsTerminalTakeOver;

  /// **'正在启动…'**
  String get botsTerminalStarting;

  /// **'正在连接…'**
  String get botsTerminalConnecting;

  /// **'连接已断开'**
  String get botsTerminalDisconnected;

  /// **'重新连接'**
  String get botsTerminalReconnect;

  /// **'已结束'**
  String get botsTerminalEnded;

  /// **'已结束 · 退出码 {code}'**
  String botsTerminalExitCode(int code);

  /// **'这个终端已不在了'**
  String get botsTerminalGone;

  /// **'先关掉不用的终端'**
  String get botsTerminalLimit;

  /// **'正在运行命令'**
  String get botsToolWorkingRun;

  /// **'{name} 想运行命令'**
  String botsToolApprovalRun(String name);

  /// **'正在查看文件'**
  String get botsToolWorkingRead;

  /// **'{name} 想查看文件'**
  String botsToolApprovalRead(String name);

  /// **'正在修改文件'**
  String get botsToolWorkingEdit;

  /// **'{name} 想修改文件'**
  String botsToolApprovalEdit(String name);

  /// **'正在联网搜索'**
  String get botsToolWorkingSearch;

  /// **'{name} 想联网搜索'**
  String botsToolApprovalSearch(String name);

  /// **'正在看网页'**
  String get botsToolWorkingBrowse;

  /// **'{name} 想看网页'**
  String botsToolApprovalBrowse(String name);

  /// **'正在联系其他 Bot'**
  String get botsToolWorkingMessage;

  /// **'{name} 想联系其他 Bot'**
  String botsToolApprovalMessage(String name);

  /// **'正在在群里沟通'**
  String get botsToolWorkingGroup;

  /// **'{name} 想在群里沟通'**
  String botsToolApprovalGroup(String name);

  /// **'正在整理记忆'**
  String get botsToolWorkingMemory;

  /// **'{name} 想整理记忆'**
  String botsToolApprovalMemory(String name);

  /// **'正在翻看记录'**
  String get botsToolWorkingRecall;

  /// **'{name} 想翻看记录'**
  String botsToolApprovalRecall(String name);

  /// **'正在安排团队'**
  String get botsToolWorkingTeam;

  /// **'{name} 想安排团队'**
  String botsToolApprovalTeam(String name);

  /// **'正在准备问你'**
  String get botsToolWorkingAsk;

  /// **'{name} 想准备问你'**
  String botsToolApprovalAsk(String name);

  /// **'正在干活'**
  String get botsToolWorkingWork;

  /// **'{name} 想干活'**
  String botsToolApprovalWork(String name);

  /// **'所有人'**
  String get botsEveryone;

  /// **'正在运行'**
  String get botsActivelyRunning;

  /// **'，'**
  String get botsListSeparator;

  /// **'、'**
  String get botsNameSeparator;

  /// **'子代理'**
  String get botsGlyphSubagent;

  /// **'联网搜索'**
  String get botsGlyphWebSearch;

  /// **'{name}：{preview}'**
  String botsSenderPreview(String name, String preview);

  /// **'{title}，{state}'**
  String botsAgentSemantics(String title, String state);

  /// **'{label}：{value}'**
  String botsViewMetric(Object label, Object value);

  /// **'超高'**
  String get botsEffortXhigh;

  /// **'Bot 互叫上限'**
  String get botsRelayLimit;

  /// **'从你最近一次发言起，Bot 之间互叫达到此次数后暂停。填写 1–200 的整数，留空使用默认值。'**
  String get botsRelayLimitHint;

  /// **'默认：{count}'**
  String botsRelayLimitDefault(int count);

  /// **'请填写 1–200 的整数'**
  String get botsRelayLimitInvalid;

  /// **'恢复默认'**
  String get botsRelayLimitRestore;

  /// **'连接已变化，请关闭后重新打开。'**
  String get botsRelayLimitConnectionChanged;

  /// **'DS Bot 暂不支持手机端'**
  String get botsMobileUnsupportedTitle;

  /// **'请更新主机上的 DS Bot 后重试。'**
  String get botsMobileApiRequired;

  /// **'请在主机上安装 DS Bot。'**
  String get botsMobileApiMissing;

  /// **'连接已变化，请重新打开创建页面后再操作。'**
  String get botsCreationConnectionChanged;

  /// **'这个对话没开团队模式'**
  String get botsTeamModeOff;

  /// **'开启后，主智能体可以招募队友分工，大家共用一块任务板。'**
  String get botsTeamModeHint;

  /// **'之前的队友和任务都还在。'**
  String get botsTeamModeKept;

  /// **'开启团队模式'**
  String get botsTeamModeOn;

  /// **'关闭团队模式'**
  String get botsTeamModeTurnOff;

  /// **'已关闭团队模式，队友和任务都还在'**
  String get botsTeamModeOffDone;

  /// **'没切换成，请重试'**
  String get botsTeamModeFailed;

  /// **'这条连接还切换不了团队模式'**
  String get botsTeamModeUnsupported;

  /// **'待机时持续播放动画'**
  String get botsPetAnimateIdle;

  /// **'悬浮像素宠物会一直播放待机动作，可能增加耗电。休眠和减弱动画不受影响。'**
  String get botsPetAnimateIdleHint;

  /// **'省电模式下暂时显示像素宠物。关闭省电模式后会自动恢复伙伴。'**
  String get botsPetOverlayPowerSave;

  /// **'伙伴加载超时，暂时显示像素宠物。可以重试。'**
  String get botsPetOverlayTimeout;

  /// **'伙伴画面渲染失败，暂时显示像素宠物。请重试或更新系统 WebView。'**
  String get botsPetOverlayGraphics;

  /// **'单击悬浮宠物提问'**
  String get botsPetTapAsk;

  /// **'点一下打开「问一句」，双击仍打开对话。'**
  String get botsPetTapAskHint;

  /// **'应用快捷方式'**
  String get botsPetAppShortcuts;

  /// **'为悬浮宠物的长按菜单选择常用应用。'**
  String get botsPetAppShortcutsHint;

  /// **'暂时无法读取伙伴资料。'**
  String get botsPetOverlayStorageFailed;

  /// **'伙伴页面启动失败。'**
  String get botsPetOverlayPageFailed;

  /// **'暂时无法连接悬浮窗服务。'**
  String get botsPetOverlayChannelFailed;

  /// **'动作预览'**
  String get botsPetMotionPreview;

  /// **'多任务'**
  String get botsPetMotionJuggling;

  /// **'清扫'**
  String get botsPetMotionSweeping;

  /// **'消息提醒'**
  String get botsPetMotionNotification;

  /// **'引起注意'**
  String get botsPetMotionAttention;

  /// **'出错'**
  String get botsPetMotionError;

  /// **'搬运'**
  String get botsPetMotionCarrying;

  /// **'睡觉'**
  String get botsPetMotionSleeping;

  /// **'醒来'**
  String get botsPetMotionWaking;

  /// **'漫游'**
  String get botsPetMotionRoam;

  /// **'贴边'**
  String get botsPetMotionDocked;

  /// **'触摸回应'**
  String get botsPetMotionReaction;

  /// **'拖动'**
  String get botsPetMotionDrag;

  /// **'动作加载失败'**
  String get botsPetMotionFailed;

  /// **'闲着时自动收边'**
  String get botsPetAutoTuck;

  /// **'宠物或伙伴空闲 30 秒后会缩到屏幕边缘。关闭后仍可手动甩到边上。'**
  String get botsPetAutoTuckHint;

  /// **'附件合计超过主机上限 {size}，已跳过多出的附件。'**
  String botsBatchTooLarge(String size);

  /// **'跟随主机选择宠物'**
  String get botsPetFollowHost;

  /// **'当前主机在 ui.json 中指定的宠物已安装时才会跟随。手动选择会关闭跟随。当前 pet.id 为 {id}。'**
  String botsPetFollowHostHint(String id);

  /// **'小米 / Redmi'**
  String get brandXiaomi;

  /// **'华为'**
  String get brandHuawei;

  /// **'荣耀'**
  String get brandHonor;

  /// **'OPPO / 一加 / realme'**
  String get brandOppo;

  /// **'三星'**
  String get brandSamsung;

  /// **'vivo / iQOO（OriginOS）'**
  String get brandVivoOs;

  /// **'小米 / Redmi（HyperOS、MIUI）'**
  String get brandXiaomiOs;

  /// **'华为 / 荣耀（HarmonyOS、MagicOS）'**
  String get brandHuaweiOs;

  /// **'OPPO / 一加 / realme（ColorOS）'**
  String get brandOppoOs;

  /// **'三星（One UI）'**
  String get brandSamsungOs;

  /// **'知乎'**
  String get brandZhihu;

  /// **'当前对话'**
  String get catalogCurrentChat;

  /// **'对话详情'**
  String get catalogChatDetails;

  /// **'轨迹、改动与进度'**
  String get catalogChatDetailsSummary;

  /// **'产出的文件'**
  String get catalogArtifacts;

  /// **'预览、分享、保存'**
  String get catalogArtifactsSummary;

  /// **'文件'**
  String get catalogFiles;

  /// **'浏览与预览'**
  String get catalogFilesSummary;

  /// **'终端'**
  String get catalogTerminal;

  /// **'工作区里的终端'**
  String get catalogTerminalSummary;

  /// **'导出对话日志'**
  String get catalogExport;

  /// **'打包成 ZIP'**
  String get catalogExportSummary;

  /// **'后台任务'**
  String get catalogJobs;

  /// **'查看输出、停止'**
  String get catalogJobsSummary;

  /// **'计划与目标'**
  String get catalogPlanGoal;

  /// **'目标、计划与待办'**
  String get catalogPlanGoalSummary;

  /// **'技能'**
  String get catalogSkills;

  /// **'在对话里用技能'**
  String get catalogSkillsSummary;

  /// **'子代理'**
  String get catalogSubagents;

  /// **'谱系与状态，点开接着聊'**
  String get catalogSubagentsSummary;

  /// **'引用文件和对话'**
  String get catalogReference;

  /// **'在输入框用 @ 引用'**
  String get catalogReferenceSummary;

  /// **'自动化'**
  String get catalogAutomationSection;

  /// **'自动化任务'**
  String get catalogSchedules;

  /// **'定时与周期任务'**
  String get catalogSchedulesSummary;

  /// **'Agent 与模型'**
  String get catalogAgentModelsSection;

  /// **'权限'**
  String get catalogPermission;

  /// **'执行前是否确认'**
  String get catalogPermissionSummary;

  /// **'Agent 预设'**
  String get catalogAgentPresets;

  /// **'新对话的工作方式'**
  String get catalogAgentPresetsSummary;

  /// **'模型'**
  String get catalogModels;

  /// **'订阅与自定义渠道'**
  String get catalogModelsSummary;

  /// **'子代理设置'**
  String get catalogSubagentSettings;

  /// **'层数、并行与模型'**
  String get catalogSubagentSettingsSummary;

  /// **'Agent 循环'**
  String get catalogAgentLoop;

  /// **'工具并行上限'**
  String get catalogAgentLoopSummary;

  /// **'命令执行'**
  String get catalogShellSettings;

  /// **'超时与输出上限'**
  String get catalogShellSettingsSummary;

  /// **'联网搜索'**
  String get catalogWebSearch;

  /// **'搜索服务与预算'**
  String get catalogWebSearchSummary;

  /// **'插件'**
  String get catalogPlugins;

  /// **'已安装与插件市场'**
  String get catalogPluginsSummary;

  /// **'插件清单'**
  String get catalogPluginInventory;

  /// **'已加载的全部插件'**
  String get catalogPluginInventorySummary;

  /// **'插件创建的动态面板'**
  String get catalogCordisSummary;

  /// **'智能体团队'**
  String get catalogAgentTeam;

  /// **'成员、任务板与消息'**
  String get catalogAgentTeamSummary;

  /// **'思考过程翻译'**
  String get catalogCotTranslation;

  /// **'展开思考后点「翻译」'**
  String get catalogCotTranslationSummary;

  /// **'语音输入'**
  String get catalogVoiceInput;

  /// **'输入框里的麦克风'**
  String get catalogVoiceInputSummary;

  /// **'社区与分享'**
  String get catalogCommunitySharingSection;

  /// **'论坛'**
  String get catalogForum;

  /// **'提问、分享、找同好'**
  String get catalogForumSummary;

  /// **'社区'**
  String get catalogCommunity;

  /// **'精选与交流群'**
  String get catalogCommunitySummary;

  /// **'Bot 团队与群聊'**
  String get catalogBotSummary;

  /// **'分享配置'**
  String get catalogShareProfile;

  /// **'插件、设置与技能'**
  String get catalogShareProfileSummary;

  /// **'主机与设置'**
  String get catalogHostsSettingsSection;

  /// **'搜索对话'**
  String get catalogSearch;

  /// **'按标题和正文查找'**
  String get catalogSearchSummary;

  /// **'通知'**
  String get catalogNotifications;

  /// **'完成与待确认提醒'**
  String get catalogNotificationsSummary;

  /// **'工作区'**
  String get catalogWorkspaces;

  /// **'添加与切换目录'**
  String get catalogWorkspacesSummary;

  /// **'通用设置'**
  String get catalogGeneral;

  /// **'显示、发送与日志上传'**
  String get catalogGeneralSummary;

  /// **'账号与余额'**
  String get catalogAccount;

  /// **'登录、余额与充值'**
  String get catalogAccountSummary;

  /// **'手机操控'**
  String get catalogPhoneControl;

  /// **'看屏幕、帮你点按'**
  String get catalogPhoneControlSummary;

  /// **'本机引擎'**
  String get catalogEngine;

  /// **'本机引擎状态与日志'**
  String get catalogEngineSummary;

  /// **'诊断'**
  String get catalogDiagnostics;

  /// **'导出诊断包'**
  String get catalogDiagnosticsSummary;

  /// **'插件面板'**
  String get catalogPluginPanel;

  /// **'这台主机没有这个插件'**
  String get catalogHostPluginMissing;

  /// **'全部功能'**
  String get catalogAllFeatures;

  /// **'网页版的功能，也都在这里'**
  String get catalogAllFeaturesSubtitle;

  /// **'先打开一个对话'**
  String get catalogOpenChatFirst;

  /// **'还没打开对话'**
  String get catalogNoOpenChat;

  /// **'当前打开的对话'**
  String get catalogOpenChat;

  /// **'先在聊天里打开或新建一个'**
  String get catalogOpenOrCreateChat;

  /// **'后台和界面'**
  String get catalogCordisHostClient;

  /// **'仅后台'**
  String get catalogCordisHostOnly;

  /// **'仅界面'**
  String get catalogCordisClientOnly;

  /// **'插件已经不在了'**
  String get catalogCordisPluginGone;

  /// **'没能停止'**
  String get catalogCordisStopFailed;

  /// **'会停止它并删除。'**
  String get catalogCordisRemoveOne;

  /// **'移除'**
  String get catalogCordisRemove;

  /// **'已移除'**
  String get catalogCordisRemoved;

  /// **'没能移除'**
  String get catalogCordisRemoveFailed;

  /// **'所属对话'**
  String get catalogCordisChat;

  /// **'组成'**
  String get catalogCordisMakeup;

  /// **'正在停止…'**
  String get catalogCordisStopping;

  /// **'正在移除…'**
  String get catalogCordisRemoving;

  /// **'插件已不可用'**
  String get catalogSeatGone;

  /// **'移除「{name}」？'**
  String catalogCordisRemoveTitle(String name);

  /// **'会停止它，并删除全部 {versions} 个版本。'**
  String catalogCordisRemoveVersions(int versions);

  /// **'{count} 个'**
  String catalogCordisVersionCount(int count);

  /// **'工具'**
  String get catalogToolsSection;

  /// **'全部设置'**
  String get catalogAllSettings;

  /// **'让 AI 看诊断'**
  String get diagnosticsForAi;

  /// **'把环境快照写进引擎，AI 自己读'**
  String get diagnosticsForAiHint;

  /// **'已写入诊断，问 AI「看下诊断」就行'**
  String get diagnosticsForAiDone;

  /// **'写不进去：本机运行时还没装好'**
  String get diagnosticsForAiFailed;

  /// **'搜索功能'**
  String get catalogSearchFeatures;

  /// **'没有找到相关功能'**
  String get catalogNoFeaturesFound;

  /// **'产物'**
  String get catalogArtifactsAlias;

  /// **'此功能需要打开 DSH 对话'**
  String get catalogDshChatOnly;

  /// **'后台任务通知'**
  String get chatBackgroundTaskNotice;

  /// **'后台任务消息'**
  String get chatBackgroundTaskMessage;

  /// **'{count} 个后台任务'**
  String chatHeaderJobs(int count);

  /// **'不回答'**
  String get chatDeclineQuestion;

  /// **'对话列表'**
  String get chatChats;

  /// **'查看对话详情'**
  String get chatViewChatDetails;

  /// **'未发送'**
  String get chatUnsent;

  /// **'未送达 · 已保留'**
  String get chatFailedSubmission;

  /// **'丢弃'**
  String get chatDiscardSubmission;

  /// **'丢弃这条未送达的消息？'**
  String get chatDiscardSubmissionTitle;

  /// **'只会移除本机保留的副本，不会撤回主机已收到的消息。'**
  String get chatDiscardSubmissionBody;

  /// **'编辑后重发'**
  String get chatEditFailedSubmission;

  /// **'当前模型不支持此推理档位，请调整档位或换模型'**
  String get chatErrReasoningEffortUnsupported;

  /// **'插话 · 下一步生效'**
  String get chatSteerNextStep;

  /// **'排队中 · 本轮结束后发送'**
  String get chatQueuedAfterTurn;

  /// **'插话中'**
  String get chatSteering;

  /// **'排队中'**
  String get chatQueued;

  /// **'正在停止本轮'**
  String get chatStoppingTurn;

  /// **'发送中'**
  String get chatSending;

  /// **'立即发送'**
  String get chatSendNow;

  /// **'改为插话'**
  String get chatSwitchToSteer;

  /// **'撤回'**
  String get chatWithdraw;

  /// **'已在新对话中继续'**
  String get chatContinuedInNewChat;

  /// **'读取原图失败，请重试'**
  String get chatReadOriginalImageFailed;

  /// **'重新回答失败'**
  String get chatRegenerateFailed;

  /// **'正在重新回答'**
  String get chatRegeneratedInNewChat;

  /// **'没能确认新对话里有没有带过来的排队消息，问题已放回输入框，确认后再发'**
  String get chatRegenerateQueueUnknown;

  /// **'发送后保留为新版本，附件需重新添加'**
  String get chatOpenedInNewChatReattach;

  /// **'正在编辑，发送后保留为新版本'**
  String get chatOpenedInNewChat;

  /// **'{message}（{left} 条排队消息未能带走）'**
  String chatForkQueuedLeft(String message, int left);

  /// **'返回原对话'**
  String get chatReturnToOriginal;

  /// **'{count} 项待确认'**
  String chatWaitingCount(int count);

  /// **'{count} 项待确认，回到底部'**
  String chatWaitingBackToBottom(int count);

  /// **'回到底部'**
  String get chatBackToBottom;

  /// **'新建对话失败'**
  String get chatCreateFailed;

  /// **'预设「{missing}」没有加载，这次新对话先用「{used}」'**
  String chatPresetFallback(String missing, String used);

  /// **'没有设默认预设，这次新对话先用「{used}」'**
  String chatPresetFallbackNoDefault(String used);

  /// **'发送方式'**
  String get chatSendMode;

  /// **'插话'**
  String get chatSteer;

  /// **'不打断，AI 下一步会看到'**
  String get chatSteerHint;

  /// **'中断并发送'**
  String get chatInterruptAndSend;

  /// **'停下当前任务，先处理这条'**
  String get chatInterruptHint;

  /// **'排队'**
  String get chatQueue;

  /// **'本轮结束后发送'**
  String get chatQueueHint;

  /// **'接着说'**
  String get chatDictateMore;

  /// **'说的话加进草稿'**
  String get chatDictateMoreHint;

  /// **'上下文已用 {percent}'**
  String chatKeyContextSemantics(String percent);

  /// **'已撤回，可修改后再发'**
  String get chatWithdrawnEditable;

  /// **'已撤回'**
  String get chatWithdrawn;

  /// **'每条消息最多 {count} 个附件，请分几条发送'**
  String chatAttachmentLimit(int count);

  /// **'缺少权限，去系统设置里开启'**
  String get chatAttachmentPermission;

  /// **'没能打开附件'**
  String get chatOpenAttachmentFailed;

  /// **'读取失败'**
  String get chatReadFailed;

  /// **'没能读取图片'**
  String get chatReadImageFailed;

  /// **'先打开一个对话'**
  String get chatOpenChatFirst;

  /// **'这一轮已完成'**
  String get chatTurnCompleted;

  /// **'这一轮出错了'**
  String get chatTurnError;

  /// **'输入回答…'**
  String get chatAnswerHint;

  /// **'发送文字将回答待答问题'**
  String get chatAnswerMode;

  /// **'发送新消息'**
  String get chatMessageMode;

  /// **'已回答'**
  String get chatQuestionAnswered;

  /// **'正在启动'**
  String get chatStarting;

  /// **'正在连接'**
  String get chatConnecting;

  /// **'连接已断开'**
  String get chatDisconnected;

  /// **'重新连接中'**
  String get chatReconnecting;

  /// **'生成中'**
  String get chatGenerating;

  /// **'去设置'**
  String get chatGoToSettings;

  /// **'正在聆听…'**
  String get chatListeningEllipsis;

  /// **'正在转写…'**
  String get chatTranscribingEllipsis;

  /// **'连接引擎后即可发送'**
  String get chatConnectToSend;

  /// **'生成中 · 可直接插话'**
  String get chatGeneratingSteerHint;

  /// **'给 DSH 发消息…'**
  String get chatComposerHint;

  /// **'停止生成'**
  String get chatStopGenerating;

  /// **'语音输入'**
  String get chatVoiceInput;

  /// **'停止语音输入'**
  String get chatStopVoiceInput;

  /// **'目标'**
  String get chatGoal;

  /// **'目标操作'**
  String get chatGoalActions;

  /// **'受阻'**
  String get chatGoalBlocked;

  /// **'第 {rounds} / {max} 轮'**
  String chatGoalRoundLimit(int rounds, int max);

  /// **'第 {rounds} 轮'**
  String chatGoalRound(int rounds);

  /// **'编辑目标'**
  String get chatEditGoal;

  /// **'暂停'**
  String get chatPauseGoal;

  /// **'先不自动推进'**
  String get chatPauseGoalHint;

  /// **'恢复'**
  String get chatResumeGoal;

  /// **'继续自动推进'**
  String get chatResumeGoalHint;

  /// **'清除目标'**
  String get chatClearGoal;

  /// **'想完成什么目标？'**
  String get chatGoalHint;

  /// **'清除目标？'**
  String get chatClearGoalTitle;

  /// **'正在：{content}'**
  String chatTodoCurrent(String content);

  /// **'下一步：{content}'**
  String chatTodoNext(String content);

  /// **'全部完成'**
  String get chatTodoAllDone;

  /// **'待办 {count}，{label}'**
  String chatTodoSemantics(String count, String label);

  /// **'收起清单'**
  String get chatCollapseTodos;

  /// **'展开清单'**
  String get chatExpandTodos;

  /// **'{count} 条状态已叠起'**
  String chatDockFolded(int count);

  /// **'展开'**
  String get chatDockSpread;

  /// **'收起状态条'**
  String get chatDockFold;

  /// **'下一张'**
  String get chatDockNext;

  /// **'上一张'**
  String get chatDockPrevious;

  /// **'未开始'**
  String get chatTodoNotStarted;

  /// **'文件'**
  String get chatFile;

  /// **'文件夹'**
  String get chatFolder;

  /// **'对话'**
  String get chatChat;

  /// **'子代理'**
  String get chatSubagent;

  /// **'最近'**
  String get chatRecent;

  /// **'正在查找…'**
  String get chatMentionSearching;

  /// **'没有匹配的文件'**
  String get chatMentionNoFiles;

  /// **'没有匹配的文件或对话'**
  String get chatMentionNoMatches;

  /// **'引用'**
  String get chatQuote;

  /// **'打开文件夹'**
  String get chatOpenFolder;

  /// **'刚刚'**
  String get chatJustNow;

  /// **'{count}分钟'**
  String chatMentionAgeMinutes(int count);

  /// **'{count}小时'**
  String chatMentionAgeHours(int count);

  /// **'{count}天'**
  String chatMentionAgeDays(int count);

  /// **'{count}个月'**
  String chatMentionAgeMonths(int count);

  /// **'{count}年'**
  String chatMentionAgeYears(int count);

  /// **'Mermaid 图表'**
  String get chatMermaidChart;

  /// **'预览'**
  String get chatPreview;

  /// **'不换行'**
  String get chatUnwrapLines;

  /// **'自动换行'**
  String get chatWrapLines;

  /// **'注意'**
  String get chatAlertNote;

  /// **'提示'**
  String get chatAlertTip;

  /// **'重要'**
  String get chatAlertImportant;

  /// **'警告'**
  String get chatAlertWarning;

  /// **'小心'**
  String get chatAlertCaution;

  /// **'图片'**
  String get chatImage;

  /// **'找不到图片'**
  String get chatImageNotFound;

  /// **'未连接 DSH'**
  String get chatImageOffline;

  /// **'图片过大'**
  String get chatImageTooLarge;

  /// **'无法读取文件'**
  String get chatImageReadFailed;

  /// **'无法显示'**
  String get chatImageDisplayFailed;

  /// **'轻点查看'**
  String get chatImageTapToView;

  /// **'轻点重试'**
  String get chatImageTapToRetry;

  /// **'不支持的地址'**
  String get chatImageUnsupportedAddress;

  /// **'需要联网'**
  String get chatMermaidNeedsNetwork;

  /// **'图表语法有误'**
  String get chatMermaidSyntaxError;

  /// **'图表预览'**
  String get chatChartPreview;

  /// **'复制代码'**
  String get chatCopyCode;

  /// **'图表已关闭'**
  String get chatChartClosed;

  /// **'没能打开麦克风'**
  String get chatVoiceMicrophoneFailed;

  /// **'麦克风权限已关闭'**
  String get chatVoicePermissionOff;

  /// **'需要麦克风权限才能语音输入'**
  String get chatVoicePermissionNeeded;

  /// **'这台手机没有可用的语音识别'**
  String get chatVoiceUnavailable;

  /// **'没有听清，再说一次'**
  String get chatVoiceNotHeard;

  /// **'没能转写这段语音'**
  String get chatVoiceTranscriptionFailed;

  /// **'网络不太好，没能识别'**
  String get chatVoiceNetworkFailed;

  /// **'暂不支持这种语言'**
  String get chatVoiceLanguageUnsupported;

  /// **'麦克风正被占用'**
  String get chatVoiceMicrophoneBusy;

  /// **'语音识别正忙，稍后再试'**
  String get chatVoiceBusy;

  /// **'语音识别出错了'**
  String get chatVoiceRecognitionFailed;

  /// **'正在聆听'**
  String get chatListening;

  /// **'正在转写'**
  String get chatTranscribing;

  /// **'取消语音输入'**
  String get chatCancelVoiceInput;

  /// **'查看本轮轨迹'**
  String get chatViewTurnTrace;

  /// **'约 {count} tokens/秒'**
  String chatTokensPerSecond(int count);

  /// **'没有在出字'**
  String get chatNoTokensStreaming;

  /// **'这一步 {step}'**
  String chatCurrentStep(String step);

  /// **'待办进度 {done}/{total}'**
  String chatTodoProgress(int done, int total);

  /// **'进度 {done}/{total}'**
  String chatProgress(int done, int total);

  /// **'允许运行这条命令？'**
  String get chatApproveCommand;

  /// **'允许写入这个文件？'**
  String get chatApproveWrite;

  /// **'允许修改这个文件？'**
  String get chatApproveEdit;

  /// **'允许打开这个网页？'**
  String get chatApproveWebpage;

  /// **'允许联网搜索？'**
  String get chatApproveSearch;

  /// **'允许使用「{name}」？'**
  String chatApproveTool(String name);

  /// **'拒绝'**
  String get chatDecline;

  /// **'允许本次'**
  String get chatAllowOnce;

  /// **'允许此类'**
  String get chatAllowSimilar;

  /// **'允许此类 · {rule}'**
  String chatAllowSimilarRule(String rule);

  /// **'本对话全部放行'**
  String get chatAllowSessionBypass;

  /// **'同意这份计划并退出计划模式？'**
  String get chatPlanReviewPrompt;

  /// **'同意执行'**
  String get chatPlanApprove;

  /// **'退出计划模式，从下一步开始执行这份计划。'**
  String get chatPlanApproveDetail;

  /// **'留在计划模式，将反馈发给模型。'**
  String get chatPlanKeepDetail;

  /// **'本会话允许'**
  String get chatAllowForSession;

  /// **'始终允许'**
  String get chatAlwaysAllow;

  /// **'始终拒绝'**
  String get chatAlwaysDeny;

  /// **'本对话都允许'**
  String get chatAllowForChat;

  /// **'存到「下载」'**
  String get chatSaveToDownloads;

  /// **'复制路径'**
  String get chatCopyPath;

  /// **'用默认应用打开'**
  String get chatOpenInDefaultApp;

  /// **'下载/DSH-Go 文件夹'**
  String get chatDownloadsFolderHint;

  /// **'已存到 下载/{path}'**
  String chatSavedToDownloadsPath(String path);

  /// **'已存到 {path}'**
  String chatSavedToPath(String path);

  /// **'交付了 {count} 个文件'**
  String chatDeliveredFiles(int count);

  /// **'生成了 {count} 个文件'**
  String chatGeneratedFiles(int count);

  /// **'全部 {count} 个文件'**
  String chatAllFiles(int count);

  /// **'收起文件列表'**
  String get chatCollapseFileList;

  /// **'展开全部 {count} 个文件'**
  String chatExpandAllFiles(int count);

  /// **'正在下载…'**
  String get chatDownloading;

  /// **'正在下载… {percent}%'**
  String chatDownloadingPercent(int percent);

  /// **'正在打开…'**
  String get chatOpening;

  /// **'正在存到「下载」…'**
  String get chatSavingToDownloads;

  /// **'用手机上的应用打开'**
  String get chatOpenInPhoneApp;

  /// **'更多操作'**
  String get chatMoreActions;

  /// **'已在手机的「下载」里'**
  String get chatAlreadyInDownloads;

  /// **'当前连接无法读取文件，只能复制路径'**
  String get chatArtifactCopyPathOnly;

  /// **'正在回复'**
  String get chatReplying;

  /// **'已中断'**
  String get chatInterrupted;

  /// **'相册'**
  String get chatGallery;

  /// **'拍照'**
  String get chatTakePhoto;

  /// **'裁剪'**
  String get chatCrop;

  /// **'拖动边角调整范围，拖动框内移动选区'**
  String get chatCropHint;

  /// **'仅支持裁剪静态图片'**
  String get chatCropStaticOnly;

  /// **'添加图片或文件'**
  String get chatAddAttachment;

  /// **'移除「{name}」'**
  String chatRemoveAttachment(String name);

  /// **'自动允许命令'**
  String get chatAutoApproveCommands;

  /// **'自动允许中'**
  String get chatAutoApproving;

  /// **'查看改动，还有 {count} 个文件'**
  String chatViewMoreChanges(int count);

  /// **'查看改动'**
  String get chatViewChanges;

  /// **'应用补丁'**
  String get chatApplyPatch;

  /// **'改动了 {count} 个文件'**
  String chatChangedFiles(int count);

  /// **'还有 {count} 个文件'**
  String chatMoreFiles(int count);

  /// **'{path}，新增 {added} 行，删除 {removed} 行'**
  String chatFileChangeSemantics(String path, int added, int removed);

  /// **'  新建'**
  String get chatNewFileSuffix;

  /// **'已复制路径'**
  String get chatPathCopied;

  /// **'已压缩 {count} 条历史记录（约 {tokens} tokens）'**
  String chatCommandCompacted(int count, String tokens);

  /// **'已切换为{name}'**
  String chatCommandPermissionChanged(String name);

  /// **'当前权限：{name}'**
  String chatCommandCurrentPermission(String name);

  /// **'没有这个权限预设'**
  String get chatCommandUnknownPermission;

  /// **'写上反馈内容再发送'**
  String get chatCommandFeedbackRequired;

  /// **'反馈已提交'**
  String get chatCommandFeedbackSubmitted;

  /// **'还没有可压缩的内容'**
  String get chatCommandNothingToCompact;

  /// **'已取消压缩'**
  String get chatCommandCompactionCancelled;

  /// **'正在压缩上下文…'**
  String get chatCommandCompactionRunning;

  /// **'正在取消压缩，等待主机确认…'**
  String get chatCommandCompactionCancelling;

  /// **'暂时无法确认压缩状态'**
  String get chatCommandCompactionUnconfirmed;

  /// **'上次结果未确认，请先查看对话'**
  String get chatCommandCompactionPrevious;

  /// **'查询状态'**
  String get chatCommandCompactionCheck;

  /// **'恢复'**
  String get chatCommandCompactionResume;

  /// **'无法保存压缩请求，未提交'**
  String get chatCommandCompactionStorage;

  /// **'正在忙，稍后再压缩'**
  String get chatCommandCompactionBusy;

  /// **'已压缩，但没能保存'**
  String get chatCommandCompactedSaveFailed;

  /// **'/compact 不带参数'**
  String get chatCommandCompactUsage;

  /// **'对话有变化，请再试一次'**
  String get chatCommandHistoryChanged;

  /// **'没能完成压缩，请再试一次'**
  String get chatCommandCompactionFailed;

  /// **'压缩未完成，请查看对话'**
  String get chatCommandCompactionIncomplete;

  /// **'已进入计划模式'**
  String get chatCommandPlanEnabled;

  /// **'下一步起进入计划模式'**
  String get chatCommandPlanEnabling;

  /// **'已退出计划模式'**
  String get chatCommandPlanDisabled;

  /// **'下一步起退出计划模式'**
  String get chatCommandPlanDisabling;

  /// **'已取消进入计划模式'**
  String get chatCommandPlanCancelled;

  /// **'当前未开启计划模式'**
  String get chatCommandPlanInactive;

  /// **'退出计划模式时不能附带文件'**
  String get chatCommandPlanNoAttachments;

  /// **'还没有目标'**
  String get chatCommandNoGoal;

  /// **'写上新的目标再发送'**
  String get chatCommandGoalRequired;

  /// **'附件需要和目标一起发送'**
  String get chatCommandGoalAttachments;

  /// **'已清除目标'**
  String get chatCommandGoalCleared;

  /// **'当前无法执行，请查看目标'**
  String get chatCommandGoalInvalid;

  /// **'已有目标，请编辑或清除后再设置'**
  String get chatCommandGoalExists;

  /// **'已设置目标'**
  String get chatCommandGoalCreated;

  /// **'已更新目标'**
  String get chatCommandGoalUpdated;

  /// **'已暂停目标'**
  String get chatCommandGoalPaused;

  /// **'已继续目标'**
  String get chatCommandGoalResumed;

  /// **'当前目标'**
  String get chatCommandCurrentGoal;

  /// **'等待处理'**
  String get chatCommandGoalBlocked;

  /// **'{title}\n{objective}\n{status} · 第 {rounds}/{max} 轮'**
  String chatCommandGoalSummary(String title, String objective, String status, int rounds, int max);

  /// **'执行失败'**
  String get chatCommandFailed;

  /// **'没有存储权限，未能保存'**
  String get chatImageStorageDenied;

  /// **'这张图片无法保存'**
  String get chatImageCannotSave;

  /// **'图片下载失败，请重试'**
  String get chatImageDownloadFailed;

  /// **'保存失败，请重试'**
  String get chatImageSaveFailed;

  /// **'已保存到相册'**
  String get chatImageSavedToPhotos;

  /// **'无法打开分享'**
  String get chatShareFailed;

  /// **'提交'**
  String get chatSubmit;

  /// **'选择文字'**
  String get chatSelectText;

  /// **'重新回答'**
  String get chatRegenerate;

  /// **'上一版回答'**
  String get chatPreviousReplyVersion;

  /// **'下一版回答'**
  String get chatNextReplyVersion;

  /// **'从这里分叉'**
  String get chatBranchFromHere;

  /// **'编辑后重发'**
  String get chatEditAndResend;

  /// **'保留原回答，在同一对话里切换版本'**
  String get chatRegenerateHint;

  /// **'从这条消息之前分叉'**
  String get chatBranchBeforePrompt;

  /// **'新对话只保留此前的记录，原对话不变'**
  String get chatBranchBeforePromptHint;

  /// **'在新对话中继续，原对话不变'**
  String get chatBranchHint;

  /// **'在输入框修改，重发后可切换版本；附件需重新添加'**
  String get chatEditResendHint;

  /// **'保存到相册'**
  String get chatSaveToPhotos;

  /// **'全部复制'**
  String get chatCopyAll;

  /// **'请求失败，正在重试'**
  String get chatRequestRetrying;

  /// **'请求失败，正在重试（第 {count} 次）'**
  String chatRequestRetryAttempt(int count);

  /// **'请求失败，正在重试（{count}/{max}）'**
  String chatRequestRetryLimit(int count, int max);

  /// **'{name} 登录已失效'**
  String chatSubscriptionExpired(String name);

  /// **'该渠道还没填 API Key'**
  String get chatProviderKeyMissing;

  /// **'还没有 DeepSeek API Key'**
  String get chatDeepSeekKeyMissing;

  /// **'这段对话还在走 API Key 渠道'**
  String get chatStillOnApiKeyChannel;

  /// **'改用 DeepSeek 账号'**
  String get chatUseDeepSeekAccount;

  /// **'没有 API Key，已改走 DeepSeek 账号'**
  String get chatMovedToDeepSeekAccount;

  /// **'模型只返回了思考内容，没有正文。'**
  String get chatReasoningOnly;

  /// **'已达单次输出上限'**
  String get chatOutputLimitReached;

  /// **'本轮已被拦截'**
  String get chatTurnBlocked;

  /// **'本轮已中断，或仍在其他引擎进程中运行'**
  String get chatTurnEngineRestarted;

  /// **'重新登录'**
  String get chatSignInAgain;

  /// **'有 {count} 个问题想问你'**
  String chatQuestionsTitle(int count);

  /// **'有个问题想问你'**
  String get chatOneQuestion;

  /// **'可多选'**
  String get chatMultipleChoices;

  /// **'其他回答'**
  String get chatCustomAnswer;

  /// **'输入你的回答'**
  String get chatCustomAnswerHint;

  /// **'引用：{text}'**
  String chatQuoteSemantics(String text);

  /// **'移除引用'**
  String get chatRemoveQuote;

  /// **'一次性子代理，只能查看'**
  String get chatReadOnlySubagent;

  /// **'思考中'**
  String get chatThinkingActive;

  /// **'思考'**
  String get chatThinking;

  /// **'收起后保留全部回复'**
  String get chatKeepFoldedReplies;

  /// **'通过主机设置的翻译服务翻译这条消息'**
  String get chatTranslateHint;

  /// **'开启“完成后收起过程”后可用'**
  String get chatNeedsCollapsedSteps;

  /// **'上次在此工作区和预设下读取的技能。会话创建后会刷新。'**
  String get chatRecentSkillsPreview;

  /// **'等宽排列快捷胶囊'**
  String get chatEqualWidthCapsules;

  /// **'快捷按钮均分输入框上方的空位。放不下时可左右滑动，权限按钮固定在左边。'**
  String get chatEqualWidthCapsulesHint;

  /// **'翻译'**
  String get chatTranslate;

  /// **'翻译暂不可用'**
  String get chatTranslationUnavailable;

  /// **'查看原文'**
  String get chatViewOriginal;

  /// **'查看译文'**
  String get chatViewTranslation;

  /// **'正在翻译'**
  String get chatTranslating;

  /// **'{label}，{count} 个失败'**
  String chatToolFailures(String label, int count);

  /// **'需要授权后才能执行'**
  String get chatToolNeedsApproval;

  /// **'命令'**
  String get chatCommand;

  /// **' · 第 {first}⁠–⁠{last} 行'**
  String chatToolLineRange(int first, int last);

  /// **'参数'**
  String get chatParameters;

  /// **'输出'**
  String get chatOutput;

  /// **'结果'**
  String get chatResult;

  /// **'错误'**
  String get chatError;

  /// **'改动'**
  String get chatChanges;

  /// **'内容'**
  String get chatContent;

  /// **'没有输出'**
  String get chatNoOutput;

  /// **'部分目录读不了，结果可能不全'**
  String get chatSearchIncomplete;

  /// **'已拒绝这次调用'**
  String get chatToolDeclined;

  /// **'正在执行…'**
  String get chatToolRunning;

  /// **'暂无详情'**
  String get chatNoDetails;

  /// **'{count, plural, other{中间省略 {shown} 行}}'**
  String chatOutputHiddenLines(int count, String shown);

  /// **'中间省略 {count} 字'**
  String chatOutputHiddenChars(String count);

  /// **'{count, plural, other{共 {lines} 行}} · {chars} 字'**
  String chatOutputSummary(int count, String lines, String chars);

  /// **'查看全部'**
  String get chatOutputViewAll;

  /// **'复制全文'**
  String get chatOutputCopyAll;

  /// **'已复制全文'**
  String get chatOutputCopied;

  /// **'跳到末尾'**
  String get chatOutputToEnd;

  /// **'回到开头'**
  String get chatOutputToStart;

  /// **'API Key 无效或已过期'**
  String get chatErrApiKey;

  /// **'凭据不可用或权限不足'**
  String get chatErrForbidden;

  /// **'余额不足'**
  String get chatErrBalance;

  /// **'账号额度已用完'**
  String get chatErrAccountQuota;

  /// **'请求太频繁，稍后再试'**
  String get chatErrRateLimit;

  /// **'对话太长。若 /compact 也失败，请新建对话或换模型'**
  String get chatErrContextLength;

  /// **'模型服务暂时不可用'**
  String get chatErrModelUnavailable;

  /// **'模型响应超时'**
  String get chatErrModelTimeout;

  /// **'没能连上模型服务'**
  String get chatErrModelConnection;

  /// **'工具数量超过了渠道上限。可将 MCP 工具改为「用到时再加载」，或停用闲置工具'**
  String get chatErrTooManyTools;

  /// **'模型没有返回内容'**
  String get chatErrModelEmpty;

  /// **'这个模型需要新版引擎'**
  String get chatErrEngineOutdated;

  /// **'当前模型不可用'**
  String get chatErrModelUnsupported;

  /// **'换模型'**
  String get chatSwitchModel;

  /// **'原附件已失效，请重新添加'**
  String get chatErrAttachmentGone;

  /// **'本轮出错了'**
  String get chatErrTurn;

  /// **'{count} 步'**
  String chatTurnSteps(int count);

  /// **'本轮 {summary}，查看本轮轨迹'**
  String chatTurnFootnoteSemantics(String summary);

  /// **'{count} 次工具调用'**
  String chatTurnToolCalls(int count);

  /// **'{count} 条消息'**
  String chatTurnMessages(int count);

  /// **'{count} 段思考'**
  String chatTurnThoughts(int count);

  /// **'我'**
  String get chatMe;

  /// **'目标，{objective}'**
  String chatGoalSemantics(String objective);

  /// **'目标，{objective}，{state}'**
  String chatGoalStateSemantics(String objective, String state);

  /// **'{content}，{state}'**
  String chatTodoItemSemantics(String content, String state);

  /// **'{kind}：{label}'**
  String chatMentionSemantics(String kind, String label);

  /// **'{name}，{description}'**
  String chatArtifactSemantics(String name, String description);

  /// **'时间线'**
  String get chatTimeline;

  /// **'时间线：{title}，完成 {percent}'**
  String chatTimelineSemantics(String title, String percent);

  /// **'任务'**
  String get chatTimelineTasks;

  /// **'报告'**
  String get chatTimelineReports;

  /// **'还没有任务树'**
  String get chatTimelineEmpty;

  /// **'受阻：{reason}'**
  String chatTimelineBlockedBy(String reason);

  /// **'还不确定的'**
  String get chatTimelineUncertain;

  /// **'需要你做的'**
  String get chatTimelineForYou;

  /// **'已完成'**
  String get chatTimelineDone;

  /// **'进行中'**
  String get chatTimelineActive;

  /// **'待开始'**
  String get chatTimelinePending;

  /// **'受阻'**
  String get chatTimelineBlocked;

  /// **'{minutes} 分钟'**
  String chatTimelineReportMinutes(int minutes);

  /// **'{hours} 小时'**
  String chatTimelineReportHours(int hours);

  /// **'正在做'**
  String get chatTimelineNow;

  /// **'{when}更新'**
  String chatTimelineUpdated(String when);

  /// **'占上一级 {percent}'**
  String chatTimelineShare(String percent);

  /// **'{count} 项任务'**
  String chatTimelineTaskCount(int count);

  /// **'待你处理'**
  String get chatTimelineAsk;

  /// **'已暂停'**
  String get chatTimelinePaused;

  /// **'暂停'**
  String get chatTimelinePause;

  /// **'继续'**
  String get chatTimelineResume;

  /// **'暂停整个计划'**
  String get chatTimelinePausePlan;

  /// **'继续整个计划'**
  String get chatTimelineResumePlan;

  /// **'DSH 会在安全的节点停下，已做的进度都保留'**
  String get chatTimelinePauseHint;

  /// **'DSH 会从停下的地方接着做'**
  String get chatTimelineResumeHint;

  /// **'留言'**
  String get chatTimelineDiscuss;

  /// **'留言存进时间线，DSH 会在安全的节点看并回复'**
  String get chatTimelineDiscussHint;

  /// **'优先级'**
  String get chatTimelinePriority;

  /// **'无'**
  String get chatTimelinePriorityNone;

  /// **'更多操作'**
  String get chatTimelineActions;

  /// **'关于「{title}」'**
  String chatTimelineAbout(String title);

  /// **'想让 DSH 知道什么…'**
  String get chatTimelineNoteHint;

  /// **'发送'**
  String get chatTimelineNoteSend;

  /// **'你'**
  String get chatTimelineYou;

  /// **'已告诉 DSH，它会在安全的节点处理'**
  String get chatTimelineAsked;

  /// **'留言已发给 DSH'**
  String get chatTimelineNoted;

  /// **'已存进时间线，但没能告诉 DSH，稍后可以再说一次'**
  String get chatTimelineSavedOnly;

  /// **'这台主机不能在手机上改时间线'**
  String get chatTimelineUnavailable;

  /// **'没改成，请重试'**
  String get chatTimelineEditFailed;

  /// **'等 DSH 处理'**
  String get chatTimelineReceiptWaiting;

  /// **'发送中'**
  String get chatTimelineReceiptSending;

  /// **'可能没送达'**
  String get chatTimelineReceiptUnknown;

  /// **'已处理'**
  String get chatTimelineOutcomeApplied;

  /// **'已完成'**
  String get chatTimelineOutcomeCompleted;

  /// **'已回复'**
  String get chatTimelineOutcomeAnswered;

  /// **'没法处理'**
  String get chatTimelineOutcomeUnavailable;

  /// **'已被新请求替代'**
  String get chatTimelineOutcomeSuperseded;

  /// **'工作控制'**
  String get chatTimelineMsgControls;

  /// **'讨论'**
  String get chatTimelineMsgNotes;

  /// **'任务'**
  String get chatTimelineMsgTask;

  /// **'计划'**
  String get chatTimelineMsgPlan;

  /// **'最近进展'**
  String get chatTimelineMsgLatest;

  /// **'详情'**
  String get chatTimelineMsgDetails;

  /// **'回复引用'**
  String get chatTimelineMsgReference;

  /// **'请在安全节点暂停此范围内进行中或待开始的任务，并记录原因。保留已保存的进度和现有阻塞状态。如果还有用户要求的其他工作，请继续处理，否则结束本轮。'**
  String get chatTimelineMsgPause;

  /// **'继续所选范围内的任务，保留进度。先检查阻塞依赖，再将可执行叶任务设为进行中。'**
  String get chatTimelineMsgResume;

  /// **'记录任务状态的变化，再使用回复引用通过 timeline_reply 说明结果或阻碍。'**
  String get chatTimelineMsgControlReply;

  /// **'请在安全节点处理用户留言，使用回复引用通过 timeline_reply 保存结果，然后继续当前工作。'**
  String get chatTimelineMsgNoteRequest;

  /// **'用户留言'**
  String get chatTimelineMsgUserNote;

  /// **'时间脉络'**
  String get chatTimelineChronicle;

  /// **'全部'**
  String get chatTimelineChronicleAll;

  /// **'周期报告'**
  String get chatTimelineChronicleReports;

  /// **'任务演进'**
  String get chatTimelineChronicleMilestones;

  /// **'讨论'**
  String get chatTimelineChronicleDiscussions;

  /// **'这里还没有记录'**
  String get chatTimelineChronicleEmpty;

  /// **'{count} 次调用'**
  String chatTimelineCalls(int count);

  /// **'推进 {count} 项任务'**
  String chatTimelineMoved(int count);

  /// **'休止 {span}'**
  String chatTimelineHiatus(String span);

  /// **'展开其余 {count} 项'**
  String chatTimelineShowMore(int count);

  /// **'收起'**
  String get chatTimelineShowLess;

  /// **'展开全文'**
  String get chatTimelineReadMore;

  /// **'下级汇总'**
  String get chatTimelineChildReports;

  /// **'查看下级汇总（{levels}）'**
  String chatTimelineInspectRollup(String levels);

  /// **'等 DSH 回复'**
  String get chatTimelineAwaitingReply;

  /// **'详情'**
  String get chatTimelineOpenDetails;

  /// **'演进记录'**
  String get chatTimelineHistory;

  /// **'相关报告'**
  String get chatTimelineRelatedReports;

  /// **'子任务'**
  String get chatTimelineSubtasks;

  /// **'说明'**
  String get chatTimelineDescription;

  /// **'详细记录'**
  String get chatTimelineDetailsText;

  /// **'最新备注'**
  String get chatTimelineLatestNote;

  /// **'完成量'**
  String get chatTimelineUnits;

  /// **'权重'**
  String get chatTimelineWeight;

  /// **'执行方式'**
  String get chatTimelineMode;

  /// **'依次进行'**
  String get chatTimelineSerial;

  /// **'同时进行'**
  String get chatTimelineParallel;

  /// **'创建于'**
  String get chatTimelineCreated;

  /// **'更新于'**
  String get chatTimelineLastUpdate;

  /// **'活跃时段'**
  String get chatTimelineActiveWindow;

  /// **'覆盖时段'**
  String get chatTimelineCoverage;

  /// **'工作时长'**
  String get chatTimelineWorked;

  /// **'工作 {span}'**
  String chatTimelineWorkedFor(String span);

  /// **'工具调用'**
  String get chatTimelineToolCalls;

  /// **'周期'**
  String get chatTimelineCadence;

  /// **'进展'**
  String get chatTimelineProgressLines;

  /// **'这段时间推进的任务'**
  String get chatTimelineWindowTasks;

  /// **'全部 {count} 条讨论'**
  String chatTimelineAllNotes(int count);

  /// **'最近一份报告没写成：{error}'**
  String chatTimelineReportError(String error);

  /// **'这一项已不在时间线里'**
  String get chatTimelineGone;

  /// **'当时叫「{title}」'**
  String chatTimelineRenamed(String title);

  /// **'报告'**
  String get chatTimelineMsgReport;

  /// **'进度'**
  String get chatTimelineMsgProgress;

  /// **'待定事项'**
  String get chatTimelineMsgUncertain;

  /// **'你可以做的事'**
  String get chatTimelineMsgUserActions;

  /// **'{days} 天 {hours} 小时'**
  String chatTimelineSpanDays(int days, int hours);

  /// **'{days} 天'**
  String chatTimelineSpanDaysOnly(int days);

  /// **'正在重试…'**
  String get chatRetrying;

  /// **'正在继续…'**
  String get chatContinuing;

  /// **'网页'**
  String get chatHtmlPage;

  /// **'网页「{title}」运行出错：\n{errors}\n请修复后重新给出完整的 HTML。'**
  String chatHtmlFixMessage(String title, String errors);

  /// **'粘贴图片'**
  String get chatPasteImage;

  /// **'框选重点'**
  String get chatMarkRegion;

  /// **'拖动角点或边线调整红框。发送时保留整张图。'**
  String get chatMarkRegionHint;

  /// **'跳到上一条提问'**
  String get chatPreviousPrompt;

  /// **'模型只返回了不完整的工具调用标记。可以重新生成回复。'**
  String get chatIncompleteToolCall;

  /// **'长消息折叠'**
  String get chatFoldLongMessages;

  /// **'折叠较长的提问和已完成的回答，点按可展开全文。'**
  String get chatFoldLongMessagesHint;

  /// **'首次操作某个应用时，可能需要在电脑端的 DSH 中确认。'**
  String get chatComputerConsentHint;

  /// **'沙箱不可用，命令未执行'**
  String get chatSandboxUnavailable;

  /// **'当前文件策略要求在沙箱中运行命令。此主机无法创建沙箱，审批也无法替代隔离。可以让助手改用文件工具，或换到支持沙箱的主机。'**
  String get chatSandboxUnavailableHint;

  /// **'重拍'**
  String get chatPhotoRetake;

  /// **'顺时针旋转 90°'**
  String get chatPhotoRotate;

  /// **'自由'**
  String get chatCropFree;

  /// **'使用原图'**
  String get chatPhotoUseOriginal;

  /// **'疑似混入上下文，查看原文'**
  String get chatContextExcerpt;

  /// **'手动展开思考时翻译'**
  String get chatTranslateOnExpand;

  /// **'在原生对话中，手动展开的思考会发给当前主机配置的翻译服务。自动展开时不发送。'**
  String get chatTranslateOnExpandHint;

  /// **'始终显示消息时间'**
  String get chatShowMessageTimes;

  /// **'在提问和已完成的回答下方显示时间。关闭时点按消息即可查看。'**
  String get chatShowMessageTimesHint;

  /// **'带当前上下文另开对话'**
  String get chatBranchCurrent;

  /// **'只复制已保存的记录，不含正在输出的文字。新对话会出现在列表里，原对话继续运行。'**
  String get chatBranchCurrentHint;

  /// **'已另开对话，发送前请检查是否带入了排队消息'**
  String get chatBranchQueueCheck;

  /// **'仍可补答'**
  String get chatQuestionContinued;

  /// **'这个问题已结束'**
  String get chatQuestionNoLongerPending;

  /// **'填入输入框'**
  String get chatInsertInDraft;

  /// **'请求太大，请缩短内容或减少附件后重试'**
  String get chatErrRequestTooLarge;

  /// **'审批不可用'**
  String get chatToolApprovalUnavailable;

  /// **'未获批准'**
  String get chatToolNotApproved;

  /// **'子对话无法请求审批。如仍需要这项操作，请回到主对话重新发起。'**
  String get chatSubagentApprovalHint;

  /// **'服务商拒绝了消息格式。可换模型，或用新对话检查是否与历史消息有关'**
  String get chatErrInvalidMessages;

  /// **'无法解析模型服务的域名，请检查服务地址和 DNS'**
  String get chatErrModelDns;

  /// **'模型服务拒绝连接，请检查服务地址和端口'**
  String get chatErrModelRefused;

  /// **'当前主机的网络无法到达模型服务'**
  String get chatErrModelRoute;

  /// **'与模型服务的连接中断了'**
  String get chatErrModelDisconnected;

  /// **'无法验证模型服务的证书，请检查域名和主机时间'**
  String get chatErrModelCertificate;

  /// **'先检查命令、工作目录和执行权限。若换到已有目录后所有命令仍无法启动，可等任务结束，停止本机引擎，在「诊断」的开发者选项里关闭 tawcroot，再启动引擎对比。'**
  String get chatTawcCommandStartHint;

  /// **'主机无法启动代码沙箱，run_code 未执行。可在新对话中选用支持直接调用工具的预设，或换到支持代码沙箱的主机。'**
  String get chatCodeSandboxHint;

  /// **'手机查询'**
  String get chatPhoneQueries;

  /// **'回复结束后回到开头'**
  String get chatJumpToReplyStart;

  /// **'在列表底部跟随生成时，完成后定位到本轮第一条可见回复。已上滑阅读时保留当前位置。'**
  String get chatJumpToReplyStartHint;

  /// **'自动翻译新回复'**
  String get chatTranslateNewReplies;

  /// **'将后续回复正文发给主机配置的翻译服务，离开此对话后关闭。'**
  String get chatTranslateNewRepliesHint;

  /// **'停止自动翻译'**
  String get chatTranslateNewRepliesOff;

  /// **'另存为…'**
  String get chatSaveAs;

  /// **'只看图片、音频和视频'**
  String get chatMediaOnly;

  /// **'查看压缩摘要'**
  String get chatCommandViewSummary;

  /// **'唤醒会话查看图片'**
  String get agentWakeForImages;

  /// **'取消'**
  String get commonCancel;

  /// **'重试'**
  String get commonRetry;

  /// **'关闭'**
  String get commonClose;

  /// **'已复制'**
  String get commonCopied;

  /// **'保存'**
  String get commonSave;

  /// **'设置'**
  String get commonSettings;

  /// **'返回'**
  String get commonBack;

  /// **'复制'**
  String get commonCopy;

  /// **'完成'**
  String get commonDone;

  /// **'删除'**
  String get commonDelete;

  /// **'安装'**
  String get commonInstall;

  /// **'分享'**
  String get commonShare;

  /// **'添加'**
  String get commonAdd;

  /// **'编辑'**
  String get commonEdit;

  /// **'清除'**
  String get commonClear;

  /// **'收起'**
  String get commonCollapse;

  /// **'启用'**
  String get commonEnable;

  /// **'打开'**
  String get commonOpen;

  /// **'详情'**
  String get commonDetails;

  /// **'更多'**
  String get commonMore;

  /// **'创建'**
  String get commonCreate;

  /// **'发送'**
  String get commonSend;

  /// **'停止'**
  String get commonStop;

  /// **'粘贴'**
  String get commonPaste;

  /// **'隐藏'**
  String get commonHide;

  /// **'稍后'**
  String get commonLater;

  /// **'确认'**
  String get commonConfirm;

  /// **'重命名'**
  String get commonRename;

  /// **'继续'**
  String get commonContinue;

  /// **'未设置'**
  String get commonNotSet;

  /// **'默认'**
  String get commonDefault;

  /// **'已保存'**
  String get commonSaved;

  /// **'没能保存'**
  String get commonSaveFailed;

  /// **'没能保存，请重试'**
  String get commonSaveFailedRetry;

  /// **'没能完成，再试一次'**
  String get commonFailedTryAgain;

  /// **'没能连上引擎'**
  String get commonEngineUnreachable;

  /// **'存储空间不足'**
  String get commonStorageFull;

  /// **'连接失败'**
  String get commonConnectionFailed;

  /// **'复制链接'**
  String get commonCopyLink;

  /// **'用其他应用打开'**
  String get commonOpenWith;

  /// **'在网页版打开'**
  String get commonOpenInWeb;

  /// **'未命名对话'**
  String get commonUntitledChat;

  /// **'新对话'**
  String get commonNewChat;

  /// **'昨天'**
  String get commonYesterday;

  /// **'已登录'**
  String get commonSignedIn;

  /// **'登录'**
  String get commonSignIn;

  /// **'退出登录'**
  String get commonSignOut;

  /// **'本机'**
  String get commonThisPhone;

  /// **'网页版'**
  String get commonWeb;

  /// **'跟随系统'**
  String get commonFollowSystem;

  /// **'浅色'**
  String get commonLight;

  /// **'深色'**
  String get commonDark;

  /// **'进行中'**
  String get commonInProgress;

  /// **'已完成'**
  String get commonCompleted;

  /// **'已停止'**
  String get commonStopped;

  /// **'已取消'**
  String get commonCancelled;

  /// **'运行中'**
  String get commonRunning;

  /// **'已暂停'**
  String get commonPaused;

  /// **'已拒绝'**
  String get commonDeclined;

  /// **'失败'**
  String get commonFailed;

  /// **'正在停止'**
  String get commonStopping;

  /// **'等你确认'**
  String get commonWaitingApproval;

  /// **'等你回答'**
  String get commonWaitingAnswer;

  /// **'未连接'**
  String get commonNotConnected;

  /// **'已安装'**
  String get commonInstalled;

  /// **'名称'**
  String get commonName;

  /// **'状态'**
  String get commonStatus;

  /// **'版本'**
  String get commonVersion;

  /// **'其他'**
  String get commonOther;

  /// **'置顶'**
  String get commonPin;

  /// **'回复'**
  String get commonReply;

  /// **'更新'**
  String get commonUpdate;

  /// **'查看日志'**
  String get commonViewLogs;

  /// **'{count} 项'**
  String commonItemCount(int count);

  /// **'{month}月{day}日'**
  String commonMonthDay(String month, int day);

  /// **'暂不可用'**
  String get remoteUnavailable;

  /// **'另一个手机连接接手了这个会话，请回到当前伙伴会话再试。'**
  String get companionPhoneConnectionReplaced;

  /// **'消息未发送。请复制草稿后重新打开伙伴小屋。'**
  String get companionRoomReplaced;

  /// **'主机找不到当前伙伴会话（或预设已变），请重新打开伙伴小屋。'**
  String get companionPhoneSessionUnavailable;

  /// **'这一轮没接上手机工具，请重进当前伙伴会话再试。'**
  String get companionPhoneToolsConflict;

  /// **'主机上的模型选变了，确认一下当前会话再发吧。'**
  String get companionHostSelectionChanged;

  /// **'还没连上本机引擎，检查一下它在不在跑。'**
  String get companionLocalDisconnected;

  /// **'本机引擎暂时打不开伙伴会话，请检查引擎和伙伴预设。'**
  String get companionLocalUnavailable;

  /// **'本机引擎用不了她之前选的模型，去检查一下模型设置。'**
  String get companionLocalModelUnavailable;

  /// **'主机没收到这句，这一轮先用轻量模式接上了。'**
  String get companionContinuedOnPhone;

  /// **'手机上的记录'**
  String get companionLogOnDevice;

  /// **'正在用 {tool}'**
  String companionSessionUsingTool(String tool);

  /// **'伙伴小屋'**
  String get companionTitle;

  /// **'和她待一会儿'**
  String get companionEntrySubtitle;

  /// **'她'**
  String get companionDefaultName;

  /// **'和{name}说点什么'**
  String companionInputHint(String name);

  /// **'更多'**
  String get companionMenu;

  /// **'语音'**
  String get companionVoice;

  /// **'系统数字助理'**
  String get companionSystemAssistant;

  /// **'选择默认数字助理'**
  String get companionAssistantChoose;

  /// **'在系统设置里把「DSH Go 小屋伙伴」设为默认助理，就能用手势或按键随时叫她。'**
  String get companionAssistantChooseHint;

  /// **'她已经是默认助理了，点这里可以换回别的。'**
  String get companionAssistantSelected;

  /// **'打不开助理选择页，去系统设置搜「默认数字助理」就能改。'**
  String get companionAssistantSettingsMissing;

  /// **'带上唤起时的页面文字'**
  String get companionAssistantSharePage;

  /// **'只带上系统允许读取的页面文字一起发给模型，发送前随时可删。'**
  String get companionAssistantSharePageHint;

  /// **'已附当前页面文字'**
  String get companionAssistantPageAttached;

  /// **'允许读取日历'**
  String get companionAssistantCalendarAccess;

  /// **'允许她和手机工具查看可见日程，查询结果会发给当前模型。'**
  String get companionAssistantCalendarHint;

  /// **'已允许读取日程，点此去系统权限里随时撤回。'**
  String get companionAssistantCalendarAllowed;

  /// **'打开系统应用权限'**
  String get companionAssistantAppPermissions;

  /// **'让她停下'**
  String get companionStop;

  /// **'发送'**
  String get companionSend;

  /// **'现在连不上引擎，等一下再和我说吧。'**
  String get companionNotConnected;

  /// **'还不能确认主机是否收到这句话，请先查看对话再决定是否重试。'**
  String get companionSendUnconfirmed;

  /// **'这句话没送出去，要不要再说一次？'**
  String get companionSendFailed;

  /// **'刚才那件事我可能已经动手了，怕做两遍。你先在「交代的事」里看一眼，再告诉我要不要接着来？'**
  String get companionAgentRetryClosed;

  /// **'手机上的事做到一半断了，我怕重复操作就先停在这儿。你看一眼手机现在的样子，要接着来就再跟我说一声。'**
  String get companionPhoneRunStopped;

  /// **'聊天记录'**
  String get companionLogTitle;

  /// **'这台主机版本太旧，传不过去她的设定和记忆，只能发你说的话。升级主机或切轻量模式就好。'**
  String get companionContextUnsupported;

  /// **'还没有说过话。'**
  String get companionLogEmpty;

  /// **'你'**
  String get companionLogYou;

  /// **'在主对话里看'**
  String get companionLogOpenChat;

  /// **'从主对话发消息不会同步小屋设定，也不会附上手机记忆。主机重启后，伙伴可能会使用默认设定。要沿用小屋的设定和记忆，请在小屋里发消息。'**
  String get companionLogOpenChatHint;

  /// **'加载更早的记录'**
  String get companionLogOlder;

  /// **'{count} 步'**
  String companionLogSteps(int count);

  /// **'全部'**
  String get companionLogFilterAll;

  /// **'图片和文件'**
  String get companionLogFilterMedia;

  /// **'她看屏说的'**
  String get companionLogFilterScreen;

  /// **'搜索聊天记录'**
  String get companionLogSearch;

  /// **'回到最新'**
  String get companionLogLatest;

  /// **'思考与工具'**
  String get companionLogProcess;

  /// **'想跟你说说我今天'**
  String get companionStarterDay;

  /// **'帮我理一理今天要做的事'**
  String get companionStarterPlan;

  /// **'随便讲点什么给我听'**
  String get companionStarterTale;

  /// **'没有找到相关的记录。'**
  String get companionLogNoMatch;

  /// **'看屏'**
  String get companionLogScreenTag;

  /// **'展开聊天记录'**
  String get companionLogExpand;

  /// **'回到小屋'**
  String get companionLogCollapse;

  /// **'半屏看记录'**
  String get companionLogHalf;

  /// **'拖动挪她，双指缩放'**
  String get companionOrbFrameHint;

  /// **'复位'**
  String get companionOrbFrameReset;

  /// **'完成'**
  String get companionOrbFrameDone;

  /// **'查看聊天记录'**
  String get companionMenuHistory;

  /// **'新对话'**
  String get companionMenuRestart;

  /// **'开始一段新对话'**
  String get companionMenuRestartHint;

  /// **'当前对话会归档到主机，记忆会保留。可在「绑定已有会话」中查找旧对话。'**
  String get companionMenuRestartConfirm;

  /// **'移除素材'**
  String get companionMenuRemovePack;

  /// **'只删这台手机上的角色素材，聊天记录完好。下次进来重新导入就行。'**
  String get companionMenuRemoveConfirm;

  /// **'作者：{name}'**
  String companionCreditAuthor(String name);

  /// **'把她接回家'**
  String get companionSetupTitle;

  /// **'角色素材不占安装包体积，选个素材包（zip）导入就能见她啦。'**
  String get companionSetupBody;

  /// **'导入素材包'**
  String get companionSetupImport;

  /// **'她没能出来'**
  String get companionFailedTitle;

  /// **'角色加载失败（{reason}），试试重新导入素材包。'**
  String companionFailedBody(String reason);

  /// **'她刚才没加载出来。先重试，还不行再重新导入素材包。'**
  String get companionFailedBodyPlain;

  /// **'文件打不开，可能损坏了或不是素材包。'**
  String get companionPackBroken;

  /// **'素材包里的运行库和当前 App 版本不兼容。'**
  String get companionPackRuntimeMismatch;

  /// **'这只是角色包，手机还没装运行库，先导一个完整素材包吧。'**
  String get companionPackNoRuntime;

  /// **'包里没找到 Live2D 模型（.model3.json），请把整个模型文件夹打成 zip 再导入。'**
  String get companionPackNoModel;

  /// **'包里含不安全的文件或路径，已取消导入。'**
  String get companionPackUnsafe;

  /// **'素材包太大了。'**
  String get companionPackTooLarge;

  /// **'写入失败，看看手机存储空间够不够。'**
  String get companionPackStorage;

  /// **'你好呀，我是{name}。以后就住在这里了，请多指教。'**
  String companionGreetFirst(String name);

  /// **'早呀，今天也要好好吃早饭。'**
  String get companionGreetMorning;

  /// **'中午啦，吃过饭了吗？'**
  String get companionGreetNoon;

  /// **'下午好，我刚才在发呆。'**
  String get companionGreetAfternoon;

  /// **'晚上好，今天过得怎么样？'**
  String get companionGreetEvening;

  /// **'这么晚还没睡呀？'**
  String get companionGreetLate;

  /// **'好久不见，我还以为你把我忘啦。'**
  String get companionGreetLong;

  /// **'嗯？又回来啦。'**
  String get companionGreetBack;

  /// **'刚才听见你在关于页敲了十下门……找到藏起来的船票啦？'**
  String get companionGreetEasterEgg;

  /// **'哇，看到你给 DSH Go 点亮的那颗星星啦！有你在前面打光，深海一点都不黑了。'**
  String get companionGreetStargazer;

  /// **'好消息呀！你的工坊作品已经收获 {total} 个喜欢啦，大家都挺喜欢的呢。'**
  String companionGreetWorkshopLikes(int total);

  /// **'好消息呀！你的「{title}」已经收获 {total} 个喜欢啦，大家都挺喜欢的呢。'**
  String companionGreetWorkshopLikesWork(String title, int total);

  /// **'哇，你的工坊作品已经被大家装了 {total} 次啦，真厉害！'**
  String companionGreetWorkshopDownloads(int total);

  /// **'哇，你的「{title}」已经被大家装了 {total} 次啦，真厉害！'**
  String companionGreetWorkshopDownloadsWork(String title, int total);

  /// **'嗯……我没睡着，就是眯了一下。'**
  String get companionWake;

  /// **'嘿嘿……再摸一会儿也可以。'**
  String get companionPat1;

  /// **'唔，好舒服。'**
  String get companionPat2;

  /// **'头发要被你弄乱啦。'**
  String get companionPat3;

  /// **'怎么啦？'**
  String get companionTapHead1;

  /// **'嗯？'**
  String get companionTapHead2;

  /// **'别戳脸啦。'**
  String get companionTapFace1;

  /// **'哇，手好凉。'**
  String get companionTapFace2;

  /// **'我脸上有东西吗？'**
  String get companionTapFace3;

  /// **'哎，吓我一跳。'**
  String get companionTapBody1;

  /// **'干嘛呀？'**
  String get companionTapBody2;

  /// **'围裙刚洗过的！'**
  String get companionTapBody3;

  /// **'尾巴不可以随便碰！'**
  String get companionTapTail1;

  /// **'呀，好痒。'**
  String get companionTapTail2;

  /// **'这可是很重要的尾巴。'**
  String get companionTapTail3;

  /// **'地上有什么吗？'**
  String get companionTapLegs1;

  /// **'你在看哪里呀。'**
  String get companionTapLegs2;

  /// **'别闹了，头都晕了。'**
  String get companionTease1;

  /// **'再戳就不理你了！'**
  String get companionTease2;

  /// **'你是不是很闲？'**
  String get companionTease3;

  /// **'哇啊，别摇啦！'**
  String get companionShake1;

  /// **'头好晕……水都晃起来了。'**
  String get companionShake2;

  /// **'再摇我要吐泡泡了！'**
  String get companionShake3;

  /// **'头好晕……世界在转。'**
  String get companionShakeDizzy;

  /// **'在发呆'**
  String get companionStatusIdle;

  /// **'在听你说'**
  String get companionStatusListening;

  /// **'在想'**
  String get companionStatusThinking;

  /// **'在说话'**
  String get companionStatusSpeaking;

  /// **'睡着了'**
  String get companionStatusSleeping;

  /// **'不在'**
  String get companionStatusAway;

  /// **'在听…'**
  String get companionListening;

  /// **'摸摸她的头试试'**
  String get companionTouchHint;

  /// **'她正在游过来…'**
  String get companionArriving;

  /// **'素材只存在这台手机上，聊天走当前主机。'**
  String get companionPrivacyLine;

  /// **'她记得的事'**
  String get companionMemoryTitle;

  /// **'卡片'**
  String get companionMemoryCard;

  /// **'人物档案'**
  String get companionMemoryPerson;

  /// **'日记'**
  String get companionMemoryDiary;

  /// **'她对你的印象'**
  String get companionMemoryImpression;

  /// **'记忆检索'**
  String get companionMemorySearchTitle;

  /// **'下载约 24 MB 的本地模型，直接在手机上搜相近的记忆。'**
  String get companionMemorySearchDescription;

  /// **'下载模型'**
  String get companionMemorySearchDownload;

  /// **'本地模型已就绪'**
  String get companionMemorySearchReady;

  /// **'正在下载…'**
  String get companionMemorySearchDownloading;

  /// **'本地模型没准备好，重试下载看看。'**
  String get companionMemorySearchFailed;

  /// **'此设备暂不支持本地记忆检索。'**
  String get companionMemorySearchUnavailable;

  /// **'保存在{host}'**
  String companionMemoryScope(String host);

  /// **'添加'**
  String get companionMemoryAdd;

  /// **'更新现况'**
  String get companionMemoryEdit;

  /// **'保存'**
  String get companionMemorySave;

  /// **'比如：我喜欢无糖的茶，不喝咖啡'**
  String get companionMemoryHint;

  /// **'忘掉'**
  String get companionMemoryForget;

  /// **'让她忘掉这件事？'**
  String get companionMemoryForgetTitle;

  /// **'还没有记下什么'**
  String get companionMemoryEmpty;

  /// **'聊过的事，她会慢慢记住。'**
  String get companionMemoryEmptyHint;

  /// **'这台主机还不能保存她的记忆'**
  String get companionMemoryUnsupported;

  /// **'没读到'**
  String get companionMemoryLoadFailed;

  /// **'重试'**
  String get companionMemoryRetry;

  /// **'刚才另一处改过了，已经刷新'**
  String get companionMemoryConflict;

  /// **'记满了，先删掉一些吧'**
  String get companionMemoryFull;

  /// **'没保存上，再试一次吧'**
  String get companionMemorySaveFailed;

  /// **'在吃点心'**
  String get companionStatusSnacking;

  /// **'在玩泡泡'**
  String get companionStatusPlaying;

  /// **'在软垫上歇着'**
  String get companionStatusResting;

  /// **'啊呜——好吃！'**
  String get companionSnack1;

  /// **'是海苔味的，谢谢你。'**
  String get companionSnack2;

  /// **'嗯……我还能再吃一块吗？'**
  String get companionSnack3;

  /// **'嘿，接住啦！'**
  String get companionPlay1;

  /// **'泡泡软软的，好好玩。'**
  String get companionPlay2;

  /// **'它又飘回去了。'**
  String get companionPlay3;

  /// **'那我在这儿靠一会儿。'**
  String get companionRest1;

  /// **'你说，我听着呢。'**
  String get companionRest2;

  /// **'点点贝壳、泡泡和软垫，点心还能拖到她嘴边'**
  String get companionTouchHintHome;

  /// **'对话方式'**
  String get companionMenuMode;

  /// **'轻量'**
  String get companionModeLight;

  /// **'只聊天。手机直连模型，不用启动引擎'**
  String get companionModeLightHint;

  /// **'完整'**
  String get companionModeFull;

  /// **'主机上的 DSH 引擎，带工具和手机操控'**
  String get companionModeFullHint;

  /// **'她的模型'**
  String get companionModelTitle;

  /// **'DeepSeek Flash'**
  String get companionModelFlash;

  /// **'快，也省'**
  String get companionModelFlashHint;

  /// **'DeepSeek V4 Pro'**
  String get companionModelPro;

  /// **'更聪明，慢一些、贵一些'**
  String get companionModelProHint;

  /// **'别的模型'**
  String get companionMindOther;

  /// **'填上地址和 Key，接上任意服务'**
  String get companionMindOtherHint;

  /// **'能看图片'**
  String get companionMindImages;

  /// **'打开后，她可以帮你看相册里的照片'**
  String get companionMindImagesHint;

  /// **'通了，可以用。'**
  String get companionMindWorks;

  /// **'没试成：{detail}'**
  String companionMindFailed(String detail);

  /// **'就用它'**
  String get companionMindUse;

  /// **'我还没有能用的模型。在设置里填上 DeepSeek API Key，或者在「她的模型」里换一个，就能和我聊啦。'**
  String get companionLightNoKey;

  /// **'API Key 好像不对，或者已经失效了。'**
  String get companionLightBadKey;

  /// **'那边找不到这个模型，看看模型名和地址对不对。'**
  String get companionLightNoModel;

  /// **'账户里没有余额了，充值后再来找我吧。'**
  String get companionLightNoCredit;

  /// **'连不上模型那边，看看网络和地址对不对。'**
  String get companionLightUnreachable;

  /// **'那边有点忙，等一下再和我说吧。'**
  String get companionLightBusy;

  /// **'现在连不上电脑那边。你可以检查连接，或在「对话方式」里换成轻量模式。'**
  String get companionNotConnectedTryLight;

  /// **'电脑那边还没选好模型。选好后我们再聊，或在「对话方式」里换成轻量模式。'**
  String get companionHostModelUnavailable;

  /// **'主机未能启用伙伴预设 dsh-go-companion-full。请检查主机上的伙伴插件，或改用轻量模式。'**
  String get companionHostPresetUnavailable;

  /// **'电脑那边暂时接不了这次对话。检查连接和更新后再试，或在「对话方式」里换成轻量模式。'**
  String get companionHostUnavailable;

  /// **'记忆和旧对话会保留在本机。可在「聊天记录」中按新对话分隔线回看。'**
  String get companionMenuRestartLightConfirm;

  /// **'要不要陪我在软垫上歇一会儿？'**
  String get companionInviteRest;

  /// **'好呀'**
  String get companionInviteAccept;

  /// **'等会儿'**
  String get companionInviteDecline;

  /// **'嘿嘿，就歇一小会儿。'**
  String get companionInviteYes1;

  /// **'那我先躺好啦，你也放松点。'**
  String get companionInviteYes2;

  /// **'她多主动'**
  String get companionMenuPace;

  /// **'她只在你安静陪着时偶尔开口（邀你歇歇或聊别的对话）。深夜不打扰，每次进门最多邀一次。'**
  String get companionPaceHint;

  /// **'安静'**
  String get companionPaceQuiet;

  /// **'不主动开口，你找她时才说话'**
  String get companionPaceQuietHint;

  /// **'偶尔'**
  String get companionPaceRare;

  /// **'一天最多 2 次，至少隔 6 小时'**
  String get companionPaceRareHint;

  /// **'常常'**
  String get companionPaceOften;

  /// **'一天最多 6 次，至少隔 2 小时'**
  String get companionPaceOftenHint;

  /// **'话多'**
  String get companionPaceChatty;

  /// **'一天最多 12 次，至少隔半小时'**
  String get companionPaceChattyHint;

  /// **'接她回家'**
  String get companionSetupBundled;

  /// **'她已经打包在 App 里了，点一下就到，素材只解压到本机。也支持导入其他素材包或 Live2D 模型 zip。'**
  String get companionSetupBodyBundled;

  /// **'导入别的素材包'**
  String get companionSetupImportOther;

  /// **'只删本机解压的角色素材，聊天记录都在。随时可以再把她接回来。'**
  String get companionMenuRemoveConfirmBundled;

  /// **'唔……抱抱。'**
  String get companionHug1;

  /// **'被你这样抱着，好安心。'**
  String get companionHug2;

  /// **'再抱一会儿，就一会儿。'**
  String get companionHug3;

  /// **'你们的关系'**
  String get companionBondTitle;

  /// **'初识'**
  String get companionBond0;

  /// **'熟悉'**
  String get companionBond1;

  /// **'朋友'**
  String get companionBond2;

  /// **'亲近'**
  String get companionBond3;

  /// **'很亲'**
  String get companionBond4;

  /// **'离不开'**
  String get companionBond5;

  /// **'好像……没那么紧张了。'**
  String get companionCloser1;

  /// **'和你待着，越来越自在了。'**
  String get companionCloser2;

  /// **'以后也要常来哦，我会想你的。'**
  String get companionCloser3;

  /// **'你在的时候，连安静待着都很开心。'**
  String get companionCloser4;

  /// **'不知不觉，已经很习惯有你在了。'**
  String get companionCloser5;

  /// **'最喜欢被你摸头了。'**
  String get companionPatClose;

  /// **'抱紧一点也没关系哦。'**
  String get companionHugClose;

  /// **'你那边的任务跑完啦。'**
  String get companionTaskDoneUntitled;

  /// **'你那边的任务好像出错了，要去看看吗？'**
  String get companionTaskFailedUntitled;

  /// **'去看看'**
  String get companionTaskOpen;

  /// **'她会提起什么'**
  String get companionMenuSignals;

  /// **'她一直在'**
  String get companionAlwaysOn;

  /// **'离开小屋她也在通知栏陪着你，可以直接回她一句。'**
  String get companionAlwaysOnHint;

  /// **'通知被关了，打开后才能在通知栏里回她'**
  String get companionAlwaysOnNoNotify;

  /// **'这次没能留下来，再开一次试试'**
  String get companionAlwaysOnFailed;

  /// **'这些悄悄话只在小屋里说，不发给模型。频率跟「她多主动」共用配额，深夜不说话，选「安静」则闭麦。'**
  String get companionSignalsHint;

  /// **'留意别的对话'**
  String get companionSignalState;

  /// **'这台主机上别的对话跑完或出错时，她心里有数'**
  String get companionSignalStateHint;

  /// **'提一句'**
  String get companionSignalSpeech;

  /// **'挑你安静的时候说一句'**
  String get companionSignalSpeechHint;

  /// **'用声音说出来'**
  String get companionSignalVoice;

  /// **'她的声音开着时，把这句读出来'**
  String get companionSignalVoiceHint;

  /// **'深夜提醒你休息'**
  String get companionSignalNight;

  /// **'深夜在小屋里待了一阵，她轻轻提醒一次'**
  String get companionSignalNightHint;

  /// **'这么晚了还陪着我……要不要早点歇一会儿？'**
  String get companionSignalLateUse;

  /// **'完整模式里自动想起记忆'**
  String get companionRecallTitle;

  /// **'打开时换一段新对话；改动她记得的事会自动关掉'**
  String get companionRecallHint;

  /// **'开启后，完整模式每次回复都会带上她确认的记忆（最多 12 条），并开启一段新对话（旧对话保留在列表里）。改动记忆后会自动关闭，届时可重开。'**
  String get companionRecallConfirm;

  /// **'打开'**
  String get companionRecallTurnOn;

  /// **'好，从这段新对话起，我会想着你让我记住的事。'**
  String get companionRecallOn;

  /// **'另一个对话正在用自动想起记忆，先在那边关掉再来'**
  String get companionRecallBusy;

  /// **'这台主机现在开不了自动想起记忆'**
  String get companionRecallUnsupported;

  /// **'自动想起记忆没打开，再试一次吧'**
  String get companionRecallFailed;

  /// **'自动想起记忆关了，下一句会开始一段新对话'**
  String get companionRecallOff;

  /// **'自动想起记忆没关掉，再试一次吧'**
  String get companionRecallOffFailed;

  /// **'记忆有变动，自动想起已暂停并换了新对话，需要时在菜单里重开就行。'**
  String get companionRecallStopped;

  /// **'她的声音'**
  String get companionMenuVoice;

  /// **'用手机自带的语音读出她说的话'**
  String get companionMenuVoiceHint;

  /// **'你好呀，这是我的声音。喜欢的话就留着吧。'**
  String get companionVoiceHello;

  /// **'手机里还没装中文语音，去系统设置 ›「文字转语音」装一个就能开。'**
  String get companionVoiceUnavailable;

  /// **'在小屋里等你'**
  String get companionWidgetWaiting;

  /// **'让她出声'**
  String get companionVoiceOn;

  /// **'打开时她会先用选好的声音打个招呼。'**
  String get companionVoiceOffHint;

  /// **'关'**
  String get companionVoiceOff;

  /// **'声音来源'**
  String get companionVoiceSource;

  /// **'手机自带'**
  String get companionVoiceSystem;

  /// **'系统的文字转语音，不联网也能用'**
  String get companionVoiceSystemHint;

  /// **'OpenAI 兼容接口'**
  String get companionVoiceOpenai;

  /// **'支持 OpenAI、硅基流动及常见自建服务（GPT-SoVITS、CosyVoice、edge-tts）'**
  String get companionVoiceOpenaiHint;

  /// **'自定义 HTTP'**
  String get companionVoiceCustom;

  /// **'别的接口：自己填请求和返回的格式'**
  String get companionVoiceCustomHint;

  /// **'接口'**
  String get companionVoiceApi;

  /// **'地址'**
  String get companionVoiceBase;

  /// **'填到 /v1 为止，App 会接上 /audio/speech'**
  String get companionVoiceBaseHelper;

  /// **'存在这台手机的安全存储里'**
  String get companionVoiceKeyHelper;

  /// **'模型'**
  String get companionVoiceModel;

  /// **'音色'**
  String get companionVoiceVoice;

  /// **'服务给的音色名，比如 alloy，或你自建服务里的角色名'**
  String get companionVoiceVoiceHelper;

  /// **'请求'**
  String get companionVoiceRequest;

  /// **'请求地址'**
  String get companionVoiceUrl;

  /// **'地址里也可以用 {text}'**
  String get companionVoiceUrlHelper;

  /// **'方法'**
  String get companionVoiceMethod;

  /// **'请求头'**
  String get companionVoiceHeaders;

  /// **'每行一个；会存进安全存储'**
  String get companionVoiceHeadersHelper;

  /// **'请求体'**
  String get companionVoiceBody;

  /// **'{text} 会换成她要说的话'**
  String get companionVoiceBodyHelper;

  /// **'音频字段'**
  String get companionVoiceField;

  /// **'返回 JSON 时填音频字段路径（如 data.audio，支持 base64 或链接）；直接返回音频流则留空'**
  String get companionVoiceFieldHelper;

  /// **'她要说的话会发给你填的这个服务。'**
  String get companionVoicePrivacy;

  /// **'试听'**
  String get companionVoicePreview;

  /// **'正在请求…'**
  String get companionVoicePreviewing;

  /// **'能用，听到了吗？'**
  String get companionVoicePreviewOk;

  /// **'没成功：{reason}'**
  String companionVoicePreviewFailed(String reason);

  /// **'先把上面的地址填好。'**
  String get companionVoiceNotSetUp;

  /// **'外接失败时用系统声音'**
  String get companionVoiceUseSystemFallback;

  /// **'关闭后只跳过失败的那句话，后续仍用外接声音。'**
  String get companionVoiceUseSystemFallbackHint;

  /// **'外接的声音这次没连上，先用了手机自带的声音'**
  String get companionVoiceFallback;

  /// **'你好呀，以后我就住在这里了，请多指教。'**
  String get companionGreetFirstNameless;

  /// **'「{name}」……好，以后我就叫这个名字啦。'**
  String companionRenamed(String name);

  /// **'常用服务'**
  String get companionVoicePreset;

  /// **'小米 MiMo、OpenAI、硅基流动、阿里云百炼、豆包语音。豆包 2.0 和 3.0 分别保存 API Key。'**
  String get companionVoicePresetHint;

  /// **'服务'**
  String get companionVoiceService;

  /// **'在 {site} 申请；存在这台手机的安全存储里'**
  String companionVoiceKeyWhere(String site);

  /// **'点一个，或者直接填服务给的音色 ID'**
  String get companionVoiceVoiceCustomHelper;

  /// **'说话风格'**
  String get companionVoiceStyle;

  /// **'用自然、温柔、带一点俏皮的少女语气说，像在陪朋友聊天。'**
  String get companionVoiceStyleDefault;

  /// **'描述她说话的语气，服务会照着读；留空用默认的温柔少女音'**
  String get companionVoiceStyleHelper;

  /// **'女声'**
  String get companionVoiceFemale;

  /// **'男声'**
  String get companionVoiceMale;

  /// **'预置音色'**
  String get companionClonePreset;

  /// **'克隆声音'**
  String get companionCloneMine;

  /// **'预置音色'**
  String get companionVoicePresetVoice;

  /// **'录音'**
  String get companionCloneRecording;

  /// **'选 5–30 秒单人干声（mp3/wav，≤7 MB），仅限本人或已获授权的声音。她每次开口都会把这段样本发给小米。'**
  String get companionCloneHelper;

  /// **'还没有录音'**
  String get companionCloneNone;

  /// **'已上传 · {detail}'**
  String companionCloneReady(String detail);

  /// **'{n} 秒'**
  String companionCloneSeconds(int n);

  /// **'选一段录音'**
  String get companionClonePick;

  /// **'换一段'**
  String get companionCloneReplace;

  /// **'录音太大了，最大 7 MB。剪短一点再试。'**
  String get companionCloneTooLarge;

  /// **'只支持 mp3 或 wav 格式的录音。'**
  String get companionCloneNotAudio;

  /// **'没能读取这段录音。'**
  String get companionCloneFailed;

  /// **'她的设定'**
  String get companionMenuPersona;

  /// **'名字'**
  String get companionPersonaName;

  /// **'留空用素材包里的名字'**
  String get companionPersonaNameHelper;

  /// **'她怎么叫你'**
  String get companionPersonaCallMe;

  /// **'比如 小周'**
  String get companionPersonaCallMeHint;

  /// **'留空就不特别称呼'**
  String get companionPersonaCallMeHelper;

  /// **'人设'**
  String get companionPersonaText;

  /// **'她是谁、怎么说话'**
  String get companionPersonaTextLabel;

  /// **'性格、身份、口癖和雷区随你写，只有表情动作的标记格式由 App 自动补上。'**
  String get companionPersonaTextHelper;

  /// **'恢复默认'**
  String get companionPersonaReset;

  /// **'轻量模式下一句生效；完整模式会在你下次发消息时告诉她。'**
  String get companionPersonaFooter;

  /// **'动作和表情'**
  String get companionMenuMoves;

  /// **'模型自带的表情和动作：开启的会交给 AI 自由发挥（各最多 24 个，按顺序）。点名字改叫法，点 ▶ 现场试效果。'**
  String get companionMovesHint;

  /// **'这个模型没有自带的表情和动作，她用的是内置的那些。'**
  String get companionMovesNone;

  /// **'改个叫法'**
  String get companionMovesRename;

  /// **'试一下'**
  String get companionMovesTry;

  /// **'这是旧版 Cubism 2 模型（.moc），手机运行库只支持 Cubism 3+ 的 .moc3。用 Cubism Editor 重新导出成 moc3 再导就行。'**
  String get companionPackLegacyModel;

  /// **'模型版本太新（moc v{version}），当前运行库最高支持 v{latest}。用 Cubism Editor 导出成旧一点的版本就行。'**
  String companionFailedMocVersion(String version, String latest);

  /// **'适配这个模型'**
  String get companionMenuAdapt;

  /// **'用你的模型（按次计费）帮她认清转头、眨眼、表情和触摸区。\n\n仅发送模型名、参数/动作/部件名、你的备注和当前适配表，绝不传模型文件和贴图。'**
  String get companionAdaptHint;

  /// **'新模型需要用你的模型适配一次（按次计费，只发参数和动作名，不传模型文件）。之后导入会自动适配，菜单里可关。'**
  String get companionAdaptOffer;

  /// **'适配'**
  String get companionAdaptOfferYes;

  /// **'不用了'**
  String get companionAdaptOfferNo;

  /// **'哪里不对？（可以不填）'**
  String get companionAdaptNote;

  /// **'比如：摸头没反应，开心的时候脸是黑的'**
  String get companionAdaptNoteHint;

  /// **'让 AI 适配'**
  String get companionAdaptRun;

  /// **'撤销适配'**
  String get companionAdaptUndo;

  /// **'导入新模型时自动适配'**
  String get companionAdaptAuto;

  /// **'让我适应一下这个新身体……'**
  String get companionAdaptStart;

  /// **'好啦，这个身体我会用了。'**
  String get companionAdaptDone;

  /// **'好啦，这个身体我会用了。{note}'**
  String companionAdaptDoneNote(String note);

  /// **'好，换回原来的样子了。'**
  String get companionAdaptUndone;

  /// **'要用你的模型帮我适配，先在设置里填上 API Key。'**
  String get companionAdaptNoKey;

  /// **'这次没适应好（{reason}），可以在菜单的「适配这个模型」里再试一次。'**
  String companionAdaptFailed(String reason);

  /// **'模型的回答看不懂'**
  String get companionAdaptUnreadable;

  /// **'模型没找到能用的对应'**
  String get companionAdaptEmpty;

  /// **'网络不通'**
  String get companionAdaptNetwork;

  /// **'旧记忆还没搬完，原来的资料已保留。稍后可以再试。'**
  String get companionMemoryMigrationPending;

  /// **'这次还没整理好，原话已保存在手机上。'**
  String get companionMemoryWaiting;

  /// **'小组件上那句旧话稍后会清掉。'**
  String get companionMemoryWidgetPending;

  /// **'当前通道还不能自动记下新内容。原话已留好，也可以直接改手记。'**
  String get companionMemoryConfiguration;

  /// **'只改文字'**
  String get companionMemoryWording;

  /// **'置顶'**
  String get companionMemoryPin;

  /// **'取消置顶'**
  String get companionMemoryUnpin;

  /// **'这是我的现实情况'**
  String get companionMemoryConfirmReality;

  /// **'我的原话'**
  String get companionMemorySources;

  /// **'修改这句原话'**
  String get companionMemoryEditSource;

  /// **'删除手机原话'**
  String get companionMemoryDeleteSource;

  /// **'只删手机里这句原话和依赖它的记忆，主机旧对话和另存副本不受影响。'**
  String get companionMemoryDeleteSourceHint;

  /// **'这条是手写的，或原来的出处已经找不到了。'**
  String get companionMemoryNoSource;

  /// **'还不能确认所有该删的原话，这次没有删除。'**
  String get companionMemoryCleanupUnknown;

  /// **'原话太长，这一版未自动提取'**
  String get companionMemoryTooLong;

  /// **'这一批没有自动记下来'**
  String get companionMemoryNotExtracted;

  /// **'还没自动整理'**
  String get companionMemoryPending;

  /// **'原话保留'**
  String get companionMemorySourceKept;

  /// **'旧记录，仅保留原文'**
  String get companionMemoryDisplayOnly;

  /// **'计划已取消'**
  String get companionMemoryCancelled;

  /// **'少主动提'**
  String get companionMemoryLess;

  /// **'别主动提'**
  String get companionMemoryNever;

  /// **'以后可以聊'**
  String get companionMemoryNormal;

  /// **'取消这项计划'**
  String get companionMemoryCancelPlan;

  /// **'这件事的选项'**
  String get companionMemoryActions;

  /// **'你说的是哪件事呀？'**
  String get companionMemoryWhich;

  /// **'好，忘掉了。'**
  String get companionMemoryForgotten;

  /// **'嗯，不提了。'**
  String get companionMemoryNeverDone;

  /// **'好，我少说一点。'**
  String get companionMemoryLessDone;

  /// **'好呀，想聊的时候随时聊。'**
  String get companionMemoryNormalDone;

  /// **'好，那就不等着问你了。'**
  String get companionMemoryCancelledDone;

  /// **'啊，是我记岔了。'**
  String get companionMemoryCorrected;

  /// **'手机原话已删；主机旧对话还在，需要的话去对话列表删就行。'**
  String get companionMemoryHostSourceRemaining;

  /// **'主机刚重启过。这句话已留好，再点一次发送就能接着聊。'**
  String get companionMemoryHostRestarted;

  /// **'模型用量'**
  String get companionMemoryUsage;

  /// **'最近请求记录（仅含捕获到的伙伴聊天）。标注「未知」不代表免费；费用按公开费率估算，以账单为准。'**
  String get companionMemoryUsageHint;

  /// **'未知'**
  String get companionMemoryUsageUnknown;

  /// **'记下内容'**
  String get companionMemoryUsageExtract;

  /// **'整理记忆'**
  String get companionMemoryUsageOrganize;

  /// **'聊天'**
  String get companionMemoryUsageChat;

  /// **'等待本次的用量记录'**
  String get companionMemoryUsageWaiting;

  /// **'本次用量范围仍不完整，已知记录已保留'**
  String get companionMemoryUsageIncomplete;

  /// **'未缓存输入'**
  String get companionMemoryUsageInput;

  /// **'缓存读取'**
  String get companionMemoryUsageCacheRead;

  /// **'缓存写入'**
  String get companionMemoryUsageCacheWrite;

  /// **'输出'**
  String get companionMemoryUsageOutput;

  /// **'估算费用'**
  String get companionMemoryUsageCost;

  /// **'本地未发出'**
  String get companionMemoryUsageNotSent;

  /// **'还没有记录到用量'**
  String get companionMemoryUsageEmpty;

  /// **'这台主机版本有点旧，暂时存不下她的记忆，升级主机就好。'**
  String get companionMemoryHostUnsupported;

  /// **'好，那等你定了新时间再说。'**
  String get companionMemoryPostponedDone;

  /// **'交代的事'**
  String get companionTasksTitle;

  /// **'你还没交代我什么事呢。'**
  String get companionTasksEmpty;

  /// **'跟我说一句「明早九点叫我」就好。'**
  String get companionTasksEmptyHint;

  /// **'更早的事'**
  String get companionTasksEarlier;

  /// **'这件事我这儿找不到了。'**
  String get companionTaskMissing;

  /// **'这件事后来又改过了，我按最新的来。'**
  String get companionTaskChanged;

  /// **'改提醒'**
  String get companionReminderEdit;

  /// **'不用提醒了'**
  String get companionReminderCancel;

  /// **'提醒你什么'**
  String get companionReminderText;

  /// **'哪天几点'**
  String get companionReminderWhen;

  /// **'比如 2026-11-21 08:00'**
  String get companionReminderWhenHint;

  /// **'时区'**
  String get companionReminderZone;

  /// **'比如 Asia/Shanghai 或 +08:00'**
  String get companionReminderZoneHint;

  /// **'好，提醒记下了，还没确认设好。'**
  String get companionReminderQueued;

  /// **'设好了，到点我叫你。'**
  String get companionReminderDone;

  /// **'这条提醒我不太确定设上没，你看一眼系统闹钟？'**
  String get companionReminderUnknown;

  /// **'这条提醒没设上，抱歉。'**
  String get companionReminderFailed;

  /// **'好，这条不提醒了。'**
  String get companionReminderCancelled;

  /// **'要提醒你什么呀？'**
  String get companionReminderTextMissing;

  /// **'哪天提醒你？'**
  String get companionReminderDateMissing;

  /// **'那天几点提醒你？'**
  String get companionReminderTimeMissing;

  /// **'按哪个时区算？'**
  String get companionReminderZoneMissing;

  /// **'那天这个钟点会被跳过去（夏令时），换个时间吧。'**
  String get companionReminderGap;

  /// **'那天这个钟点有两次，要哪一次？'**
  String get companionReminderOverlap;

  /// **'第一次'**
  String get companionReminderFirst;

  /// **'第二次'**
  String get companionReminderSecond;

  /// **'设好啦，但系统通知关着，到点叫不到你。去系统设置打开通知就行。'**
  String get companionReminderNotificationsMissing;

  /// **'设好啦，但「提醒」通知通道关着，到点叫不到你，去系统设置打开吧。'**
  String get companionReminderChannelMissing;

  /// **'设好啦，但提醒的通知分组被关了，到点叫不到你，去系统设置打开吧。'**
  String get companionReminderGroupMissing;

  /// **'约好的时间已经过了，我就没再补响。'**
  String get companionReminderTimePassed;

  /// **'这个时间我没弄明白，再告诉我一次哪天、几点、哪个时区？'**
  String get companionReminderInvalidTime;

  /// **'取消的要求已记下，还没确认这条提醒已撤下。'**
  String get companionReminderCancelUnknown;

  /// **'你说的是哪一条？去「交代的事」里点给我看看。'**
  String get companionReminderWhich;

  /// **'告诉我哪天几点就行，比如「明早八点提醒我带证件」。'**
  String get companionReminderSyntax;

  /// **'刚才没记下来，你写的还在，再试一次？'**
  String get companionReminderSaveFailed;

  /// **'去系统设置'**
  String get companionReminderSettings;

  /// **'刷新'**
  String get companionReminderCheck;

  /// **'这条提醒可能已经响过了，我不太确定。'**
  String get companionReminderUnknownNotification;

  /// **'这句我还没法帮你办：{text}'**
  String companionReminderUnhandled(String text);

  /// **'取消{text}的提醒'**
  String companionReminderCancelSource(String text);

  /// **'这条不是在这台手机上设的，我在这儿改不了也撤不了。'**
  String get companionReminderNotHere;

  /// **'现在看不到手机上的提醒，等会儿再看看？'**
  String get companionReminderPlatformUnavailable;

  /// **'之前是设好过的。'**
  String get companionReminderPastRegistration;

  /// **'好，我去查一下，查完放在「交代的事」里。'**
  String get companionLookupAccepted;

  /// **'想查哪家馆、哪一天？告诉我全名和日期吧。'**
  String get companionLookupSyntax;

  /// **'想查哪一天的？给我个具体日期。'**
  String get companionLookupDateMissing;

  /// **'那边是哪个时区？日期和时区一起告诉我吧。'**
  String get companionLookupZoneMissing;

  /// **'你想撤哪个查询？去「交代的事」里点一下。'**
  String get companionLookupWhich;

  /// **'我在查了，稍等。'**
  String get companionLookupQueued;

  /// **'查到了，出处放在下面。'**
  String get companionLookupDone;

  /// **'查到一些，但那天到底怎样还说不准。'**
  String get companionLookupPartial;

  /// **'这次没找到靠得住的说法，没法确定。'**
  String get companionLookupFailed;

  /// **'这次没得到明确结果，我先不重复去查。'**
  String get companionLookupUnknown;

  /// **'好，不查了。'**
  String get companionLookupCancelled;

  /// **'已记下不再查，还没确认原来的查询已停。'**
  String get companionLookupCancelUnknown;

  /// **'现在连不上能查的地方，还没查到结果。'**
  String get companionLookupUnavailable;

  /// **'约好的时间过了，就查到这儿，不再接着查了。'**
  String get companionLookupDeadline;

  /// **'资料太多，我一次读不完，先把出处给你。'**
  String get companionLookupInputLimit;

  /// **'名字有点长，换个简短点、不会认错的叫法？'**
  String get companionLookupQueryLong;

  /// **'资料找到了，但我还没理清楚，先把出处给你。'**
  String get companionLookupAnswerIncomplete;

  /// **'这个不是在这台手机上查的，在这儿我只能给你看看结果。'**
  String get companionLookupNotHere;

  /// **'我看过的地方'**
  String get companionLookupSources;

  /// **'只看了搜索摘要，没点进去细看'**
  String get companionLookupSearchOnly;

  /// **'没有标题'**
  String get companionLookupNoTitle;

  /// **'不用查了'**
  String get companionLookupCancel;

  /// **'刚才没办成，等会儿再试试？'**
  String get companionLookupSaveFailed;

  /// **'取消{name}的查询'**
  String companionLookupCancelSource(String name);

  /// **'{time} 看的'**
  String companionLookupObservedAt(String time);

  /// **'看看出处 · {name}'**
  String companionLookupViewSources(String name);

  /// **'把笔记整理成待办'**
  String get companionNotesTitle;

  /// **'看看这件事'**
  String get companionNotesView;

  /// **'想整理哪天的笔记？你离开后要不要继续？定好了再选文件夹。'**
  String get companionNotesSyntax;

  /// **'日期、时区或者截止时间还没说清楚，再告诉我一下？'**
  String get companionNotesDateMissing;

  /// **'先连上放笔记的那台电脑，再选文件夹。'**
  String get companionNotesConnect;

  /// **'这件事在原来那台电脑上，连上它我才能接着看。'**
  String get companionNotesOriginalHost;

  /// **'这台电脑现在还接不了这件事。'**
  String get companionNotesUnavailable;

  /// **'还没选文件夹，所以还没开始。'**
  String get companionNotesNoDirectory;

  /// **'选笔记文件夹'**
  String get companionNotesChooseDirectory;

  /// **'选存放的文件夹'**
  String get companionNotesChooseOutput;

  /// **'笔记文件夹不变'**
  String get companionNotesKeepDirectory;

  /// **'存放的文件夹不变'**
  String get companionNotesKeepOutput;

  /// **'想撤哪一件整理？去「交代的事」里点一下。'**
  String get companionNotesWhich;

  /// **'记下了，等电脑接手。'**
  String get companionNotesQueued;

  /// **'电脑接下这件事了，结果还没出来。'**
  String get companionNotesRunning;

  /// **'整理好了，待办存成了新文件，点开就能看。'**
  String get companionNotesDone;

  /// **'只整理了一部分就停了，已有的可以先看看。'**
  String get companionNotesPartial;

  /// **'这次没整理成。'**
  String get companionNotesFailed;

  /// **'这件事暂时还做不了，先留在这里。'**
  String get companionNotesWaiting;

  /// **'电脑那边现在什么情况，我还不太清楚。'**
  String get companionNotesUnknown;

  /// **'已记下不再整理，还没确认电脑是否停下。已经写好的文件会保留。'**
  String get companionNotesCancelUnknown;

  /// **'好，不整理了，已经写好的文件还在。'**
  String get companionNotesCancelled;

  /// **'你说离开就停，但我现在判断不了你离没离开，先没动手。要不改成离开也接着做？'**
  String get companionNotesPauseUnavailable;

  /// **'刚才没连上电脑，你又说过不等它上线。还要做的话再叫我一声。'**
  String get companionNotesOpportunityLost;

  /// **'约好的截止时间过了，就不再接着做了。'**
  String get companionNotesDeadline;

  /// **'电脑收到你的修改了，稍等它理一理。'**
  String get companionNotesOriginalPending;

  /// **'刚才没办成，这件事还在，等会儿再试试？'**
  String get companionNotesSaveFailed;

  /// **'我会把这天改过的笔记（Markdown/纯文本）整理成一页待办，原文件不动。'**
  String get companionNotesModifiedDay;

  /// **'那天这个文件夹里没有改过的笔记，所以没写待办。'**
  String get companionNotesNoInputs;

  /// **'已经有同名文件了，我没覆盖它。改个新文件名就好。'**
  String get companionNotesOutputExists;

  /// **'符合的笔记超过 20 份，有点多。换个小点的文件夹，或者分几次来？'**
  String get companionNotesFileCountLimit;

  /// **'有一份笔记超过 64 KiB，太长了。缩小点范围吧，我不想只读一半。'**
  String get companionNotesFileSizeLimit;

  /// **'这些笔记加起来超过 256 KiB，有点多。缩小范围，或者分几次来？'**
  String get companionNotesTotalSizeLimit;

  /// **'笔记太多，我一次读不下。缩小点范围吧，我不想只读一半。'**
  String get companionNotesModelLimit;

  /// **'离开就先停'**
  String get companionNotesPause;

  /// **'在这里继续'**
  String get companionNotesForegroundStart;

  /// **'你在的时候让电脑继续干，离开就先停，回来再核对进度。'**
  String get companionNotesForegroundReady;

  /// **'还没确认电脑现在的进度，先刷新看看。'**
  String get companionNotesForegroundUnknown;

  /// **'离开也接着做'**
  String get companionNotesContinue;

  /// **'电脑不在线就等它上线再做'**
  String get companionNotesAllowQueue;

  /// **'电脑不在线就别等了'**
  String get companionNotesNoQueue;

  /// **'电脑那边要你点个头，才能接着做。'**
  String get companionNotesApproval;

  /// **'看看这页待办'**
  String get companionNotesOpenFile;

  /// **'这个文件找不到了，我没重新生成。'**
  String get companionNotesFileMissing;

  /// **'这个文件后来被改过，已经不是我当时写的样子了。'**
  String get companionNotesFileChanged;

  /// **'这个文件现在打不开。'**
  String get companionNotesFileUnknown;

  /// **'不用整理了'**
  String get companionNotesCancel;

  /// **'改一下'**
  String get companionNotesEdit;

  /// **'哪天的笔记'**
  String get companionNotesDate;

  /// **'新文件名（.md 或 .txt）'**
  String get companionNotesFilename;

  /// **'新的截止时间（不填就不变）'**
  String get companionNotesDeadlineField;

  /// **'不设截止时间'**
  String get companionNotesClearDeadline;

  /// **'截止时间不变'**
  String get companionNotesKeepDeadline;

  /// **'笔记在：{path}'**
  String companionNotesSourceDirectory(String path);

  /// **'存到：{path}'**
  String companionNotesOutputDirectory(String path);

  /// **'{time} 前做完'**
  String companionNotesDue(String time);

  /// **'取消《{name}》的笔记整理'**
  String companionNotesCancelSource(String name);

  /// **'把笔记整理改成：{date}的笔记，存成《{name}》，截止时间：{deadline}；{afterExit}；{queue}；{source}；{output}。'**
  String companionNotesAmendSource(
    String date,
    String name,
    String deadline,
    String afterExit,
    String queue,
    String source,
    String output,
  );

  /// **'让电脑接着做'**
  String get companionNotesRetry;

  /// **'现在交给电脑'**
  String get companionNotesSubmitSaved;

  /// **'再交给电脑一次'**
  String get companionNotesResendOriginal;

  /// **'再跟电脑说一次不做了'**
  String get companionNotesResendCancel;

  /// **'再把改动发给电脑'**
  String get companionNotesResendAmend;

  /// **'用哪个地图打开？'**
  String get companionMapChoose;

  /// **'让我在系统里选择'**
  String get companionMapSystemChoice;

  /// **'地址已交给地图打开。'**
  String get companionMapDone;

  /// **'不确定地图开没开，先不自动重开。'**
  String get companionMapUnknown;

  /// **'已取消打开（若地图已经开了，不会替你关掉）。'**
  String get companionMapCancelled;

  /// **'现在用不了地图，地址还在，可以复制。'**
  String get companionMapUnavailable;

  /// **'这是早先的记录，需要的话可以复制地址或再打开。'**
  String get companionMapNotHere;

  /// **'地图没打开，地址在这里，可以复制。'**
  String get companionMapFailed;

  /// **'刚才弹了选择页，还不确定交给哪个地图了。'**
  String get companionMapChoiceWaiting;

  /// **'这次还没打开地图，地址已保留。'**
  String get companionMapWaiting;

  /// **'地址记下了，还没打开地图。'**
  String get companionMapQueued;

  /// **'给我一个完整地址就行，比如：在地图打开「文华路 18 号东门」（多个地址请先选一个）。'**
  String get companionMapSyntax;

  /// **'想改或重开哪个地址？去「交代的事」里点一下。'**
  String get companionMapWhich;

  /// **'这次没选地图，还没有打开。'**
  String get companionMapNoTarget;

  /// **'这次没能确认地图是否打开；不会自动再试。'**
  String get companionMapSaveFailed;

  /// **'所选地图：{label}'**
  String companionMapTarget(String label);

  /// **'复制原地址'**
  String get companionMapCopy;

  /// **'查看地址'**
  String get companionMapView;

  /// **'再打开一次'**
  String get companionMapReopen;

  /// **'取消这次打开'**
  String get companionMapCancel;

  /// **'用地图再次打开这个地址'**
  String get companionMapReopenSource;

  /// **'取消这个地址的地图打开'**
  String get companionMapCancelSource;

  /// **'找稿件'**
  String get companionFindTitle;

  /// **'告诉我找哪个文件夹（只看这一层）、哪天改的稿、离开后要不要继续，有截止时间也一起说。'**
  String get companionFindSyntax;

  /// **'要停下哪次找稿？可以在交代的事里选。'**
  String get companionFindWhich;

  /// **'还没选过这台电脑上的文件夹。请先连上电脑选一下。'**
  String get companionFindConnect;

  /// **'选一个之前用过的文件夹'**
  String get companionFindSavedDirectory;

  /// **'你说的七点是上午还是晚上？'**
  String get companionFindSeven;

  /// **'上午 07:00'**
  String get companionFindMorningSeven;

  /// **'晚上 19:00'**
  String get companionFindEveningSeven;

  /// **'还没定好截止时间，这次先不开始。'**
  String get companionFindDeadlineMissing;

  /// **'选择“{name}”文件夹'**
  String companionFindChooseDirectory(String name);

  /// **'重新选择文件夹'**
  String get companionFindChooseAgain;

  /// **'还找原来的文件夹'**
  String get companionFindKeepDirectory;

  /// **'这台电脑现在还不能帮你找稿并打开原稿。'**
  String get companionFindUnavailable;

  /// **'还没选文件夹，这次先不开始。'**
  String get companionFindNoDirectory;

  /// **'找完了，结果在下面。'**
  String get companionFindDone;

  /// **'这次没能全找完，已找到的稿件和没查完的地方在下面。'**
  String get companionFindPartial;

  /// **'这次没能找完，原来的记录还在。'**
  String get companionFindFailed;

  /// **'暂时还没能继续找，稍后可以再查看。'**
  String get companionFindWaiting;

  /// **'已停止继续找，之前找到的清单还在。'**
  String get companionFindCancelled;

  /// **'已记下不再找，但还没确认电脑是否停下。已有清单还在。'**
  String get companionFindCancelUnknown;

  /// **'停止找稿'**
  String get companionFindCancel;

  /// **'取消这次找稿'**
  String get companionFindCancelSource;

  /// **'修改找稿：只找这一层在 {date} 改过的 {formats} 文件。截止：{deadline}；{afterExit}；{queue}；{source}。'**
  String companionFindAmendSource(
    String date,
    String formats,
    String deadline,
    String afterExit,
    String queue,
    String source,
  );

  /// **'稿件修改日期'**
  String get companionFindDate;

  /// **'只找这一层在这一天修改的 {formats} 文件，不改原稿。'**
  String companionFindScope(String formats);

  /// **'查找目录：{path}'**
  String companionFindSourceDirectory(String path);

  /// **'这次找到的稿件'**
  String get companionFindReport;

  /// **'之前找到的稿件'**
  String get companionFindPreviousReport;

  /// **'查看了 {entries} 项，其中 {supported} 份是所选格式，找到 {matches} 份符合日期的稿件。'**
  String companionFindCoverage(String entries, String supported, String matches);

  /// **'这一层的文件名都查完了，能否打开见下方（搜索中途新增的文件可能没扫到）。'**
  String get companionFindEnumerationComplete;

  /// **'还有一些地方没查完。'**
  String get companionFindEnumerationPartial;

  /// **'这次最多检查 200 项，剩下的还没查。'**
  String get companionFindEntryLimit;

  /// **'符合日期的稿件超过 20 份，这次先列出其中 20 份。'**
  String get companionFindCandidateLimit;

  /// **'查过的范围里，没有这一天改过的所选格式稿件。'**
  String get companionFindEmpty;

  /// **'这项还没查清楚：{name}'**
  String companionFindGap(String name);

  /// **'修改时间：{time}'**
  String companionFindModified(String time);

  /// **'当时能打开；现在点开时会确认它有没有变化。'**
  String get companionFindWasOpenable;

  /// **'当时没能读到这份稿件。'**
  String get companionFindWasUnreadable;

  /// **'打开这份原稿'**
  String get companionFindOpenSource;

  /// **'清单还在。连上原来的电脑后才能打开稿件。'**
  String get companionFindSourceOffline;

  /// **'这份稿件现在找不到了，当时的清单还在。'**
  String get companionFindSourceMissing;

  /// **'这份稿件已被替换或修改，不能确认还是当时那一份。'**
  String get companionFindSourceChanged;

  /// **'这份稿件现在没能完整打开；没有换成别的文件。'**
  String get companionFindSourceUnreadable;

  /// **'现在还打不开这份稿件，请连上原来的电脑再试。'**
  String get companionFindSourceUnknown;

  /// **'过了约定时间，不再新找，已有结果还留着。'**
  String get companionFindDeadline;

  /// **'电脑已收到修改，还需要确认原先那次找稿。'**
  String get companionFindOriginalPending;

  /// **'还没确认电脑有没有收到，或找到了哪一步。'**
  String get companionFindUnknown;

  /// **'对比两版稿件'**
  String get companionCompareTitle;

  /// **'A · 旧稿'**
  String get companionCompareA;

  /// **'B · 新稿'**
  String get companionCompareB;

  /// **'选好 A 旧稿和 B 新稿，再告诉我电脑离线要不要等、离开后要不要继续，有截止时间也一并说。'**
  String get companionCompareSyntax;

  /// **'要停止哪次对稿？请打开那件事再点停止。'**
  String get companionCompareWhich;

  /// **'这次还没确定截止时刻，请把日期、时间和时区说清楚。'**
  String get companionCompareDeadlineMissing;

  /// **'这台电脑目前还不能对比两份稿件。'**
  String get companionCompareUnavailable;

  /// **'先连回原电脑选 A 旧稿和 B 新稿（本地还没有之前选过的原稿）。'**
  String get companionCompareConnect;

  /// **'这个名字对应不止一份已选稿件。请连上原来的电脑重新选。'**
  String get companionCompareAmbiguousFile;

  /// **'还没选齐两份原稿，这次没有开始对比。'**
  String get companionCompareNoInputs;

  /// **'约定和已有结果会保留。连上原来的电脑后再查看。'**
  String get companionCompareOriginalHost;

  /// **'这次对稿还没核清，请稍后再查看这件事。'**
  String get companionCompareSaveFailed;

  /// **'选择之前选过的 {side}'**
  String companionCompareSaved(String side);

  /// **'选择 {side} 所在的文件夹'**
  String companionCompareChooseDirectory(String side);

  /// **'输入 {side} 的文件名'**
  String companionCompareFilename(String side);

  /// **'填文件夹里的确切文件名，仅支持 Markdown / txt（单份 ≤64 KiB），绝不改原文件。'**
  String get companionCompareFileLimit;

  /// **'请填写文件名。'**
  String get companionCompareFilenameMissing;

  /// **'两份稿件记下了，等电脑接手。'**
  String get companionCompareQueued;

  /// **'两份稿件已经交给电脑了，对照还没出来。'**
  String get companionCompareRunning;

  /// **'两份稿件的对照已经准备好。'**
  String get companionCompareDone;

  /// **'这次只完成了一部分，已核的变化和还没核清的地方在下面。'**
  String get companionComparePartial;

  /// **'已停止继续对稿，之前留下的对照还在。'**
  String get companionCompareCancelled;

  /// **'已记下停止对稿，还没确认电脑是否停下。已有结果会保留。'**
  String get companionCompareCancelUnknown;

  /// **'这次还不能继续对稿，原来的两份选择和约定会保留。'**
  String get companionCompareWaiting;

  /// **'还没核清电脑做到哪里，不会自动重新比较。'**
  String get companionCompareUnknown;

  /// **'这次没能完成两稿对比，原文件没有因此被改写。'**
  String get companionCompareFailed;

  /// **'原定时间已经到了，不会把这次对稿顺延到别的时间。'**
  String get companionCompareDeadline;

  /// **'修改已经记下，原来的两稿约定还没补齐。'**
  String get companionCompareOriginalPending;

  /// **'这次的文字对照'**
  String get companionCompareReport;

  /// **'未完成的对照'**
  String get companionCompareUnfinishedReport;

  /// **'之前留下的文字对照'**
  String get companionComparePreviousReport;

  /// **'这份稿件还没有完整读到。'**
  String get companionCompareUnread;

  /// **'读到过这份稿件，但交还结果时没能确认还是原来那一份。'**
  String get companionCompareChanged;

  /// **'这次还有没完成的部分，已确认的文字变化会保留。'**
  String get companionCompareIncomplete;

  /// **'这次读到的两份稿件没有文字改动。'**
  String get companionCompareIdentical;

  /// **'这次核到 {total} 组文字变化，列出其中 {shown} 组。'**
  String companionCompareCoverage(String total, String shown);

  /// **'按原文顺序列出已核改动，重练重点还没排。'**
  String get companionCompareSourceOrder;

  /// **'文字变化 {number}'**
  String companionCompareDifference(String number);

  /// **'这一侧没有可展示的原文短句。'**
  String get companionCompareNoExcerpt;

  /// **'排练建议'**
  String get companionCompareSuggestions;

  /// **'变化 {number}：{practice}'**
  String companionComparePractice(String number, String practice);

  /// **'排练建议还没核清，已核的文字变化会保留。'**
  String get companionCompareSuggestionsUnknown;

  /// **'还没准备好排练建议，下面保留已核的文字变化。'**
  String get companionCompareSuggestionsMissing;

  /// **'第 {range} 段'**
  String companionCompareParagraph(String range);

  /// **'第 {before} 段与第 {after} 段之间'**
  String companionCompareBetween(String before, String after);

  /// **'第 {number} 段后'**
  String companionCompareAfter(String number);

  /// **'第 {number} 段前'**
  String companionCompareBefore(String number);

  /// **'第 {range} 行附近'**
  String companionCompareLines(String range);

  /// **'停止对稿'**
  String get companionCompareCancel;

  /// **'取消这次对稿，保留已经交还的对照。'**
  String get companionCompareCancelSource;

  /// **'修改这次对稿：{deadline}；{exit}；{queue}；{inputs}。两个原文件都别动。'**
  String companionCompareAmendSource(String deadline, String exit, String queue, String inputs);

  /// **'重新选择 A 旧稿和 B 新稿'**
  String get companionCompareChooseAgain;

  /// **'保留原来选定的 A 旧稿和 B 新稿'**
  String get companionCompareKeepInputs;

  /// **'按你当前当地时区计算；留空则沿用原截止时间。'**
  String get companionCompareNewDeadline;

  /// **'票据整理'**
  String get companionReceiptTitle;

  /// **'说清哪四张票、新表叫什么、离开后要不要继续。我只建新表，不覆盖旧文件。'**
  String get companionReceiptSyntax;

  /// **'这台电脑目前不能整理这些票据。'**
  String get companionReceiptUnavailable;

  /// **'先连回原电脑选齐四张票和输出文件夹，没选过的我可不敢瞎猜。'**
  String get companionReceiptConnect;

  /// **'想停哪一张表？请到那件事里点取消。'**
  String get companionReceiptWhich;

  /// **'这次还没交妥，原话留着。稍后可再试。'**
  String get companionReceiptSaveFailed;

  /// **'要连回原来的电脑才能继续交代或查看结果。'**
  String get companionReceiptOriginalHost;

  /// **'四张票和放表的文件夹还没选齐，这次先不交给电脑。'**
  String get companionReceiptNoInputs;

  /// **'第 {index} 份'**
  String companionReceiptInput(String index);

  /// **'选之前选过的第 {index} 份票据'**
  String companionReceiptSavedInput(String index);

  /// **'第 {index} 份票据在哪个文件夹？'**
  String companionReceiptChooseDirectory(String index);

  /// **'第 {index} 份票据的文件名'**
  String companionReceiptFilename(String index);

  /// **'这台电脑可读 {formats}（单份 ≤4 MiB），请填所选文件夹里的文件名。'**
  String companionReceiptFormats(String formats);

  /// **'把新表放到之前选过的哪个文件夹？'**
  String get companionReceiptSavedOutput;

  /// **'手机记下了，还没交给电脑。'**
  String get companionReceiptQueued;

  /// **'电脑已经接了，还没有可交的表。'**
  String get companionReceiptRunning;

  /// **'新表已经写好，约定的字段都核实了。'**
  String get companionReceiptDone;

  /// **'新表已经写好，还有几项没核实，表里已说明。'**
  String get companionReceiptPartial;

  /// **'后面不再做了。此前已写好的表仍留着。'**
  String get companionReceiptCancelled;

  /// **'这次没做成可交的新表，下面保留已查到的情况。'**
  String get companionReceiptFailed;

  /// **'这件事还在等条件，尚未写好表。'**
  String get companionReceiptWaiting;

  /// **'还没核清表有没有写好，先查原来那件事，不另做一张。'**
  String get companionReceiptUnknown;

  /// **'已记下停掉后续步骤；刚才的表写没写完还得问原电脑。'**
  String get companionReceiptCancelUnknown;

  /// **'这四张票里没核出可填字段，就没建空表。'**
  String get companionReceiptNoFields;

  /// **'那边已有同名文件，没敢覆盖。换个新名字再交代我吧。'**
  String get companionReceiptOutputExists;

  /// **'过了约定时间，不再新整理；之前的成果还能看。'**
  String get companionReceiptDeadline;

  /// **'电脑还没收齐原来的交代，暂时不会开始做表。'**
  String get companionReceiptOriginalPending;

  /// **'已查到的票据字段'**
  String get companionReceiptReport;

  /// **'此前查到的票据字段'**
  String get companionReceiptPreviousReport;

  /// **'四份里，{count} 份有已核实的字段。'**
  String companionReceiptCoverage(String count);

  /// **'只读了 PDF 文字层，图片里的日期和字段没法核实。'**
  String get companionReceiptImageScope;

  /// **'这份原件还没完整读到。'**
  String get companionReceiptUnread;

  /// **'这份原件的文字还没完整提取出来。'**
  String get companionReceiptParseFailed;

  /// **'交卷前没确认还是原件，这行暂不标已核实。'**
  String get companionReceiptChanged;

  /// **'日期'**
  String get companionReceiptDate;

  /// **'项目'**
  String get companionReceiptItem;

  /// **'金额'**
  String get companionReceiptAmount;

  /// **'未核：{reason}'**
  String companionReceiptUnverified(String reason);

  /// **'原文还不足以确认'**
  String get companionReceiptFieldUnknown;

  /// **'第 {from}–{to} 行'**
  String companionReceiptSourcePosition(String from, String to);

  /// **'第 {page} 页，文字提取第 {from}–{to} 行'**
  String companionReceiptPdfPosition(String page, String from, String to);

  /// **'打开 {name}'**
  String companionReceiptOpenWorkbook(String name);

  /// **'现在打不开那份表了；完成记录还留着，不会自动重做。'**
  String get companionReceiptOpenFailed;

  /// **'重新选择四张票'**
  String get companionReceiptChooseAgain;

  /// **'四张票仍用原来的'**
  String get companionReceiptKeepInputs;

  /// **'新表文件名（.xlsx）'**
  String get companionReceiptOutputName;

  /// **'取消这次整理票据，后面没做的先停，已写好的表保留。'**
  String get companionReceiptCancelSource;

  /// **'把这次票据整理改为新建《{name}》；截止：{deadline}；离开以后：{afterExit}；等待电脑：{queue}；原件：{inputs}；目标文件夹：{output}。'**
  String companionReceiptAmendSource(
    String name,
    String deadline,
    String afterExit,
    String queue,
    String inputs,
    String output,
  );

  /// **'没有读到可用文字层，图片里的字段还没核实。'**
  String get companionReceiptNoText;

  /// **'原件需要密码，这次未能读取。'**
  String get companionReceiptPassword;

  /// **'这台电脑还不能提取 PDF 文字。'**
  String get companionReceiptPdfUnavailable;

  /// **'超过这次可读取的大小、页数或文字范围。'**
  String get companionReceiptLimit;

  /// **'没有可核实的完整日期，或日期有歧义。'**
  String get companionReceiptDateUnknown;

  /// **'没有可核实的明确项目。'**
  String get companionReceiptItemUnknown;

  /// **'金额或币种还不能确认。'**
  String get companionReceiptAmountUnknown;

  /// **'仍放原来的文件夹'**
  String get companionReceiptKeepOutput;

  /// **'此前约定写出的表已找到；新的约定尚未完成。'**
  String get companionReceiptPriorResult;

  /// **'旧对话（角色未记录）'**
  String get companionLegacyConversation;

  /// **'陪你看屏幕'**
  String get companionScreen;

  /// **'她跟着你看屏幕，看到有意思的就搭句话。截图和屏幕原文不保存。'**
  String get companionScreenHint;

  /// **'让她陪你看'**
  String get companionScreenSwitch;

  /// **'要先打开手机操控的无障碍，或者允许她录屏'**
  String get companionScreenNeedsAccess;

  /// **'允许录屏'**
  String get companionScreenAllowProjection;

  /// **'打开无障碍（推荐）'**
  String get companionScreenOpenAccessibility;

  /// **'读得更准，也能看画面'**
  String get companionScreenOpenAccessibilityHint;

  /// **'她先安静到 {time}'**
  String companionScreenMuted(String time);

  /// **'现在恢复'**
  String get companionScreenUnmute;

  /// **'关着'**
  String get companionScreenStatusOff;

  /// **'在看 · {frequency}'**
  String companionScreenStatusWatching(String frequency);

  /// **'看不到屏幕，点开授权'**
  String get companionScreenStatusBlind;

  /// **'要先打开「她一直在」'**
  String get companionScreenStatusAway;

  /// **'看屏尚未启动，试试重新开启「她一直在」'**
  String get companionScreenNotStarted;

  /// **'上次没有可用模型，请检查模型设置'**
  String get companionScreenLastNoModel;

  /// **'上次已达每小时开口上限，可稍后再试或调整上限'**
  String get companionScreenLastQuota;

  /// **'上次请求失败，请检查网络和模型设置'**
  String get companionScreenLastRequestFailed;

  /// **'上次缺少看屏权限，请检查授权'**
  String get companionScreenLastPermission;

  /// **'也看画面'**
  String get companionScreenVision;

  /// **'不只读文字，也把画面连同最近几句聊天发给能看图的模型，好让她接得上话。发出前先在本机做隐私检查，图片不保存。'**
  String get companionScreenVisionHint;

  /// **'当前方式只能读文字；要看图得开无障碍截图和本机 OCR。'**
  String get companionScreenVisionTextOnly;

  /// **'看图使用的模型'**
  String get companionScreenVisionModel;

  /// **'看屏时的事也记住'**
  String get companionScreenMemory;

  /// **'一起看到的事、她说的话和你的回应，会记成你们的共同回忆和她的日记'**
  String get companionScreenMemoryHint;

  /// **'这个选择没能保存，重启后可能会恢复原样'**
  String get companionScreenMemoryNotSaved;

  /// **'所选模型在这个渠道无法看图，未更改设置。请换一个模型。'**
  String get companionScreenVisionUnsupported;

  /// **'选择支持图片的模型'**
  String get companionScreenVisionChoose;

  /// **'当前模型能看图；开着本机 OCR 才会发图，且不保存。'**
  String get companionScreenVisionAvailable;

  /// **'正在检查所选模型，先只用文字'**
  String get companionScreenVisionChecking;

  /// **'当前连接或模型不能看图，看屏时只用文字'**
  String get companionScreenVisionUnavailable;

  /// **'多久开口'**
  String get companionScreenFrequency;

  /// **'只看'**
  String get companionScreenSilent;

  /// **'不插话，不写入聊天或长期记忆。仍会将屏幕内容发给所选模型识别，可能计费。本机只汇总当天的活动类别和预估费用，次日首次查看时重置。'**
  String get companionScreenSilentHint;

  /// **'安静'**
  String get companionScreenQuiet;

  /// **'很少开口，只说要紧的'**
  String get companionScreenQuietHint;

  /// **'正常'**
  String get companionScreenNormal;

  /// **'看到有意思的会说一句'**
  String get companionScreenNormalHint;

  /// **'话多'**
  String get companionScreenChatty;

  /// **'多陪你聊几句'**
  String get companionScreenChattyHint;

  /// **'实时'**
  String get companionScreenLive;

  /// **'一直跟着看，一分钟能说好几句，花费也最多'**
  String get companionScreenLiveHint;

  /// **'每小时最多说几句'**
  String get companionScreenPerHour;

  /// **'不限'**
  String get companionScreenPerHourNone;

  /// **'{count} 句'**
  String companionScreenPerHourCount(int count);

  /// **'让她知道你在用哪个 App'**
  String get companionScreenUsageAccess;

  /// **'录屏方式要靠它知道你在用哪个 App'**
  String get companionScreenUsageAccessHint;

  /// **'今天大概花了 ¥{amount}'**
  String companionScreenCost(String amount);

  /// **'今天至少花了 ¥{amount}'**
  String companionScreenCostAtLeast(String amount);

  /// **'她会留意你的通知'**
  String get companionNotices;

  /// **'你选的 App 来了通知，她看一眼，值得说的才开口'**
  String get companionNoticesHint;

  /// **'还差一步：允许 DSH Go 读取通知'**
  String get companionNoticesNeedsAccess;

  /// **'去授权'**
  String get companionNoticesAllow;

  /// **'她看哪些 App'**
  String get companionNoticesApps;

  /// **'开启后收到过通知的 App 会出现在这里'**
  String get companionNoticesAppsEmpty;

  /// **'7 天内 {count} 条'**
  String companionNoticesAppCount(int count);

  /// **'最近没来过通知'**
  String get companionNoticesQuiet;

  /// **'今天收到 {received} 条 · 她说了 {said} 次'**
  String companionNoticesToday(int received, int said);

  /// **'只把你选的 App 通知发给她用的模型。原文不存，只留她记下的近况（记忆页可删），本机仅存条数、用量和去重标记。锁屏时不看。'**
  String get companionNoticesFooter;

  /// **'没改成，再试一次'**
  String get companionNoticesFailed;

  /// **'不看'**
  String get companionNoticeLevelOff;

  /// **'这个 App 的通知她不读'**
  String get companionNoticeLevelOffHint;

  /// **'看一眼'**
  String get companionNoticeLevelGlance;

  /// **'只用来决定要不要告诉你，看完就忘'**
  String get companionNoticeLevelGlanceHint;

  /// **'会记住'**
  String get companionNoticeLevelRemember;

  /// **'值得记的近况，她会记下来'**
  String get companionNoticeLevelRememberHint;

  /// **'全部'**
  String get companionMemoryAll;

  /// **'从通知看到的'**
  String get companionMemoryFromNotices;

  /// **'全部清掉'**
  String get companionMemoryNoticesClear;

  /// **'让她忘掉通知里看到的事？'**
  String get companionMemoryNoticesClearTitle;

  /// **'她从通知里记下的近况都会删掉，同样的事以后也不再记。'**
  String get companionMemoryNoticesClearBody;

  /// **'陪伴'**
  String get companionPanelCompany;

  /// **'她'**
  String get companionPanelHer;

  /// **'对话'**
  String get companionPanelTalk;

  /// **'更多'**
  String get companionPanelMore;

  /// **'她一直在'**
  String get companionDrawerHere;

  /// **'伙伴小屋'**
  String get companionDrawerRoom;

  /// **'小屋'**
  String get companionTabRoom;

  /// **'记忆'**
  String get companionTabMemory;

  /// **'交代'**
  String get companionTabTasks;

  /// **'她'**
  String get companionTabHer;

  /// **'{time} 提醒你'**
  String companionDrawerReminderToday(String time);

  /// **'明天 {time}'**
  String companionDrawerReminderTomorrow(String time);

  /// **'{date} 提醒你'**
  String companionDrawerReminderLater(String date);

  /// **'「{quote}」这句原话也一起删掉吗？删了就找不回来了。'**
  String companionRawEraseAsk(String quote);

  /// **'「{quote}」等 {count} 句原话也一起删掉吗？删了就找不回来了。'**
  String companionRawEraseAskMany(String quote, int count);

  /// **'删掉'**
  String get companionRawEraseYes;

  /// **'留着'**
  String get companionRawEraseNo;

  /// **'好，原话也删掉了。'**
  String get companionRawErased;

  /// **'好，原话留着。'**
  String get companionRawKept;

  /// **'这次来不及了，原话还留着。'**
  String get companionRawEraseGone;

  /// **'去创意工坊找一位'**
  String get companionSetupWorkshop;

  /// **'伙伴'**
  String get companionRosterTitle;

  /// **'正在小屋里'**
  String get companionRosterHere;

  /// **'添加伙伴'**
  String get companionRosterAdd;

  /// **'请她进小屋'**
  String get companionRosterBring;

  /// **'从手机上移除'**
  String get companionRosterRemove;

  /// **'把「{name}」从这台手机上移除？她的文件会删掉，记忆和提醒还在。'**
  String companionRosterRemoveConfirm(String name);

  /// **'她现在没法自己记下新的事'**
  String get companionMemoryPaused;

  /// **'轻量模式要先在手机上填好模型的 key'**
  String get companionMemoryPausedKey;

  /// **'她的会话还没选好模型'**
  String get companionMemoryPausedModel;

  /// **'这个模型用不了记忆工具，换一个试试'**
  String get companionMemoryPausedTools;

  /// **'连不上主机；连上以后，下次聊天时她会接着记'**
  String get companionMemoryPausedHost;

  /// **'去小屋把她安顿好'**
  String get companionFloatSetup;

  /// **'她还没准备好，去小屋看看'**
  String get companionFloatNotReady;

  /// **'没接上，去小屋看看这一轮'**
  String get companionFloatCheckTurn;

  /// **'这一轮没说完，去小屋看看到哪了'**
  String get companionFloatFailed;

  /// **'最近几次看图没成功：没成功的那次先改看文字，之后还会再试图片'**
  String get companionScreenVisionFailed;

  /// **'小屋外观'**
  String get companionAppearanceTitle;

  /// **'主题色、明暗与房间背景'**
  String get companionAppearanceSubtitle;

  /// **'主题配色'**
  String get companionAppearanceTheme;

  /// **'跟随应用'**
  String get companionAppearanceFollowApp;

  /// **'界面明暗'**
  String get companionAppearanceBrightness;

  /// **'房间背景'**
  String get companionAppearanceBackdrop;

  /// **'聊天样式'**
  String get companionAppearanceTalk;

  /// **'纯文字'**
  String get companionTalkPage;

  /// **'气泡'**
  String get companionTalkBubbles;

  /// **'好呀。\n\n慢慢说，我听着呢。'**
  String get companionTalkSample;

  /// **'氛围渐变'**
  String get companionBackdropTheme;

  /// **'海底水景'**
  String get companionBackdropWater;

  /// **'精选景致'**
  String get companionBackdropScene;

  /// **'自定义图片'**
  String get companionBackdropImage;

  /// **'极夜微光'**
  String get companionSceneAurora;

  /// **'暖屿暮霞'**
  String get companionSceneSunset;

  /// **'松间雾岚'**
  String get companionSceneForest;

  /// **'樱雪月夜'**
  String get companionSceneSakura;

  /// **'选择图片'**
  String get companionBackdropPickImage;

  /// **'更换图片'**
  String get companionBackdropChangeImage;

  /// **'移除图片'**
  String get companionBackdropClearImage;

  /// **'背景模糊'**
  String get companionBackdropBlur;

  /// **'背景遮罩'**
  String get companionBackdropDim;

  /// **'这张图片暂时无法读取，换一张试试'**
  String get companionBackdropImageFailed;

  /// **'恢复默认'**
  String get companionAppearanceReset;

  /// **'下拉看对话记录'**
  String get companionSpeechPullHint;

  /// **'绑定已有会话'**
  String get companionBindSessionTitle;

  /// **'显示这台主机上原有的伙伴小屋对话（含已归档）。'**
  String get companionBindSessionSheetHint;

  /// **'现在连不上主机，连上以后再选吧。'**
  String get companionBindSessionDisconnected;

  /// **'正在查找伙伴小屋会话…'**
  String get companionBindSessionLoading;

  /// **'这台主机上没有其他可绑定的伙伴小屋会话。'**
  String get companionBindSessionEmpty;

  /// **'暂时读不到主机上的会话列表，稍后再试。'**
  String get companionBindSessionLoadFailed;

  /// **'当前绑定'**
  String get companionBindSessionCurrent;

  /// **'已归档'**
  String get companionBindSessionArchived;

  /// **'绑定这段对话？'**
  String get companionBindSessionConfirmTitle;

  /// **'小屋会切到「{title}」继续聊，当前对话会归档保留在主机上。若你曾让她忘过某些事，旧对话里原本说过的内容仍会留着。'**
  String companionBindSessionConfirmBody(String title);

  /// **'绑定'**
  String get companionBindSessionConfirmAction;

  /// **'已经切回这段对话啦。'**
  String get companionBindSessionDone;

  /// **'这台主机的引擎版本太旧，先升级主机再绑定旧会话吧。'**
  String get companionBindSessionUnsupported;

  /// **'这段对话正绑在另一位伙伴身上。'**
  String get companionBindSessionInUse;

  /// **'这段对话无法绑定。请选原始对话，分叉对话不能绑定。'**
  String get companionBindSessionStale;

  /// **'没绑上，稍后再试一次。'**
  String get companionBindSessionFailed;

  /// **'如果看不到伙伴，请在设置里切换「网页兼容显示」，再重新进入小屋。'**
  String get companionBlankFrame;

  /// **'上次读取屏幕 {time}'**
  String companionScreenLastRead(String time);

  /// **'提高看图清晰度'**
  String get companionScreenDetail;

  /// **'主机和模型支持时，屏幕和相册图片的长边可从 512 提高到 1024 像素。能看清更多小字，也会增加流量和内存占用，可能产生更多费用。'**
  String get companionScreenDetailHint;

  /// **'尚未允许读取日历。如需开启，请在系统应用权限中允许访问日历。'**
  String get companionAssistantCalendarDenied;

  /// **'无法打开权限页。请在系统设置中找到 DSH Go，查看应用权限。'**
  String get companionAssistantPermissionsMissing;

  /// **'连接主机超时。请检查主机和网络后重试。'**
  String get companionConnectTimeout;

  /// **'这段对话的记忆已变更。请回到小屋确认当前对话，再试一次。'**
  String get companionMemoryContextChanged;

  /// **'自动整理聊天'**
  String get companionMemoryAutoOrganize;

  /// **'用模型从聊天提取记忆并按天整理，适用于本机所有伙伴。暂停不影响手动增删改，重新开启后会处理待整理的聊天。'**
  String get companionMemoryAutoOrganizeHint;

  /// **'相册，长按选择图片来源'**
  String get companionPhotoSources;

  /// **'上次跳过了受保护或不适合读取的画面'**
  String get companionScreenLastProtected;

  /// **'上次未读到可用文字，请检查本机文字识别'**
  String get companionScreenLastOcr;

  /// **'上次正在操控手机，已跳过看屏'**
  String get companionScreenLastPhoneBusy;

  /// **'最近一次语音请求失败'**
  String get companionVoiceLastHttpFailure;

  /// **'请求过多，请稍后再试，或检查服务的并发限制和剩余额度。'**
  String get companionVoiceLimitHint;

  /// **'只删除这条已结束的交代记录，对话和记忆会保留。'**
  String get companionTaskDeleteConfirm;

  /// **'触摸时让模型回应'**
  String get companionTouchReply;

  /// **'使用当前伙伴模型，每天最多 20 次，可能产生费用。未开启或不可用时使用预设台词。'**
  String get companionTouchReplyHint;

  /// **'记忆导入与导出'**
  String get companionMemoryExchange;

  /// **'只复制可用记忆的正文，不含通知、对话和身份字段。可粘贴含 memories、items 或 gists 的 JSON，选一条核对。保存后本机角色共享这条记忆。'**
  String get companionMemoryExchangeHint;

  /// **'复制记忆 JSON'**
  String get companionMemoryCopyJson;

  /// **'没有可导入的记忆。请检查 text 或 summary 字段，重复内容会跳过。'**
  String get companionMemoryInvalidJson;

  /// **'找回已移除伙伴的对话'**
  String get companionRecoverChats;

  /// **'这台手机已没有伙伴素材。要解除这台手机保存的所有伙伴会话绑定吗？对话会回到各自主机的列表中，已归档的对话仍在归档里。'**
  String get companionRecoverChatsHint;

  /// **'沿用主机会话的预设'**
  String get companionHostChatTitle;

  /// **'用当前形象在原会话里继续聊，沿用主机的人设、记忆和工具权限。小屋不会附加人设、手机记忆或手机工具。返回后仍是原来的小屋。要和 QQ 共用对话，请连接运行 QQ 插件的同一个 DSH 服务。'**
  String get companionHostChatHint;

  /// **'搜索工作区、会话或预设'**
  String get companionHostChatSearch;

  /// **'这台主机上没有匹配的其他会话。要共用 QQ 对话，请连接运行 QQ 插件的 DSH 服务。'**
  String get companionHostChatEmpty;

  /// **'主机连接或会话预设已变化，请返回重新选择。'**
  String get companionHostChatChanged;

  /// **'在主机已有会话中聊天'**
  String get companionHostChatOpen;

  /// **'「{room}」那边等你拿个主意：{question}'**
  String companionHiveLineDecide(String room, String question);

  /// **'「{room}」那边等你拿个主意：{question}（{options}）'**
  String companionHiveLineChoose(String room, String question, String options);

  /// **'{agent} 在「{room}」里停着，等你点一下允许，去看看？'**
  String companionHiveLineAllow(String room, String agent);

  /// **'「{room}」里 {agent} 做不下去了：{reason}'**
  String companionHiveLineTrouble(String room, String agent, String reason);

  /// **'「{room}」停在「{task}」了，要我去催一声吗？'**
  String companionHiveLineStuck(String room, String task);

  /// **'「{room}」里来回说了好多遍，先停下了。要继续吗？'**
  String companionHiveLinePaused(String room);

  /// **'「{room}」做完啦：{result}'**
  String companionHiveLineDone(String room, String result);

  /// **'「{room}」做完啦，去看看？'**
  String companionHiveLineDonePlain(String room);

  /// **'{device}没连上'**
  String companionHiveAway(String device);

  /// **'群「{room}」，{status}'**
  String companionHiveCard(String room, String status);

  /// **'默认找谁帮忙'**
  String get companionHiveHelpers;

  /// **'让她请 Agent 做事，没说找谁时，就找这几位。'**
  String get companionHiveHelpersAbout;

  /// **'登录好的都找'**
  String get companionHiveHelpersAll;

  /// **'在正在用的设备上'**
  String get companionHiveHelpersAllAbout;

  /// **'{count} 位'**
  String companionHiveHelpersCount(int count);

  /// **'这台设备上没有'**
  String get companionHiveHelpersNotHere;

  /// **'连上有 Agent 的设备，就能在这里选。'**
  String get companionHiveHelpersNobody;

  /// **'查看蜂巢'**
  String get companionToolHiveLook;

  /// **'拉蜂巢群'**
  String get companionToolHiveStart;

  /// **'群内发言'**
  String get companionToolHiveSay;

  /// **'转达决定'**
  String get companionToolHiveAnswer;

  /// **'停止群任务'**
  String get companionToolHiveStop;

  /// **'邀请入群'**
  String get companionToolHiveInvite;

  /// **'移出成员'**
  String get companionToolHiveKick;

  /// **'调整成员配置'**
  String get companionToolHiveConfig;

  /// **'管理群任务'**
  String get companionToolHiveTask;

  /// **'删除蜂巢群'**
  String get companionToolHiveDelete;

  /// **'记住这件事'**
  String get companionToolRemember;

  /// **'翻看记忆'**
  String get companionToolRecall;

  /// **'忘掉记录'**
  String get companionToolForget;

  /// **'设个提醒'**
  String get companionToolReminder;

  /// **'查看相册'**
  String get companionToolPhotos;

  /// **'打开地图'**
  String get companionToolMapOpen;

  /// **'{devices} 台设备 · {rooms} 个群'**
  String companionToolHiveLookCounts(int devices, int rooms);

  /// **'{devices} 台设备 · {agents} 个 Agent · {rooms} 个群'**
  String companionToolHiveLookFullCounts(int devices, int agents, int rooms);

  /// **'+ 入群'**
  String get companionToolBadgeJoined;

  /// **'- 移出'**
  String get companionToolBadgeRemoved;

  /// **'重开会话'**
  String get companionToolBadgeResetSession;

  /// **'新增任务'**
  String get companionToolBadgeTaskCreated;

  /// **'指派任务'**
  String get companionToolBadgeTaskAssigned;

  /// **'盯紧中'**
  String get companionToolBadgeWatching;

  /// **'取消盯紧'**
  String get companionToolBadgeUnwatched;

  /// **'恢复默认'**
  String get companionToolBadgeDefault;

  /// **'已停止所有成员'**
  String get companionToolBadgeStopped;

  /// **'已删除群聊'**
  String get companionToolBadgeDeleted;

  /// **'打开群聊'**
  String get companionToolOpenRoom;

  /// **'蜂巢管理 {count} 项'**
  String companionToolCatHive(int count);

  /// **'记忆 {count} 项'**
  String companionToolCatMemory(int count);

  /// **'本机操作 {count} 项'**
  String companionToolCatDevice(int count);

  /// **'主机操作 {count} 项'**
  String companionToolCatHost(int count);

  /// **'{count} 项失败'**
  String companionToolFailedCount(int count);

  /// **'等待你的确认'**
  String get companionToolNeedsApproval;

  /// **'群聊'**
  String get companionToolFieldRoom;

  /// **'成员'**
  String get companionToolFieldMember;

  /// **'成员'**
  String get companionToolFieldMembers;

  /// **'设备'**
  String get companionToolFieldDevice;

  /// **'模型'**
  String get companionToolFieldModel;

  /// **'思考深度'**
  String get companionToolFieldEffort;

  /// **'工作目录'**
  String get companionToolFieldCwd;

  /// **'权限'**
  String get companionToolFieldMode;

  /// **'任务'**
  String get companionToolFieldTask;

  /// **'内容'**
  String get companionToolFieldMessage;

  /// **'会话'**
  String get companionToolFieldReset;

  /// **'同名成员'**
  String get companionToolFieldCandidates;

  /// **'分工'**
  String get companionHiveModeSplit;

  /// **'各自答'**
  String get companionHiveModeEach;

  /// **'进行中'**
  String get companionHiveStateWorking;

  /// **'等你决定'**
  String get companionHiveStateDecide;

  /// **'等你允许'**
  String get companionHiveStateApprove;

  /// **'已暂停'**
  String get companionHiveStatePaused;

  /// **'已完成'**
  String get companionHiveStateDone;

  /// **'待命中'**
  String get companionHiveStateIdle;

  /// **'进群聊'**
  String get companionHiveActionEnter;

  /// **'停下'**
  String get companionHiveActionStop;

  /// **'继续'**
  String get companionHiveActionResume;

  /// **'继续刚才的工作吧'**
  String get companionHiveResumePrompt;

  /// **'盯紧中'**
  String get companionHiveWatchOn;

  /// **'盯紧'**
  String get companionHiveWatchOff;

  /// **'让伙伴汇报'**
  String get companionHiveActionReport;

  /// **'帮我看看「{room}」现在进展怎么样'**
  String companionHiveAskStatusPrompt(String room);

  /// **'+{count} 个群'**
  String companionHiveMoreRooms(int count);

  /// **'加成员'**
  String get companionHiveAddMember;

  /// **'蜂巢指挥台'**
  String get companionHiveHubTitle;

  /// **'免审批模式'**
  String get companionHiveAutoApprove;

  /// **'已开启：伙伴执行增删成员、改权限和删群不再逐次确认'**
  String get companionHiveAutoApproveOnHint;

  /// **'移出成员、删群或开启全部放行前，会先请你确认'**
  String get companionHiveAutoApproveOffHint;

  /// **'在线设备与负载'**
  String get companionHiveHubDevices;

  /// **'新建蜂巢群'**
  String get companionHiveHubNewRoom;

  /// **'活跃与关注的群'**
  String get companionHiveHubRooms;

  /// **'还没有活跃的蜂巢群'**
  String get companionHiveHubEmpty;

  /// **'拉几个 Agent 进群分工协作，或直接对伙伴说想做成什么。'**
  String get companionHiveHubEmptySub;

  /// **'{agents} 在线 · {busy} 在忙'**
  String companionHiveHubDeviceLoad(int agents, int busy);

  /// **'{agents} 在线 · 空闲'**
  String companionHiveHubDeviceIdle(int agents);

  /// **'未连接'**
  String get companionHiveHubDeviceOffline;

  /// **'打开完整蜂巢地图'**
  String get companionHiveHubOpenMap;

  /// **'蜂巢，{rooms} 个活跃群'**
  String companionHiveBadgeLabel(int rooms);

  /// **'蜂巢，{count} 项待处理'**
  String companionHiveBadgeAttention(int count);

  /// **'显示思考与工具过程'**
  String get companionProcessShowTitle;

  /// **'显示思考与工具过程'**
  String get companionProcessToggleShow;

  /// **'隐藏思考与工具过程'**
  String get companionProcessToggleHide;

  /// **'思考过程'**
  String get companionProcessThinkingHeader;

  /// **'思考 {span}'**
  String companionProcessThinkingSpan(String span);

  /// **'正在思考…'**
  String get companionProcessThinkingActive;

  /// **'调用过程 · {count} 步'**
  String companionProcessToolsHeader(int count);

  /// **'对话'**
  String get desktopChats;

  /// **'设备'**
  String get desktopDevices;

  /// **'Agent'**
  String get desktopAgents;

  /// **'收起侧栏'**
  String get desktopFoldSidebar;

  /// **'展开侧栏'**
  String get desktopUnfoldSidebar;

  /// **'拖动调整侧栏宽度'**
  String get desktopResizeSidebar;

  /// **'最小化'**
  String get desktopMinimize;

  /// **'最大化'**
  String get desktopMaximize;

  /// **'还原'**
  String get desktopRestore;

  /// **'关闭'**
  String get desktopClose;

  /// **'最近'**
  String get desktopRecent;

  /// **'这台电脑'**
  String get desktopThisComputer;

  /// **'正在启动'**
  String get desktopStarting;

  /// **'没有启动'**
  String get desktopFailed;

  /// **'这台电脑的主机没能启动'**
  String get desktopFailedText;

  /// **'{count} 台设备在线'**
  String desktopDevicesOnline(int count);

  /// **'没有设备在线'**
  String get desktopNoDeviceOnline;

  /// **'快捷键'**
  String get desktopShortcuts;

  /// **'搜索对话'**
  String get desktopKeySearch;

  /// **'新对话'**
  String get desktopKeyNewChat;

  /// **'切换对话、蜂巢、设备、Agent'**
  String get desktopKeySections;

  /// **'收起或展开侧栏'**
  String get desktopKeySidebar;

  /// **'设置'**
  String get desktopKeySettings;

  /// **'返回'**
  String get desktopKeyBack;

  /// **'发送'**
  String get desktopKeySend;

  /// **'换行'**
  String get desktopKeyNewLine;

  /// **'快捷键'**
  String get desktopKeyHelp;

  /// **'给这台电脑改名'**
  String get desktopRenameComputer;

  /// **'电脑名'**
  String get desktopComputerName;

  /// **'连接手机'**
  String get desktopPairTitle;

  /// **'用手机版 DSH Go 扫一扫'**
  String get desktopPairHint;

  /// **'{time} 后失效'**
  String desktopPairExpires(String time);

  /// **'已失效'**
  String get desktopPairExpired;

  /// **'换一个'**
  String get desktopPairRenew;

  /// **'复制链接'**
  String get desktopPairCopy;

  /// **'已连上'**
  String get desktopPaired;

  /// **'再连一台'**
  String get desktopPairAnother;

  /// **'已连接的设备'**
  String get desktopDevicesKnown;

  /// **'它们能看到这台电脑上的 Agent'**
  String get desktopDevicesKnownHint;

  /// **'还没有设备'**
  String get desktopDevicesNone;

  /// **'扫左边的码，手机就连上了'**
  String get desktopDevicesNoneHint;

  /// **'在线'**
  String get desktopOnline;

  /// **'离线'**
  String get desktopAway;

  /// **'离线 · {ago}'**
  String desktopAwaySince(String ago);

  /// **'局域网'**
  String get desktopPathLan;

  /// **'直连'**
  String get desktopPathP2p;

  /// **'中转'**
  String get desktopPathRelay;

  /// **'移除'**
  String get desktopRemove;

  /// **'移除「{name}」？'**
  String desktopRemoveAsk(String name);

  /// **'会马上断开，再连要重新扫码'**
  String get desktopRemoveText;

  /// **'加入另一台电脑'**
  String get desktopJoin;

  /// **'粘贴那台电脑的配对链接'**
  String get desktopJoinHint;

  /// **'加入'**
  String get desktopJoinAction;

  /// **'没有加入，链接可能已失效'**
  String get desktopJoinFailed;

  /// **'群'**
  String get desktopHiveRooms;

  /// **'动态'**
  String get desktopHiveActivity;

  /// **'目标电脑上找不到 dsh 命令。请在那台电脑的终端运行 dsh --version，确认已安装并加入 PATH 后重试。'**
  String get desktopDshNotFound;

  /// **'DSH 启动已取消，可以重新启动。'**
  String get desktopDshStartCancelled;

  /// **'DSH 正在运行，但没有响应。请稍后重试，或查看目标电脑上的 DSH 日志。'**
  String get desktopDshNotResponding;

  /// **'这台电脑上找不到 npm。请安装含 npm 的 Node.js，重启这台电脑上的 DSH Go 后重试。'**
  String get desktopDshNpmMissing;

  /// **'在运行'**
  String get desktopDshRunning;

  /// **'已找到'**
  String get desktopDshFound;

  /// **'还差一个运行组件'**
  String get desktopNeedsPart;

  /// **'欢迎使用 DSH Go'**
  String get desktopWelcome;

  /// **'先看看这台电脑上有什么，再连上手机'**
  String get desktopWelcomeText;

  /// **'这台电脑'**
  String get desktopStepComputer;

  /// **'手机'**
  String get desktopStepPhone;

  /// **'开始'**
  String get desktopStepStart;

  /// **'这台电脑上的 Agent'**
  String get desktopScanTitle;

  /// **'找到的都能直接用，也能和手机上的一起干活'**
  String get desktopScanText;

  /// **'正在查看…'**
  String get desktopScanLooking;

  /// **'可以装上'**
  String get desktopCanInstall;

  /// **'登录'**
  String get desktopSignIn;

  /// **'下一步'**
  String get desktopNext;

  /// **'跳过'**
  String get desktopSkip;

  /// **'开始'**
  String get desktopStart;

  /// **'连上手机'**
  String get desktopPhoneTitle;

  /// **'准备好了'**
  String get desktopReadyTitle;

  /// **'以后在「设备」里连手机'**
  String get desktopReadyText;

  /// **'{count} 个 Agent 可用'**
  String desktopReadyAgents(int count);

  /// **'已连上 {name}'**
  String desktopReadyPhone(String name);

  /// **'生成中右键发送键，可以插话、排队或打断'**
  String get desktopTipSteer;

  /// **'右键 AI 的回复，可以复制、引用或重新生成'**
  String get desktopTipReplyMenu;

  /// **'右键自己的消息，可以改写后重发，原对话不动'**
  String get desktopTipEditResend;

  /// **'右键侧栏里的对话，可以置顶、改名或归档'**
  String get desktopTipDrawerMenu;

  /// **'改动卡里右键某个文件，可以复制它的路径'**
  String get desktopTipCopyPath;

  /// **'Enter 发送、Shift+Enter 换行，按 {keys} 查看全部快捷键'**
  String desktopTipShortcuts(String keys);

  /// **'按 {keys} 搜索对话，方向键选中后回车直接打开'**
  String desktopTipSearch(String keys);

  /// **'生成中 · 右键发送可打断'**
  String get desktopAgentRunningHintBusy;

  /// **'右键胶囊，可看实时出字速度'**
  String get desktopActivityTipSpeed;

  /// **'右键发送键，可选排队或中断'**
  String get desktopActivityTipSendModes;

  /// **'右键回复，可分叉或重新回答'**
  String get desktopActivityTipFork;

  /// **'右键已发消息，可编辑后重发'**
  String get desktopActivityTipEditResend;

  /// **'按 {keys} 快速搜索历史对话'**
  String desktopActivityTipSearch(String keys);

  /// **'按 {keys} 查看全部快捷键'**
  String desktopActivityTipShortcuts(String keys);

  /// **'允许局域网访问'**
  String get desktopFirewallMissingTitle;

  /// **'要让同一个 Wi-Fi 里的手机找到这台电脑，Windows 需要允许 DSH Go 主机接入专用网络，要你确认一次。'**
  String get desktopFirewallMissingBody;

  /// **'允许通过防火墙'**
  String get desktopFirewallMissingAction;

  /// **'Windows 防火墙正在阻止连接'**
  String get desktopFirewallBlockedTitle;

  /// **'Windows 里有一条阻止规则，同一个 Wi-Fi 里的手机暂时找不到这台电脑。确认后会自动换成专用网络放行规则。'**
  String get desktopFirewallBlockedBody;

  /// **'修复防火墙规则'**
  String get desktopFirewallBlockedAction;

  /// **'等待确认…'**
  String get desktopFirewallAllowing;

  /// **'已取消确认。这台电脑照常用，只是手机暂时连不上，随时可再点一次。'**
  String get desktopFirewallCancelled;

  /// **'没能添加防火墙规则，请稍后再试。'**
  String get desktopFirewallFailed;

  /// **'关闭窗口时收进托盘'**
  String get desktopCloseToTray;

  /// **'主机继续在后台运行，从托盘可随时重新打开；关闭后点窗口关闭键会直接退出'**
  String get desktopCloseToTrayHint;

  /// **'发送、回复完成或停下、等你确认、提问、出错和切换模式时的提示音'**
  String get desktopFeelSoundsHint;

  /// **'按 Enter 发送'**
  String get desktopEnterSends;

  /// **'开启后，Enter 发送、Shift+Enter 换行；关闭后，Ctrl/⌘+Enter 发送。'**
  String get desktopEnterSendsHint;

  /// **'声音'**
  String get desktopSoundsSection;

  /// **'粘贴图片或文件'**
  String get desktopKeyPasteAttachment;

  /// **'松手添加附件'**
  String get desktopDropTitle;

  /// **'松手添加 {count} 个附件'**
  String desktopDropTitleCount(int count);

  /// **'支持图片和常见文件'**
  String get desktopDropHint;

  /// **'当前仅支持图片'**
  String get desktopDropImagesOnlyHint;

  /// **'暂不支持直接附加文件夹'**
  String get desktopFoldersNotSupported;

  /// **'偏好'**
  String get desktopStepPrefs;

  /// **'上一步'**
  String get desktopBack;

  /// **'开机自动启动'**
  String get desktopAutoStart;

  /// **'登录系统时自动启动并最小化到系统托盘，保持本机主机随时在线'**
  String get desktopAutoStartHint;

  /// **'重新打开安装向导'**
  String get desktopReopenWizard;

  /// **'再次检查本机 Agent、桌面偏好与手机配对'**
  String get desktopReopenWizardHint;

  /// **'按你的习惯配置桌面端'**
  String get desktopPrefsTitle;

  /// **'现在就能即时预览外观与后台习惯，之后随时可在设置里调整。'**
  String get desktopPrefsText;

  /// **'自动检查桌面端更新'**
  String get desktopPrefsAutoUpdate;

  /// **'每天静默检查新版本，支持应用内一键下载并无感覆盖升级'**
  String get desktopPrefsAutoUpdateHint;

  /// **'{count} 个已就绪'**
  String desktopScanSummaryReady(int count);

  /// **'{count} 个可一键安装'**
  String desktopScanSummaryInstallable(int count);

  /// **'{count} 个待登录'**
  String desktopScanSummarySignIn(int count);

  /// **'三步完成配对'**
  String get desktopPhoneStepsTitle;

  /// **'打开手机端 DSH Go，进入「设备」页'**
  String get desktopPhoneStep1;

  /// **'点右上角扫码，对准左侧二维码'**
  String get desktopPhoneStep2;

  /// **'已放行局域网入站连接'**
  String get desktopFirewallAllowed;

  /// **'本机 Agent'**
  String get desktopReadyCardAgents;

  /// **'随时可在 Agent 页一键安装'**
  String get desktopReadyCardAgentsNone;

  /// **'桌面偏好'**
  String get desktopReadyCardDesktop;

  /// **'手机配对'**
  String get desktopReadyCardPhone;

  /// **'稍后可在设备页扫码'**
  String get desktopReadyCardPhoneLater;

  /// **'发现新版本 {version}'**
  String desktopUpdateAvailablePill(String version);

  /// **'新版本 {version} 已就绪'**
  String desktopUpdateReadyPill(String version);

  /// **'跨网连接'**
  String get desktopCrossNetworkSection;

  /// **'自建中继'**
  String get desktopRelayTitle;

  /// **'免登录'**
  String get desktopRelayNoLoginBadge;

  /// **'无需账号，填自己的中继地址即可跨网加密直连'**
  String get desktopRelayHint;

  /// **'已关闭'**
  String get desktopRelayStatusOff;

  /// **'待机'**
  String get desktopRelayStatusStandby;

  /// **'正在连接…'**
  String get desktopRelayStatusConnecting;

  /// **'已连接'**
  String get desktopRelayStatusConnected;

  /// **'连接出错'**
  String get desktopRelayStatusError;

  /// **'配置'**
  String get desktopRelayConfigure;

  /// **'中继地址'**
  String get desktopRelayUrlLabel;

  /// **'https://relay.example.com'**
  String get desktopRelayUrlHint;

  /// **'请输入有效的 https:// 中继地址（仅本机或局域网允许 http://）'**
  String get desktopRelayInvalidUrl;

  /// **'访问令牌（可选）'**
  String get desktopRelayTokenLabel;

  /// **'仅中继启用 RELAY_TOKEN 时填写'**
  String get desktopRelayTokenHint;

  /// **'已配置，留空保持不变'**
  String get desktopRelayTokenKeepHint;

  /// **'已配置令牌'**
  String get desktopRelayTokenConfigured;

  /// **'清除令牌'**
  String get desktopRelayTokenClear;

  /// **'保存后将清除已配置令牌'**
  String get desktopRelayTokenWillClear;

  /// **'没能保存中继配置，请稍后再试'**
  String get desktopRelaySaveFailed;

  /// **'该链接指向的中继需要访问令牌，请输入后继续加入。'**
  String get desktopJoinRelayTokenBody;

  /// **'中继访问令牌无效，没能加入'**
  String get desktopJoinRelayAuthFailed;

  /// **'SSH 主机'**
  String get desktopSshTitle;

  /// **'直连自有服务器，无需中继，也可免装 DSH'**
  String get desktopSshHint;

  /// **'移出蜂巢'**
  String get desktopSshLeaveHive;

  /// **'已启用蜂巢'**
  String get desktopSshHiveEnabled;

  /// **'待验证指纹'**
  String get desktopSshHiveUnverified;

  /// **'已附带自建中继 · 支持跨网连接'**
  String get desktopPairScopeRelay;

  /// **'在 DSH NEXT 设置中开启浏览器访问，复制本机登录链接，点下方粘贴按钮填入地址和令牌。无需开启局域网访问。'**
  String get desktopNextIntro;

  /// **'启动 DSH 后，对话会列在这里'**
  String get computerNoChatsYet;

  /// **'这台电脑上没有 DSH。其他 Agent 和蜂巢照常可用，对话、文件这些要 DSH。'**
  String get computerNoDshTitle;

  /// **'DSH 还没启动。其他 Agent 和蜂巢照常可用，对话和文件要先启动它。'**
  String get computerDshIdleTitle;

  /// **'启动 DSH'**
  String get computerStartDsh;

  /// **'DSH 没能启动：{error}'**
  String computerDshFailed(String error);

  /// **'登录时自动启动，不弹出窗口，保持本机主机随时在线'**
  String get macAutoStartHint;

  /// **'关闭窗口后继续运行'**
  String get macCloseToMenuBar;

  /// **'主机留在后台，点程序坞或菜单栏图标重新打开；关闭此项后，关窗会直接退出'**
  String get macCloseToMenuBarHint;

  /// **'关于 DSH Go'**
  String get macMenuAbout;

  /// **'前置全部窗口'**
  String get macMenuBringAllToFront;

  /// **'关闭窗口'**
  String get macMenuCloseWindow;

  /// **'拷贝'**
  String get macMenuCopy;

  /// **'剪切'**
  String get macMenuCut;

  /// **'编辑'**
  String get macMenuEdit;

  /// **'文件'**
  String get macMenuFile;

  /// **'进入全屏幕'**
  String get macMenuFullScreen;

  /// **'帮助'**
  String get macMenuHelp;

  /// **'隐藏 DSH Go'**
  String get macMenuHide;

  /// **'隐藏其他'**
  String get macMenuHideOthers;

  /// **'最小化'**
  String get macMenuMinimize;

  /// **'粘贴'**
  String get macMenuPaste;

  /// **'退出 DSH Go'**
  String get macMenuQuit;

  /// **'重做'**
  String get macMenuRedo;

  /// **'全选'**
  String get macMenuSelectAll;

  /// **'服务'**
  String get macMenuServices;

  /// **'设置…'**
  String get macMenuSettings;

  /// **'全部显示'**
  String get macMenuShowAll;

  /// **'撤销'**
  String get macMenuUndo;

  /// **'显示'**
  String get macMenuView;

  /// **'窗口'**
  String get macMenuWindow;

  /// **'缩放'**
  String get macMenuZoom;

  /// **'恢复硬件渲染并重启'**
  String get desktopWindowTrayHardwareRender;

  /// **'打开'**
  String get desktopWindowTrayOpen;

  /// **'配对手机'**
  String get desktopWindowTrayPair;

  /// **'退出'**
  String get desktopWindowTrayQuit;

  /// **'使用软件渲染重启'**
  String get desktopWindowTraySoftwareRender;

  /// **'DSH Go'**
  String get desktopWindowTrayTip;

  /// **'检查更新'**
  String get desktopWindowTrayCheckUpdate;

  /// **'应用主进程内存'**
  String get diagnosticsMemoryTitle;

  /// **'不含独立引擎和子进程。PSS 按比例分摊共享页，RSS 全额计入，两者不能相加。'**
  String get diagnosticsMemoryHint;

  /// **'Java 堆'**
  String get diagnosticsMemoryJava;

  /// **'原生堆'**
  String get diagnosticsMemoryNative;

  /// **'图形'**
  String get diagnosticsMemoryGraphics;

  /// **'代码和资源'**
  String get diagnosticsMemoryCode;

  /// **'恢复本地记录'**
  String get automaticDiagnosticsRecover;

  /// **'仅恢复本机已有的分析记录，跳过旧故障，不会重新发起请求。'**
  String get automaticDiagnosticsRecoverHint;

  /// **'自动故障分析'**
  String get automaticDiagnosticsTitle;

  /// **'默认关闭。仅本机前台且引擎就绪时发送，同类故障 24 小时内合并。关闭只停新请求，已发出的无法撤回。'**
  String get automaticDiagnosticsHint;

  /// **'开启自动故障分析？'**
  String get automaticDiagnosticsConsentTitle;

  /// **'出错时，App 会把脱敏的版本、设备、运行状态、错误类别、语音阶段和退出原因发给当前模型分析（可能产生费用），不含聊天、录音、凭据和原始日志。\n\n报告存为独立只读对话，不打断当前聊天，也不自动修复或外发 GitHub。关闭或切主机即停新分析，已发出的无法撤回。'**
  String get automaticDiagnosticsConsent;

  /// **'同意并开启'**
  String get automaticDiagnosticsEnable;

  /// **'已关闭'**
  String get automaticDiagnosticsOff;

  /// **'等待本机引擎就绪（需在前台）'**
  String get automaticDiagnosticsWaiting;

  /// **'已开启 · 等待新故障'**
  String get automaticDiagnosticsReady;

  /// **'正在整理故障信息'**
  String get automaticDiagnosticsCollecting;

  /// **'正在独立对话中分析（最多 2 分钟）'**
  String get automaticDiagnosticsAnalyzing;

  /// **'分析完成'**
  String get automaticDiagnosticsComplete;

  /// **'分析已中断，不会自动重试'**
  String get automaticDiagnosticsCancelled;

  /// **'分析失败，本次不会自动重试'**
  String get automaticDiagnosticsFailed;

  /// **'诊断设置保存失败，自动分析已暂停'**
  String get automaticDiagnosticsStoreFailed;

  /// **'没停住，请点进报告对话手动停止'**
  String get automaticDiagnosticsCancelFailed;

  /// **'查看最新分析对话'**
  String get automaticDiagnosticsViewReport;

  /// **'点此查看，不打断当前聊天（报告可能还在生成）。'**
  String get automaticDiagnosticsReportHint;

  /// **'自动故障分析报告'**
  String get automaticDiagnosticsReportTitle;

  /// **'系统输入法诊断'**
  String get systemImeTitle;

  /// **'本应用键盘几何'**
  String get systemImeOhosTitle;

  /// **'导出最近的键盘几何'**
  String get systemImeOhosCollect;

  /// **'复现问题后再点。只取近 120 秒主窗口键盘弹出、高度和避让记录（最多 64 条），不含打字内容或系统输入法日志。'**
  String get systemImeOhosPrivacy;

  /// **'主窗口暂不可用，切回聊天页再试'**
  String get systemImeOhosUnavailable;

  /// **'采集本次日志'**
  String get systemImeCollect;

  /// **'复现后再采集，每次均需系统确认。仅读近 120 秒固定事件（最多 64 条），不含打字内容或原始日志，也不自动要权限。'**
  String get systemImePrivacy;

  /// **'注：请求开关键盘不等于真的弹出了；结果为空或采集失败也不代表系统没问题。'**
  String get systemImeEvidenceLimits;

  /// **'尚未采集'**
  String get systemImeNotCollected;

  /// **'等待确认或采集完成…'**
  String get systemImeCollecting;

  /// **'已保留本次证据'**
  String get systemImeRetained;

  /// **'未找到匹配事件'**
  String get systemImeNoEvents;

  /// **'还没选可用的特权通道'**
  String get systemImeUnavailable;

  /// **'当前版本或通道不支持采集'**
  String get systemImeUnsupported;

  /// **'本次采集未获同意'**
  String get systemImeDenied;

  /// **'本次采集已取消'**
  String get systemImeCancelled;

  /// **'通道忙，请稍后重试'**
  String get systemImeBusy;

  /// **'采集超时，请重试'**
  String get systemImeTimeout;

  /// **'超出采集上限，未保留事件'**
  String get systemImeLimitExceeded;

  /// **'采集失败或响应无效'**
  String get systemImeFailed;

  /// **'保留事件数'**
  String get systemImeEventCount;

  /// **'采集时间'**
  String get systemImeCapturedAt;

  /// **'手机操控权限设置（可选）'**
  String get systemImePermissions;

  /// **'按需配置特权通道即可，不用专门为诊断开；原有授权也不代表同意本次采集。'**
  String get systemImePermissionsHint;

  /// **'清除证据并取消采集'**
  String get systemImeClear;

  /// **'证据只放内存、重启即清，新采集会覆盖旧的。仅在手动「让 AI 看诊断」或导出 ZIP 时附带；清除不影响已导出的文件。'**
  String get systemImeMemory;

  /// **'应用存储占用'**
  String get diagnosticsStorageTitle;

  /// **'应用大小'**
  String get diagnosticsStorageApp;

  /// **'应用数据'**
  String get diagnosticsStorageData;

  /// **'其中缓存'**
  String get diagnosticsStorageCache;

  /// **'已删文件仍占用'**
  String get diagnosticsStorageOpenDeleted;

  /// **'这里估算的是应用仍打开的已删除文件所占空间。最后一个进程关闭文件后，系统才能释放这部分空间。'**
  String get diagnosticsStorageOpenDeletedHint;

  /// **'系统统计的应用数据已包含缓存。可在应用信息里管理缓存。清除应用数据会删除本机内容，请先备份。'**
  String get diagnosticsStorageHint;

  /// **'起草 GitHub 反馈'**
  String get diagnosticsIssueDraft;

  /// **'在本机编辑和复制，不会自动提交。分享前请检查个人信息。'**
  String get diagnosticsIssueDraftHint;

  /// **'# 标题\n\n## 遇到的问题或希望添加的功能\n\n## 复现步骤或使用场景\n\n## 预期结果\n\n## 环境'**
  String get diagnosticsIssueDraftTemplate;

  /// **'复制并打开 GitHub'**
  String get diagnosticsIssueCopyAndOpen;

  /// **'RSS 包括共享页，各进程的数值可能重叠。仅统计本次可读取的本机引擎和相关进程。'**
  String get diagnosticsRuntimeHint;

  /// **'本机引擎 RSS'**
  String get diagnosticsEngineRss;

  /// **'其他运行时进程 RSS'**
  String get diagnosticsHelpersRss;

  /// **'停止本机引擎，释放内存'**
  String get diagnosticsReleaseEngine;

  /// **'新对话默认（上次选择）'**
  String get engineNewChatDefaultsLast;

  /// **'新对话默认（固定）'**
  String get engineNewChatDefaultsFixed;

  /// **'沿用上次'**
  String get engineNewChatUseLast;

  /// **'固定默认'**
  String get engineNewChatUseFixed;

  /// **'保存在当前主机，仅影响新对话的模型与思考深度。\n\n权限维持独立默认，不继承临时会话授权。'**
  String get engineNewChatDefaultsHint;

  /// **'此引擎仅支持沿用上次选择，不支持固定默认，也无法确认切换时是否保存成功。'**
  String get engineNewChatDefaultsLegacy;

  /// **'此主机没有可编辑的默认模型设置'**
  String get engineNewChatDefaultsUnsupported;

  /// **'此模型或思考深度已不可用，请重新选择。'**
  String get engineNewChatDefaultsSelectionUnavailable;

  /// **'主机基础配置已固定思考深度，此处无法为无思考模型清除，请先修改主机配置。'**
  String get engineNewChatDefaultsInheritedEffort;

  /// **'正在保存并确认默认值…'**
  String get engineNewChatDefaultsSaving;

  /// **'未能确认完整默认值（可能被主机配置或其他客户端改过），请刷新检查模型与思考深度。'**
  String get engineNewChatDefaultsUnconfirmed;

  /// **'当前对话已切换模型，但新对话默认未保存，请到「设置 › 模型」重试。'**
  String get engineModelDefaultSaveFailed;

  /// **'已登录 DeepSeek 账号'**
  String get engineAccountSignedIn;

  /// **'退出 DeepSeek 账号？'**
  String get engineAccountSignOutTitle;

  /// **'退出会立即中断正在使用账号模型的任务，对话和文件会保留。'**
  String get engineAccountSignOutBusy;

  /// **'退出后账号模型不可用；对话、文件和 API Key 均会保留，随时可重登。'**
  String get engineAccountSignOutBody;

  /// **'无法确认是否有运行中的账号模型任务；若有，退出会立即中断。'**
  String get engineAccountSignOutUnknown;

  /// **'没能退出，稍后再试'**
  String get engineAccountSignOutFailed;

  /// **'账号'**
  String get engineAccountTitle;

  /// **'刷新'**
  String get engineAccountRefresh;

  /// **'DeepSeek 账号'**
  String get engineAccountDeepSeek;

  /// **'资料暂时读不到'**
  String get engineAccountProfileUnavailable;

  /// **'余额'**
  String get engineAccountBalance;

  /// **'账号模型的费用从余额中扣除'**
  String get engineAccountBalanceHint;

  /// **'引擎未运行，启动后显示余额'**
  String get engineAccountBalanceEngineOff;

  /// **'去充值'**
  String get engineAccountTopUp;

  /// **'用量明细'**
  String get engineAccountUsageDetails;

  /// **'充值余额'**
  String get engineAccountToppedUpBalance;

  /// **'赠送余额'**
  String get engineAccountGrantedBalance;

  /// **'余额暂时读不到'**
  String get engineAccountBalanceUnavailable;

  /// **'登录后无需 API Key'**
  String get engineAccountNoKeyNeeded;

  /// **'当前引擎不支持账号登录'**
  String get engineAccountUnsupported;

  /// **'用 DeepSeek 账号登录'**
  String get engineAccountSignInDeepSeek;

  /// **'引擎未运行，登录时会自动启动'**
  String get engineAccountAutoStart;

  /// **'更换 Key'**
  String get engineAccountReplaceKey;

  /// **'清除 API Key？'**
  String get engineAccountClearKeyTitle;

  /// **'删除 App 内保存的 Key；若本机引擎正在运行，引擎里的 Key 也会一并清除。'**
  String get engineAccountClearKeyBody;

  /// **'没能打开浏览器'**
  String get engineAccountBrowserFailed;

  /// **'登录成功'**
  String get engineAccountSignInSuccess;

  /// **'马上就好'**
  String get engineAccountAlmostReady;

  /// **'正在启动引擎'**
  String get engineAccountStartingEngine;

  /// **'随后打开登录页'**
  String get engineAccountOpenSignInNext;

  /// **'正在准备登录'**
  String get engineAccountPreparingSignIn;

  /// **'马上打开 DeepSeek 登录页'**
  String get engineAccountOpenDeepSeekNext;

  /// **'在浏览器中完成登录'**
  String get engineAccountFinishInBrowser;

  /// **'登录完成后回到 DSH Go'**
  String get engineAccountReturnToDsh;

  /// **'正在完成登录'**
  String get engineAccountFinishingSignIn;

  /// **'正在保存登录信息'**
  String get engineAccountSavingSignIn;

  /// **'还没收到登录结果'**
  String get engineAccountAwaitingResult;

  /// **'复制登录链接'**
  String get engineAccountCopySignInLink;

  /// **'重新打开登录页'**
  String get engineAccountReopenSignIn;

  /// **'取消登录'**
  String get engineAccountCancelSignIn;

  /// **'登录链接已复制'**
  String get engineAccountSignInLinkCopied;

  /// **'登录中'**
  String get engineAccountSigningIn;

  /// **'未登录'**
  String get engineAccountSignedOut;

  /// **'用量从账号余额中扣除'**
  String get engineAccountUsageFact;

  /// **'在浏览器中登录，密码不经过 DSH'**
  String get engineAccountBrowserFact;

  /// **'登录凭据只保存在本机'**
  String get engineAccountCredentialsFact;

  /// **'子代理'**
  String get engineSubagentTitle;

  /// **'Agent 循环'**
  String get engineAgentLoopTitle;

  /// **'命令执行'**
  String get engineShellTitle;

  /// **'联网搜索'**
  String get engineSearchTitle;

  /// **'新版 API'**
  String get engineSearchNewApiBadge;

  /// **'通用设置'**
  String get engineGeneralTitle;

  /// **'引擎参数'**
  String get engineSettingsTitle;

  /// **'没能读取设置'**
  String get engineSettingsReadFailed;

  /// **'运行'**
  String get engineSettingsRun;

  /// **'插件'**
  String get engineSettingsPlugins;

  /// **'插件清单'**
  String get engineSettingsPluginInventory;

  /// **'插件没有在运行'**
  String get engineSettingsPluginStopped;

  /// **'启用后再来设置'**
  String get engineSettingsEnablePlugin;

  /// **'没有可以在这里改的设置'**
  String get engineSettingsNoEditableFields;

  /// **'恢复默认'**
  String get engineFieldRestoreDefault;

  /// **'减少'**
  String get engineFieldDecrease;

  /// **'增加'**
  String get engineFieldIncrease;

  /// **'移除'**
  String get engineFieldRemove;

  /// **'显示'**
  String get engineFieldShow;

  /// **'由启动环境提供'**
  String get engineFieldFromEnvironment;

  /// **'项'**
  String get engineFieldItem;

  /// **'已经添加过'**
  String get engineFieldAlreadyAdded;

  /// **'填写名称'**
  String get engineFieldEnterName;

  /// **'填写数值'**
  String get engineFieldEnterNumber;

  /// **'值'**
  String get engineFieldValue;

  /// **'新建'**
  String get engineFieldNew;

  /// **'必填'**
  String get engineFieldRequired;

  /// **'这台主机没有通用设置'**
  String get engineGeneralMissing;

  /// **'需要 DSH 0.2.1 或更新版本'**
  String get engineSettingsVersionRequired;

  /// **'网页版显示'**
  String get engineGeneralWebDisplay;

  /// **'网页版发送'**
  String get engineGeneralWebSending;

  /// **'仅影响当前主机网页版，不影响原生聊天'**
  String get engineGeneralWebOnlyHint;

  /// **'数据'**
  String get engineGeneralData;

  /// **'子代理模型'**
  String get engineSubagentModelsTitle;

  /// **'对话日志'**
  String get engineChatLogTitle;

  /// **'思考过程翻译'**
  String get engineThinkingTranslationTitle;

  /// **'插件市场索引'**
  String get enginePluginIndexesTitle;

  /// **'权限'**
  String get enginePermissionTitle;

  /// **'Agent 预设'**
  String get engineAgentPresetsTitle;

  /// **'默认模型'**
  String get engineDefaultModelTitle;

  /// **'网页版外观'**
  String get engineWebAppearanceTitle;

  /// **'语言'**
  String get engineLanguageTitle;

  /// **'命令超时'**
  String get engineFieldCommandTimeout;

  /// **'输出上限'**
  String get engineFieldMaxOutput;

  /// **'最长可申请超时'**
  String get engineFieldMaxTimeout;

  /// **'转存文件上限'**
  String get engineFieldMaxSpill;

  /// **'终止宽限时间'**
  String get engineFieldGracePeriod;

  /// **'默认工作目录'**
  String get engineFieldDefaultCwd;

  /// **'跟随对话'**
  String get engineFieldFollowChat;

  /// **'最大递归深度'**
  String get engineSubagentMaxDepth;

  /// **'层'**
  String get engineFieldLayersUnit;

  /// **'同时运行上限'**
  String get engineSubagentMaxActive;

  /// **'个'**
  String get engineFieldCountUnit;

  /// **'允许 AI 给子代理选模型'**
  String get engineSubagentAllowModelChoice;

  /// **'可选模型'**
  String get engineSubagentAllowedModels;

  /// **'每步并行工具调用上限'**
  String get engineAgentMaxParallelCalls;

  /// **'搜索服务'**
  String get engineFieldSearchProvider;

  /// **'网页抓取服务'**
  String get engineFieldFetchProvider;

  /// **'服务地址'**
  String get engineFieldBaseUrl;

  /// **'每次请求最多搜索'**
  String get engineSearchMaxUses;

  /// **'次'**
  String get engineFieldTimesUnit;

  /// **'辅助模型'**
  String get engineSearchHelperModel;

  /// **'API 版本'**
  String get engineFieldApiVersion;

  /// **'最大输出长度'**
  String get engineFieldMaxTokens;

  /// **'每次搜索结果数'**
  String get engineSearchResultsPerSearch;

  /// **'条'**
  String get engineFieldResultsUnit;

  /// **'搜索时附带用户原问题'**
  String get engineSearchSendOriginalQuestion;

  /// **'向 DeepSeek 上传对话日志'**
  String get engineChatLogUpload;

  /// **'翻译服务'**
  String get engineTranslationProvider;

  /// **'DeepSeek 账号（付费）'**
  String get engineTranslationAccountPaid;

  /// **'DeepSeek API（付费）'**
  String get engineTranslationApiPaid;

  /// **'目标语言'**
  String get engineTranslationTargetLanguage;

  /// **'跟随界面语言'**
  String get engineTranslationFollowLanguage;

  /// **'填 auto 或语言代码，如 zh、en、ja'**
  String get engineTranslationLanguageHint;

  /// **'索引源'**
  String get enginePluginIndexSources;

  /// **'索引地址'**
  String get enginePluginIndexUrl;

  /// **'以 http:// 或 https:// 开头的地址'**
  String get engineFieldHttpUrlHint;

  /// **'新对话默认权限'**
  String get enginePermissionNewChat;

  /// **'默认 Agent 预设'**
  String get engineAgentDefaultPreset;

  /// **'渠道'**
  String get engineProviderTitle;

  /// **'模型'**
  String get engineModelTitle;

  /// **'思考深度'**
  String get engineFieldReasoningEffort;

  /// **'显示代码工作视图'**
  String get engineGeneralShowCodingView;

  /// **'工作步骤展示'**
  String get engineGeneralWorkDetails;

  /// **'简洁'**
  String get engineFieldCompact;

  /// **'标准'**
  String get engineFieldStandard;

  /// **'详细'**
  String get engineFieldDetailed;

  /// **'完全展开'**
  String get engineFieldVerbose;

  /// **'工作步骤收起时机'**
  String get engineGeneralCollapseTiming;

  /// **'回答结束后'**
  String get engineGeneralOnCompletion;

  /// **'有新消息时'**
  String get engineGeneralOnNewMessage;

  /// **'性能与用量'**
  String get engineGeneralPerformanceUsage;

  /// **'链接打开方式'**
  String get engineGeneralLinkOpening;

  /// **'应用内侧栏'**
  String get engineGeneralAppSidebar;

  /// **'默认浏览器'**
  String get engineGeneralDefaultBrowser;

  /// **'AI 工作时发送'**
  String get engineGeneralBusySend;

  /// **'Agent 对话也按这项'**
  String get engineGeneralBusySendHint;

  /// **'排队发送'**
  String get engineGeneralQueueSend;

  /// **'插话发送'**
  String get engineGeneralSteerSend;

  /// **'主题'**
  String get engineFieldTheme;

  /// **'字号'**
  String get engineFieldFontSize;

  /// **'代码字号'**
  String get engineFieldCodeFontSize;

  /// **'终端字号'**
  String get engineFieldTerminalFontSize;

  /// **'正文字体'**
  String get engineFieldTextFont;

  /// **'代码字体'**
  String get engineFieldCodeFont;

  /// **'终端字体'**
  String get engineFieldTerminalFont;

  /// **'界面语言'**
  String get engineFieldInterfaceLanguage;

  /// **'秒'**
  String get engineFieldSecondsUnit;

  /// **'字节'**
  String get engineFieldBytesUnit;

  /// **'大于 0'**
  String get engineFieldGreaterThanZero;

  /// **'请填数字'**
  String get engineFieldEnterNumeric;

  /// **'请填整数'**
  String get engineFieldEnterInteger;

  /// **'格式不对'**
  String get engineFieldInvalidFormat;

  /// **'地址'**
  String get engineFieldAddress;

  /// **'令牌'**
  String get engineFieldToken;

  /// **'服务'**
  String get engineFieldService;

  /// **'超时'**
  String get engineFieldTimeout;

  /// **'数量'**
  String get engineFieldQuantity;

  /// **'最多次数'**
  String get engineFieldMaxUses;

  /// **'最多重试次数'**
  String get engineFieldMaxRetries;

  /// **'并发数'**
  String get engineFieldConcurrency;

  /// **'间隔'**
  String get engineFieldInterval;

  /// **'提示词'**
  String get engineFieldPrompt;

  /// **'系统提示词'**
  String get engineFieldSystemPrompt;

  /// **'温度'**
  String get engineFieldTemperature;

  /// **'调试模式'**
  String get engineFieldDebugMode;

  /// **'详细日志'**
  String get engineFieldVerboseLogs;

  /// **'路径'**
  String get engineFieldPath;

  /// **'工作目录'**
  String get engineFieldCwd;

  /// **'命令'**
  String get engineFieldCommand;

  /// **'参数'**
  String get engineFieldArguments;

  /// **'环境变量'**
  String get engineFieldEnvironment;

  /// **'请求头'**
  String get engineFieldHeaders;

  /// **'代理'**
  String get engineFieldProxy;

  /// **'自动'**
  String get engineFieldAuto;

  /// **'开启'**
  String get engineFieldEnabled;

  /// **'开'**
  String get engineFieldOn;

  /// **'关'**
  String get engineFieldOff;

  /// **'低'**
  String get engineFieldLow;

  /// **'中'**
  String get engineFieldMedium;

  /// **'高'**
  String get engineFieldHigh;

  /// **'最高'**
  String get engineFieldMax;

  /// **'无'**
  String get engineFieldNone;

  /// **'已修改'**
  String get engineFieldModified;

  /// **'由配置文件固定'**
  String get engineFieldLocked;

  /// **'与模型共用'**
  String get engineFieldSharedWithModel;

  /// **'未配置'**
  String get engineFieldNotConfigured;

  /// **'已配置'**
  String get engineFieldConfigured;

  /// **'这台主机没有这项设置'**
  String get engineSettingsMissing;

  /// **'相关插件未启用'**
  String get engineSettingsPluginDisabled;

  /// **'引擎设置是只读的，这里只能查看'**
  String get engineSettingsReadOnly;

  /// **'已保存但当前不可用'**
  String get engineSubagentSavedUnavailable;

  /// **'至少保留一个模型'**
  String get engineSubagentKeepOneModel;

  /// **'运行限制'**
  String get engineSubagentLimits;

  /// **'模型选择'**
  String get engineSubagentModelSelection;

  /// **'选一个模型后生效'**
  String get engineSubagentPickFirstModel;

  /// **'没能读取模型'**
  String get engineSubagentReadModelsFailed;

  /// **'还没有可选的模型'**
  String get engineSubagentNoModels;

  /// **'接入模型'**
  String get engineSubagentConnectModel;

  /// **'DeepSeek 搜索'**
  String get engineSearchDeepSeek;

  /// **'新版搜索 API'**
  String get engineSearchNewApi;

  /// **'将一并删除该渠道及其 API Key，正在用它的对话需切换模型。'**
  String get engineProviderDeleteBody;

  /// **'没能读取渠道'**
  String get engineProviderReadFailed;

  /// **'这个渠道已不在'**
  String get engineProviderGone;

  /// **'协议'**
  String get engineProviderProtocol;

  /// **'填写 API Key'**
  String get engineProviderEnterKey;

  /// **'问题'**
  String get engineProviderIssues;

  /// **'引擎拒绝了部分配置'**
  String get engineProviderRejectedConfig;

  /// **'连接'**
  String get engineProviderConnection;

  /// **'请求头（可选）'**
  String get engineProviderHeaders;

  /// **'请求头以明文保存且不做日志脱敏；敏感凭据请改用 API Key 或凭据引用。'**
  String get engineProviderHeadersWarning;

  /// **'名称'**
  String get engineProviderHeaderName;

  /// **'值'**
  String get engineProviderHeaderValue;

  /// **'添加请求头'**
  String get engineProviderHeaderAdd;

  /// **'名称仅限英文字母、数字和 HTTP 符号，不能含空格或冒号'**
  String get engineProviderHeaderInvalidName;

  /// **'User-Agent 由引擎设置，请移除此请求头'**
  String get engineProviderHeaderReserved;

  /// **'由引擎管理，保留现有配置'**
  String get engineProviderHeaderLocked;

  /// **'请求头名称重复（不区分大小写）'**
  String get engineProviderHeaderDuplicate;

  /// **'值仅限单行 Latin-1 文本，不可含换行或控制字符（Tab 除外）'**
  String get engineProviderHeaderInvalidValue;

  /// **'默认地址'**
  String get engineProviderDefaultUrl;

  /// **'不需要'**
  String get engineProviderKeyNotRequired;

  /// **'还没有模型'**
  String get engineProviderNoModels;

  /// **'该渠道在网页版配置，此处仅支持查看和删除'**
  String get engineProviderWebConfigured;

  /// **'删除渠道'**
  String get engineProviderDelete;

  /// **'由引擎配置文件提供，无法在这里删除'**
  String get engineProviderConfigFile;

  /// **'正在测试'**
  String get engineProviderTesting;

  /// **'测试连接'**
  String get engineProviderTestConnection;

  /// **'先填写 API Key'**
  String get engineProviderKeyFirst;

  /// **'服务没有列出模型，请手动添加'**
  String get engineProviderNoDiscoveredModels;

  /// **'至少添加一个模型'**
  String get engineProviderNeedModel;

  /// **'编辑渠道'**
  String get engineProviderEdit;

  /// **'添加渠道'**
  String get engineProviderAdd;

  /// **'基本信息'**
  String get engineProviderBasicInfo;

  /// **'比如：我的网关'**
  String get engineProviderNameHint;

  /// **'兼容协议'**
  String get engineProviderCompatibleProtocol;

  /// **'已保存，留空则不修改'**
  String get engineProviderKeepStoredKey;

  /// **'正在保存'**
  String get engineProviderSaving;

  /// **'等待引擎连接'**
  String get engineProviderWaitingEngine;

  /// **'正在获取模型'**
  String get engineProviderFetchingModels;

  /// **'获取模型'**
  String get engineProviderFetchModels;

  /// **'手动添加'**
  String get engineProviderAddManually;

  /// **'手动添加模型'**
  String get engineProviderManualModel;

  /// **'模型 ID'**
  String get engineProviderModelId;

  /// **'选择模型'**
  String get engineProviderSelectModels;

  /// **'搜索模型'**
  String get engineProviderSearchModels;

  /// **'全不选'**
  String get engineProviderDeselectAll;

  /// **'全选'**
  String get engineProviderSelectAll;

  /// **'没有匹配的模型'**
  String get engineProviderNoMatchingModels;

  /// **'已添加'**
  String get engineProviderAlreadyAdded;

  /// **'可用'**
  String get engineProviderReady;

  /// **'缺少 API Key'**
  String get engineProviderMissingKey;

  /// **'配置有误'**
  String get engineProviderMisconfigured;

  /// **'未启用'**
  String get engineProviderInactive;

  /// **'网页版配置'**
  String get engineProviderConfiguredInWeb;

  /// **'模型'**
  String get engineProvidersTitle;

  /// **'没有连上引擎'**
  String get engineProvidersNotConnected;

  /// **'引擎运行后可添加渠道'**
  String get engineProvidersStartEngine;

  /// **'暂时读不到自定义渠道'**
  String get engineProvidersUnsupported;

  /// **'主机没有提供自定义渠道的设置。常见原因是模型插件没有启动成功，比如导入的模型配置有误；也可能是主机上的 DSH 低于 0.2.1。可以到插件页看看哪个插件没加载成功，或重启引擎后再试。'**
  String get engineProvidersUnavailableBody;

  /// **'未在这台主机上配置'**
  String get engineProvidersNotConfiguredHere;

  /// **'正在登录…'**
  String get engineProvidersSigningIn;

  /// **'登录账号或填写 API Key'**
  String get engineProvidersSignInOrKey;

  /// **'官方'**
  String get engineProvidersOfficial;

  /// **'ChatGPT 官方订阅'**
  String get engineProvidersChatGptOfficial;

  /// **'登录原账号'**
  String get engineSubscriptionReconnectAccount;

  /// **'使用其他账号'**
  String get engineSubscriptionUseAnotherAccount;

  /// **'此授权无法使用 ChatGPT 订阅模型。'**
  String get engineSubscriptionPlanNotEnabled;

  /// **'本机已退出，但未能确认 OpenAI 是否已撤销授权。'**
  String get engineSubscriptionRevocationUnconfirmed;

  /// **'订阅'**
  String get engineProvidersSubscription;

  /// **'自定义'**
  String get engineProvidersCustom;

  /// **'OpenAI、Anthropic 兼容的服务'**
  String get engineProvidersCompatibleHint;

  /// **'引擎设置是只读的，无法添加'**
  String get engineProvidersReadOnly;

  /// **'它的模型会从模型选择里移除。'**
  String get engineSubscriptionSignOutBody;

  /// **'暂无模型'**
  String get engineSubscriptionNoModels;

  /// **'没能读取模型'**
  String get engineSubscriptionModelsFailed;

  /// **'正在准备…'**
  String get engineSubscriptionPreparing;

  /// **'登录已取消'**
  String get engineSubscriptionCancelled;

  /// **'登录没有完成'**
  String get engineSubscriptionIncomplete;

  /// **'等待登录…'**
  String get engineSubscriptionWaitingSignIn;

  /// **'重新打开'**
  String get engineSubscriptionReopen;

  /// **'验证码'**
  String get engineSubscriptionCode;

  /// **'等待验证…'**
  String get engineSubscriptionWaitingVerification;

  /// **'复制验证码'**
  String get engineSubscriptionCopyCode;

  /// **'打开验证页'**
  String get engineSubscriptionOpenVerification;

  /// **'粘贴跳转后的链接'**
  String get engineSubscriptionPasteRedirect;

  /// **'粘贴授权码'**
  String get engineSubscriptionPasteCode;

  /// **'粘贴到这里'**
  String get engineSubscriptionPasteHere;

  /// **'确定'**
  String get engineSubscriptionConfirm;

  /// **'再试一次'**
  String get engineSubscriptionTryAgain;

  /// **'欢迎，{name}'**
  String engineAccountWelcome(String name);

  /// **'{count} 层'**
  String engineLayerCount(int count);

  /// **'默认 {value}'**
  String engineFieldDefaultValue(String value);

  /// **'默认 {value} {unit}'**
  String engineFieldDefaultValueUnit(String value, String unit);

  /// **'当前 {value}'**
  String engineFieldCurrentValue(String value);

  /// **'移除 {name}'**
  String engineFieldRemoveItem(String name);

  /// **'添加{item}'**
  String engineFieldAddItem(String item);

  /// **'第 {index} 项'**
  String engineFieldItemIndex(int index);

  /// **'{count} 字节'**
  String engineFieldByteCount(int count);

  /// **'{value} 小时'**
  String engineFieldHours(String value);

  /// **'{value} 分钟'**
  String engineFieldMinutes(String value);

  /// **'{value} 秒'**
  String engineFieldSeconds(String value);

  /// **'{value} 毫秒'**
  String engineFieldMilliseconds(String value);

  /// **'大于 0，不超过 {max}'**
  String engineFieldPositiveMax(String max);

  /// **'不小于 {min}'**
  String engineFieldMin(String min);

  /// **'不超过 {max}'**
  String engineFieldMaxBound(String max);

  /// **'不能小于 {min}'**
  String engineFieldBelowMin(String min);

  /// **'不能大于 {max}'**
  String engineFieldAboveMax(String max);

  /// **'需是 {step} 的倍数'**
  String engineFieldMultiple(String step);

  /// **'至少 {count} 个字符'**
  String engineFieldMinCharacters(int count);

  /// **'最多 {count} 个字符'**
  String engineFieldMaxCharacters(int count);

  /// **'{provider} · 当前不可用'**
  String engineSubagentUnavailableProvider(String provider);

  /// **'删除「{name}」？'**
  String engineProviderDeleteTitle(String name);

  /// **'没能删除：{error}'**
  String engineProviderDeleteFailed(String error);

  /// **'模型 · {count}'**
  String engineProviderModelCount(int count);

  /// **'上下文 {size}'**
  String engineProviderContext(String size);

  /// **'连接正常 · 列出 {count} 个模型'**
  String engineProviderTestPassed(int count);

  /// **'已补全为 {url}'**
  String engineProviderCompletedUrl(String url);

  /// **'没能保存：{error}'**
  String engineProviderSaveFailed(String error);

  /// **'共 {count} 个'**
  String engineProviderCandidateCount(int count);

  /// **'添加 {count} 个模型'**
  String engineProviderAddModels(int count);

  /// **'{count} 个模型'**
  String engineProviderModels(int count);

  /// **'{total} 个渠道 · {ready} 个可用'**
  String engineProvidersSummary(int total, int ready);

  /// **'账号 · {name}'**
  String engineProvidersAccount(String name);

  /// **'已登录 · {account}'**
  String engineProvidersSignedInAccount(String account);

  /// **'登录 {provider}'**
  String engineSubscriptionSignIn(String provider);

  /// **'退出 {provider}？'**
  String engineSubscriptionSignOutTitle(String provider);

  /// **'没能退出：{error}'**
  String engineSubscriptionSignOutFailed(String error);

  /// **'验证码 {code}'**
  String engineSubscriptionCodeSemantics(String code);

  /// **'{count} 个'**
  String engineFieldItemCount(int count);

  /// **'{count} 次'**
  String engineFieldUseCount(int count);

  /// **'{count} 条'**
  String engineFieldResultCount(int count);

  /// **'至少 {bound} 个字符'**
  String engineFieldMinCharactersDecimal(String bound);

  /// **'最多 {bound} 个字符'**
  String engineFieldMaxCharactersDecimal(String bound);

  /// **'{value} 层'**
  String engineLayerValue(String value);

  /// **'请填大于 0 且不超过 {max} 的数'**
  String engineFieldEnterPositiveRange(String max);

  /// **'请填 {min}–{max} 之间的数'**
  String engineFieldEnterBoundedRange(String min, String max);

  /// **'Token 上限'**
  String get engineModelTokenLimits;

  /// **'上下文长度'**
  String get engineModelContextLength;

  /// **'留空用渠道默认值。上下文长度用于估算用量和压缩时机，超长请求仍可能发送。'**
  String get engineModelContextOverrideHint;

  /// **'最大输出'**
  String get engineModelMaxOutput;

  /// **'默认 {size}'**
  String engineModelDefaultSize(String size);

  /// **'能力'**
  String get engineModelCapabilities;

  /// **'输入类型'**
  String get engineModelInputType;

  /// **'文本'**
  String get engineModelInputText;

  /// **'文本和图片'**
  String get engineModelInputTextImage;

  /// **'思考'**
  String get engineModelThinking;

  /// **'识图'**
  String get engineModelVision;

  /// **'可选档位'**
  String get engineModelLevels;

  /// **'至少选一个档位'**
  String get engineModelNeedLevel;

  /// **'主机已切换，请重新打开设置后编辑。'**
  String get engineSettingsHostChanged;

  /// **'此项已变化，请重新打开后编辑。'**
  String get engineSecretTargetChanged;

  /// **'{count} 项'**
  String engineSettingsGroupCount(int count);

  /// **'收起后显示的回复'**
  String get engineGeneralFoldedReplies;

  /// **'全部回复'**
  String get engineGeneralFoldedAll;

  /// **'仅最终回答'**
  String get engineGeneralFoldedFinal;

  /// **'同时上传的文件数'**
  String get engineGeneralParallelUploads;

  /// **'人设'**
  String get enginePersonaTitle;

  /// **'人设前缀'**
  String get enginePersonaPrefix;

  /// **'人设后缀'**
  String get enginePersonaSuffix;

  /// **'加在系统提示词的最前和最后，下一轮对话生效。可以用双花括号引用变量，变量名写错这一轮会失败。'**
  String get enginePersonaFooter;

  /// **'个性化推荐'**
  String get engineActionCards;

  /// **'回答下方给出推荐卡片'**
  String get engineActionCardsHint;

  /// **'使用 system 角色'**
  String get engineProviderSystemRole;

  /// **'兼容不接受 developer 角色的 OpenAI 接口'**
  String get engineProviderSystemRoleHint;

  /// **'安装常用 Ubuntu 工具'**
  String get engineUbuntuTools;

  /// **'在新终端预填 curl、unzip、zstd、jq、less、file 的安装命令。按回车后联网安装。'**
  String get engineUbuntuToolsHint;

  /// **'引擎已退出，原因未确认'**
  String get engineExitUnconfirmed;

  /// **'退出码为 {code}，无法据此判断原因。请重试，若反复出现，可从「诊断」导出日志。'**
  String engineExitUnconfirmedHint(int code);

  /// **'Node 无法创建启动线程。请关闭闲置应用和终端后重试。若仍然失败，请导出诊断。'**
  String get engineThreadStartFailed;

  /// **'本机头像与昵称'**
  String get engineAccountAppearance;

  /// **'仅在这台设备上显示，不会同步到 DeepSeek 账号。清空昵称可恢复原名。'**
  String get engineAccountAppearanceHint;

  /// **'昵称'**
  String get engineAccountNickname;

  /// **'容量与重试'**
  String get engineProviderLimits;

  /// **'单独设置的模型优先。留空用引擎默认值，可填精确值如 64000。上下文长度用于估算用量和压缩时机，超长请求仍可能发送。'**
  String get engineProviderLimitsHint;

  /// **'本机引擎跳过了无法读取的对话文件。若对话缺失，请保留原件和备份，在本机引擎页查看日志。'**
  String get engineSkippedSessionFiles;

  /// **'填写服务商提供的基础地址，通常含 /v1，不含 /chat/completions 或 /responses。'**
  String get engineProviderSwitchOpenAi;

  /// **'填写 Anthropic 兼容服务的基础地址，去掉末尾的 /v1/messages 或 /v1。'**
  String get engineProviderSwitchAnthropic;

  /// **'去掉后缀'**
  String get engineProviderTrimEndpoint;

  /// **'在模型列表中隐藏'**
  String get engineProviderHideModel;

  /// **'在模型列表中显示'**
  String get engineProviderShowModel;

  /// **'在搜索中找回已隐藏的模型'**
  String get engineProviderFindHidden;

  /// **'联网搜索单独使用这里的服务和密钥。即使对话选用其他模型，搜索仍可能产生费用。'**
  String get engineSearchBillingHint;

  /// **'本次未返回'**
  String get engineModelsNotListed;

  /// **'渠道可能只返回部分模型。勾选要移除的模型，保存渠道后生效。'**
  String get engineModelsNotListedHint;

  /// **'内置 DSH 的网页配置解析失败。可尝试仅重装引擎层，保留工作区、个人配置和插件。无需重置 Linux 环境。'**
  String get engineBundledOverlayInvalid;

  /// **'Vertex Express 使用 API Key。填写项目 ID 连接 global 区域，或填写含区域的完整 Base URL。请手动添加模型。'**
  String get engineProviderVertexHint;

  /// **'PRoot 跟踪系统调用时中断，可能与当前内核不兼容。重试时会使用标准跟踪方式。如果仍然失败，可导出诊断或连接远程主机。'**
  String get engineProotTraceFailed;

  /// **'第三方服务的密钥请在对应插件中配置。'**
  String get engineWebPluginKeys;

  /// **'主机未注册此服务'**
  String get engineWebNotRegistered;

  /// **'PRoot 记录了终止信号，无法据此判断谁发出了信号。请重试，若反复出现，可从「诊断」导出日志。'**
  String get engineExitSignalHint;

  /// **'上次安排自动重启的时间为 {time}。退出码 {code}，10 分钟内第 {attempt} 次，计划等待 {delay} 秒。'**
  String engineAutoRestartHistory(String time, int code, int attempt, int delay);

  /// **'本机引擎 DNS'**
  String get engineGuestDns;

  /// **'跟随当前网络'**
  String get engineGuestDnsAuto;

  /// **'填入最多 3 个可信的 DNS 服务器 IP，用空格或逗号分隔。切换网络后仍会使用，可能影响内网解析。留空可恢复自动设置。'**
  String get engineGuestDnsHelp;

  /// **'请填入 1 至 3 个 IPv4 或 IPv6 地址'**
  String get engineGuestDnsInvalid;

  /// **'按渠道'**
  String get engineProviderBrowseByChannel;

  /// **'按模型'**
  String get engineProviderBrowseByModel;

  /// **'请求重试次数'**
  String get engineProviderRetryCount;

  /// **'仅在主机判定为可重试时生效。填 0 关闭重试，留空沿用主机设置。'**
  String get engineProviderRetryNote;

  /// **'此渠道使用主机的自定义重试策略，保存时将保留该策略。'**
  String get engineProviderRetryManaged;

  /// **'请输入 0 或正整数'**
  String get engineProviderRetryInvalid;

  /// **'不思考时的参数值'**
  String get engineModelOffValue;

  /// **'留空使用协议默认值。OpenAI 兼容接口若拒绝 reasoning_effort 为 off，清空此项即可。'**
  String get engineModelOffHint;

  /// **'查看搜索服务设置'**
  String get engineSearchViewSettings;

  /// **'下次启动本机引擎时生效'**
  String get engineNetworkProxyHint;

  /// **'本机 DSH 的 HTTP 和 HTTPS 请求将使用这个代理。继承这些设置的工具也会使用它。请只填写信任的地址，不要包含账号密码。清空后沿用原有配置。'**
  String get engineNetworkProxyCaption;

  /// **'请输入不含账号密码的 HTTP 或 HTTPS 代理地址'**
  String get engineNetworkProxyInvalid;

  /// **'进程已启动，正在等待本机引擎就绪…'**
  String get engineWaitingForServer;

  /// **'本机引擎启动时遇到非法指令（SIGILL）。使用虚拟机时，请检查处理器架构和指令转译是否兼容。也可改在宿主设备上运行，或连接远程主机。'**
  String get engineIllegalInstruction;

  /// **'本机启动脚本找不到 existsSync。可尝试仅重装引擎层，保留个人配置和工作区。'**
  String get engineLocalScriptInvalid;

  /// **'重新发起授权'**
  String get engineSubscriptionFreshLogin;

  /// **'浏览器反复要求授权？先关闭旧页面，再重新发起授权。旧链接将失效。'**
  String get engineSubscriptionFreshHint;

  /// **'运行环境在启动 /usr/bin/env 时找不到 libc.so.6。请检查运行时文件是否完整，以及当前系统能否加载该版本的库。'**
  String get engineGuestLibcMissing;

  /// **'上次授权已失效。关闭旧页面，打开新链接继续登录。'**
  String get engineSubscriptionLinkReplaced;

  /// **'动态插件 · 引擎重启后清空'**
  String get featuresCordisSubtitle;

  /// **'这个连接看不到 Cordis'**
  String get featuresCordisUnavailable;

  /// **'没能读取插件'**
  String get featuresCordisReadFailed;

  /// **'还没有动态插件'**
  String get featuresCordisEmpty;

  /// **'插件创建后会出现在这里'**
  String get featuresCordisEmptyHint;

  /// **'当前对话'**
  String get featuresCurrentChat;

  /// **'其他对话'**
  String get featuresOtherChats;

  /// **'新对话将使用「{name}」'**
  String featuresPresetDefaultSet(String name);

  /// **'没能设为默认'**
  String get featuresPresetDefaultFailed;

  /// **'删除「{name}」？'**
  String featuresPresetDeleteTitle(String name);

  /// **'新对话不能再选它，已开始的对话不受影响。'**
  String get featuresPresetDeleteHint;

  /// **'已删除'**
  String get featuresDeleted;

  /// **'没能删除'**
  String get featuresDeleteFailed;

  /// **'已是新对话默认'**
  String get featuresPresetAlreadyDefault;

  /// **'设为新对话默认'**
  String get featuresPresetSetDefault;

  /// **'查看配置'**
  String get featuresPresetViewConfig;

  /// **'复制为新预设'**
  String get featuresPresetDuplicate;

  /// **'先把别的预设设为新对话默认'**
  String get featuresPresetDefaultDeleteHint;

  /// **'Agent 预设'**
  String get featuresAgentPresets;

  /// **'新对话的工具与工作方式'**
  String get featuresAgentPresetsSubtitle;

  /// **'新建'**
  String get featuresNew;

  /// **'没能读取 Agent 预设'**
  String get featuresPresetsReadFailed;

  /// **'加载失败'**
  String get featuresLoadFailed;

  /// **'新对话默认'**
  String get featuresNewChatDefault;

  /// **'（空）'**
  String get featuresEmptyDocument;

  /// **'没能读取'**
  String get featuresReadFailed;

  /// **'今天 {time}'**
  String featuresTodayTime(String time);

  /// **'明天 {time}'**
  String featuresTomorrowTime(String time);

  /// **'昨天 {time}'**
  String featuresYesterdayTime(String time);

  /// **'{rule} · 下次 {time}'**
  String featuresScheduleSummaryNext(String rule, String time);

  /// **'已结束'**
  String get featuresEnded;

  /// **'已结束 · {time} 运行过'**
  String featuresScheduleSummaryEnded(String time);

  /// **'已运行 {span}'**
  String featuresJobElapsed(String span);

  /// **'用时 {span}'**
  String featuresJobDuration(String span);

  /// **'仅可查看'**
  String get featuresPermissionReadOnly;

  /// **'工作区内修改'**
  String get featuresPermissionWorkspaceWrite;

  /// **'完全权限'**
  String get featuresPermissionFullAccess;

  /// **'自动审查'**
  String get featuresPermissionAutoReview;

  /// **'自定义'**
  String get featuresPermissionCustom;

  /// **'只看文件，不做修改'**
  String get featuresPermissionReadOnlyHint;

  /// **'可改工作区内的文件，越界先问你'**
  String get featuresPermissionWorkspaceWriteHint;

  /// **'不再确认，直接执行'**
  String get featuresPermissionFullAccessHint;

  /// **'由模型逐次审查，拿不准再问你'**
  String get featuresPermissionAutoReviewHint;

  /// **'标准模式'**
  String get featuresPresetStandard;

  /// **'PTC 模式'**
  String get featuresPresetPtc;

  /// **'极简模式'**
  String get featuresPresetMinimal;

  /// **'创造模式'**
  String get featuresPresetCreator;

  /// **'代码、文件和资料，适合大多数任务'**
  String get featuresPresetStandardDescription;

  /// **'批量调用工具，再筛选、统计、汇总'**
  String get featuresPresetPtcDescription;

  /// **'只用终端和读图，适合测试对比'**
  String get featuresPresetMinimalDescription;

  /// **'让 Agent 写插件，定制 DSH 本身'**
  String get featuresPresetCreatorDescription;

  /// **'连不上「{name}」'**
  String featuresHostUnreachable(String name);

  /// **'正在连接「{name}」…'**
  String featuresHostConnecting(String name);

  /// **'后台任务'**
  String get featuresJobs;

  /// **'引擎重启后清空'**
  String get featuresJobsSubtitle;

  /// **'没能读取后台任务'**
  String get featuresJobsReadFailed;

  /// **'没有后台任务'**
  String get featuresJobsEmpty;

  /// **'开发服务器这类命令会在这里'**
  String get featuresJobsEmptyHint;

  /// **'已结束 · {count}'**
  String featuresJobsEndedCount(int count);

  /// **'停止这个任务？'**
  String get featuresJobStopTitle;

  /// **'任务已经结束了'**
  String get featuresJobAlreadyEnded;

  /// **'没能停止'**
  String get featuresJobStopFailed;

  /// **'任务输出'**
  String get featuresJobOutput;

  /// **'输出'**
  String get featuresOutput;

  /// **'最近 {count} 行'**
  String featuresJobRecentLines(int count);

  /// **'DSH 任务输出'**
  String get featuresJobOutputSubject;

  /// **'没能读取输出'**
  String get featuresJobOutputReadFailed;

  /// **'等待输出…'**
  String get featuresJobOutputWaiting;

  /// **'没有输出'**
  String get featuresJobOutputEmpty;

  /// **'开启自动审查？'**
  String get featuresPermissionAutoTitle;

  /// **'每次操作由模型判断放不放行，可能误判。'**
  String get featuresPermissionAutoWarning;

  /// **'没能切换'**
  String get featuresSwitchFailed;

  /// **'权限'**
  String get featuresPermissions;

  /// **'执行命令、修改文件前，要不要先问你'**
  String get featuresPermissionsSubtitle;

  /// **'没能读取权限设置'**
  String get featuresPermissionsReadFailed;

  /// **'当前用的是自定义权限，选预设会替换它'**
  String get featuresPermissionCustomHint;

  /// **'工作区指令加载'**
  String get featuresModuleInstructions;

  /// **'时间感知'**
  String get featuresModuleTime;

  /// **'Bash 命令工具'**
  String get featuresModuleBash;

  /// **'持久 Bash 工具'**
  String get featuresModulePersistentBash;

  /// **'PowerShell 命令工具'**
  String get featuresModulePowerShell;

  /// **'文件读写工具'**
  String get featuresModuleFiles;

  /// **'文件搜索工具'**
  String get featuresModuleFileSearch;

  /// **'后台任务工具'**
  String get featuresModuleJobs;

  /// **'自动化任务工具'**
  String get featuresModuleSchedule;

  /// **'本地技能加载'**
  String get featuresModuleLocalSkills;

  /// **'技能加载工具'**
  String get featuresModuleSkillTool;

  /// **'目标管理命令'**
  String get featuresModuleGoalCommand;

  /// **'目标管理工具'**
  String get featuresModuleGoalTool;

  /// **'计划模式'**
  String get featuresModulePlan;

  /// **'上下文压缩'**
  String get featuresModuleCompaction;

  /// **'上下文压缩命令'**
  String get featuresModuleCompactCommand;

  /// **'向用户提问工具'**
  String get featuresModuleAskUser;

  /// **'待办清单工具'**
  String get featuresModuleTodo;

  /// **'网页搜索与读取工具'**
  String get featuresModuleWeb;

  /// **'文件交付工具'**
  String get featuresModulePresent;

  /// **'插件 API 查询工具'**
  String get featuresModuleCordis;

  /// **'子代理委派工具'**
  String get featuresModuleSubagent;

  /// **'子代理控制工具'**
  String get featuresModuleSubagentControl;

  /// **'工作流工具'**
  String get featuresModuleWorkflow;

  /// **'插件管理工具'**
  String get featuresModulePluginManager;

  /// **'插件市场工具'**
  String get featuresModulePluginMarket;

  /// **'工具调用方式'**
  String get featuresModuleToolCalls;

  /// **'持久终端服务'**
  String get featuresModuleTerminal;

  /// **'智能体角色设定'**
  String get featuresModulePersona;

  /// **'子代理委派'**
  String get featuresGroupDelegation;

  /// **'持久终端'**
  String get featuresGroupTerminal;

  /// **'填写标识'**
  String get featuresPresetIdRequired;

  /// **'最多 40 个字符'**
  String get featuresPresetIdLength;

  /// **'只用小写字母、数字和连字符'**
  String get featuresPresetIdFormat;

  /// **'这个标识已被使用'**
  String get featuresPresetIdTaken;

  /// **'{name} 副本'**
  String featuresPresetCopyName(String name);

  /// **'基于'**
  String get featuresPresetBasedOn;

  /// **'填写名称'**
  String get featuresNameRequired;

  /// **'没能打开创造模式'**
  String get featuresCreatorOpenFailed;

  /// **'比如：代码审查'**
  String get featuresPresetNameHint;

  /// **'标识'**
  String get featuresPresetId;

  /// **'小写字母、数字和连字符'**
  String get featuresPresetIdHint;

  /// **'说明'**
  String get featuresPresetDescription;

  /// **'一句话说明它适合做什么'**
  String get featuresPresetDescriptionHint;

  /// **'没能读取预设配置'**
  String get featuresPresetConfigReadFailed;

  /// **'新建 Agent 预设'**
  String get featuresPresetCreateTitle;

  /// **'复制 Agent 预设'**
  String get featuresPresetDuplicateTitle;

  /// **'编辑 Agent 预设'**
  String get featuresPresetEditTitle;

  /// **'正在打开创造模式'**
  String get featuresCreatorOpening;

  /// **'等待引擎连接'**
  String get featuresWaitingEngine;

  /// **'创造模式不可用'**
  String get featuresCreatorUnavailable;

  /// **'开始更新'**
  String get featuresPresetStartUpdate;

  /// **'开始创建'**
  String get featuresPresetStartCreate;

  /// **'系统提示'**
  String get featuresPresetSystemPrompt;

  /// **'你是谁、怎么工作'**
  String get featuresPresetSystemPromptHint;

  /// **'完整替换系统提示'**
  String get featuresPresetReplaceSystemPrompt;

  /// **'工具'**
  String get featuresPresetTools;

  /// **'技能'**
  String get featuresSkills;

  /// **'上下文与模式'**
  String get featuresPresetContextModes;

  /// **'分钟'**
  String get featuresCronMinute;

  /// **'小时'**
  String get featuresCronHour;

  /// **'日期'**
  String get featuresDate;

  /// **'月份'**
  String get featuresCronMonth;

  /// **'星期'**
  String get featuresCronWeekday;

  /// **'填写 5 段 Cron 表达式'**
  String get featuresCronRequired;

  /// **'首尾不能有空格'**
  String get featuresCronWhitespace;

  /// **'需要 5 段，现在是 {count} 段'**
  String featuresCronFieldCount(int count);

  /// **'第 {index} 段（{name}）写法不对'**
  String featuresCronInvalidField(int index, String name);

  /// **'一'**
  String get featuresWeekdayMon;

  /// **'二'**
  String get featuresWeekdayTue;

  /// **'三'**
  String get featuresWeekdayWed;

  /// **'四'**
  String get featuresWeekdayThu;

  /// **'五'**
  String get featuresWeekdayFri;

  /// **'六'**
  String get featuresWeekdaySat;

  /// **'日'**
  String get featuresWeekdaySun;

  /// **'一月'**
  String get featuresMonthJan;

  /// **'二月'**
  String get featuresMonthFeb;

  /// **'三月'**
  String get featuresMonthMar;

  /// **'四月'**
  String get featuresMonthApr;

  /// **'五月'**
  String get featuresMonthMay;

  /// **'六月'**
  String get featuresMonthJun;

  /// **'七月'**
  String get featuresMonthJul;

  /// **'八月'**
  String get featuresMonthAug;

  /// **'九月'**
  String get featuresMonthSep;

  /// **'十月'**
  String get featuresMonthOct;

  /// **'十一月'**
  String get featuresMonthNov;

  /// **'十二月'**
  String get featuresMonthDec;

  /// **'周{day}'**
  String featuresWeekdayName(String day);

  /// **'{first}至{last}'**
  String featuresCronWeekdayRange(String first, String last);

  /// **'每天{months}'**
  String featuresCronEveryDay(String months);

  /// **'每月 {days} 日{months}'**
  String featuresCronMonthDays(String days, String months);

  /// **'每月 {days} 日且{weekdays}{months}'**
  String featuresCronMonthDaysAndWeekdays(String days, String weekdays, String months);

  /// **'每月 {days} 日或{weekdays}{months}'**
  String featuresCronMonthDaysOrWeekdays(String days, String weekdays, String months);

  /// **'{first} 至 {last}'**
  String featuresCronHourRange(String first, String last);

  /// **'每分钟'**
  String get featuresEveryMinute;

  /// **'每 {count} 分钟'**
  String featuresCronEveryMinutes(int count);

  /// **'每小时'**
  String get featuresEveryHour;

  /// **'每小时的第 {minutes} 分钟'**
  String featuresCronHourlyMinutes(String minutes);

  /// **'{hours} 点的每分钟'**
  String featuresCronHoursEveryMinute(String hours);

  /// **'{hours} 点内每 {count} 分钟'**
  String featuresCronHoursEveryMinutes(String hours, int count);

  /// **'每 {count} 小时'**
  String featuresCronEveryHours(int count);

  /// **'{hours} 点的第 {minutes} 分钟'**
  String featuresCronHoursMinutes(String hours, String minutes);

  /// **'每天'**
  String get featuresRepeatDaily;

  /// **'工作日'**
  String get featuresRepeatWeekdays;

  /// **'每周'**
  String get featuresRepeatWeekly;

  /// **'每月'**
  String get featuresRepeatMonthly;

  /// **'间隔'**
  String get featuresRepeatInterval;

  /// **'仅一次'**
  String get featuresRepeatOnce;

  /// **'高级'**
  String get featuresRepeatAdvanced;

  /// **'自定义'**
  String get featuresRepeatCustom;

  /// **'秒'**
  String get featuresIntervalSeconds;

  /// **'时区不可用'**
  String get featuresZoneUnavailable;

  /// **'至少选一天'**
  String get featuresChooseDay;

  /// **'间隔至少为 1'**
  String get featuresIntervalMinimum;

  /// **'至少 1 分钟'**
  String get featuresMinimumMinute;

  /// **'这个时间在该时区不存在'**
  String get featuresTimeDoesNotExist;

  /// **'选一个以后的时间'**
  String get featuresChooseFutureTime;

  /// **'这个表达式不会运行'**
  String get featuresCronNeverRuns;

  /// **'每天 {time}'**
  String featuresRuleDaily(String time);

  /// **'每个工作日 {time}'**
  String featuresRuleWeekdays(String time);

  /// **'每个周末 {time}'**
  String featuresRuleWeekends(String time);

  /// **'每周{days} {time}'**
  String featuresRuleWeekly(String days, String time);

  /// **'每月 {days} 日 {time}'**
  String featuresRuleMonthly(String days, String time);

  /// **'重复'**
  String get featuresRepeat;

  /// **'对话'**
  String get featuresChat;

  /// **'工作区'**
  String get featuresWorkspace;

  /// **'填写指令'**
  String get featuresInstructionRequired;

  /// **'没能保存：{reason}'**
  String featuresScheduleSaveError(String reason);

  /// **'没能创建：{reason}'**
  String featuresScheduleCreateError(String reason);

  /// **'比如：每日站会提醒'**
  String get featuresScheduleNameHint;

  /// **'指令'**
  String get featuresScheduleInstruction;

  /// **'比如：整理昨天的提交，发我摘要'**
  String get featuresScheduleInstructionHint;

  /// **'运行时间'**
  String get featuresScheduleRunTime;

  /// **'去对话里看看'**
  String get featuresScheduleOpenChat;

  /// **'编辑自动化任务'**
  String get featuresScheduleEditTitle;

  /// **'新建自动化任务'**
  String get featuresScheduleCreateTitle;

  /// **'正在保存'**
  String get featuresScheduleSaving;

  /// **'正在对话里创建'**
  String get featuresScheduleCreating;

  /// **'时间'**
  String get featuresTime;

  /// **'未选'**
  String get featuresNotSelected;

  /// **'{days} 日'**
  String featuresMonthDaysLabel(String days);

  /// **'时区'**
  String get featuresTimeZone;

  /// **'在哪里运行'**
  String get featuresScheduleRunLocation;

  /// **'刚建的对话'**
  String get featuresJustCreatedChat;

  /// **'模型'**
  String get featuresModel;

  /// **'引擎没有接受这个请求'**
  String get featuresRequestRefused;

  /// **'这个任务已经不在了'**
  String get featuresScheduleNotFound;

  /// **'任务已结束，不能再改'**
  String get featuresScheduleEndedError;

  /// **'任务刚被改过，返回后再试'**
  String get featuresScheduleConflict;

  /// **'名称和指令不能为空，名称最多 120 字'**
  String get featuresScheduleInvalidPrompt;

  /// **'运行时间不对'**
  String get featuresScheduleInvalidTime;

  /// **'间隔至少 1 分钟'**
  String get featuresScheduleIntervalTooShort;

  /// **'时间超出范围'**
  String get featuresScheduleTimeOutOfRange;

  /// **'这个对话收不到自动化任务'**
  String get featuresScheduleSubagentError;

  /// **'每'**
  String get featuresEvery;

  /// **'Cron 表达式'**
  String get featuresCronExpression;

  /// **'分  时  日  月  周'**
  String get featuresCronFieldGuide;

  /// **'（{city}时间）'**
  String featuresZoneTimeSuffix(String city);

  /// **'接下来（本机时间）'**
  String get featuresScheduleNextLocal;

  /// **'接下来'**
  String get featuresScheduleNext;

  /// **'{day} 日'**
  String featuresMonthDayChoice(int day);

  /// **'常用'**
  String get featuresZonesCommon;

  /// **'全部'**
  String get featuresZonesAll;

  /// **'搜索城市、时区或 UTC 偏移'**
  String get featuresZoneSearchHint;

  /// **'没有匹配的时区'**
  String get featuresZonesNoMatch;

  /// **'协调世界时'**
  String get featuresZoneUTC;

  /// **'上海'**
  String get featuresZoneShanghai;

  /// **'乌鲁木齐'**
  String get featuresZoneUrumqi;

  /// **'香港'**
  String get featuresZoneHongKong;

  /// **'澳门'**
  String get featuresZoneMacau;

  /// **'台北'**
  String get featuresZoneTaipei;

  /// **'东京'**
  String get featuresZoneTokyo;

  /// **'首尔'**
  String get featuresZoneSeoul;

  /// **'新加坡'**
  String get featuresZoneSingapore;

  /// **'吉隆坡'**
  String get featuresZoneKualaLumpur;

  /// **'曼谷'**
  String get featuresZoneBangkok;

  /// **'胡志明市'**
  String get featuresZoneHoChiMinh;

  /// **'雅加达'**
  String get featuresZoneJakarta;

  /// **'马尼拉'**
  String get featuresZoneManila;

  /// **'加尔各答'**
  String get featuresZoneKolkata;

  /// **'迪拜'**
  String get featuresZoneDubai;

  /// **'耶路撒冷'**
  String get featuresZoneJerusalem;

  /// **'伦敦'**
  String get featuresZoneLondon;

  /// **'都柏林'**
  String get featuresZoneDublin;

  /// **'里斯本'**
  String get featuresZoneLisbon;

  /// **'巴黎'**
  String get featuresZoneParis;

  /// **'柏林'**
  String get featuresZoneBerlin;

  /// **'马德里'**
  String get featuresZoneMadrid;

  /// **'罗马'**
  String get featuresZoneRome;

  /// **'阿姆斯特丹'**
  String get featuresZoneAmsterdam;

  /// **'苏黎世'**
  String get featuresZoneZurich;

  /// **'斯德哥尔摩'**
  String get featuresZoneStockholm;

  /// **'华沙'**
  String get featuresZoneWarsaw;

  /// **'雅典'**
  String get featuresZoneAthens;

  /// **'伊斯坦布尔'**
  String get featuresZoneIstanbul;

  /// **'莫斯科'**
  String get featuresZoneMoscow;

  /// **'开罗'**
  String get featuresZoneCairo;

  /// **'约翰内斯堡'**
  String get featuresZoneJohannesburg;

  /// **'拉各斯'**
  String get featuresZoneLagos;

  /// **'纽约'**
  String get featuresZoneNewYork;

  /// **'多伦多'**
  String get featuresZoneToronto;

  /// **'芝加哥'**
  String get featuresZoneChicago;

  /// **'丹佛'**
  String get featuresZoneDenver;

  /// **'凤凰城'**
  String get featuresZonePhoenix;

  /// **'洛杉矶'**
  String get featuresZoneLosAngeles;

  /// **'温哥华'**
  String get featuresZoneVancouver;

  /// **'安克雷奇'**
  String get featuresZoneAnchorage;

  /// **'墨西哥城'**
  String get featuresZoneMexicoCity;

  /// **'波哥大'**
  String get featuresZoneBogota;

  /// **'利马'**
  String get featuresZoneLima;

  /// **'圣地亚哥'**
  String get featuresZoneSantiago;

  /// **'圣保罗'**
  String get featuresZoneSaoPaulo;

  /// **'布宜诺斯艾利斯'**
  String get featuresZoneBuenosAires;

  /// **'檀香山'**
  String get featuresZoneHonolulu;

  /// **'奥克兰'**
  String get featuresZoneAuckland;

  /// **'悉尼'**
  String get featuresZoneSydney;

  /// **'墨尔本'**
  String get featuresZoneMelbourne;

  /// **'布里斯班'**
  String get featuresZoneBrisbane;

  /// **'珀斯'**
  String get featuresZonePerth;

  /// **'已创建'**
  String get featuresScheduleCreated;

  /// **'没能读取自动化任务'**
  String get featuresSchedulesReadFailed;

  /// **'还没有自动化任务'**
  String get featuresSchedulesEmpty;

  /// **'到点自动发进对话，替你跑一遍'**
  String get featuresSchedulesEmptyHint;

  /// **'新建任务'**
  String get featuresScheduleNewTask;

  /// **'没有匹配的任务'**
  String get featuresSchedulesNoMatch;

  /// **'没有开启中的任务'**
  String get featuresSchedulesNoActive;

  /// **'没有已结束的任务'**
  String get featuresSchedulesNoEnded;

  /// **'自动化任务'**
  String get featuresSchedules;

  /// **'到点自动发进原来的对话'**
  String get featuresSchedulesSubtitle;

  /// **'搜索任务'**
  String get featuresSchedulesSearch;

  /// **'全部 {count}'**
  String featuresSchedulesAllCount(int count);

  /// **'未命名任务'**
  String get featuresScheduleUntitled;

  /// **'已发进对话'**
  String get featuresScheduleSent;

  /// **'查看'**
  String get featuresView;

  /// **'没能发送'**
  String get featuresSendFailed;

  /// **'删除这个任务？'**
  String get featuresScheduleDeleteTitle;

  /// **'会停止之后的运行，并删掉它的运行记录。原来的对话不受影响。'**
  String get featuresScheduleDeleteHint;

  /// **'任务已删除'**
  String get featuresScheduleDeleted;

  /// **'已开启'**
  String get featuresScheduleActive;

  /// **'运行'**
  String get featuresScheduleRun;

  /// **'下次'**
  String get featuresScheduleNextRun;

  /// **'上次'**
  String get featuresScheduleLastRun;

  /// **'规则'**
  String get featuresScheduleRule;

  /// **'关联对话'**
  String get featuresScheduleLinkedChat;

  /// **'对话已删除'**
  String get featuresScheduleChatDeleted;

  /// **'首次运行时创建对话'**
  String get featuresScheduleChatFirstRun;

  /// **'每次运行都新建对话'**
  String get featuresScheduleChatEachRun;

  /// **'同一对话里的其他任务也会静音。确认和提问仍按原设置提醒。'**
  String get featuresScheduleMuteChatHint;

  /// **'编辑任务'**
  String get featuresScheduleEdit;

  /// **'立即运行'**
  String get featuresScheduleRunNow;

  /// **'运行记录'**
  String get featuresScheduleHistory;

  /// **'还没有运行过'**
  String get featuresScheduleNeverRun;

  /// **'记录不可用'**
  String get featuresScheduleHistoryUnavailable;

  /// **'没能读取运行记录'**
  String get featuresScheduleHistoryReadFailed;

  /// **'删除任务'**
  String get featuresScheduleDelete;

  /// **'已存到 {path}'**
  String featuresExportSavedTo(String path);

  /// **'导出对话日志'**
  String get featuresExportTitle;

  /// **'打包成一个 ZIP，用于反馈或备份'**
  String get featuresExportSubtitle;

  /// **'这个连接导不了'**
  String get featuresExportUnavailable;

  /// **'附在问题反馈里，或发给自己'**
  String get featuresExportShareHint;

  /// **'存到「下载」'**
  String get featuresExportSaveDownloads;

  /// **'存进 下载/DSH-Go'**
  String get featuresExportDownloadsHint;

  /// **'含这个对话和子代理的全部记录与附件'**
  String get featuresExportContents;

  /// **'在对话里用'**
  String get featuresSkillUseHere;

  /// **'新对话里用'**
  String get featuresSkillUseNew;

  /// **'输入 /技能名 调用'**
  String get featuresSkillsCallHint;

  /// **'没能读取技能'**
  String get featuresSkillsReadFailed;

  /// **'这个对话还没有技能'**
  String get featuresSkillsEmpty;

  /// **'放进 .dsh/skills 的技能会出现在这里'**
  String get featuresSkillsEmptyHint;

  /// **'来自项目和 ~/.dsh 下的 skills 目录'**
  String get featuresSkillsSourceHint;

  /// **'适用：{usage}'**
  String featuresSkillUsage(String usage);

  /// **'仅手动'**
  String get featuresSkillManual;

  /// **'产出的文件，共 {count} 个，查看全部'**
  String featuresArtifactsSemantic(int count);

  /// **'产出的文件'**
  String get featuresArtifactsTitle;

  /// **'全部 {count} 个'**
  String featuresArtifactsAllCount(int count);

  /// **'{count} 个'**
  String featuresArtifactsCount(int count);

  /// **'还没有文件'**
  String get featuresArtifactsNoFiles;

  /// **'{count} 个文件 · 交付的和生成的'**
  String featuresArtifactsTotal(int count);

  /// **'还没有产出文件'**
  String get featuresArtifactsEmpty;

  /// **'AI 交付或生成的文件会出现在这里'**
  String get featuresArtifactsEmptyHint;

  /// **'、'**
  String get featuresListSeparator;

  /// **'{title}：{reason}'**
  String featuresErrorReason(String title, String reason);

  /// **'{year}年{date}'**
  String featuresYearDate(int year, String date);

  /// **'{date} {week} {time}'**
  String featuresDateWeekdayTime(String date, String week, String time);

  /// **'{date} 周{day}'**
  String featuresDateWeekday(String date, String day);

  /// **'{rule} · {date} {time}'**
  String featuresOnceDescription(String rule, String date, String time);

  /// **'（{months}）'**
  String featuresCronMonthSuffix(String months);

  /// **'每 {count} 秒'**
  String featuresRuleIntervalSeconds(int count);

  /// **'每 {count} 分钟'**
  String featuresRuleIntervalMinutes(int count);

  /// **'每 {count} 小时'**
  String featuresRuleIntervalHours(int count);

  /// **'已开启 {count}'**
  String featuresSchedulesActiveCount(int count);

  /// **'已结束 {count}'**
  String featuresSchedulesEndedCount(int count);

  /// **'只保留最近 {days} 天、最多 {count} 条'**
  String featuresScheduleRetention(int days, int count);

  /// **'只保留最近 {days} 天、最多 — 条'**
  String featuresScheduleRetentionUnknown(int days);

  /// **'第 {turn} 轮 · 交付'**
  String featuresArtifactsDeliveredTurn(int turn);

  /// **'第 {turn} 轮 · 生成'**
  String featuresArtifactsGeneratedTurn(int turn);

  /// **'新建 Agent 预设「{name}」（{id}）：在工作区写下这两个文件（内容原样），再用 plugin_manager 的 install_bundle 安装 `{directory}` 目录。只做这些。\n\n'**
  String featuresPresetCreateRequest(String name, String id, String directory);

  /// **'更新 Agent 预设「{name}」（{id}）：在工作区写下这两个文件（内容原样），用 plugin_manager 先移除组合包 `{replacing}`，再用 install_bundle 安装 `{directory}` 目录。只做这些。\n\n'**
  String featuresPresetUpdateRequest(String name, String id, String replacing, String directory);

  /// **'{city} · 本机'**
  String featuresZoneThisPhone(String city);

  /// **'新对话的默认权限已失效'**
  String get featuresPermissionResetHint;

  /// **'恢复默认'**
  String get featuresPermissionResetDefault;

  /// **'导入技能'**
  String get featuresSkillImport;

  /// **'请选择含有 name 字段的 SKILL.md 或含技能的 .dshgo 方案文件。'**
  String get featuresSkillImportHint;

  /// **'查看 SKILL.md'**
  String get featuresSkillRead;

  /// **'刷新技能列表'**
  String get featuresSkillsRefresh;

  /// **'主机默认'**
  String get featuresHostDefault;

  /// **'设为主机默认'**
  String get featuresPresetSetHostDefault;

  /// **'此预设用于专用入口。设为主机默认后，普通新对话仍会使用可选列表中的第一个预设。'**
  String get featuresPresetHostOnlyHint;

  /// **'已更新主机默认预设'**
  String get featuresPresetHostDefaultSet;

  /// **'刷新自动化任务'**
  String get featuresSchedulesRefresh;

  /// **'声音与触感'**
  String get feelSection;

  /// **'触感反馈'**
  String get feelHaptics;

  /// **'点按和切换时轻震；完成、等你确认、提问、出错各有自己的节奏'**
  String get feelHapticsHint;

  /// **'点击触感强度'**
  String get feelTouchStrength;

  /// **'再次点按已选档位可试震。实际强度取决于设备。'**
  String get feelTouchStrengthHint;

  /// **'轻'**
  String get feelTouchLight;

  /// **'标准'**
  String get feelTouchStandard;

  /// **'强'**
  String get feelTouchStrong;

  /// **'开屏震动'**
  String get feelLaunchHaptics;

  /// **'默认启动动画播放时轻震，不影响启动音'**
  String get feelLaunchHapticsHint;

  /// **'开屏,震动,振动,启动震动,启动振动,开屏动画,触感'**
  String get searchKwFeelLaunchHaptics;

  /// **'回复输出时轻震'**
  String get feelStreamHaptics;

  /// **'回复出来时跟着轻震：文字很轻，新段落稍重，代码更脆，工具开始和返回各一下'**
  String get feelStreamHapticsHint;

  /// **'此设备上的连续轻震可能变成持续振动，默认关闭。可手动开启试用。'**
  String get feelStreamHapticsCoarse;

  /// **'界面音效'**
  String get feelSounds;

  /// **'发送、回复完成或停下、等你确认、提问、出错、拨开关、长按、语音开关和切换模式时的提示音；跟随媒体音量，在 App 里按音量键就能调，手机静音或振动时不响'**
  String get feelSoundsHint;

  /// **'发送、回复完成或停下、等你确认、提问、出错、拨开关、长按、语音开关和切换模式时的提示音；跟随铃声音量，静音模式下不响'**
  String get feelSoundsHintIos;

  /// **'启动音'**
  String get feelLaunchSound;

  /// **'打开 App 时，启动画面配一段短音'**
  String get feelLaunchSoundHint;

  /// **'震动,振动,触感,触觉,马达,线性马达,haptic'**
  String get searchKwFeelHaptics;

  /// **'声音,音效,提示音,完成提示,静音,音量,媒体音量,铃声,sound'**
  String get searchKwFeelSounds;

  /// **'启动音,开机音,启动音效,启动动画,开屏,launch sound'**
  String get searchKwFeelLaunchSound;

  /// **'图片'**
  String get fileImageName;

  /// **'分享的文字.txt'**
  String get fileSharedText;

  /// **'对话'**
  String get fileChatFallback;

  /// **'传文件到电脑'**
  String get fileUploadToHost;

  /// **'原文件不压缩，放进这个对话在电脑上的工作区根目录'**
  String get fileUploadToHostHint;

  /// **'正在传 {done}/{total}：{name}'**
  String fileUploadProgress(int done, int total, String name);

  /// **'已传到电脑：{names}'**
  String fileUploadDone(String names);

  /// **'没能传到电脑'**
  String get fileUploadFailed;

  /// **'{percent}% · {name}'**
  String fileUploadPercent(int percent, String name);

  /// **'排序与显示'**
  String get fileDisplayOptions;

  /// **'按名称'**
  String get fileSortByName;

  /// **'最近修改优先'**
  String get fileSortRecent;

  /// **'大文件优先'**
  String get fileSortLargest;

  /// **'显示隐藏文件和文件夹'**
  String get fileShowHidden;

  /// **'此文件夹仅有隐藏项'**
  String get fileHiddenOnly;

  /// **'预览正文'**
  String get fileWordText;

  /// **'查看 PDF 版式'**
  String get fileWordLayout;

  /// **'正文预览省略了图片和原版式。'**
  String get fileWordTextNote;

  /// **'最近查看'**
  String get fileRecentlyViewed;

  /// **'清除本对话的文件浏览记录'**
  String get fileClearRecentlyViewed;

  /// **'Ubuntu 目录共享'**
  String get fileSharingTitle;

  /// **'开放工作区共享'**
  String get fileSharingWorkspaceTitle;

  /// **'允许外部文件管理器或其他应用读写 /root/workspace（支持引擎运行期并发访问）。'**
  String get fileSharingWorkspaceHint;

  /// **'已开放：外部支持 SAF 的应用可读写 /root/workspace。'**
  String get fileSharingWorkspaceActive;

  /// **'Ubuntu 根目录（维护模式）'**
  String get fileSharingRootMaintenanceTitle;

  /// **'高危：停机并锁定引擎启动，供外部文件管理器读写完整 rootfs 抢修系统库或配置。'**
  String get fileSharingRootMaintenanceHint;

  /// **'已开启维护模式：引擎启动已锁定，用完请及时关闭。'**
  String get fileSharingRootMaintenanceActive;

  /// **'在文件管理器中查看'**
  String get fileSharingOpenFilesTitle;

  /// **'仅通过 Android 存储访问框架（SAF）开放，电脑 USB（MTP）不会显示此目录。'**
  String get fileSharingOpenFilesHint;

  /// **'处理中…'**
  String get fileSharingWorking;

  /// **'开启 Ubuntu 根目录维护模式？'**
  String get fileSharingEnableRootTitle;

  /// **'开启后将先彻底停止 Ubuntu 与 DSH 引擎，维护期间会锁定引擎启动入口，防止外部修改系统文件时冲突。\n\n完整 rootfs（含系统库、脚本和配置目录）将通过 SAF 对你授权的外部文件管理器开放读写。抢修或替换文件完成后，请立即关闭维护模式恢复启动。'**
  String get fileSharingEnableRootBody;

  /// **'停机并开启维护模式'**
  String get fileSharingEnableRootConfirm;

  /// **'关闭维护模式并恢复启动'**
  String get fileSharingDisableRootTitle;

  /// **'Ubuntu 根目录维护模式已开启'**
  String get fileSharingBannerTitle;

  /// **'引擎启动已锁定，外部文件管理器现可读写 rootfs。修复完成后请关闭维护模式。'**
  String get fileSharingBannerBody;

  /// **'挂载说明'**
  String get fileSharingBannerOpen;

  /// **'关闭并恢复启动'**
  String get fileSharingBannerExitAndStart;

  /// **'仅关闭维护模式'**
  String get fileSharingBannerExitOnly;

  /// **'如何挂载 DSH Go 目录'**
  String get fileSharingMountGuideTitle;

  /// **'当前系统未提供原生文件选择器入口（常见于部分国产定制系统），请使用支持 SAF 的外部文件管理器手动挂载：\n\n1. 打开 MT 管理器或 Material Files\n2. 在侧边栏选择「添加本地存储」/「存储访问框架」\n3. 在列表中选择「DSH Go」对应的工作区或根目录完成授权\n\n提示：电脑通过 USB（MTP）连接手机时不会显示此目录；关闭上方开关后会立即断开旧书签权限。'**
  String get fileSharingMountGuideBody;

  /// **'请先开启「开放工作区共享」或「Ubuntu 根目录（维护模式）」，再前往外部文件管理器挂载。'**
  String get fileSharingMountGuideEnableFirst;

  /// **'根目录维护模式'**
  String get fileSharingFailureAction;

  /// **'根目录维护模式已开启（已锁定启动）'**
  String get fileSharingEngineLocked;

  /// **'当前版本不支持 Ubuntu 目录共享，请更新 App。'**
  String get fileSharingUnavailable;

  /// **'保存共享开关失败，请稍后重试。'**
  String get fileSharingSaveFailed;

  /// **'根目录维护模式已开启，请先关闭维护模式再启动引擎。'**
  String get fileSharingErrorLocked;

  /// **'操作未完成，请查看引擎状态和日志。'**
  String get fileSharingErrorFailed;

  /// **'备份家目录'**
  String get fileSharingBackupTitle;

  /// **'将 /root 下的文件另存为 ZIP，包含隐藏文件。'**
  String get fileSharingBackupHint;

  /// **'ZIP 未加密，可能包含聊天记录、密钥和登录信息。请选择你信任的位置，不要把备份发给别人。\n\n会跳过符号链接和特殊文件。保存完成前请保持维护模式，避免编辑文件。'**
  String get fileSharingBackupBody;

  /// **'已备份 {files} 个文件，跳过 {skipped} 项。'**
  String fileSharingBackupSaved(int files, int skipped);

  /// **'未完成备份。请检查维护模式和可用空间，删除不完整的 ZIP 后重试。'**
  String get fileSharingBackupFailed;

  /// **'请选择 DSH Go 共享目录以外的位置。'**
  String get fileSharingBackupDestination;

  /// **'无法选择保存位置。请确认维护模式已开启，或用文件管理器手动复制。'**
  String get fileSharingBackupUnavailable;

  /// **'仅备份 /root/.dsh'**
  String get fileSharingBackupDshOnly;

  /// **'包含此目录下可读的会话、历史缓存和配置，不含工作区等其他目录。'**
  String get fileSharingBackupDshOnlyHint;

  /// **'登录论坛'**
  String get remoteForumSignIn;

  /// **'发帖、回复、点赞'**
  String get remoteForumSignInBenefits;

  /// **'在浏览器里完成登录'**
  String get remoteForumFinishSignIn;

  /// **'重新打开浏览器'**
  String get remoteReopenBrowser;

  /// **'论坛设置'**
  String get remoteForumSettings;

  /// **'论坛账号'**
  String get remoteForumAccount;

  /// **'话题'**
  String get remoteForumTopic;

  /// **'获赞'**
  String get remoteForumLikesReceived;

  /// **'访问天数'**
  String get remoteForumDaysVisited;

  /// **'通知'**
  String get remoteForumNotifications;

  /// **'{count} 条未读'**
  String remoteForumUnreadCount(int count);

  /// **'地址不对'**
  String get remoteForumErrAddress;

  /// **'论坛地址'**
  String get remoteForumAddress;

  /// **'默认：{host}'**
  String remoteForumDefaultAddress(String host);

  /// **'恢复默认'**
  String get remoteRestoreDefault;

  /// **'正在上传图片…'**
  String get remoteForumUploadingImage;

  /// **'图片没传上去'**
  String get remoteForumErrUploadImage;

  /// **'先写标题'**
  String get remoteForumTitleRequired;

  /// **'选一个分类'**
  String get remoteForumCategoryRequired;

  /// **'写点内容再发'**
  String get remoteForumBodyRequired;

  /// **'回复 @{username} · {title}'**
  String remoteForumReplyCaption(String username, String title);

  /// **'新话题'**
  String get remoteForumNewTopic;

  /// **'标题'**
  String get remoteForumTitle;

  /// **'写点什么，支持 Markdown'**
  String get remoteForumComposerHint;

  /// **'发布'**
  String get remoteForumPublish;

  /// **'图片'**
  String get remoteForumImage;

  /// **'附上分享码'**
  String get remoteForumAttachShareCode;

  /// **'已提交，审核后可见'**
  String get remoteForumPendingApproval;

  /// **'最新'**
  String get remoteForumLatest;

  /// **'热门'**
  String get remoteForumTop;

  /// **'没能打开论坛'**
  String get remoteForumErrOpen;

  /// **'还没有话题'**
  String get remoteForumNoTopics;

  /// **'发帖'**
  String get remoteForumPost;

  /// **'论坛'**
  String get remoteForum;

  /// **'通知，{count} 条未读'**
  String remoteForumNotificationsUnread(int count);

  /// **'搜索'**
  String get remoteForumSearch;

  /// **'搜索话题和帖子'**
  String get remoteForumSearchHint;

  /// **'已登录论坛'**
  String get remoteForumSignedIn;

  /// **'登录后查看通知'**
  String get remoteForumSignInForNotifications;

  /// **'没能读取通知'**
  String get remoteForumErrNotifications;

  /// **'还没有通知'**
  String get remoteForumNoNotifications;

  /// **'全部已读'**
  String get remoteForumMarkAllRead;

  /// **'有人'**
  String get remoteForumSomeone;

  /// **'{who} 提到了你'**
  String remoteForumNotificationMention(String who);

  /// **'{who} 提到了你所在的群组'**
  String remoteForumNotificationGroupMention(String who);

  /// **'{who} 回复了你'**
  String remoteForumNotificationReply(String who);

  /// **'{who} 引用了你'**
  String remoteForumNotificationQuote(String who);

  /// **'{who} 编辑了你的帖子'**
  String remoteForumNotificationEdit(String who);

  /// **'{who} 等 {count} 人赞了你'**
  String remoteForumNotificationLikes(String who, int count);

  /// **'{who} 赞了你'**
  String remoteForumNotificationLike(String who);

  /// **'{who} 赞了你的 {count} 个帖子'**
  String remoteForumNotificationLikedPosts(String who, int count);

  /// **'{who} 回应了你'**
  String remoteForumNotificationReaction(String who);

  /// **'{who} 发来私信'**
  String remoteForumNotificationMessage(String who);

  /// **'{who} 邀请你加入私信'**
  String remoteForumNotificationMessageInvite(String who);

  /// **'{who} 邀请你参与话题'**
  String remoteForumNotificationTopicInvite(String who);

  /// **'{who} 发了新回复'**
  String remoteForumNotificationNewReply(String who);

  /// **'{who} 发了新话题'**
  String remoteForumNotificationNewTopic(String who);

  /// **'{who} 链接了你的帖子'**
  String remoteForumNotificationLink(String who);

  /// **'获得徽章「{badge}」'**
  String remoteForumNotificationBadge(String badge);

  /// **'{who} 移动了你的帖子'**
  String remoteForumNotificationMoved(String who);

  /// **'书签提醒'**
  String get remoteForumBookmarkReminder;

  /// **'话题提醒'**
  String get remoteForumTopicReminder;

  /// **'你的帖子已通过审核'**
  String get remoteForumPostApproved;

  /// **'论坛有待处理的问题'**
  String get remoteForumAdminProblems;

  /// **'新通知'**
  String get remoteForumNewNotification;

  /// **'未读'**
  String get remoteForumUnread;

  /// **'没能打开分享码'**
  String get remoteForumErrShareCode;

  /// **'投票'**
  String get remoteForumPoll;

  /// **'视频'**
  String get remoteForumVideo;

  /// **'嵌入内容'**
  String get remoteForumEmbed;

  /// **'去网页版投票'**
  String get remoteForumVoteOnWeb;

  /// **'没能搜索'**
  String get remoteForumErrSearch;

  /// **'没有找到「{term}」'**
  String remoteForumNoSearchResults(String term);

  /// **'已取消书签'**
  String get remoteForumBookmarkRemoved;

  /// **'已加入书签'**
  String get remoteForumBookmarkAdded;

  /// **'已复制链接'**
  String get remoteLinkCopied;

  /// **'没能打开这个话题'**
  String get remoteForumErrTopic;

  /// **'话题已关闭'**
  String get remoteForumTopicClosed;

  /// **'写回复…'**
  String get remoteForumReplyHint;

  /// **'登录后回复'**
  String get remoteForumSignInToReply;

  /// **'回复 @{username}'**
  String remoteForumReplyTo(String username);

  /// **'帖子已删除'**
  String get remoteForumPostDeleted;

  /// **'帖子已被隐藏'**
  String get remoteForumPostHidden;

  /// **'取消点赞'**
  String get remoteForumUnlike;

  /// **'点赞'**
  String get remoteForumLike;

  /// **'取消书签'**
  String get remoteForumRemoveBookmark;

  /// **'书签'**
  String get remoteForumBookmark;

  /// **'置顶了话题'**
  String get remoteForumActionPinned;

  /// **'取消了置顶'**
  String get remoteForumActionUnpinned;

  /// **'关闭了话题'**
  String get remoteForumActionClosed;

  /// **'重新开放了话题'**
  String get remoteForumActionReopened;

  /// **'话题已自动关闭'**
  String get remoteForumActionAutoClosed;

  /// **'话题已自动开放'**
  String get remoteForumActionAutoOpened;

  /// **'归档了话题'**
  String get remoteForumActionArchived;

  /// **'取消了归档'**
  String get remoteForumActionUnarchived;

  /// **'公开了话题'**
  String get remoteForumActionListed;

  /// **'隐藏了话题'**
  String get remoteForumActionUnlisted;

  /// **'拆分了话题'**
  String get remoteForumActionSplit;

  /// **'设为横幅'**
  String get remoteForumActionBanner;

  /// **'取消了横幅'**
  String get remoteForumActionRemoveBanner;

  /// **'更新了话题'**
  String get remoteForumActionUpdated;

  /// **'正在加载'**
  String get remoteLoading;

  /// **'刚刚'**
  String get remoteForumJustNow;

  /// **'{count} 分钟前'**
  String remoteForumMinutesAgo(int count);

  /// **'{count} 小时前'**
  String remoteForumHoursAgo(int count);

  /// **'{count} 天前'**
  String remoteForumDaysAgo(int count);

  /// **'{count} 回复'**
  String remoteForumReplyCount(int count);

  /// **'{count} 条新回复'**
  String remoteForumNewReplyCount(int count);

  /// **'新'**
  String get remoteForumNew;

  /// **'{error} · 重试'**
  String remoteForumErrorRetry(String error);

  /// **'没有更多了'**
  String get remoteForumNoMore;

  /// **'{count, plural, other{{label} 回复}}'**
  String remoteForumCompactReplies(int count, String label);

  /// **'{count, plural, other{{label} 浏览}}'**
  String remoteForumCompactViews(int count, String label);

  /// **'{year}年{month}月{day}日'**
  String remoteForumYearDate(int year, String month, int day);

  /// **'{value}万'**
  String remoteForumTenThousands(String value);

  /// **'，'**
  String get remoteForumSemanticsSeparator;

  /// **'有工具调用中断、结果未知（可能已执行）。先处理它们，才能继续在此对话调用工具。'**
  String get harmonyUnknownResults;

  /// **'处理'**
  String get harmonyUnknownResultsReview;

  /// **'这些工具调用的结果未知'**
  String get harmonyUnknownResultsTitle;

  /// **'{tools}\n\n等待结果时应用中断，上述操作可能已执行，建议先核实（例如文件是否已改）。\n\n选择继续不会重跑这些调用，也不会将它们记为成功。'**
  String harmonyUnknownResultsBody(String tools);

  /// **'继续这个对话'**
  String get harmonyUnknownResultsContinue;

  /// **'情况变了，请再看一遍。'**
  String get harmonyUnknownResultsChanged;

  /// **'没有确认成功，请再试一次。'**
  String get harmonyUnknownResultsFailed;

  /// **'本机引擎无法记录工具状态，工具调用已暂停，请重启引擎后重试。'**
  String get harmonyCallsNotRecorded;

  /// **'各项功能用到的系统权限'**
  String get harmonyAccessSubtitle;

  /// **'应用在运行时，回复跑完、需要确认会提醒你'**
  String get harmonyNotifyWhy;

  /// **'权限一览,授权,麦克风,通知权限,回复提醒,语音输入,补开权限'**
  String get harmonyKwSystemAccess;

  /// **'应用离开屏幕后，本机的对话很快会暂停'**
  String get harmonyBackgroundSubtitle;

  /// **'离开屏幕后'**
  String get harmonyBackgroundAway;

  /// **'进行中的对话短暂运行后会随应用暂停（时长由系统决定），切回 App 后会尽量续跑'**
  String get harmonyBackgroundLocal;

  /// **'长任务'**
  String get harmonyBackgroundLong;

  /// **'把应用留在屏幕上'**
  String get harmonyBackgroundStay;

  /// **'离开屏幕后本机引擎很快会暂停'**
  String get harmonyEngineBackgroundHint;

  /// **'后台,保活,挂起,暂停,被杀,杀后台'**
  String get harmonyKwBackground;

  /// **'对话在后台可能暂停过'**
  String get harmonyPausedInBackground;

  /// **'仅在应用运行时能发出提醒；切到后台很快会被系统挂起，期间无法提醒'**
  String get harmonyAlertsRequirement;

  /// **'这个版本没有进度通知'**
  String get harmonyLiveUnavailable;

  /// **'本机定时任务仅在应用运行时触发；应用挂起期间到点不会执行'**
  String get harmonySchedulesLocal;

  /// **'这个版本没有这个页面'**
  String get harmonyPageUnavailable;

  /// **'没能打开系统设置。到「设置 → 通知和状态栏 → DSH Go」里开启'**
  String get harmonyNotificationSettingsFailed;

  /// **'这个版本没有这项功能'**
  String get harmonySearchUnavailable;

  /// **'密钥'**
  String get harmonyCredentialsSection;

  /// **'已保存的密钥无法读取'**
  String get harmonyCredentialsUnreadable;

  /// **'已保存的密钥无法读取。到「设置 → 隐私与分享」清除后再试'**
  String get harmonyCredentialsUnreadableHint;

  /// **'清除已保存的密钥'**
  String get harmonyCredentialsClear;

  /// **'清除密钥'**
  String get harmonyCredentialsClearAction;

  /// **'已清除，请重新填写或登录'**
  String get harmonyCredentialsCleared;

  /// **'没能清除，再试一次'**
  String get harmonyCredentialsClearFailed;

  /// **'没能更换。使用自定义主题或应用分身时不能换桌面图标'**
  String get harmonyIconChangeFailed;

  /// **'没有正常退出'**
  String get harmonyEngineUnclean;

  /// **'引擎没有正常退出'**
  String get harmonyFailureUnclean;

  /// **'可能是被系统回收、手动关闭，或引擎异常，具体原因不明。'**
  String get harmonyFailureUncleanHint;

  /// **'已连续异常多次，引擎暂停自动启动。可手动重试，或换方式启动。'**
  String get harmonyFailureHeld;

  /// **'主机列表、App 设置和已保存密钥不受影响。确认后会重启 App 并在启动时完成重置。'**
  String get harmonyResetKept;

  /// **'重置已记下，App 正在重新打开'**
  String get harmonyResetReopening;

  /// **'还差重新打开 App'**
  String get harmonyResetCommittedTitle;

  /// **'重置已登记，将在下次打开 App 时完成。可立即重开，或稍后手动重开。'**
  String get harmonyResetCommittedBody;

  /// **'不确定重置有没有记下'**
  String get harmonyResetUnknownTitle;

  /// **'请重开 App：已记下会自动重置，未记下则对话和文件都在。'**
  String get harmonyResetUnknownBody;

  /// **'没有重置'**
  String get harmonyResetNotCommittedTitle;

  /// **'对话和文件都还在。引擎已经停了，重新打开 App 后恢复。'**
  String get harmonyResetNotCommittedBody;

  /// **'正在安装运行环境，装完再试'**
  String get harmonyResetInstalling;

  /// **'已经有一次重置在等'**
  String get harmonyResetOlderPendingTitle;

  /// **'重新打开 App 完成它。这次的选择没有生效。'**
  String get harmonyResetOlderPendingBody;

  /// **'重新打开'**
  String get harmonyReopenApp;

  /// **'重置还没完成'**
  String get harmonyResetPendingTitle;

  /// **'重新打开 App 继续。在这之前本机引擎不会启动。'**
  String get harmonyResetPendingBody;

  /// **'正在完成重置'**
  String get harmonyResetFinishing;

  /// **'运行环境已重置'**
  String get harmonyResetDone;

  /// **'App 已重开。若旧对话仍在，说明重置未生效，可再试一次。'**
  String get harmonyResetMaybeDone;

  /// **'删除已解压的运行环境和本机数据'**
  String get harmonyUninstallHint;

  /// **'将一并删除本机对话、工作区、插件、设置、界面配置与技能，随后重开 App。\n\n安装包自带的运行环境仍会保留，需卸载 App 才能释放。'**
  String get harmonyUninstallBody;

  /// **'卸载,删除运行环境,清理本机数据'**
  String get harmonyKwEngineUninstall;

  /// **'到发布页看获取方式'**
  String get harmonyUpdateNoticeTitle;

  /// **'鸿蒙版不能在应用内更新。发布页可能还没有鸿蒙安装包。'**
  String get harmonyUpdateNoticeText;

  /// **'这个版本没有给出下载页，过些时候再看看。'**
  String get harmonyUpdateNoticeNoPage;

  /// **'进度通知'**
  String get harmonyLiveTitle;

  /// **'显示进度通知'**
  String get harmonyLiveSwitch;

  /// **'对话进行中，在通知栏显示一条状态'**
  String get harmonyLiveSubtitle;

  /// **'这是普通通知，应用被系统挂起后不再更新。'**
  String get harmonyLiveFooter;

  /// **'锁屏显示内容由系统控制，见「设置 › 通知和状态栏 › 锁屏通知」'**
  String get harmonyLockScreenPrivacy;

  /// **'系统没有允许进度通知'**
  String get harmonyLiveBlockedTitle;

  /// **'在系统设置里为 DSH Go 打开通知'**
  String get harmonyLiveBlockedText;

  /// **'提醒通知已关闭'**
  String get harmonyAlertsOffTitle;

  /// **'回复跑完和等你确认都不会提醒'**
  String get harmonyAlertsOffText;

  /// **'横幅默认关闭，要弹出来请开启「横幅通知」'**
  String get harmonyEnableBanner;

  /// **'进度通知,通知栏进度,状态栏进度'**
  String get harmonyKwNotifyLive;

  /// **'这个引擎没有交互终端，可连 SSH 主机'**
  String get harmonyTerminalNoPty;

  /// **'在 SSH 主机上可用'**
  String get harmonyTerminalSupportedHosts;

  /// **'这个引擎不能卸载插件'**
  String get harmonyPluginRemoveRefused;

  /// **'可以开关随包插件，或连接电脑管理插件'**
  String get harmonyPluginRefusedHint;

  /// **'鸿蒙本机没有语音模型'**
  String get harmonyVoiceLocalLine;

  /// **'只保存在这台手机上，由系统密钥库加密'**
  String get harmonyPasswordStorageHelp;

  /// **'只保存在这台手机上，由系统密钥库加密。支持 Ed25519、RSA、ECDSA'**
  String get harmonyKeyStorageHelp;

  /// **'鸿蒙版暂不发送使用统计'**
  String get harmonyUsageNotSent;

  /// **'使用系统的语音识别'**
  String get harmonyVoiceSystemHint;

  /// **'使用系统的语音识别，只认中文'**
  String get harmonyVoiceSystemHintChinese;

  /// **'有 DeepSeek 账号或 API Key 时用 DeepSeek，否则用系统识别'**
  String get harmonyVoiceAutoHint;

  /// **'系统语音识别不可用'**
  String get harmonyVoiceSystemUnavailable;

  /// **'当前版本走 Relay 中继，全程端到端加密。'**
  String get harmonyNetworkRelayOnly;

  /// **'当前版本只走 Relay 中继'**
  String get harmonyNetworkFallbackRelayOnly;

  /// **'安装时请留在这个页面'**
  String get harmonySetupStay;

  /// **'应用内启动'**
  String get harmonyLaunchEmbedded;

  /// **'引擎已退出'**
  String get harmonyLaunchNodeExited;

  /// **'颜色,主题色,强调色'**
  String get harmonyKwAccent;

  /// **'宠物,小鲸,桌宠,鲸鱼'**
  String get harmonyKwPets;

  /// **'语音识别,麦克风,听写,说话,语音'**
  String get harmonyKwVoice;

  /// **'应用离开屏幕后，正在跑的对话会尽量继续'**
  String get harmonyBackgroundSubtitleLong;

  /// **'支持申请系统长时任务，让对话在后台继续跑（通知栏会有提示）。\n\n若被系统拒绝或收回，对话会暂停，切回 App 后尽量续跑'**
  String get harmonyBackgroundLocalLong;

  /// **'离开屏幕后，正在跑的对话会尽量继续'**
  String get harmonyEngineBackgroundHintLong;

  /// **'对话在后台继续跑时可正常提醒；一旦应用被系统挂起，期间将不再提醒'**
  String get harmonyAlertsRequirementLong;

  /// **'保存到文件'**
  String get harmonySaveToFile;

  /// **'选择保存位置'**
  String get harmonySaveChooseLocation;

  /// **'正在保存…'**
  String get harmonySaving;

  /// **'已保存'**
  String get harmonySaved;

  /// **'把这个对话的完整记录打包成 ZIP，分享或保存到文件'**
  String get harmonyCommandExportDescription;

  /// **'以安全模式启动？'**
  String get harmonySafeEnterTitle;

  /// **'以随包默认配置启动，暂不加载自装插件；对话和原配置均不受影响。'**
  String get harmonySafeEnterBody;

  /// **'进行中的回复会中断，App 会重新打开。'**
  String get harmonySafeReopenNote;

  /// **'已恢复上次正常的配置，App 正在重新打开'**
  String get harmonyRestoredReopening;

  /// **'我的 DSH 正常模式出了问题（{what}）。现在是安全模式，用的是随包的默认配置，我原来的配置没有动。请帮我找原因，动手改之前先告诉我要改什么。'**
  String harmonySafeRepairPrompt(String what);

  /// **'闹钟和计时器'**
  String get harmonyRemindersTitle;

  /// **'到点由系统直接提醒，不会唤醒引擎；若被系统拒绝，AI 会告知你'**
  String get harmonyRemindersCanHint;

  /// **'这个版本没有开通系统提醒'**
  String get harmonyRemindersNoBuild;

  /// **'这台设备没有系统提醒'**
  String get harmonyRemindersNoDevice;

  /// **'已设提醒'**
  String get harmonyReminderSet;

  /// **'系统未接受提醒，未设置（可能达上限或本版未开通）。'**
  String get harmonyReminderRefused;

  /// **'这台设备不能听你开口'**
  String get harmonyPluginVoiceUnavailable;

  /// **'将清除本机保存的 API Key、论坛登录和伙伴社交凭据。之后需要重新填写或登录。对话会保留。此操作不可撤销。'**
  String get harmonyCredentialsClearBody;

  /// **'请在官方 DSH Desktop 中查看对话，或在蜂巢群里给它发消息。'**
  String get hiveDesktopChat;

  /// **'使用当前 DSH 对话'**
  String get hiveUseCurrentDsh;

  /// **'沿用这段对话的上下文和设置。加入后，其他成员可以读取后续消息。'**
  String get hiveUseCurrentDshAbout;

  /// **'蜂巢'**
  String get hiveTitle;

  /// **'看 Agent 们在哪、在做什么，拉几个一起做事'**
  String get hiveSubtitle;

  /// **'你'**
  String get hiveYou;

  /// **'在线'**
  String get hiveOnline;

  /// **'在忙'**
  String get hiveBusy;

  /// **'空闲'**
  String get hiveIdle;

  /// **'等你决定'**
  String get hiveWaitsForYou;

  /// **'{devices} 台设备 · {agents} 个 Agent · {busy} 个在忙'**
  String hiveCounts(int devices, int agents, int busy);

  /// **'{devices} 台设备 · {agents} 个 Agent'**
  String hiveCountsQuiet(int devices, int agents);

  /// **'最近 1 小时'**
  String get hiveLastHour;

  /// **'回到现在'**
  String get hiveBackToNow;

  /// **'刚刚'**
  String get hiveJustNow;

  /// **'{count} 秒前'**
  String hiveSecondsAgo(int count);

  /// **'{count} 分钟前'**
  String hiveMinutesAgo(int count);

  /// **'{count} 小时前'**
  String hiveHoursAgo(int count);

  /// **'{count} 天前'**
  String hiveDaysAgo(int count);

  /// **'认领了「{task}」'**
  String hiveClaimed(String task);

  /// **'做完了「{task}」'**
  String hiveFinished(String task);

  /// **'放下了「{task}」'**
  String hiveGaveBack(String task);

  /// **'问你：{question}'**
  String hiveAsksYou(String question);

  /// **'等你：{task}'**
  String hiveWaitsOn(String task);

  /// **'{agent} 在{task}'**
  String hiveDoing(String agent, String task);

  /// **'都做完了'**
  String get hiveAllDone;

  /// **'等人认领'**
  String get hiveNobodyYet;

  /// **'停下了'**
  String get hiveStopped;

  /// **'{agent} 在看怎么分工'**
  String hiveNoTasks(String agent);

  /// **'拉一个群'**
  String get hiveNewRoom;

  /// **'想做成什么？'**
  String get hiveNewRoomHint;

  /// **'叫上谁'**
  String get hiveNewRoomWho;

  /// **'在哪个文件夹'**
  String get hiveNewRoomWhere;

  /// **'主目录'**
  String get hiveNewRoomHome;

  /// **'开始'**
  String get hiveNewRoomStart;

  /// **'还没有一起做过事'**
  String get hiveEmptyTitle;

  /// **'拉几个 Agent 进一个群，说说想做成什么，它们自己分工。'**
  String get hiveEmptyText;

  /// **'这里还没有 Agent'**
  String get hiveNoAgents;

  /// **'连上一台电脑，或在设置里装一个 Agent，它就会住进来。'**
  String get hiveNoAgentsText;

  /// **'对{name}说…'**
  String hiveSayTo(String name);

  /// **'大家'**
  String get hiveEverybody;

  /// **'进入对话'**
  String get hiveOpenChat;

  /// **'新对话'**
  String get hiveNewChatWith;

  /// **'加图片或文件'**
  String get hiveFilesAdd;

  /// **'图片'**
  String get hiveFilesPictures;

  /// **'文件'**
  String get hiveFilesFiles;

  /// **'一次最多带 {count} 个'**
  String hiveFilesTooMany(int count);

  /// **'超过 {size} 的没有加上'**
  String hiveFilesTooBig(String size);

  /// **'没能读取'**
  String get hiveFilesFailed;

  /// **'去掉 {name}'**
  String hiveFilesRemove(String name);

  /// **'在另一台设备上'**
  String get hiveFilesElsewhere;

  /// **'见附件'**
  String get hiveFilesOnly;

  /// **'对谁说：{name}'**
  String hiveRecipientKey(String name);

  /// **'成员'**
  String get roomMembersTitle;

  /// **'没连上'**
  String get roomMemberAway;

  /// **'进入 {name} 的对话'**
  String hiveOpenChatOf(String name);

  /// **'等你决定'**
  String get hiveAsksTitle;

  /// **'还有 {count} 条'**
  String hiveAsksMore(int count);

  /// **'全部允许本次 ({count})'**
  String hiveAsksApproveAllOnce(int count);

  /// **'等你允许'**
  String get hiveAskWantsLeave;

  /// **'问你'**
  String get hiveAskAsksYou;

  /// **'允许'**
  String get hiveAskAllow;

  /// **'总是允许'**
  String get hiveAskAlways;

  /// **'拒绝'**
  String get hiveAskDeny;

  /// **'本房间放行 {name}'**
  String hiveAskAllowForRoom(String name);

  /// **'拒绝并说明原因'**
  String get hiveAskRejectWithReason;

  /// **'说明拒绝原因…'**
  String get hiveAskRejectReasonHint;

  /// **'用你的话回答…'**
  String get hiveAskOwnWords;

  /// **'没送到，再试一次'**
  String get hiveAskFailed;

  /// **'每次询问'**
  String get hiveModeAsk;

  /// **'自动编辑'**
  String get hiveModeAuto;

  /// **'计划'**
  String get hiveModePlan;

  /// **'只读'**
  String get hiveModeReadOnly;

  /// **'全部放行'**
  String get hiveModeBypass;

  /// **'{name}的权限：{mode}'**
  String hiveModeSemantics(String name, String mode);

  /// **'{name} 的权限'**
  String hiveSeatModeTitle(String name);

  /// **'各成员权限'**
  String get hiveNewRoomPermissions;

  /// **'蜂巢'**
  String get hiveKeyTooltip;

  /// **'回到群「{room}」'**
  String hiveKeyRoom(String room);

  /// **'发送'**
  String get hiveSend;

  /// **'关闭'**
  String get hiveClose;

  /// **'来往 {count} 条'**
  String hiveExchanged(int count);

  /// **'你手上的这台'**
  String get hiveThisDevice;

  /// **'已连接'**
  String get hiveConnected;

  /// **'{agents} 个 Agent 和你'**
  String roomMembers(int agents);

  /// **'看板'**
  String get roomBoard;

  /// **'{total} 件做完 {done} 件'**
  String roomProgress(int total, int done);

  /// **'没人认领'**
  String get roomNobody;

  /// **'等你'**
  String get roomYourCall;

  /// **'{agent} 用了 {minutes} 分钟'**
  String roomTook(String agent, int minutes);

  /// **'叫谁来做'**
  String get roomGiveTo;

  /// **'补一句给 {agent}…'**
  String roomAddTo(String agent);

  /// **'「{task}」{text}'**
  String roomAbout(String task, String text);

  /// **'看原文 · {count} 字'**
  String roomWhole(int count);

  /// **'收起'**
  String get roomLess;

  /// **'{who} 问 {to}'**
  String roomAsks(String who, String to);

  /// **'{who} 回复 {to}'**
  String roomReplies(String who, String to);

  /// **'{who} 对 {to} 说'**
  String roomTells(String who, String to);

  /// **'{who} 问你'**
  String roomAsksYou(String who);

  /// **'{who} 回复你'**
  String roomRepliesYou(String who);

  /// **'{who} 对你说'**
  String roomTellsYou(String who);

  /// **'{agent} 在{task}'**
  String roomWorking(String agent, String task);

  /// **'都停下了，说句话就接着做'**
  String get roomPaused;

  /// **'加一件事'**
  String get roomAddTask;

  /// **'全部停下'**
  String get roomStopAll;

  /// **'别的…'**
  String get roomOther;

  /// **'没有送到：{reason}'**
  String roomFailed(String reason);

  /// **'要等「{task}」'**
  String roomWaitsFor(String task);

  /// **'没能继续：{reason}'**
  String hiveTrouble(String reason);

  /// **'原来的对话打不开了，换了一个新的接着做'**
  String get hiveAfresh;

  /// **'要做什么？'**
  String get roomNewTask;

  /// **'{agent} 在等你允许一个操作'**
  String roomHeldUp(String agent);

  /// **'停在「{task}」'**
  String hiveStuck(String task);

  /// **'停在「{task}」了，说句话就接着做'**
  String roomStuck(String task);

  /// **'{minutes} 分钟没动静'**
  String hiveStill(int minutes);

  /// **'{agent} {minutes} 分钟没动静了'**
  String hiveStillWho(String agent, int minutes);

  /// **'怎么做'**
  String get hiveHow;

  /// **'分工做'**
  String get hiveHowSplit;

  /// **'拆成几件，各做一份'**
  String get hiveHowSplitAbout;

  /// **'各想各的'**
  String get hiveHowEach;

  /// **'都答一遍，再合成结论'**
  String get hiveHowEachAbout;

  /// **'{agent} 先看怎么分，别的来认领。'**
  String hiveNewRoomSplit(String agent);

  /// **'由谁开头'**
  String get hiveNewRoomFirst;

  /// **'{agent} 先看怎么分，{others} 同时开始熟悉情况，别的来认领。'**
  String hiveNewRoomSplitWith(String agent, String others);

  /// **'互相看不到，都答完了由 {agent} 合成一个结论。'**
  String hiveNewRoomEach(String agent);

  /// **'别的设备上用同名的文件夹，没有就用主目录'**
  String get hiveNewRoomElsewhere;

  /// **'和其他设备互通'**
  String get hiveAcross;

  /// **'经过这台手机传话：互相提问，进同一个群'**
  String get hiveAcrossAbout;

  /// **'{agents} 的设备没连上，回来会接着做'**
  String roomAway(String agents);

  /// **'叫别的 Agent 看看'**
  String get hiveLook;

  /// **'请它独立看一遍，意见带回这里'**
  String get hiveLookHint;

  /// **'重点看什么？可以不填'**
  String get hiveLookFocus;

  /// **'请它看看'**
  String get hiveLookGo;

  /// **'请 {agents} 独立看一遍你刚才做的。告诉我它提了什么，你同意哪些、改了哪些。'**
  String hiveLookAsk(String agents);

  /// **'请 {agents} 独立看一遍你刚才做的，重点看：{focus}。告诉我它提了什么，你同意哪些、改了哪些。'**
  String hiveLookAskFocus(String agents, String focus);

  /// **'{agent} 的看法'**
  String hiveViewOf(String agent);

  /// **'{agents} 还在想'**
  String hiveThinking(String agents);

  /// **'去看看'**
  String get roomSee;

  /// **'群的详情'**
  String get roomSideOpen;

  /// **'{ago}开始'**
  String roomSideStarted(String ago);

  /// **'任务'**
  String get roomSideTasks;

  /// **'发言'**
  String get roomSideSaid;

  /// **'用时'**
  String get roomSideTime;

  /// **'{minutes} 分钟'**
  String roomSpanMinutes(int minutes);

  /// **'{hours} 小时 {minutes} 分'**
  String roomSpanHours(int hours, int minutes);

  /// **'对{agent}说'**
  String roomSideSayTo(String agent);

  /// **'图片和文件'**
  String get roomSideFiles;

  /// **'工作目录'**
  String get roomSideFolder;

  /// **'复制工作目录'**
  String get roomSideCopyFolder;

  /// **'在想…'**
  String get roomLiveThinking;

  /// **'刚才：{what}'**
  String roomLiveBefore(String what);

  /// **'回到最新'**
  String get roomLatest;

  /// **'{count} 个文件'**
  String roomMadeCount(int count);

  /// **'产出'**
  String get roomMade;

  /// **'刷新文件'**
  String get roomMadeRefresh;

  /// **'文件大小或修改时间与任务完成时不同，请重新核对。'**
  String get roomMadeChanged;

  /// **'修改时间为 {time}'**
  String roomMadeModified(String time);

  /// **'文件太大，仅显示文件信息。'**
  String get roomMadeDetailsOnly;

  /// **'待复核'**
  String get roomReportReview;

  /// **'成员自述'**
  String get roomReportMember;

  /// **'改动文件'**
  String get roomReportChanged;

  /// **'通过'**
  String get roomReportPassed;

  /// **'未通过'**
  String get roomReportFailed;

  /// **'跳过'**
  String get roomReportSkipped;

  /// **'待办'**
  String get roomReportRemaining;

  /// **'新建复核任务，写下要检查的内容'**
  String get roomReportNewReview;

  /// **'复核 {task} · {text}'**
  String roomReportReviewTask(String task, String text);

  /// **'文件不在了，或者太大，这里看不了'**
  String get roomMadeGone;

  /// **'这种文件在这里看不了'**
  String get roomMadeNoPreview;

  /// **'正在进行'**
  String get hiveNowTitle;

  /// **'进展'**
  String get roomDigestProgress;

  /// **'卡着'**
  String get roomDigestStuck;

  /// **'等你'**
  String get roomDigestYours;

  /// **'{agent} 在「{task}」上 {minutes} 分钟没动静'**
  String roomDigestSilent(String agent, String task, int minutes);

  /// **'「{task}」在等「{other}」'**
  String roomDigestWaits(String task, String other);

  /// **'时间脉络'**
  String get roomChronicleTitle;

  /// **'休止 {span}'**
  String roomChronicleGap(String span);

  /// **'推进了 {count} 步'**
  String roomChronicleSteps(int count);

  /// **'{count} 句话'**
  String roomChronicleSaid(int count);

  /// **'更早的 {count} 条'**
  String roomChronicleMore(int count);

  /// **'在「{room}」对你说'**
  String hiveMsgInRoomToYou(String room);

  /// **'在「{room}」对大家说'**
  String hiveMsgInRoomToAll(String room);

  /// **'发起了群「{room}」'**
  String hiveMsgOpenedRoom(String room);

  /// **'在「{room}」各想各的'**
  String hiveMsgEachAlone(String room);

  /// **'在「{room}」指派任务'**
  String hiveMsgAssignedInRoom(String room);

  /// **'在「{room}」回复'**
  String hiveMsgAnsweredInRoom(String room);

  /// **'已接手'**
  String get hiveMsgTookOver;

  /// **'已完成'**
  String get hiveMsgCompletedTask;

  /// **'新任务'**
  String get hiveMsgTaskOffer;

  /// **'派发任务'**
  String get hiveMsgTaskAssigned;

  /// **'继续任务'**
  String get hiveMsgTaskReminder;

  /// **'上次操作未获允许，可换个方式或向你确认'**
  String get hiveMsgTaskRefusedNote;

  /// **'汇总复核'**
  String get hiveMsgSynthesize;

  /// **'全部完成 · 复核'**
  String get hiveMsgFinalReview;

  /// **'所有任务已完成，检查整体是否一致并总结结果。'**
  String get hiveMsgFinalReviewBody;

  /// **'蜂巢消息'**
  String get hiveMsgNotice;

  /// **'未输出回复内容'**
  String get hiveMsgEmptyReply;

  /// **'{count} 项任务'**
  String hiveMsgContextTasks(int count);

  /// **'{count} 条动态'**
  String hiveMsgContextNews(int count);

  /// **'群「{room}」'**
  String hiveMsgContextRoom(String room);

  /// **'进行中'**
  String get hiveMsgTaskYours;

  /// **'{who} 已完成'**
  String hiveMsgTaskDoneBy(String who);

  /// **'{who} 进行中'**
  String hiveMsgTaskDoingBy(String who);

  /// **'原会话未恢复，已在新会话继续'**
  String get hiveMsgSessionReset;

  /// **'管理成员 {name}'**
  String roomSeatActions(String name);

  /// **'管理群'**
  String get roomManage;

  /// **'改名'**
  String get roomSeatRename;

  /// **'重命名 {name}'**
  String roomSeatRenameTitle(String name);

  /// **'输入新昵称'**
  String get roomSeatRenameHint;

  /// **'留空可恢复默认名称；不含空格便于 @提及'**
  String get roomSeatRenameCaption;

  /// **'重绑新会话'**
  String get roomSeatRebind;

  /// **'清除旧会话绑定，下次发言时开新会话接着做'**
  String get roomSeatRebindAbout;

  /// **'更换为其他 Agent'**
  String get roomSeatRebindAgent;

  /// **'保留席位与历史记录，换另一个在线 Agent 接手'**
  String get roomSeatRebindAgentAbout;

  /// **'移出群聊'**
  String get roomSeatRemove;

  /// **'移出 {name}？'**
  String roomSeatRemoveTitle(String name);

  /// **'它正在处理的任务会放回看板给其他成员；之前的群内发言记录与它的独立对话都会保留。'**
  String get roomSeatRemoveBody;

  /// **'移出'**
  String get roomSeatRemoveConfirm;

  /// **'删除群'**
  String get roomDelete;

  /// **'删除群「{title}」？'**
  String roomDeleteTitle(String title);

  /// **'会停止群内正在进行的工作，并删除这个群的讨论记录、任务看板和群内附件；各 Agent 各自的独立对话与工作区文件都会保留。删除后无法恢复。'**
  String get roomDeleteBody;

  /// **'删除群'**
  String get roomDeleteConfirm;

  /// **'配对为电脑节点'**
  String get hivePairSshNode;

  /// **'直接配对该主机上的 Agent 服务，无须经过 SSH 也能跨设备互通'**
  String get hivePairSshNodeAbout;

  /// **'已配对 {name}'**
  String hivePairSshNodeDone(String name);

  /// **'添加成员'**
  String get roomAddMember;

  /// **'添加到群'**
  String get roomAddMemberAction;

  /// **'群里还没有成员'**
  String get roomNoMembers;

  /// **'添加一位 Agent 即可继续协作'**
  String get roomNoMembersAbout;

  /// **'配置成员'**
  String get roomSeatConfigure;

  /// **'调整昵称、模型、思考深度、工作目录与权限'**
  String get roomSeatConfigureAbout;

  /// **'配置 {name}'**
  String roomSeatConfigureTitle(String name);

  /// **'选择 Agent'**
  String get roomMemberBackend;

  /// **'可重复添加同一个 Agent，每个实例独立对话与配置'**
  String get roomMemberBackendHint;

  /// **'成员昵称'**
  String get roomMemberNameLabel;

  /// **'留空将自动分配昵称'**
  String get roomMemberNameHint;

  /// **'昵称不能包含 @'**
  String get roomMemberNameInvalidAt;

  /// **'留空跟随默认，或输入模型 ID'**
  String get roomMemberModelCustomHint;

  /// **'自定义模型 ID'**
  String get roomMemberModelCustom;

  /// **'跟随群目录'**
  String get roomMemberCwdFollowRoom;

  /// **'浏览目录'**
  String get roomMemberCwdBrowse;

  /// **'留空跟随群目录，或输入路径'**
  String get roomMemberCwdPathHint;

  /// **'更改工作目录会为此成员开启新会话，群内讨论记录与上下文会保留。'**
  String get roomMemberCwdResetNote;

  /// **'保存配置'**
  String get roomMemberSave;

  /// **'从列表中移除'**
  String get roomMemberRemoveFromDraft;

  /// **'再加一个 {name}'**
  String hiveNewRoomAddAnother(String name);

  /// **'每个群最多 {count} 位成员'**
  String hiveRoomSeatLimitReached(int count);

  /// **'选择已有 DSH 对话'**
  String get hivePickExistingDsh;

  /// **'沿用已有 DSH 对话'**
  String get hiveUseExistingDsh;

  /// **'保留各自的上下文和设置。加入后，群成员可以读取后续消息。'**
  String get hiveExistingAbout;

  /// **'所选对话将替换自动预选的成员。'**
  String get hiveExistingReplaceDefaults;

  /// **'已在群里'**
  String get hiveExistingOccupied;

  /// **'所选对话已归档、删除或加入其他群，请重新选择。'**
  String get hiveExistingUnavailable;

  /// **'这些文件的修改时间早于接手任务的时间，请核对版本。'**
  String get hiveReportOlderOutput;

  /// **'这项任务完成后，其他任务报告修改了以下文件，请重新核对。'**
  String get hiveReportLaterChange;

  /// **'归档已完成的任务'**
  String get roomArchiveDone;

  /// **'将已完成的任务从看板移走。群里的历史记录、结果和文件会保留。'**
  String get roomArchiveBody;

  /// **'连接方式'**
  String get hostDetailsConnectionType;

  /// **'通过 SSH 隧道连接。此连接不提供 LAN / P2P 路径检测或延迟测量。'**
  String get hostDetailsSshNetworkHint;

  /// **'对话详情'**
  String get hubSessionDetails;

  /// **'终端'**
  String get hubTerminal;

  /// **'还没有完整的一轮'**
  String get hubSessionNoTurns;

  /// **'用时'**
  String get hubSessionElapsed;

  /// **'步骤'**
  String get hubSessionSteps;

  /// **'改动文件'**
  String get hubSessionChangedFiles;

  /// **'每一轮的步骤和用时会排在这里'**
  String get hubSessionTrajectoryHint;

  /// **'按日期跳转到已加载的轮次'**
  String get hubSessionJumpByDate;

  /// **'加载更早的轮次'**
  String get hubSessionLoadEarlier;

  /// **'在对话中查看'**
  String get hubSessionShowInChat;

  /// **'查看步骤'**
  String get hubSessionShowSteps;

  /// **'出错'**
  String get hubSessionError;

  /// **'被中断'**
  String get hubSessionInterrupted;

  /// **'达到输出上限'**
  String get hubSessionOutputLimit;

  /// **'还没有改过文件'**
  String get hubSessionNoChanges;

  /// **'用 shell 命令改的文件不在这里'**
  String get hubSessionShellChangesHint;

  /// **'对话改动'**
  String get hubSessionChanges;

  /// **'只统计已加载的记录里，用写入和编辑工具做的改动'**
  String get hubSessionChangesNote;

  /// **'还没有目标或待办'**
  String get hubSessionNoGoal;

  /// **'复杂任务里 AI 会列出待办，进度在这里看'**
  String get hubSessionGoalHint;

  /// **'目标'**
  String get hubSessionGoal;

  /// **'计划模式'**
  String get hubSessionPlanMode;

  /// **'正在切换计划模式'**
  String get hubSessionPlanSwitching;

  /// **'AI 先出方案，不改文件'**
  String get hubSessionPlanHint;

  /// **'待办'**
  String get hubSessionTodos;

  /// **'未开始'**
  String get hubSessionNotStarted;

  /// **'tokens/秒'**
  String get hubSessionTokenSpeed;

  /// **'每轮用量'**
  String get hubSessionTurnUsage;

  /// **'没有派出子代理'**
  String get hubSessionNoSubagents;

  /// **'派活记录'**
  String get hubSessionDelegations;

  /// **'轨迹'**
  String get hubTabTrajectory;

  /// **'改动'**
  String get hubTabChanges;

  /// **'文件'**
  String get hubTabFiles;

  /// **'进度'**
  String get hubTabProgress;

  /// **'上下文'**
  String get hubTabContext;

  /// **'子代理'**
  String get hubTabSubagents;

  /// **'后台'**
  String get hubTabJobs;

  /// **'后台任务'**
  String get hubSessionJobs;

  /// **'插件'**
  String get hubPlugins;

  /// **'开启完全权限？'**
  String get hubSettingsFullAccessTitle;

  /// **'AI 执行命令、改动文件前不再问你。'**
  String get hubSettingsFullAccessBody;

  /// **'让 AI 访问手机文件？'**
  String get hubSettingsStorageTitle;

  /// **'允许读写'**
  String get hubSettingsStorageAllow;

  /// **'没有拿到存储权限。到系统设置里给 DSH Go 开启「所有文件访问」后再试'**
  String get hubSettingsStorageDenied;

  /// **'重启引擎后生效'**
  String get hubSettingsRestartRequired;

  /// **'立即重启'**
  String get hubSettingsRestartNow;

  /// **'界面'**
  String get hubSettingsInterface;

  /// **'输入框右侧按钮'**
  String get hubComposerShortcut;

  /// **'为这台主机选择上下文用量、ui.json 快捷动作或插件按钮。'**
  String get hubComposerShortcutHint;

  /// **'不显示'**
  String get hubComposerShortcutNone;

  /// **'上下文用量'**
  String get hubComposerShortcutContext;

  /// **'已选按钮暂不可用'**
  String get hubComposerShortcutUnavailable;

  /// **'最近用过的插件胶囊靠前'**
  String get hubRecentPluginCapsules;

  /// **'长按可拖动排序。开启后，点过的插件按钮会移到最前，顺序按主机保存。'**
  String get hubRecentPluginCapsulesHint;

  /// **'对话'**
  String get hubSettingsChat;

  /// **'自动执行命令'**
  String get hubSettingsAutoCommands;

  /// **'访问手机文件'**
  String get hubSettingsPhoneFiles;

  /// **'AI 可读写手机存储'**
  String get hubSettingsPhoneFilesHint;

  /// **'可视化回复'**
  String get hubSettingsVisualReplies;

  /// **'图表、对比卡和可点的选项'**
  String get hubSettingsVisualRepliesHint;

  /// **'手机操控'**
  String get hubSettingsPhoneControl;

  /// **'看屏幕、帮你点按'**
  String get hubSettingsPhoneControlHint;

  /// **'个人偏好'**
  String get hubSettingsPreferences;

  /// **'外观'**
  String get hubSettingsAppearance;

  /// **'对话字号'**
  String get hubSettingsChatTextSize;

  /// **'对话宽度跟随窗口'**
  String get hubSettingsChatFollowWindow;

  /// **'原生对话的消息和输入框随聊天区域变宽。'**
  String get hubSettingsChatFollowWindowHint;

  /// **'助手头像大小'**
  String get hubSettingsAssistantAvatarSize;

  /// **'立即应用到本机所有主题，不写入主题包。'**
  String get hubSettingsAssistantAvatarLocal;

  /// **'自动展开思考和工具详情'**
  String get hubSettingsExpandProcessDetails;

  /// **'原生对话中显示思考全文与工具文本，可手动收起。'**
  String get hubSettingsExpandProcessDetailsHint;

  /// **'完成后收起过程'**
  String get hubSettingsCollapseSteps;

  /// **'思考与工具调用收成一行'**
  String get hubSettingsCollapseStepsHint;

  /// **'引擎与扩展'**
  String get hubSettingsEngineExtensions;

  /// **'本机引擎'**
  String get hubSettingsEngine;

  /// **'模型'**
  String get hubSettingsProviders;

  /// **'引擎参数'**
  String get hubSettingsEngineSettings;

  /// **'分享配置'**
  String get hubSettingsShareConfig;

  /// **'全部功能'**
  String get hubSettingsAllFeatures;

  /// **'关于'**
  String get hubSettingsAbout;

  /// **'社区'**
  String get hubSettingsCommunity;

  /// **'开源许可'**
  String get hubSettingsLicenses;

  /// **'DeepSeek 账号'**
  String get hubSettingsAccount;

  /// **'正在登录…'**
  String get hubSettingsSigningIn;

  /// **'Key 无效，查不到余额'**
  String get hubSettingsInvalidKey;

  /// **'未设置 API Key'**
  String get hubSettingsNoApiKey;

  /// **'填写 Key 后即可对话'**
  String get hubSettingsApiKeyHint;

  /// **'登录 DeepSeek 账号'**
  String get hubSettingsSignInAccount;

  /// **'或填写 API Key'**
  String get hubSettingsOrApiKey;

  /// **'分享插件'**
  String get hubPluginShare;

  /// **'插件详情'**
  String get hubPluginDetails;

  /// **'编辑推荐'**
  String get hubPluginFeatured;

  /// **'仅网页版'**
  String get hubPluginWebOnly;

  /// **'星标'**
  String get hubPluginStars;

  /// **'来源'**
  String get hubPluginSource;

  /// **'已装版本'**
  String get hubPluginInstalledVersion;

  /// **'需要 DSH'**
  String get hubPluginRequiresDsh;

  /// **'包名'**
  String get hubPluginPackageName;

  /// **'主页'**
  String get hubPluginHomepage;

  /// **'代码仓库'**
  String get hubPluginRepository;

  /// **'管理插件'**
  String get hubPluginManageTitle;

  /// **'管理'**
  String get hubPluginManage;

  /// **'安全模式下不能安装'**
  String get hubPluginSafeModeInstall;

  /// **'获取安装命令'**
  String get hubPluginInstallCommand;

  /// **'在电脑上安装'**
  String get hubPluginInstallComputer;

  /// **'安装中…'**
  String get hubPluginInstalling;

  /// **'允许构建脚本并重试'**
  String get hubPluginAllowBuilds;

  /// **'重试安装'**
  String get hubPluginRetryInstall;

  /// **'DSH 官方'**
  String get hubPluginOfficial;

  /// **'没有正常加载'**
  String get hubPluginNotLoaded;

  /// **'组件'**
  String get hubPluginComponents;

  /// **'安全模式下不能卸载'**
  String get hubPluginSafeModeRemove;

  /// **'获取卸载命令'**
  String get hubPluginRemoveCommand;

  /// **'在电脑上卸载'**
  String get hubPluginRemoveComputer;

  /// **'卸载'**
  String get hubPluginUninstall;

  /// **'共 {count} 轮'**
  String hubSessionTurns(int count);

  /// **'共 {count} 轮 · 进行中'**
  String hubSessionTurnsRunning(int count);

  /// **'{count} 步'**
  String hubSessionStepCount(int count);

  /// **'等你 {duration}'**
  String hubSessionWaitTime(String duration);

  /// **'第 {turn} 轮'**
  String hubSessionTurn(int turn);

  /// **'改动了 {count} 个文件'**
  String hubSessionFileCount(int count);

  /// **'改了 {count} 次'**
  String hubSessionEditCount(int count);

  /// **'第 {turn} / {total} 轮'**
  String hubSessionTurnOf(int turn, int total);

  /// **'命中 {percent}'**
  String hubSessionCacheHit(String percent);

  /// **'受阻'**
  String get hubSessionBlocked;

  /// **'受阻：{reason}'**
  String hubSessionBlockedReason(String reason);

  /// **'{content},{status}'**
  String hubSessionTodoSemantics(String content, String status);

  /// **'AI 能读取和修改相册、下载、文档等手机文件，引擎会重启一次。'**
  String get hubSettingsStorageBody;

  /// **'余额 {amount}'**
  String hubSettingsBalance(String amount);

  /// **'余额 {amount} · 余额不足'**
  String hubSettingsBalanceLow(String amount);

  /// **'账号：{title}，{subtitle}'**
  String hubSettingsAccountSemantics(String title, String subtitle);

  /// **'远程主机：{name}，{status}'**
  String hubSettingsHostSemantics(String name, String status);

  /// **'DeepSeek API Key'**
  String get hubSettingsApiKey;

  /// **'没能打开浏览器，请手动访问 {address}'**
  String hubPluginBrowserFailed(String address);

  /// **'{year}年{month}月'**
  String hubPluginYearMonth(int year, String month);

  /// **'更新到 {version}'**
  String hubPluginUpdateTo(String version);

  /// **'安装到{host}'**
  String hubPluginInstallOn(String host);

  /// **'{count} 个'**
  String hubPluginComponentCount(int count);

  /// **'、'**
  String get hubPluginComponentSeparator;

  /// **'AI'**
  String get hubGroupAi;

  /// **'能力'**
  String get hubGroupCapabilities;

  /// **'通用'**
  String get hubGroupGeneral;

  /// **'主机'**
  String get hubGroupHosts;

  /// **'帮助与关于'**
  String get hubGroupHelp;

  /// **'个性化'**
  String get hubPersonalization;

  /// **'关于你'**
  String get hubPersonalizationAboutYou;

  /// **'回答'**
  String get hubPersonalizationReplies;

  /// **'工作方式'**
  String get hubPersonalizationWorkStyle;

  /// **'隐私与分享'**
  String get hubPrivacy;

  /// **'在最近任务中隐藏预览'**
  String get hubRecentsPreview;

  /// **'切换应用时隐藏本应用的缩略图，仍可在应用内正常截图。'**
  String get hubRecentsPreviewHint;

  /// **'备份与恢复应用设置'**
  String get hubBackupTitle;

  /// **'导出主题模式、对话字号、助手头像大小、回复样式和输入显示偏好。文件不含聊天记录、密钥或密码。'**
  String get hubBackupInfo;

  /// **'导出时附带 SSH 主机地址'**
  String get hubBackupSsh;

  /// **'主机名、地址和用户名将以明文保存。不会导出信任记录或启动命令。'**
  String get hubBackupSshHint;

  /// **'导出文件'**
  String get hubBackupSave;

  /// **'从文件恢复'**
  String get hubBackupOpen;

  /// **'恢复设置'**
  String get hubBackupRestore;

  /// **'将用备份中的主题模式、字号、头像大小和对话偏好替换当前设置。'**
  String get hubBackupConfirm;

  /// **'下列地址只会添加一次，不会覆盖已有主机。连接新主机时需要重新验证。'**
  String get hubBackupHosts;

  /// **'请选择有效的 DSH Go 应用设置备份文件。'**
  String get hubBackupInvalid;

  /// **'未能完整恢复设置，请重试。'**
  String get hubBackupFailed;

  /// **'应用设置已恢复'**
  String get hubBackupSaved;

  /// **'分享'**
  String get hubPrivacySharing;

  /// **'首页'**
  String get hubInterfaceHome;

  /// **'表格底色'**
  String get hubTableTint;

  /// **'跟随主题'**
  String get hubTableTintFollow;

  /// **'淡底整表'**
  String get hubTableTintFill;

  /// **'无底色'**
  String get hubTableTintNone;

  /// **'隔行淡一档，长表格更好扫读'**
  String get hubTableTintFillHint;

  /// **'表头浅底，表身跟随正文'**
  String get hubTableTintFollowHint;

  /// **'只剩网格线，最轻'**
  String get hubTableTintNoneHint;

  /// **'关于 DSH Go'**
  String get hubAbout;

  /// **'项目贡献者'**
  String get hubAboutContributors;

  /// **'项目许可与素材'**
  String get hubAboutProjectLicense;

  /// **'主体代码采用 AGPL-3.0，SDK 和示例采用 MIT。品牌与素材另有说明。'**
  String get hubAboutProjectLicenseHint;

  /// **'DSH Go 原作者'**
  String get hubAboutAuthor;

  /// **'个人网站'**
  String get hubAboutWebsite;

  /// **'B站主页'**
  String get hubAboutBilibili;

  /// **'X 主页'**
  String get hubAboutX;

  /// **'GitHub 主页'**
  String get hubAboutGithub;

  /// **'有新版本'**
  String get hubAboutNewVersion;

  /// **'已设置'**
  String get hubValueSet;

  /// **'未开启'**
  String get hubValueOff;

  /// **'还差一步'**
  String get hubValueOneStep;

  /// **'已允许'**
  String get hubValueAllowed;

  /// **'需设置'**
  String get hubValueNeedsSetup;

  /// **'{count} 台'**
  String hubValueHosts(int count);

  /// **'未添加'**
  String get hubValueNoHosts;

  /// **'{count} 个'**
  String hubValuePlugins(int count);

  /// **'启动'**
  String get hubEngineStartup;

  /// **'明暗'**
  String get hubThemeLightDark;

  /// **'助手回复样式'**
  String get hubAssistantStyle;

  /// **'仅调整默认主题的助手正文。主题包沿用自己的样式。'**
  String get hubAssistantStyleHint;

  /// **'无框'**
  String get hubAssistantPlain;

  /// **'卡片'**
  String get hubAssistantCard;

  /// **'左竖线'**
  String get hubAssistantLeftRule;

  /// **'回复,对话气泡,边框,卡片,左引线,排版'**
  String get searchKwAssistantStyle;

  /// **'手机'**
  String get hubPermissionPhone;

  /// **'手机操控确认'**
  String get hubPermissionPhoneConfirm;

  /// **'启动时打开新对话'**
  String get hubStartNewChat;

  /// **'仅影响原生 DSH 对话。已有对话和草稿会保留。'**
  String get hubStartNewChatHint;

  /// **'生成中默认排队发送'**
  String get hubQueueDuringTurn;

  /// **'在 DSH 对话中，等本轮结束再发。关闭时默认插话。长按发送键可临时切换。'**
  String get hubQueueDuringTurnHint;

  /// **'外接键盘按 Enter 发送'**
  String get hubHardwareEnterSends;

  /// **'开启后，Shift+Enter 换行。屏幕键盘仍换行；Ctrl/⌘+Enter 始终可发送。'**
  String get hubHardwareEnterSendsHint;

  /// **'左滑快捷入口'**
  String get hubQuickPanel;

  /// **'左滑打开'**
  String get hubQuickPanelSwipe;

  /// **'在对话里从右向左滑。代码块、表格这些能横向滚动的内容不受影响。'**
  String get hubQuickPanelSwipeHint;

  /// **'显示的入口'**
  String get hubQuickPanelItems;

  /// **'没有选择，左滑不会打开'**
  String get hubQuickPanelItemsNone;

  /// **'显示「全部功能」按钮'**
  String get hubDrawerFeaturesButton;

  /// **'隐藏后，可从设置页直接打开「全部功能」。'**
  String get hubDrawerFeaturesButtonHint;

  /// **'小号分组图标'**
  String get hubDrawerSmallGroupIcons;

  /// **'缩小置顶、文件夹和项目旁的图标，保留原有字号和点击区域。'**
  String get hubDrawerSmallGroupIconsHint;

  /// **'再敲 {remaining} 下'**
  String easterEggKnockHint(int remaining);

  /// **'{unlocked}/{total} 枚藏品'**
  String easterEggKeepsakePill(int unlocked, int total);

  /// **'DEEP-SEA SONAR · 秘密频道'**
  String get easterEggTicketEyebrow;

  /// **'你敲开了烟囱底下的暗门'**
  String get easterEggTicketTitle;

  /// **'谢谢你一路点到这里。DSH Go 是一条在手机里自己游起来的小飞鱼，愿它陪你把奇思妙想都变成现实。'**
  String get easterEggTicketBody;

  /// **'相逢日'**
  String get easterEggTicketFirstEcho;

  /// **'航行版本'**
  String get easterEggTicketHull;

  /// **'点亮藏品'**
  String get easterEggTicketBadges;

  /// **'打开深海藏品匣'**
  String get easterEggOpenCabinet;

  /// **'收好船票'**
  String get easterEggKeepTicket;

  /// **'深海藏品匣'**
  String get easterEggCabinetTitle;

  /// **'散落在航程里的暗记，未来也会挂上你的飞鱼名片'**
  String get easterEggCabinetSubtitle;

  /// **'重看纪念船票'**
  String get easterEggViewTicket;

  /// **'未点亮'**
  String get easterEggBadgeUnlit;

  /// **'敲烟囱的人'**
  String get easterEggBadgeKnockerTitle;

  /// **'连敲十下作者署名，听见了烟囱深处的回响'**
  String get easterEggBadgeKnockerDesc;

  /// **'守夜航行者'**
  String get easterEggBadgeNightTitle;

  /// **'在万籁俱寂的凌晨时分，依然与深海保持同频'**
  String get easterEggBadgeNightDesc;

  /// **'线索：在凌晨 0:00–5:00 之间造访此处'**
  String get easterEggBadgeNightHint;

  /// **'小屋知己'**
  String get easterEggBadgeCabinTitle;

  /// **'伙伴小屋里有了住客，秘密也多了一个人分享'**
  String get easterEggBadgeCabinDesc;

  /// **'线索：去「伙伴小屋」请一位伙伴住进来，听听她怎么说'**
  String get easterEggBadgeCabinHint;

  /// **'远海造访者'**
  String get easterEggBadgeVoyagerTitle;

  /// **'造访过 chimneys.ai 海岸，或连接过远方主机'**
  String get easterEggBadgeVoyagerDesc;

  /// **'线索：点开上方 chimneys.ai 逛逛，或连接一台远程主机'**
  String get easterEggBadgeVoyagerHint;

  /// **'工坊创作者'**
  String get easterEggBadgeWorkshopTitle;

  /// **'你的创意工坊作品已上架，分享给更多船长了'**
  String get easterEggBadgeWorkshopDesc;

  /// **'线索：在「创意工坊」投稿并通过审核，点亮创作者印记'**
  String get easterEggBadgeWorkshopHint;

  /// **'星海同行者'**
  String get stargazerBadgeTitle;

  /// **'在 GitHub 为 DSH Go 点亮星光 · 已镌刻 @{login}'**
  String stargazerBadgeDesc(String login);

  /// **'线索：在关于页点亮并核验一颗 GitHub Star，铸造专属鎏金铭牌'**
  String get stargazerBadgeHint;

  /// **'连接 GitHub 核验 Star'**
  String get stargazerSignInTitle;

  /// **'仅读取公开资料与公开点星状态（零代码与写权限）。'**
  String get stargazerSignInLead;

  /// **'一键核验 @{login} 并铸造星章'**
  String stargazerVerifySignedIn(String login);

  /// **'连接 GitHub 核验点亮'**
  String get stargazerConnectAndVerify;

  /// **'正在向星海航标核验 @{login} 的点星记录…'**
  String stargazerChecking(String login);

  /// **'已连接 @{login}，不过还没在仓库看到你的星星。点下方去仓库点一下 Star，回来点「再验一次」即可立即铸造！'**
  String stargazerNotYetStarred(String login);

  /// **'暂时没连上 GitHub 接口，请稍后再试一次。'**
  String get stargazerNetworkError;

  /// **'当前构建未配置 GitHub 设备流客户端，请在发行版中核验。'**
  String get stargazerUnconfigured;

  /// **'界面和酒馆也用此字体'**
  String get themeApplyFontToUiAndTavern;

  /// **'按轮次跳转'**
  String get hubSessionJumpByTurn;

  /// **'没有找到这一轮的提问'**
  String get hubSessionTurnNotFound;

  /// **'字体和图片合计最多 32 MiB。同一份字体用于多处只计一次。'**
  String get themeFontBudget;

  /// **'划掉任务时停止本机引擎'**
  String get hubStopOnTaskRemoval;

  /// **'从最近任务中划掉 DSH Go 会中断本机任务。切换应用或锁屏不受影响。'**
  String get hubStopOnTaskRemovalHint;

  /// **'从最近任务中隐藏'**
  String get hubRecentsTask;

  /// **'隐藏整张任务卡，仍可从桌面图标或通知打开。不会关闭常驻通知，也不能阻止系统结束应用。'**
  String get hubRecentsTaskHint;

  /// **'右侧对话详情'**
  String get hubDetailPanelStart;

  /// **'宽屏下进入对话时生效，进入后仍可手动开合。'**
  String get hubDetailPanelStartHint;

  /// **'记住上次'**
  String get hubPanelRemember;

  /// **'生成中保留条数'**
  String get hubSettingsLiveProcessCount;

  /// **'保留最近完成的步骤，较早的收进一行。填 0 只显示进行中的步骤和回答。'**
  String get hubSettingsLiveProcessCountHint;

  /// **'隐藏行内思考'**
  String get hubSettingsHideInlineThinking;

  /// **'隐藏对话里的思考气泡，保留正文、工具步骤和审批。'**
  String get hubSettingsHideInlineThinkingHint;

  /// **'主机的 ui.json 已隐藏思考气泡。此开关保存本机偏好。'**
  String get hubSettingsThinkingHiddenByHost;

  /// **'查找已加载的消息'**
  String get hubSessionSearchLoaded;

  /// **'已加载的提问和回复中没有匹配项。'**
  String get hubSessionSearchLoadedEmpty;

  /// **'小屏并排布局'**
  String get hubCompactColumns;

  /// **'折叠屏展开或使用小平板时，空间够就常驻对话列表。打开右侧详情时，列表可能收成一列图标。'**
  String get hubCompactColumnsHint;

  /// **'手机网页界面按回车发送'**
  String get hubMobileWebEnterSends;

  /// **'适用于新版内置 DSH 网页界面。关闭时回车换行，开启后仍可用 Shift+Enter 换行。'**
  String get hubMobileWebEnterSendsHint;

  /// **'将“分叉”收进更多菜单'**
  String get hubHideReplyFork;

  /// **'将“重新回答”收进更多菜单'**
  String get hubHideReplyRegenerate;

  /// **'提问目录'**
  String get hubSessionQuestionIndex;

  /// **'存到「文件」'**
  String get iosSaveToFiles;

  /// **'文件 App 的 DSH Go 文件夹'**
  String get iosFilesFolderHint;

  /// **'正在存到「文件」…'**
  String get iosSavingToFiles;

  /// **'把这个对话的完整记录打包成 ZIP，分享或存到「文件」'**
  String get iosCommandExportDescription;

  /// **'横幅不弹时，到系统设置打开「横幅」'**
  String get iosEnableBanners;

  /// **'没能打开系统设置。到「设置 → DSH Go → 通知」里开启'**
  String get iosNotificationSettingsFailed;

  /// **'使用系统的语音识别'**
  String get iosVoiceSystemHint;

  /// **'请在系统设置里允许语音识别'**
  String get iosVoiceAllowSystem;

  /// **'插件与 DSH 同权：可读写文件、执行命令、读 API Key，不受工作区沙箱限制。\n\n第三方提供，未经 DSH 官方审核。'**
  String get iosPluginsPermissionLocalThirdParty;

  /// **'插件与 DSH 同权：可读写文件、执行命令、读 API Key，不受工作区沙箱限制。\n\n请只装你信任的插件。'**
  String get iosPluginsPermissionLocalTrusted;

  /// **'桌面图标已更换'**
  String get iosIconChanged;

  /// **'没有相册权限，未能保存'**
  String get iosPhotosDenied;

  /// **'检测到旧对话，但原路径已找不到。数据完好，这些对话暂无法继续。'**
  String get iosRelocationOriginUnavailable;

  /// **'部分对话迁移失败，已单独保留原文件与日志，可在「诊断」中导出反馈。'**
  String get iosRelocationSessionIsolated;

  /// **'各项功能用到的系统权限'**
  String get iosAccessSubtitle;

  /// **'Linux 环境'**
  String get iosLinuxTitle;

  /// **'装好并重启本机引擎后，普通命令会在 Linux 中运行，Python 等可用 apk 另装。\n\n改系统仍需单次审批，App 只开放工作区和临时目录。'**
  String get iosLinuxIntro;

  /// **'安装 Linux 环境'**
  String get iosLinuxInstall;

  /// **'约 4 MB'**
  String get iosLinuxDownloadSize;

  /// **'正在下载'**
  String get iosLinuxDownloading;

  /// **'正在校验'**
  String get iosLinuxVerifying;

  /// **'正在解压'**
  String get iosLinuxExtracting;

  /// **'即将完成'**
  String get iosLinuxFinishing;

  /// **'系统'**
  String get iosLinuxSystem;

  /// **'占用空间'**
  String get iosLinuxStorage;

  /// **'卸载 Linux 环境'**
  String get iosLinuxUninstall;

  /// **'将删除 Linux 环境及其中已装软件，工作区文件不受影响。'**
  String get iosLinuxUninstallBody;

  /// **'卸载'**
  String get iosLinuxUninstallConfirm;

  /// **'正在卸载…'**
  String get iosLinuxUninstalling;

  /// **'已装好。重启本机引擎后，命令才会用上它。'**
  String get iosLinuxRestartEngine;

  /// **'下载没成功。检查网络后再试一次。'**
  String get iosLinuxErrorNetwork;

  /// **'下载的文件不完整，已经丢掉了，再试一次。'**
  String get iosLinuxErrorDamaged;

  /// **'手机存储空间不够了。'**
  String get iosLinuxErrorNoSpace;

  /// **'Linux 环境正在使用，重新打开 App 后才能卸载。'**
  String get iosLinuxErrorInUse;

  /// **'没有完成，再试一次。'**
  String get iosLinuxErrorOther;

  /// **'状态'**
  String get iosLinuxState;

  /// **'已暂停'**
  String get iosLinuxStatePaused;

  /// **'上次退出时 Linux 有命令未结束，可能导致了闪退。\n\n为防再次闪退，已先暂停 Linux（不影响其他功能），需要时可重新启用。'**
  String get iosLinuxSuspendedBody;

  /// **'重新启用 Linux 环境'**
  String get iosLinuxResume;

  /// **'已重新启用。重启本机引擎后，命令才会用上它。'**
  String get iosLinuxResumed;

  /// **'Linux 环境还在使用。等命令停下再试，不行就重新打开 App。'**
  String get iosLinuxErrorBusy;

  /// **'本机连接'**
  String get iosPhoneLinkTitle;

  /// **'通过本机开发者服务读屏、点按与输入，无需一直连电脑。请先开启开发者模式，并接通本机回环 VPN。\n\n每个任务首次授权一次，单次最长 30 分钟，可随时暂停。'**
  String get iosPhoneLinkIntro;

  /// **'需要 iOS 17 或更高版本。'**
  String get iosPhoneLinkUnavailable;

  /// **'导入配对凭据'**
  String get iosPhoneLinkStepPairing;

  /// **'用 Mac 或 Windows 电脑生成的远程配对文件（.plist）'**
  String get iosPhoneLinkPairingHint;

  /// **'已记住在这台手机上'**
  String get iosPhoneLinkPairingDevice;

  /// **'只用这一次，退出 App 后清除'**
  String get iosPhoneLinkPairingSession;

  /// **'手机解锁后才能读取保存的凭据'**
  String get iosPhoneLinkPairingLocked;

  /// **'保存的凭据读不出来，重新导入一次'**
  String get iosPhoneLinkPairingUnreadable;

  /// **'导入'**
  String get iosPhoneLinkImport;

  /// **'更换'**
  String get iosPhoneLinkReplace;

  /// **'发现旧版本留下的配对文件'**
  String get iosPhoneLinkLegacy;

  /// **'迁移时按你选的方式保存，然后删掉旧文件。迁移前不会用它。'**
  String get iosPhoneLinkLegacyHint;

  /// **'迁移'**
  String get iosPhoneLinkMigrate;

  /// **'打开开发者连接'**
  String get iosPhoneLinkStepEnable;

  /// **'默认关闭。关掉会立刻停下正在进行的手机任务。'**
  String get iosPhoneLinkEnableHint;

  /// **'检查连接'**
  String get iosPhoneLinkStepCheck;

  /// **'确认 VPN、配对和开发者服务都通'**
  String get iosPhoneLinkCheckHint;

  /// **'检查'**
  String get iosPhoneLinkCheck;

  /// **'上次连接检查通过，未测试应用列表查询、读屏或打开应用'**
  String get iosPhoneLinkChecked;

  /// **'上次连接检查通过，未测试应用列表查询。点按、滚动和输入需 XCTest 增强'**
  String get iosPhoneLinkReadOnly;

  /// **'当前开发者服务不支持此 CoreDevice 连接（已有镜像时重下未必有效）。\n\n请改用 XCTest 增强或手动操作。'**
  String get iosPhoneLinkErrorServices;

  /// **'开发者镜像'**
  String get iosPhoneLinkDdi;

  /// **'部分功能需要，约 17 MB。下载自第三方 DeveloperDiskImage 镜像仓库（非 Apple 官网），经固定哈希校验后再由 Apple 为本机个性化。'**
  String get iosPhoneLinkDdiHint;

  /// **'准备'**
  String get iosPhoneLinkDdiPrepare;

  /// **'挂载'**
  String get iosPhoneLinkDdiMount;

  /// **'已挂载'**
  String get iosPhoneLinkDdiMounted;

  /// **'已检测到本机开发者镜像，无需重复下载。'**
  String get iosPhoneLinkDdiMountedHint;

  /// **'镜像已缓存在本机。接通本机回环 VPN 后点「挂载」，由 Apple 个性化并挂载。'**
  String get iosPhoneLinkDdiCachedHint;

  /// **'先下载镜像缓存'**
  String get iosPhoneLinkDdiDownloadOnly;

  /// **'下载时无需本机回环 VPN。可先在能访问 GitHub 的网络下下载，再接通回环 VPN 挂载。'**
  String get iosPhoneLinkDdiDownloadOnlyHint;

  /// **'下载'**
  String get iosPhoneLinkDdiDownload;

  /// **'正在处理…'**
  String get iosPhoneLinkWorking;

  /// **'正在下载 {done} / {total}'**
  String iosPhoneLinkDownloading(String done, String total);

  /// **'清除配对凭据'**
  String get iosPhoneLinkClear;

  /// **'同时关掉开发者连接。电脑和「文件」里的原文件需要你自己删。'**
  String get iosPhoneLinkClearHint;

  /// **'清除配对凭据？'**
  String get iosPhoneLinkClearConfirm;

  /// **'可选增强'**
  String get iosPhoneLinkEnhanceTitle;

  /// **'XCTest 增强'**
  String get iosPhoneLinkXctest;

  /// **'需另装并签名 PhoneRunner 以读取界面元素，关闭时用本机连接。\n\n部分 App 可能要求重登或拒用。'**
  String get iosPhoneLinkXctestHint;

  /// **'回到 App 恢复原剪贴板'**
  String get iosPhoneLinkClipboardTitle;

  /// **'输入时临时借用了剪贴板，请确认目标 App 已粘贴完毕或取消后再恢复。'**
  String get iosPhoneLinkClipboardHint;

  /// **'恢复'**
  String get iosPhoneLinkClipboardRestore;

  /// **'仍要恢复，覆盖现在的剪贴板'**
  String get iosPhoneLinkClipboardOverwrite;

  /// **'丢弃保存的旧剪贴板'**
  String get iosPhoneLinkClipboardDiscard;

  /// **'另一项连接准备仍在进行。请回「本机连接」点取消，确认本机回环 VPN 接通后再检查。'**
  String get iosPhoneLinkErrorBusy;

  /// **'要在 App 打开、手机解锁时操作。'**
  String get iosPhoneLinkErrorForeground;

  /// **'这个文件不是可用的远程配对凭据。'**
  String get iosPhoneLinkErrorPairingInvalid;

  /// **'保存失败：「记住在这台手机上」需设手机锁屏密码。'**
  String get iosPhoneLinkErrorStorage;

  /// **'先导入配对凭据。'**
  String get iosPhoneLinkErrorPairingRequired;

  /// **'连不上本机服务。请开启开发者模式，确认 VPN 将 10.7.0.1 回送到这台 iPhone。若刚切换 Wi-Fi 或蜂窝网络，请重连 VPN 后再检查。'**
  String get iosPhoneLinkErrorTunnel;

  /// **'尚无可用的语音识别方式：请登录 DeepSeek 账号、填 API Key 或配置其他云端识别。\n\niOS 暂不支持下载本地语音模型。'**
  String get iosSpeechCallEndNoRecognizer;

  /// **'手机不认这份配对凭据。重新生成一份再导入。'**
  String get iosPhoneLinkErrorPairingRejected;

  /// **'请先挂载开发者镜像。检查连接不会自动下载或挂载。'**
  String get iosPhoneLinkErrorDdiNeeded;

  /// **'镜像下载没成功。检查网络后再试。'**
  String get iosPhoneLinkErrorDdiDownload;

  /// **'镜像未通过校验。请重新下载镜像缓存，应用会校验并复用有效文件。'**
  String get iosPhoneLinkErrorDdiIntegrity;

  /// **'没有适合这台手机型号或系统版本的镜像。'**
  String get iosPhoneLinkErrorDdiUnsupported;

  /// **'开发者镜像挂载失败。'**
  String get iosPhoneLinkErrorDdiMount;

  /// **'镜像个性化失败，请检查网络后重试。'**
  String get iosPhoneLinkErrorDdiPersonalization;

  /// **'设备上已有其他镜像，不会自动替换。'**
  String get iosPhoneLinkErrorDdiPresent;

  /// **'另一条媒体连接正在占用设备，结束后再试。'**
  String get iosPhoneLinkErrorMediaBusy;

  /// **'之后又复制过别的内容，所以没有恢复。'**
  String get iosPhoneLinkErrorClipboardChanged;

  /// **'上一次连接没能确认已经关掉'**
  String get iosPhoneLinkFaulted;

  /// **'为避免两条连接同时控机，已暂停新连接。\n\n若旧连接稍后确认关闭会自动恢复；若一直未恢复，请从后台划掉 App 并重新打开。'**
  String get iosPhoneLinkFaultedHint;

  /// **'没有完成（{code}）。'**
  String iosPhoneLinkErrorOther(String code);

  /// **'宠物画中画'**
  String get iosPetPipTitle;

  /// **'可选的宠物小窗，可辅助后台保活。手机操控走系统持续任务，无需提前开画中画或选宠物。'**
  String get iosPetPipHint;

  /// **'可选，默认关闭'**
  String get iosPetPipRequired;

  /// **'已就绪，手机任务开始时出现'**
  String get iosPetPipReady;

  /// **'正在让 App 在后台继续运行'**
  String get iosPetPipKeepingAlive;

  /// **'任务结束后也留着'**
  String get iosPetPipAlways;

  /// **'开始画中画'**
  String get iosPetPipStart;

  /// **'画中画没有自己出现时，点这里打开'**
  String get iosPetPipStartHint;

  /// **'手机任务在画中画里暂停了'**
  String get iosPetPipPaused;

  /// **'继续或停止'**
  String get iosPetPipReview;

  /// **'恢复'**
  String get iosPetPipResume;

  /// **'选宠物'**
  String get iosPetPipChoosePet;

  /// **'先选一只宠物'**
  String get iosPetPipErrorNoPet;

  /// **'这台手机不支持画中画'**
  String get iosPetPipErrorUnsupported;

  /// **'锁屏时画中画停了'**
  String get iosPetPipErrorLocked;

  /// **'录音、通话或别的声音占用时，画中画停了'**
  String get iosPetPipErrorAudio;

  /// **'这只宠物的素材有问题，换一只试试'**
  String get iosPetPipErrorPack;

  /// **'画中画没能打开'**
  String get iosPetPipErrorStart;

  /// **'画中画被关掉了'**
  String get iosPetPipErrorClosed;

  /// **'画中画停了（{code}）'**
  String iosPetPipErrorOther(String code);

  /// **'在宠物设置里选一只'**
  String get iosPetPipChoosePetHint;

  /// **'重新准备画中画'**
  String get iosPetPipReopen;

  /// **'无法选择配对文件？'**
  String get iosPhoneLinkPickerHelp;

  /// **'在「文件」中把配对文件复制到「我的 iPhone」或「我的 iPad」下的 DSH Go 文件夹，将副本命名为 pairingFile.plist。返回本页后点「迁移」。迁移成功后会删除这份副本。'**
  String get iosPhoneLinkPickerHelpBody;

  /// **'请单独连接能将 10.7.0.1 回送到这台 iPhone 的 VPN。打开开发者连接不会创建 VPN 配置。'**
  String get iosPhoneLinkVpnSetup;

  /// **'本次检查已连到本机服务，尚未确认配对通过。保持手机解锁并检查配对凭据。'**
  String get iosPhoneLinkPeerReached;

  /// **'本次检查已验证配对，开发者连接尚未就绪。保持手机解锁，确认开发者模式已开启后再检查。'**
  String get iosPhoneLinkPairingReached;

  /// **'系统窗口没能打开。请关闭其他弹窗，回到本页重试。'**
  String get iosPhoneLinkPromptUnavailable;

  /// **'本机连接准备中断了。请重新检查连接。'**
  String get iosPhoneLinkPreparationInterrupted;

  /// **'检查文稿中的副本'**
  String get iosPhoneLinkCheckCopy;

  /// **'没找到 pairingFile.plist，请检查副本的文件名和位置。'**
  String get iosPhoneLinkCopyNotFound;

  /// **'启动画面'**
  String get launchScreenTitle;

  /// **'启动时播放'**
  String get launchPlayOnStartup;

  /// **'下次启动时直接进入应用，保留已选的启动画面。'**
  String get launchPlaybackOff;

  /// **'默认'**
  String get launchDefault;

  /// **'自定义'**
  String get launchCustom;

  /// **'适配方式'**
  String get launchFit;

  /// **'填满'**
  String get launchFitFill;

  /// **'居中'**
  String get launchFitCenter;

  /// **'调整位置'**
  String get launchFrame;

  /// **'背景色'**
  String get launchBackground;

  /// **'自动'**
  String get launchBackdropAuto;

  /// **'取自图片'**
  String get launchBackdropEdge;

  /// **'白色'**
  String get launchBackdropWhite;

  /// **'黑色'**
  String get launchBackdropBlack;

  /// **'播放声音'**
  String get launchSound;

  /// **'视频自带的声音，手机静音或振动时不响'**
  String get launchSoundHint;

  /// **'更换图片或视频'**
  String get launchReplace;

  /// **'预览'**
  String get launchPreview;

  /// **'静态图片和动图最多 8 MB。每次启动时播放一遍，点击可跳过'**
  String get launchFooterPictures;

  /// **'无法打开文件选择器'**
  String get launchPickerUnavailable;

  /// **'图片、动图 8 MB 以内，视频 30 MB 以内。冷启动时完整播放一遍，轻点可跳过'**
  String get launchFooter;

  /// **'启动画面已更换'**
  String get launchChanged;

  /// **'启动画面已更换 · {size}'**
  String launchChangedSize(String size);

  /// **'图片超过 8 MB'**
  String get launchTooLarge;

  /// **'文件超过 30 MB'**
  String get launchOverLimit;

  /// **'支持 PNG、JPEG、WebP、GIF 和 MP4'**
  String get launchUnsupported;

  /// **'无法读取这个文件'**
  String get launchUnreadable;

  /// **'无法打开相册'**
  String get launchUnavailable;

  /// **'无法读取'**
  String get launchBroken;

  /// **'图片快捷方式'**
  String get iconShortcutRow;

  /// **'用自己的图片在桌面放一个入口'**
  String get iconShortcutRowSubtitle;

  /// **'选择图片'**
  String get iconShortcutPick;

  /// **'换一张'**
  String get iconShortcutChange;

  /// **'拖动或双指缩放'**
  String get iconShortcutHint;

  /// **'名称'**
  String get iconShortcutName;

  /// **'添加到桌面'**
  String get iconShortcutAdd;

  /// **'添加图片快捷方式到桌面'**
  String get iconShortcutChatAdd;

  /// **'点按快捷方式即可打开这个对话。再次添加会更新这个对话的图片快捷方式。部分桌面会在图标上加一个小标。'**
  String get iconShortcutChatNote;

  /// **'这个对话当前不可用，请回到对话列表重试。'**
  String get iconShortcutChatUnavailable;

  /// **'已更新桌面快捷方式'**
  String get iconShortcutChatUpdated;

  /// **'系统不允许把桌面图标换成任意图片，这里会另放一个打开 DSH Go 的快捷方式；部分桌面会在它的角上加一个小标'**
  String get iconShortcutNote;

  /// **'已添加到桌面'**
  String get iconShortcutAdded;

  /// **'在弹出的窗口里确认'**
  String get iconShortcutConfirm;

  /// **'没有弹窗？在系统设置里允许 DSH Go 创建桌面快捷方式'**
  String get iconShortcutNoDialog;

  /// **'去设置'**
  String get iconShortcutSettings;

  /// **'这个桌面不支持添加快捷方式'**
  String get iconShortcutUnsupported;

  /// **'没能添加，稍后再试'**
  String get iconShortcutFailed;

  /// **'开屏,启动动画,闪屏,开机画面,欢迎画面,启动声音,开屏视频'**
  String get searchKwLaunchScreen;

  /// **'快捷方式,自定义图标,桌面图片,换图标'**
  String get searchKwIconShortcut;

  /// **'使用当前桌面图标'**
  String get iconShortcutUseCurrent;

  /// **'重新读取引擎状态'**
  String get launchRefreshStatus;

  /// **'正在读取本机设置。若长时间没有进展，请退出应用后重新打开。'**
  String get launchWaitingSettings;

  /// **'Linux 环境'**
  String get linuxTitle;

  /// **'在手机里运行 gh、Python、git 等命令行工具'**
  String get linuxSubtitle;

  /// **'开启 Linux'**
  String get linuxSwitch;

  /// **'状态'**
  String get linuxStatus;

  /// **'首次开启需下载约 3.5 MB 基础系统，耗时一两分钟；之后几秒就能启动。'**
  String get linuxFirstHint;

  /// **'开启后大约多占 100 MB 以上内存；关闭即可释放，但需要重新打开 App 才能再次开启。'**
  String get linuxMemoryNote;

  /// **'已开启'**
  String get linuxStateOn;

  /// **'未开启'**
  String get linuxStateOff;

  /// **'正在准备'**
  String get linuxStateInstalling;

  /// **'正在关闭'**
  String get linuxStateStopping;

  /// **'出错了'**
  String get linuxStateFailed;

  /// **'暂不可用'**
  String get linuxStateUnavailable;

  /// **'下载基础系统'**
  String get linuxStageDownload;

  /// **'准备磁盘'**
  String get linuxStageDisk;

  /// **'启动'**
  String get linuxStageBoot;

  /// **'安装工具'**
  String get linuxStageTools;

  /// **'本机引擎没在运行，启动引擎后再来开启。'**
  String get linuxEngineOffline;

  /// **'没能和引擎通信，请稍后重试。'**
  String get linuxRequestFailed;

  /// **'当前安装包缺少可用的 Linux 组件。请换用包含 Linux 组件的 App 版本。重启 App 或重装 Linux 都无法补齐组件。'**
  String get linuxAssetsUnavailable;

  /// **'Linux 已经停止，重新打开 App 后才能再开启。'**
  String get linuxRestartRequired;

  /// **'重新打开 App'**
  String get linuxReopenApp;

  /// **'没能自动重新打开，请手动退出 App 再打开。'**
  String get linuxReopenFailed;

  /// **'没能开启：{code}'**
  String linuxErrorWithCode(String code);

  /// **'重新安装 Linux'**
  String get linuxReinstall;

  /// **'删除 Linux 里的全部内容，再开启时全新安装'**
  String get linuxReinstallHint;

  /// **'本次启动已运行过 Linux，请完全退出并重开 App 后再重装'**
  String get linuxReinstallAfterRestart;

  /// **'重新安装 Linux？'**
  String get linuxReinstallTitle;

  /// **'将清空 Linux 内所有数据：已装软件与 Python 包、仅存于 Linux 的文件，以及其中的账号登录态（如 gh）。对话工作区文件不受影响。\n\n重装后开关保持关闭，下次开启会重新下载安装。'**
  String get linuxReinstallBody;

  /// **'旧的 Linux 数据已不兼容（常见于 App 更新后），为防误删不会自动覆盖。请点「重新安装 Linux」清除后重新开启。（{code}）'**
  String linuxRetainedRefused(String code);

  /// **'本次启动已运行过 Linux，数据可能仍被占用。请彻底退出并重开 App，再点「重新安装 Linux」。'**
  String get linuxReinstallRestart;

  /// **'没能重新安装：{code}'**
  String linuxReinstallFailed(String code);

  /// **'网络代理'**
  String get linuxProxyTitle;

  /// **'只作用于 Linux 里的命令。gitee、华为云等国内源始终直连。'**
  String get linuxProxyFooter;

  /// **'方式'**
  String get linuxProxyMode;

  /// **'跟随 App'**
  String get linuxProxyInherit;

  /// **'不用代理'**
  String get linuxProxyDirect;

  /// **'手动'**
  String get linuxProxyManual;

  /// **'HTTP 代理'**
  String get linuxProxyHttp;

  /// **'HTTPS 代理'**
  String get linuxProxyHttps;

  /// **'不走代理的地址'**
  String get linuxProxyNoProxy;

  /// **'未设置'**
  String get linuxProxyUnset;

  /// **'同 HTTP'**
  String get linuxProxySameAsHttp;

  /// **'127.0.0.1 指的是这台手机，不是电脑。'**
  String get linuxProxyLoopbackNote;

  /// **'请填 http:// 或 https:// 开头的地址，例如 http://127.0.0.1:7890'**
  String get linuxProxyUrlInvalid;

  /// **'Linux,终端,命令行,虚拟机,gh,GitHub CLI,python,pip,代理'**
  String get searchKwLinux;

  /// **'上次未能确认 Linux 正常关闭，原有数据已保留。关闭开关可停止自动恢复。重新安装会清空 Linux 内所有数据。'**
  String get linuxCloseUnconfirmed;

  /// **'隐藏对话详情'**
  String get notifyHideDetails;

  /// **'对话通知、实时活动和桌宠的对话提醒只显示状态。打开对话查看详情并确认。'**
  String get notifyHideDetailsHint;

  /// **'隐私 锁屏 通知 预览 隐藏 摘要 审批'**
  String get searchKwNotifyHideDetails;

  /// **'正在思考'**
  String get liveThinking;

  /// **'正在干活'**
  String get liveWorking;

  /// **'子代理在帮忙'**
  String get liveJuggling;

  /// **'正在整理上下文'**
  String get liveSweeping;

  /// **'{count} 个对话在跑'**
  String liveRunsCount(int count);

  /// **'思考中'**
  String get liveChipThinking;

  /// **'干活中'**
  String get liveChipWorking;

  /// **'协作中'**
  String get liveChipJuggling;

  /// **'整理中'**
  String get liveChipSweeping;

  /// **'待确认'**
  String get liveChipApproval;

  /// **'待回答'**
  String get liveChipQuestion;

  /// **'完成'**
  String get liveChipDone;

  /// **'出错'**
  String get liveChipFailed;

  /// **'思考中'**
  String get liveFocusChipThinking;

  /// **'干活中'**
  String get liveFocusChipWorking;

  /// **'协作中'**
  String get liveFocusChipJuggling;

  /// **'整理中'**
  String get liveFocusChipSweeping;

  /// **'待确认'**
  String get liveFocusChipApproval;

  /// **'待回答'**
  String get liveFocusChipQuestion;

  /// **'完成'**
  String get liveFocusChipDone;

  /// **'出错'**
  String get liveFocusChipFailed;

  /// **'允许'**
  String get liveApprove;

  /// **'拒绝'**
  String get liveDecline;

  /// **'DSH 正在干活'**
  String get livePublicRunning;

  /// **'DSH 在等你处理'**
  String get livePublicWaiting;

  /// **'DSH 做完了'**
  String get livePublicDone;

  /// **'DSH 出错了'**
  String get livePublicFailed;

  /// **'实时活动'**
  String get liveSettingsTitle;

  /// **'显示实时活动'**
  String get liveSettingsSwitch;

  /// **'干活、等你确认或操控手机时，把进度挂在状态栏、锁屏或灵动岛上'**
  String get liveSettingsSubtitle;

  /// **'收起时显示状态'**
  String get liveChipStatus;

  /// **'普通对话运行时，状态栏胶囊用简短状态代替计时。实际显示取决于系统。'**
  String get liveChipStatusHint;

  /// **'状态栏,胶囊,计时,灵动岛,流体云,实时活动'**
  String get searchKwLiveChipStatus;

  /// **'需允许 Android 16 及以上的实时更新'**
  String get searchNeedsLiveUpdates;

  /// **'需要系统提供 Android 16 实时更新（Live Updates）或 HyperOS 焦点通知。同一机型的不同系统版本也可能有差异，具体显示位置和样式由系统决定。'**
  String get liveSettingsFooter;

  /// **'当前系统不支持实时活动'**
  String get liveUnsupported;

  /// **'实时活动权限未开'**
  String get liveBlockedTitle;

  /// **'请到系统设置为 DSH Go 开启「实时活动」（部分机型叫「流体云」）。'**
  String get liveBlockedText;

  /// **'请在系统设置为 DSH Go 开启「实时活动」或「焦点通知」（超级岛）。'**
  String get liveBlockedTextXiaomi;

  /// **'请在系统设置为 DSH Go 开启「流体云」（实时活动）。'**
  String get liveBlockedTextOppo;

  /// **'请在系统设置为 DSH Go 开启「灵动胶囊」（实时活动）。'**
  String get liveBlockedTextHonor;

  /// **'请在系统设置为 DSH Go 开启「实时通知」（Now Bar）。'**
  String get liveBlockedTextSamsung;

  /// **'实时活动通知渠道已关闭或静默'**
  String get liveChannelBlockedTitle;

  /// **'请到系统通知设置开启「实时活动」渠道，并将重要性设为默认及以上。'**
  String get liveChannelBlockedText;

  /// **'HyperOS 焦点通知未开启'**
  String get liveFocusBlockedTitle;

  /// **'请在系统通知设置为 DSH Go 开启「焦点通知」或「超级岛」权限。'**
  String get liveFocusBlockedText;

  /// **'Android 16 Live Updates'**
  String get liveDiagBackendAndroid16;

  /// **'HyperOS 焦点通知'**
  String get liveDiagBackendFocus;

  /// **'Android 16 Live Updates + HyperOS 焦点通知'**
  String get liveDiagBackendBoth;

  /// **'ActivityKit 灵动岛'**
  String get liveDiagBackendIos;

  /// **'未检测到系统实时活动通道'**
  String get liveDiagBackendNone;

  /// **'已就绪'**
  String get liveDiagAllowed;

  /// **'渠道已关闭或静默'**
  String get liveDiagChannelMuted;

  /// **'权限未开'**
  String get liveDiagPermissionOff;

  /// **'焦点通知未开'**
  String get liveDiagFocusOff;

  /// **'停止'**
  String get liveStop;

  /// **'暂停更新 · 打开 App 查看'**
  String get liveStale;

  /// **'干活或等你确认时，在灵动岛和锁屏显示宠物、进度和用时'**
  String get liveIosSubtitle;

  /// **'需 iOS 16.2+（支持灵动岛或锁屏，锁屏隐藏标题）。iOS 17+ 可直接在卡片上停止本轮；App 被系统挂起时会显示「暂停更新」。'**
  String get liveIosFooter;

  /// **'需要 iOS 16.2 或更高版本'**
  String get liveIosUnsupported;

  /// **'在「设置」→「DSH Go」里打开「实时活动」'**
  String get liveIosBlockedText;

  /// **'语言'**
  String get localeTitle;

  /// **'跟随系统'**
  String get localeSystem;

  /// **'简体中文'**
  String get localeZh;

  /// **'English'**
  String get localeEn;

  /// **'日本語'**
  String get localeJa;

  /// **'Русский'**
  String get localeRu;

  /// **'Español'**
  String get localeEs;

  /// **'한국어'**
  String get localeKo;

  /// **'DSH 在哪里运行？'**
  String get localEnvChooseTitle;

  /// **'之后可以在设置里更改'**
  String get localEnvChooseMessage;

  /// **'存储约 {storage} MB · 内存约 {memory} MB'**
  String localEnvThisPhoneDetail(int storage, int memory);

  /// **'内存约 {memory} MB'**
  String localEnvThisPhoneDetailShort(int memory);

  /// **'存储空间不足，需要约 {needed} MB'**
  String localEnvLowStorage(int needed);

  /// **'这台设备暂时不能在本机运行 DSH'**
  String get localEnvUnavailable;

  /// **'暂不支持'**
  String get localEnvUnsupported;

  /// **'推荐'**
  String get localEnvRecommended;

  /// **'安装本机运行环境'**
  String get localEnvInstallTitle;

  /// **'在这台手机上运行 DSH'**
  String get localEnvInstallMessage;

  /// **'约 {storage} MB 存储空间'**
  String localEnvFactStorage(int storage);

  /// **'运行时约 {memory} MB 内存'**
  String localEnvFactMemory(int memory);

  /// **'本机未安装运行环境'**
  String get localEnvNotInstalled;

  /// **'卸载运行环境'**
  String get localEnvUninstall;

  /// **'释放存储空间'**
  String get localEnvUninstallHint;

  /// **'卸载运行环境？'**
  String get localEnvUninstallTitle;

  /// **'本机的对话、工作区、插件、设置、界面配置和技能会一并删除。'**
  String get localEnvUninstallBody;

  /// **'卸载'**
  String get localEnvUninstallConfirm;

  /// **'没能卸载，再试一次'**
  String get localEnvUninstallFailed;

  /// **'安装本机运行环境后可用'**
  String get localEnvPhoneNeedsRuntime;

  /// **'需要本机运行环境'**
  String get localEnvSignInNeedsRuntime;

  /// **'安装后即可登录'**
  String get localEnvSignInInstallFirst;

  /// **'引擎每次打开 App 只能启动一次，再启动会重新打开 App。'**
  String get engineStartReopensApp;

  /// **'前后台状态尚未同步，本机任务可能仍在暂停或运行；正在重试。'**
  String get engineLifecycleRetry;

  /// **'引擎要重新打开 App 才能再启动，请手动重开一次。'**
  String get engineReopenFailed;

  /// **'命令行'**
  String get engineCapShell;

  /// **'内置 {count} 个命令'**
  String engineCapShellBuiltin(int count);

  /// **'系统'**
  String get engineCapShellSystem;

  /// **'Node 脚本'**
  String get engineCapNodeScripts;

  /// **'安装市场插件'**
  String get engineCapMarket;

  /// **'切到后台时'**
  String get engineCapBackground;

  /// **'可能被系统暂停'**
  String get engineCapMayFreeze;

  /// **'继续运行'**
  String get engineCapKeepsRunning;

  /// **'可以'**
  String get engineCapYes;

  /// **'不可用'**
  String get engineCapNone;

  /// **'这个引擎不能安装市场插件'**
  String get marketInstallRefused;

  /// **'想怎么用 dsh-Go？'**
  String get localEnvChooseUseTitle;

  /// **'和角色聊天'**
  String get localEnvTavernTitle;

  /// **'接回 DeepSeek 的对话也在这里 · 不用安装'**
  String get localEnvTavernDetail;

  /// **'插件市场风险提示与免责声明'**
  String get marketDisclaimerTitle;

  /// **'第三方插件由各自的开发者提交和维护。收录、上架或通过自动检查不代表 DSH Go 官方推荐，也不保证插件的安全性、隐私保护或兼容性。插件内的外部链接、推广及付费服务不是 DSH Go 官方服务。\n\n插件可能联网、加载远程内容，或在其运行权限范围内读取、修改或传输数据。安装或更新前，请核对开发者、插件来源、所需权限和隐私说明。不要向不可信的插件提供密码、API 密钥或其他敏感信息，也不要通过不明链接登录或付款。\n\n第三方开发者依法对其插件及服务承担相应责任。本声明不限制用户依法享有的权利，也不免除 DSH Go 依法应承担的责任。发现异常时，请停用插件并通过项目反馈渠道提交插件名称、版本和问题描述。请勿附带密钥或未脱敏的日志。'**
  String get marketDisclaimerBody;

  /// **'暂不进入'**
  String get marketDisclaimerLeave;

  /// **'我已阅读，进入市场'**
  String get marketDisclaimerAccept;

  /// **'我的收藏'**
  String get marketBookmarks;

  /// **'默认收藏夹'**
  String get marketBookmarkDefault;

  /// **'新建收藏夹'**
  String get marketBookmarkNew;

  /// **'取消收藏'**
  String get marketBookmarkRemove;

  /// **'官方'**
  String get marketSectionOfficial;

  /// **'适配 DSH Go'**
  String get marketSectionAdapted;

  /// **'全部'**
  String get marketSectionAll;

  /// **'正在载入…'**
  String get marketSectionLoading;

  /// **'官方目录没打开'**
  String get marketSectionFailed;

  /// **'暂无'**
  String get marketSectionEmpty;

  /// **'官方'**
  String get marketTierOfficial;

  /// **'适配 DSH Go'**
  String get marketTierAdapted;

  /// **'中风险'**
  String get marketRiskMedium;

  /// **'高风险'**
  String get marketRiskHigh;

  /// **'安装时运行脚本'**
  String get marketFlagInstallScripts;

  /// **'安装时会自动运行包里的脚本（preinstall、install 或 postinstall）'**
  String get marketFlagInstallScriptsBody;

  /// **'含原生程序'**
  String get marketFlagNativeCode;

  /// **'包里有编译好的原生程序（.node、binding.gyp 或二进制文件），没法直接阅读'**
  String get marketFlagNativeCodeBody;

  /// **'疑似执行系统命令'**
  String get marketFlagShell;

  /// **'自动检查发现疑似调用系统命令的代码，可能误报。安装前请核对源码。'**
  String get marketFlagShellBody;

  /// **'联网'**
  String get marketFlagNetwork;

  /// **'代码里会发起网络请求（fetch、http、WebSocket）'**
  String get marketFlagNetworkBody;

  /// **'含文件写入代码'**
  String get marketFlagFilesystem;

  /// **'自动检查发现写文件的调用，无法确认写入位置是否在工作区内。'**
  String get marketFlagFilesystemBody;

  /// **'代码难以审阅'**
  String get marketFlagObfuscated;

  /// **'有压缩或混淆过的大文件，看不出它做什么'**
  String get marketFlagObfuscatedBody;

  /// **'未检测到原生界面'**
  String get marketFlagNotAdapted;

  /// **'自动检查未发现原生界面。插件仍可能通过工具提供功能。'**
  String get marketFlagNotAdaptedBody;

  /// **'自动检查报告的其他特征'**
  String get marketFlagOtherBody;

  /// **'自动检查'**
  String get marketChecksTitle;

  /// **'没有发现风险特征'**
  String get marketChecksClean;

  /// **'自动检查发现的特征，不代表插件有恶意'**
  String get marketChecksNote;

  /// **'检查于 {date}'**
  String marketCheckedOn(String date);

  /// **'截图 {index}'**
  String marketScreenshot(int index);

  /// **'「{name}」有风险特征'**
  String marketRiskConfirmTitle(String name);

  /// **'仍然安装'**
  String get marketRiskConfirmAction;

  /// **'锁定版本'**
  String get marketPinnedVersion;

  /// **'需要 DSH Go'**
  String get marketRequiresApp;

  /// **'需要 DSH Go {version} 或更高版本'**
  String marketNeedsApp(String version);

  /// **'有更新'**
  String get marketUpdateAvailable;

  /// **'这个版本已下架'**
  String get marketBlockedTitle;

  /// **'已安装的 {version} 已从插件市场下架，建议卸载'**
  String marketBlockedMessage(String version);

  /// **'此版本已下架，建议卸载'**
  String get marketBlockedRow;

  /// **'已下架'**
  String get marketBlockedBadge;

  /// **'正在核对版本…'**
  String get marketVerifying;

  /// **'版本校验不一致'**
  String get marketMismatchTitle;

  /// **'npm 上的 {version} 和插件市场检查过的不是同一个包，已停止安装'**
  String marketMismatchMessage(String version);

  /// **'提交插件'**
  String get marketSubmit;

  /// **'在 GitHub 提交，通过自动检查即上架'**
  String get marketSubmitHint;

  /// **'插件市场里没有 {name}'**
  String marketLinkNotFound(String name);

  /// **'暂时无法核对版本'**
  String get marketVerificationUnavailableTitle;

  /// **'没能取得 npm 的版本校验信息，尚未开始安装。请检查网络后重试。'**
  String get marketVerificationUnavailableBody;

  /// **'{count} 个插件'**
  String marketCombinedCount(int count);

  /// **'DSH Go 市场'**
  String get marketViewOfficial;

  /// **'社区目录'**
  String get marketViewCommunity;

  /// **'全部分类'**
  String get marketAllCategories;

  /// **'重置筛选'**
  String get marketResetFilters;

  /// **'没有符合筛选条件的插件'**
  String get marketNoFilteredPlugins;

  /// **'DSH Market Pro'**
  String get marketSourcePro;

  /// **'dshfind'**
  String get marketSourceDshfind;

  /// **'切换数据源'**
  String get marketSwitchSource;

  /// **'第三方社区目录由 Bruce Van 以 MIT 协议维护，非 DSH Go 官方服务，收录不代表安全审查。'**
  String get marketSourceNotePro;

  /// **'第三方社区目录来自 dshfind，非 DSH Go 官方服务，收录不代表安全审查。'**
  String get marketSourceNoteDshfind;

  /// **'官方目录暂时没有插件'**
  String get marketOfficialEmpty;

  /// **'标签'**
  String get marketTagsTitle;

  /// **'适配能力'**
  String get marketFeaturesTitle;

  /// **'原生入口'**
  String get marketFeatureNativeSlots;

  /// **'原生卡片'**
  String get marketFeatureNativeCards;

  /// **'媒体生成'**
  String get marketFeatureMedia;

  /// **'原生设置页'**
  String get marketFeatureSettingsPage;

  /// **'Git'**
  String get marketGitBadge;

  /// **'此插件来自 Git 仓库，安装时需要连接 GitHub。'**
  String get marketGitInstallNote;

  /// **'排序'**
  String get marketSortLabel;

  /// **'默认'**
  String get marketSortDefault;

  /// **'热门'**
  String get marketSortTrending;

  /// **'最多安装'**
  String get marketSortDownloads;

  /// **'最多赞'**
  String get marketSortLikes;

  /// **'最新'**
  String get marketSortNewest;

  /// **'安装'**
  String get marketStatsDownloads;

  /// **'赞'**
  String get marketStatsLikes;

  /// **'赞'**
  String get marketLikeAction;

  /// **'已赞'**
  String get marketLikedAction;

  /// **'操作太频繁，请稍后再试'**
  String get marketLikeRateLimited;

  /// **'未能保存，请稍后再试'**
  String get marketLikeFailed;

  /// **'大家怎么看'**
  String get marketReactionsTitle;

  /// **'最多选 2 个'**
  String get marketReactionsHint;

  /// **'最多选择 2 个口碑标签'**
  String get marketReactionsLimitNotice;

  /// **'稳定省心'**
  String get marketReactionStable;

  /// **'适配极佳'**
  String get marketReactionAdapted;

  /// **'实用高效'**
  String get marketReactionUseful;

  /// **'颜值在线'**
  String get marketReactionCute;

  /// **'细节精致'**
  String get marketReactionPolished;

  /// **'好玩有趣'**
  String get marketReactionFun;

  /// **'在社区目录搜索'**
  String get marketSearchCommunity;

  /// **'在 DSH Go 市场搜索'**
  String get marketSearchOfficial;

  /// **'添加 MCP 服务器'**
  String get mcpAddTitle;

  /// **'从 Codex / Claude Code 导入'**
  String get mcpImport;

  /// **'已关闭'**
  String get mcpOff;

  /// **'无法识别的配置，只能在主机上改'**
  String get mcpUnrecognized;

  /// **'这个服务器由连接器提供，不能在这里改'**
  String get mcpNotEditable;

  /// **'没能打开连接器插件'**
  String get mcpEnableFailed;

  /// **'这台主机的 DSH 不能在这里管理 MCP 服务器'**
  String get mcpUnsupported;

  /// **'这个服务器刚在别处改过，关掉重新打开再改'**
  String get mcpChangedElsewhere;

  /// **'服务器列表刚变过，请再试一次'**
  String get mcpConflict;

  /// **'登录'**
  String get mcpSignIn;

  /// **'字母、数字、- 或 _，最多 32 个字符'**
  String get mcpNameHint;

  /// **'名称保存后不能改'**
  String get mcpNameFixed;

  /// **'请填写名称'**
  String get mcpNameRequired;

  /// **'连接方式'**
  String get mcpTransport;

  /// **'远程地址'**
  String get mcpTransportHttp;

  /// **'本地命令'**
  String get mcpTransportStdio;

  /// **'命令以你的权限在主机上运行，不在沙箱里'**
  String get mcpCommandHelp;

  /// **'地址'**
  String get mcpUrl;

  /// **'请填写服务器地址'**
  String get mcpUrlRequired;

  /// **'请求头'**
  String get mcpHeaders;

  /// **'添加请求头'**
  String get mcpHeaderAdd;

  /// **'命令'**
  String get mcpCommand;

  /// **'请填写命令'**
  String get mcpCommandRequired;

  /// **'参数 {index}'**
  String mcpArg(int index);

  /// **'添加参数'**
  String get mcpArgAdd;

  /// **'环境变量'**
  String get mcpEnv;

  /// **'添加环境变量'**
  String get mcpEnvAdd;

  /// **'工作目录'**
  String get mcpCwd;

  /// **'不填就用主机的默认目录'**
  String get mcpCwdHint;

  /// **'值'**
  String get mcpRowValue;

  /// **'密钥'**
  String get mcpRowSecret;

  /// **'标为密钥的值存进主机的凭据，配置里只留引用'**
  String get mcpRowSecretHelp;

  /// **'已保存，留空就不变'**
  String get mcpSecretKept;

  /// **'认证'**
  String get mcpAuth;

  /// **'无'**
  String get mcpAuthNone;

  /// **'令牌'**
  String get mcpAuthToken;

  /// **'Bearer 令牌'**
  String get mcpToken;

  /// **'请填写令牌'**
  String get mcpTokenRequired;

  /// **'Client ID（可选）'**
  String get mcpClientId;

  /// **'Scope（可选）'**
  String get mcpScope;

  /// **'保存并打开后，就在这一页登录'**
  String get mcpOAuthHelp;

  /// **'这个服务器由插件加进来，可以改或关掉，不能删'**
  String get mcpInheritedNote;

  /// **'删除服务器'**
  String get mcpDelete;

  /// **'删除「{name}」？'**
  String mcpDeleteTitle(String name);

  /// **'它保存的密钥和 OAuth 授权会一起删掉'**
  String get mcpDeleteBody;

  /// **'名称只能用字母、数字、- 和 _，最多 32 个字符'**
  String get mcpProblemNameInvalid;

  /// **'已经有同名的服务器（大小写、- 和 _ 不算区别）'**
  String get mcpProblemNameTaken;

  /// **'地址要以 http:// 或 https:// 开头'**
  String get mcpProblemUrlInvalid;

  /// **'每一行都要有名称'**
  String get mcpProblemRowKeyMissing;

  /// **'名称不能是 __jsExpr'**
  String get mcpProblemRowKeyReserved;

  /// **'有名称重复的行（大小写、- 和 _ 不算区别）'**
  String get mcpProblemRowKeyDuplicate;

  /// **'标为密钥的行要填值'**
  String get mcpProblemRowSecretMissing;

  /// **'用令牌或 OAuth 时，不要再加 Authorization 请求头'**
  String get mcpProblemAuthorizationHeader;

  /// **'用 OAuth 时，名称只能用小写字母、数字和 -，并以字母开头'**
  String get mcpProblemNameOAuth;

  /// **'导入 MCP 服务器'**
  String get mcpImportTitle;

  /// **'只带上名称和地址或命令；请求头、令牌、OAuth 和环境变量导入后再到服务器里设置'**
  String get mcpImportNote;

  /// **'没有这个文件：{path}'**
  String mcpImportMissing(String path);

  /// **'读不了这个文件：{path}'**
  String mcpImportUnreadable(String path);

  /// **'里面没有 MCP 服务器'**
  String get mcpImportEmpty;

  /// **'导入 {count} 个'**
  String mcpImportAction(int count);

  /// **'导入了 {count} 个服务器'**
  String mcpImportDone(int count);

  /// **'在原工具里是关着的'**
  String get mcpImportDisabled;

  /// **'仅项目 {project}'**
  String mcpImportProject(String project);

  /// **'已导入'**
  String get mcpImportImported;

  /// **'没导入：读完之后配置又变了'**
  String get mcpImportSkipped;

  /// **'没完成：{message}'**
  String mcpImportFailedItem(String message);

  /// **'由 Codex 应用提供，只能在 Codex 里运行'**
  String get mcpBlockedAppEntry;

  /// **'含有 DSH 留不住的 \${…} 表达式'**
  String get mcpBlockedTemplate;

  /// **'所属的项目文件夹已经不在了'**
  String get mcpBlockedDirectory;

  /// **'不支持 {detail} 连接方式'**
  String mcpBlockedTransport(String detail);

  /// **'在 Codex 环境 {detail} 里运行，不在这台主机上'**
  String mcpBlockedEnvironment(String detail);

  /// **'配置项 {detail} 缺失或用不了'**
  String mcpBlockedEntry(String detail);

  /// **'和已有的服务器「{detail}」重名'**
  String mcpBlockedNameTaken(String detail);

  /// **'DSH 不接受这项配置：'**
  String get mcpBlockedDraft;

  /// **'官方连接器'**
  String get connectorsOfficial;

  /// **'飞书'**
  String get connectorFeishu;

  /// **'企业微信'**
  String get connectorWecom;

  /// **'钉钉'**
  String get connectorDingtalk;

  /// **'腾讯会议'**
  String get connectorTencentMeeting;

  /// **'腾讯文档'**
  String get connectorTencentDocs;

  /// **'在对话中使用飞书文档、消息及其他已授权的功能'**
  String get connectorFeishuHint;

  /// **'在对话中使用企业微信的文档、日程、会议、待办和消息'**
  String get connectorWecomHint;

  /// **'在对话中使用钉钉的日程、待办、文档、AI 表格、群聊和通讯录'**
  String get connectorDingtalkHint;

  /// **'在对话中使用腾讯会议的会议、录制、纪要和会议报告'**
  String get connectorTencentMeetingHint;

  /// **'在对话中使用 Notion 页面、数据库及其他已授权的内容'**
  String get connectorNotionHint;

  /// **'在对话中使用有权限的腾讯文档内容'**
  String get connectorTencentDocsHint;

  /// **'在对话中使用 Linear 的问题、项目和评论'**
  String get connectorLinearHint;

  /// **'「{title}」还在卸载，等它卸完再装'**
  String connectorStillRemoving(String title);

  /// **'添加到主机设置'**
  String get mcpHostAdd;

  /// **'能设工具怎么加载、超时和断线重连'**
  String get mcpHostAddHint;

  /// **'写在主机设置里的 MCP 服务器，改动立刻生效。'**
  String get mcpHostHint;

  /// **'请求头和环境变量按原样存在主机设置里，不进密钥库；令牌请用「添加 MCP 服务器」。'**
  String get mcpHostPlainValues;

  /// **'每行一个，名称: 值'**
  String get mcpHeaderLines;

  /// **'参数'**
  String get mcpArgs;

  /// **'每行一个参数'**
  String get mcpArgLines;

  /// **'每行一个，名称=值'**
  String get mcpEnvLines;

  /// **'加载工具'**
  String get mcpToolLoading;

  /// **'启动时全部加载'**
  String get mcpToolLoadingEager;

  /// **'用到时再加载'**
  String get mcpToolLoadingOnDemand;

  /// **'工具很多的服务器适合「用到时再加载」：模型先只看到目录，要用时再取。'**
  String get mcpToolLoadingHint;

  /// **'超时（秒）'**
  String get mcpTimeouts;

  /// **'不填就用框里浅色的值。'**
  String get mcpDefaultsHint;

  /// **'每次工具调用'**
  String get mcpTimeoutToolCall;

  /// **'启动'**
  String get mcpTimeoutStartup;

  /// **'关闭'**
  String get mcpTimeoutClose;

  /// **'断线重连'**
  String get mcpReconnect;

  /// **'断线后自动重连'**
  String get mcpReconnectOn;

  /// **'最多重试次数'**
  String get mcpReconnectAttempts;

  /// **'第一次等待（秒）'**
  String get mcpReconnectFirst;

  /// **'最长等待（秒）'**
  String get mcpReconnectLongest;

  /// **'用 OAuth 登录'**
  String get mcpUseOAuth;

  /// **'这里只改 OAuth 选项。要在 App 里登录，请用「添加 MCP 服务器」添加这个服务器'**
  String get mcpHostOAuthHelp;

  /// **'请求超时（秒）'**
  String get mcpOAuthRequestTimeout;

  /// **'等待授权（秒）'**
  String get mcpOAuthWait;

  /// **'打开授权页'**
  String get mcpOpenAuthorization;

  /// **'这个服务器来自主机的默认配置，可以改或关掉，不能删'**
  String get mcpHostInherited;

  /// **'它会从主机设置里删掉，已保存的 OAuth 授权不受影响'**
  String get mcpHostDeleteBody;

  /// **'重试次数要填正整数'**
  String get mcpWholeNumber;

  /// **'时间要填大于 0 的秒数'**
  String get mcpPositiveSeconds;

  /// **'时间太长了，最多约 24 天'**
  String get mcpSecondsTooLong;

  /// **'高级'**
  String get mcpAdvanced;

  /// **'工具加载、超时和断线重连'**
  String get mcpAdvancedHint;

  /// **'现在改不了这些：服务器没有在运行，或者这台主机还不支持。'**
  String get mcpAdvancedUnavailable;

  /// **'这台主机上，这些设置只能看，不能在 App 里改。'**
  String get mcpAdvancedReadOnly;

  /// **'第一次等待不能比最长等待还长'**
  String get mcpReconnectOrder;

  /// **'填入 Playwright MCP 命令'**
  String get mcpPlaywrightTemplate;

  /// **'需在主机上预装 Playwright MCP 和浏览器。后台运行，关闭浏览器后不保留登录状态。'**
  String get mcpPlaywrightHint;

  /// **'从 JSON 导入'**
  String get mcpJsonImport;

  /// **'粘贴 mcpServers 或单个服务器配置。保存前请核对命令和密钥。'**
  String get mcpJsonHint;

  /// **'配置格式不匹配。请填写带 command 的 stdio 或带 url 的 HTTP 服务器。'**
  String get mcpJsonInvalid;

  /// **'浏览器数据目录（可选）'**
  String get mcpPlaywrightProfile;

  /// **'留空则关闭浏览器后清除登录状态。要保留登录状态，请填主机上的专用目录，避免使用个人浏览器目录。'**
  String get mcpPlaywrightProfileHint;

  /// **'主机上的输出目录（可选）'**
  String get mcpPlaywrightOutput;

  /// **'生成'**
  String get mediaGenerateTile;

  /// **'AI 生成'**
  String get mediaAiGenerated;

  /// **'约 {amount}'**
  String mediaCostEstimate(String amount);

  /// **'已保存 {count} 张到相册'**
  String mediaSavedCount(int count);

  /// **'重新生成'**
  String get mediaRegenerate;

  /// **'复制提示词'**
  String get mediaCopyPrompt;

  /// **'文件已不在'**
  String get mediaFileGone;

  /// **'图像'**
  String get mediaKindImage;

  /// **'视频'**
  String get mediaKindVideo;

  /// **'生成图像'**
  String get mediaTitleImage;

  /// **'生成视频'**
  String get mediaTitleVideo;

  /// **'在其他应用中打开'**
  String get mediaOpenElsewhere;

  /// **'在文件中显示'**
  String get mediaShowInFiles;

  /// **'生成中'**
  String get mediaGenerating;

  /// **'生成中 · {progress}'**
  String mediaGeneratingProgress(String progress);

  /// **'已取消'**
  String get mediaCancelled;

  /// **'未生成'**
  String get mediaNotGenerated;

  /// **'{done} / {total} 张'**
  String mediaPartial(int done, int total);

  /// **'{count} 张'**
  String mediaCount(int count);

  /// **'{seconds} 秒'**
  String mediaSeconds(int seconds);

  /// **'第 {index} 张，共 {count} 张'**
  String mediaImageOf(int index, int count);

  /// **'{index} / {count}'**
  String mediaPageOf(int index, int count);

  /// **'描述未通过内容审核'**
  String get mediaErrorPolicyInput;

  /// **'生成结果未通过内容审核'**
  String get mediaErrorPolicyOutput;

  /// **'服务未授权'**
  String get mediaErrorAuth;

  /// **'余额不足'**
  String get mediaErrorBalance;

  /// **'今天的额度已用完'**
  String get mediaErrorQuota;

  /// **'服务暂时不可用'**
  String get mediaErrorUnavailable;

  /// **'结果已过期'**
  String get mediaErrorExpired;

  /// **'没能生成'**
  String get mediaErrorGeneric;

  /// **'变体'**
  String get mediaVary;

  /// **'编辑'**
  String get mediaEdit;

  /// **'修改'**
  String get mediaRevise;

  /// **'放大'**
  String get mediaUpscale;

  /// **'做成视频'**
  String get mediaMakeVideo;

  /// **'模型'**
  String get mediaDetailModel;

  /// **'尺寸'**
  String get mediaDetailSize;

  /// **'费用'**
  String get mediaDetailCost;

  /// **'来源标识'**
  String get mediaDetailProvenance;

  /// **'文件'**
  String get mediaDetailFile;

  /// **'原文：{text}'**
  String mediaOriginalPrompt(String text);

  /// **'C2PA'**
  String get mediaProvenanceC2pa;

  /// **'隐式'**
  String get mediaProvenanceImplicit;

  /// **'可见水印'**
  String get mediaProvenanceVisible;

  /// **'退出生成'**
  String get mediaModeExit;

  /// **'生成参数：{summary}'**
  String mediaModeLabel(String summary);

  /// **'模型'**
  String get mediaParamModel;

  /// **'比例'**
  String get mediaParamAspect;

  /// **'数量'**
  String get mediaParamCount;

  /// **'清晰度'**
  String get mediaParamQuality;

  /// **'时长'**
  String get mediaParamDuration;

  /// **'自动'**
  String get mediaQualityAuto;

  /// **'标准'**
  String get mediaQualityStandard;

  /// **'高清'**
  String get mediaQualityHigh;

  /// **'4K'**
  String get mediaQuality4k;

  /// **'低'**
  String get mediaQualityLevelLow;

  /// **'中'**
  String get mediaQualityLevelMedium;

  /// **'高'**
  String get mediaQualityLevelHigh;

  /// **'请选择'**
  String get mediaModelPick;

  /// **'先选一个模型'**
  String get mediaPickModelFirst;

  /// **'{price} / 张'**
  String mediaPricePerImage(String price);

  /// **'{price} / 秒'**
  String mediaPricePerSecond(String price);

  /// **'管理'**
  String get mediaManageModels;

  /// **'描述你想要的画面…'**
  String get mediaHintImage;

  /// **'描述画面和镜头…'**
  String get mediaHintVideo;

  /// **'想怎么改…'**
  String get mediaHintEdit;

  /// **'首帧'**
  String get mediaFirstFrame;

  /// **'尾帧'**
  String get mediaLastFrame;

  /// **'这个模型不支持尾帧'**
  String get mediaNoLastFrame;

  /// **'这个模型不支持参考图'**
  String get mediaNoRefs;

  /// **'最多 {count} 张参考图'**
  String mediaRefLimit(int count);

  /// **'先写下想要的画面'**
  String get mediaNoDescription;

  /// **'描述太长，删短一些再生成'**
  String get mediaDescriptionTooLong;

  /// **'图像与视频'**
  String get mediaInstallTitle;

  /// **'这台主机还没有图像与视频插件'**
  String get mediaInstallBody;

  /// **'在此主机上安装'**
  String get mediaInstallAction;

  /// **'生成模式不可用'**
  String get mediaUnavailableTitle;

  /// **'这台主机的图像与视频插件版本不兼容。仍可直接在对话里描述想要的画面。'**
  String get mediaUnavailableBody;

  /// **'管理插件'**
  String get mediaUnavailableAction;

  /// **'图像与视频'**
  String get mediaSettingsTitle;

  /// **'生图,画图,文生图,视频生成,AI 绘画,生成图片,生成视频'**
  String get searchKwMediaGeneration;

  /// **'默认'**
  String get mediaSettingsDefaults;

  /// **'旧版通用默认'**
  String get mediaSettingsLegacyDefault;

  /// **'0.2.x 的设置；图片和视频没有单独默认时使用'**
  String get mediaSettingsLegacyDefaultHint;

  /// **'指向的服务已不可用；清除它可避免生成时报错'**
  String get mediaSettingsLegacyDefaultStale;

  /// **'清除旧版通用默认'**
  String get mediaSettingsLegacyDefaultClear;

  /// **'默认模型'**
  String get mediaSettingsDefaultModel;

  /// **'旧版插件只有一个默认模型；更新插件后可以分别设置图片和视频。'**
  String get mediaSettingsDefaultFooterLegacy;

  /// **'图片和视频分别选择默认模型；留空自动使用第一个可用的。'**
  String get mediaSettingsDefaultsFooter;

  /// **'这台主机的目录里还没有视频模型'**
  String get mediaSettingsNoVideoModels;

  /// **'服务'**
  String get mediaSettingsServices;

  /// **'添加服务'**
  String get mediaSettingsAddService;

  /// **'从服务商预设开始，地址、协议和模型都会自动带好'**
  String get mediaSettingsAddServiceHint;

  /// **'最多 {count} 个服务'**
  String mediaSettingsServiceLimit(int count);

  /// **'还没有服务。添加一个服务商就能开始生成图片或视频。'**
  String get mediaSettingsNoServices;

  /// **'未选模型'**
  String get mediaSettingsNoModels;

  /// **'未配置 API Key'**
  String get mediaSettingsKeyMissing;

  /// **'这个主机的插件没有提供模型目录；已有服务仍可编辑，但暂时不能新增服务或选择默认模型。'**
  String get mediaSettingsCatalogMissing;

  /// **'模型目录读不了（可能版本不兼容）；已有服务仍可编辑，但暂时不能新增服务或选择默认模型。'**
  String get mediaSettingsCatalogBroken;

  /// **'模型目录里还没有模型；已有服务仍可编辑，但暂时不能新增服务或选择默认模型。'**
  String get mediaSettingsCatalogEmpty;

  /// **'目录里还没有可添加的服务。'**
  String get mediaSettingsNoPresets;

  /// **'请求上限'**
  String get mediaSettingsLimits;

  /// **'限制单次请求的图片张数和字节数；默认是插件硬上限'**
  String get mediaSettingsLimitsHint;

  /// **'单次图片张数'**
  String get mediaSettingsMaxImages;

  /// **'单张原件字节上限'**
  String get mediaSettingsMaxImageBytes;

  /// **'服务响应字节上限'**
  String get mediaSettingsMaxResponseBytes;

  /// **'单次图片总字节上限'**
  String get mediaSettingsMaxTotalImageBytes;

  /// **'视频原件字节上限'**
  String get mediaSettingsMaxVideoBytes;

  /// **'费用保护'**
  String get mediaSettingsBudget;

  /// **'每日预算（元）'**
  String get mediaSettingsDailyBudget;

  /// **'按上海日期重置；用完即暂停生成'**
  String get mediaSettingsDailyBudgetHint;

  /// **'无可靠价格时每次预留（元）'**
  String get mediaSettingsUnknownPriceHold;

  /// **'逐次确认的预留金额，不是供应商的收费上限'**
  String get mediaSettingsUnknownPriceHoldHint;

  /// **'API Key'**
  String get mediaSettingsApiKey;

  /// **'复用密钥'**
  String get mediaSettingsReuseKey;

  /// **'同一服务商的图片和视频共用一个 API Key，不用再填一次。'**
  String get mediaSettingsReuseKeyHint;

  /// **'同一服务商还没有其它服务。'**
  String get mediaSettingsReuseKeyNone;

  /// **'已复用'**
  String get mediaSettingsReuseKeyShared;

  /// **'模型'**
  String get mediaSettingsModels;

  /// **'目录里没有这个协议的模型'**
  String get mediaSettingsModelsEmpty;

  /// **'至少保留一个模型'**
  String get mediaSettingsModelKeepOne;

  /// **'目录中不存在'**
  String get mediaSettingsModelMissing;

  /// **'高级'**
  String get mediaSettingsAdvanced;

  /// **'API 根地址'**
  String get mediaSettingsBaseUrl;

  /// **'地址要以 https:// 开头'**
  String get mediaSettingsBaseUrlInvalid;

  /// **'服务商标识'**
  String get mediaSettingsProvider;

  /// **'凭据名'**
  String get mediaSettingsKeyRef;

  /// **'凭据名只能包含字母、数字和下划线'**
  String get mediaSettingsKeyRefInvalid;

  /// **'返回格式'**
  String get mediaSettingsResponseFormat;

  /// **'按协议'**
  String get mediaSettingsResponseFormatAuto;

  /// **'服务 ID'**
  String get mediaSettingsServiceId;

  /// **'这个服务已经不在了'**
  String get mediaSettingsServiceGone;

  /// **'它可能已在别处被删掉。返回上一页可以重新添加。'**
  String get mediaSettingsServiceGoneBody;

  /// **'删除服务'**
  String get mediaSettingsDelete;

  /// **'删除「{name}」？'**
  String mediaSettingsDeleteTitle(String name);

  /// **'只会从这台主机的设置里删掉这个服务，API Key 会保留；指向它的默认模型会一并清空。'**
  String get mediaSettingsDeleteBody;

  /// **'目录里还没有图像模型'**
  String get mediaSettingsNoImageModels;

  /// **'还没有可用的服务（先添加并填好 Key）'**
  String get mediaSettingsNoAvailableService;

  /// **'还没有可用的图像服务（先添加并填好 Key）'**
  String get mediaSettingsNoImageService;

  /// **'还没有可用的视频服务（先添加并填好 Key）'**
  String get mediaSettingsNoVideoService;

  /// **'由其它设置管理，这里只引用'**
  String get mediaSettingsKeyExternal;

  /// **'关闭后不再用这个服务生成'**
  String get mediaSettingsEnabledHint;

  /// **'已保存 · 未验证'**
  String get mediaConfigKeySaved;

  /// **'状态未知'**
  String get mediaConfigKeyUnknown;

  /// **'密钥状态以主机为准，保存不代表已验证身份或模型权限。'**
  String get mediaConfigKeyNote;

  /// **'共用此密钥的服务：{services}。修改或删除会影响它们，主机上其他集成也可能在用。'**
  String mediaConfigConsumers(String services);

  /// **'检查已保存配置'**
  String get mediaConfigCheck;

  /// **'仅检查本地配置，不联网也不产生费用。\n\n不验证密钥、连通性、余额、模型权限或地区，最终是否生效以主机为准。'**
  String get mediaConfigCheckNote;

  /// **'未发现本地配置问题'**
  String get mediaConfigCheckReady;

  /// **'主机尚未报告已保存的密钥。'**
  String get mediaConfigCheckMissingKey;

  /// **'尚未选模型，或部分所选模型不在目录/协议不匹配。'**
  String get mediaConfigCheckModels;

  /// **'此服务已关闭。'**
  String get mediaConfigCheckDisabled;

  /// **'请填含主机名的 HTTPS API 根地址，不含凭据、参数、# 片段或空格。'**
  String get mediaConfigUrlInvalid;

  /// **'这像是完整请求路径，请只填 API 根地址，主机会自动补全路径。'**
  String get mediaConfigUrlEndpoint;

  /// **'此协议只需域名根地址（https://主机名），无需 API 路径。'**
  String get mediaConfigUrlRoot;

  /// **'填 API 根地址，不要填完整生成路径；OpenAI 兼容服务保留前缀（如 /v1）。'**
  String get mediaConfigUrlHint;

  /// **'创建请求预览'**
  String get mediaConfigPreview;

  /// **'仅预览创建/生成请求（编辑与查状态可能走其他路径），不代表已连通或主机已接受。'**
  String get mediaConfigPreviewNote;

  /// **'此主机目录未提供请求路径。'**
  String get mediaConfigPreviewUnavailable;

  /// **'将密钥用于不同目标？'**
  String get mediaConfigTargetTitle;

  /// **'目标将从 {before} 改为 {after}，后续请求会把所选密钥发往新地址。\n\n仅在信任该目标时继续；最终仍由主机校验。'**
  String mediaConfigTargetBody(String before, String after);

  /// **'信任目标并继续'**
  String get mediaConfigTargetConfirm;

  /// **'正在加载视频…'**
  String get mediaVideoLoading;

  /// **'无法在 App 内播放此视频，请重试或使用其他应用打开。'**
  String get mediaVideoCannotPlay;

  /// **'此版本暂不支持在 App 内播放视频，可保存到相册或在其他应用中打开。'**
  String get mediaVideoUnsupported;

  /// **'播放'**
  String get mediaVideoPlay;

  /// **'暂停'**
  String get mediaVideoPause;

  /// **'视频保存失败，请重试。'**
  String get mediaVideoSaveFailed;

  /// **'正在加载图片'**
  String get mediaImageLoading;

  /// **'重新加载'**
  String get mediaImageReload;

  /// **'只重新读取文件，不会重新生成或收费'**
  String get mediaImageReloadHint;

  /// **'轻点播放视频'**
  String get mediaVideoNoPoster;

  /// **'已保存 {count} 个文件到相册'**
  String mediaSavedFilesCount(int count);

  /// **'模式'**
  String get modeSheetTitle;

  /// **'切换模式'**
  String get modeKeyTooltip;

  /// **'工作'**
  String get modeWork;

  /// **'和 DSH 一起干活'**
  String get modeWorkSubtitle;

  /// **'伙伴'**
  String get modeCompanionShort;

  /// **'导入角色卡，开始一段故事'**
  String get modeTavernSubtitle;

  /// **'启动时进入'**
  String get modeStartup;

  /// **'设置项'**
  String get plugslotsSurfaceSettingsItems;

  /// **'对话顶栏按钮'**
  String get plugslotsSurfaceChatHeaderActions;

  /// **'新对话推荐'**
  String get plugslotsSurfaceEmptyStateStarters;

  /// **'快捷面板入口'**
  String get plugslotsSurfaceQuickPanelEntries;

  /// **'抽屉快捷入口'**
  String get plugslotsSurfaceDrawerShortcuts;

  /// **'会话列表徽标'**
  String get plugslotsSurfaceDrawerSessionBadge;

  /// **'对话总览卡片'**
  String get plugslotsSurfaceOverviewCards;

  /// **'文件操作'**
  String get plugslotsSurfaceFilesActions;

  /// **'代码差异操作'**
  String get plugslotsSurfaceDiffActions;

  /// **'产物操作'**
  String get plugslotsSurfaceArtifactsActions;

  /// **'终端工具栏'**
  String get plugslotsSurfaceTerminalToolbar;

  /// **'斜杠命令'**
  String get plugslotsSurfaceComposerCommands;

  /// **'@ 提及来源'**
  String get plugslotsSurfaceComposerMentions;

  /// **'消息视图块'**
  String get plugslotsSurfaceMessageFences;

  /// **'输入框停靠条'**
  String get plugslotsSurfaceComposerDocks;

  /// **'外观主题'**
  String get plugslotsSurfaceThemes;

  /// **'离线画布'**
  String get plugslotsSurfaceCanvases;

  /// **'来自「{plugin}」'**
  String plugslotsPluginSource(String plugin);

  /// **'更多插件设置'**
  String get plugslotsMoreSettings;

  /// **'更多插件操作'**
  String get plugslotsHeaderMore;

  /// **'插件快捷入口'**
  String get plugslotsQuickPanelSection;

  /// **'插件快捷方式'**
  String get plugslotsDrawerShortcuts;

  /// **'插件命令'**
  String get plugslotsTerminalToolbar;

  /// **'在终端执行命令？'**
  String get plugslotsTerminalRunConfirmTitle;

  /// **'「{plugin}」想在 {cwd} 执行：\n{command}'**
  String plugslotsTerminalRunConfirmBody(String plugin, String cwd, String command);

  /// **'执行'**
  String get plugslotsTerminalRunAction;

  /// **'插件文件操作'**
  String get plugslotsFilesActions;

  /// **'插件差异操作'**
  String get plugslotsDiffActions;

  /// **'插件产物操作'**
  String get plugslotsArtifactsActions;

  /// **'「{plugin}」要读取这段差异'**
  String plugslotsWantsDiff(String plugin);

  /// **'展开「{plugin}」视图'**
  String plugslotsFenceExpand(String plugin);

  /// **'查看源码'**
  String get plugslotsFenceSource;

  /// **'正在载入插件视图…'**
  String get plugslotsFenceLoading;

  /// **'置顶停靠条'**
  String get plugslotsDockPin;

  /// **'置顶顶栏按钮'**
  String get plugslotsHeaderPin;

  /// **'置顶抽屉快捷入口'**
  String get plugslotsDrawerPin;

  /// **'该位置最多置顶 {max} 项'**
  String plugslotsPinLimit(int max);

  /// **'使用当前主机桥接提供的插件'**
  String get plugslotsExternalAgentHint;

  /// **'没能附加来自「{plugin}」的文件'**
  String plugslotsAttachFailed(String plugin);

  /// **'一次最多附加 {count} 个文件，单个不超过 8 MiB'**
  String plugslotsAttachLimit(int count);

  /// **'确定'**
  String get plugslotsPromptSubmit;

  /// **'取消'**
  String get plugslotsPromptCancel;

  /// **'发送前检查消息'**
  String get plugslotsBeforeSendSwitch;

  /// **'允许在发送前审阅或提醒草稿，默认关闭'**
  String get plugslotsBeforeSendSubtitle;

  /// **'「{plugin}」拦截了发送：{warning}'**
  String plugslotsBeforeSendBlocked(String plugin, String warning);

  /// **'忽略并直接发送'**
  String get plugslotsBeforeSendSendAnyway;

  /// **'「{plugin}」的发送前提醒'**
  String plugslotsBeforeSendConfirmTitle(String plugin);

  /// **'采用修改并发送'**
  String get plugslotsBeforeSendUseModified;

  /// **'发原文'**
  String get plugslotsBeforeSendSendOriginal;

  /// **'「{plugin}」已修改草稿，请确认后再发'**
  String plugslotsBeforeSendModifiedToast(String plugin);

  /// **'清除插件数据'**
  String get plugslotsClearData;

  /// **'已清除插件数据'**
  String get plugslotsClearDataDone;

  /// **'插件主题'**
  String get plugslotsThemesSection;

  /// **'暂无插件提供的主题'**
  String get plugslotsThemesEmpty;

  /// **'预览'**
  String get plugslotsThemePreview;

  /// **'应用主题'**
  String get plugslotsThemeApply;

  /// **'安全模式下已暂时停用插件主题'**
  String get plugslotsThemeSafeModeFallback;

  /// **'插件主题不可用，已恢复默认外观'**
  String get plugslotsThemeUnavailableFallback;

  /// **'正在载入插件画布…'**
  String get plugslotsCanvasLoading;

  /// **'此平台暂不支持插件画布'**
  String get plugslotsCanvasUnavailable;

  /// **'改用原生面板'**
  String get plugslotsCanvasFallbackAction;

  /// **'插件画布已停止响应'**
  String get plugslotsCanvasCrashed;

  /// **'「{plugin}」画布多次异常，已暂时停用'**
  String plugslotsCanvasCircuitOpen(String plugin);

  /// **'当前无法加载插件画布资源'**
  String get plugslotsCanvasOffline;

  /// **'打开外部链接 {host}？'**
  String plugslotsCanvasOpenLinkTitle(String host);

  /// **'重新载入'**
  String get plugslotsCanvasRetry;

  /// **'发送前检查消息'**
  String get marketFlagBeforeSend;

  /// **'声明了发送前拦截钩子，需你手动授权后才能读取或修改待发草稿'**
  String get marketFlagBeforeSendBody;

  /// **'离线沙箱画布'**
  String get marketFlagCanvas;

  /// **'包含仅加载本地静态资源、无外网权限的自定义画布视图'**
  String get marketFlagCanvasBody;

  /// **'离线画布'**
  String get marketFeatureNativeCanvas;

  /// **'外观主题'**
  String get marketFeatureNativeTheme;

  /// **'事件钩子'**
  String get marketFeatureNativeHooks;

  /// **'本对话'**
  String get nearbyThisChat;

  /// **'本对话的权限'**
  String get nearbyPermissionTitle;

  /// **'新对话默认：{name}'**
  String nearbyNewChatDefault(String name);

  /// **'设为新对话默认'**
  String get nearbySetAsDefault;

  /// **'管理模型'**
  String get nearbyManageModels;

  /// **'本对话的权限：{name}'**
  String nearbyPermissionPill(String name);

  /// **'更换'**
  String get nearbyChange;

  /// **'性能'**
  String get performanceTitle;

  /// **'自动'**
  String get performanceAuto;

  /// **'完整'**
  String get performanceFull;

  /// **'轻量'**
  String get performanceLight;

  /// **'按设备调整默认效果'**
  String get performanceAutoHint;

  /// **'保留模糊与动效'**
  String get performanceFullHint;

  /// **'减少常驻效果和资源占用'**
  String get performanceLightHint;

  /// **'手动选择的宠物和引擎设置优先'**
  String get performanceChoiceHint;

  /// **'正在减少效果，降温后恢复'**
  String get performanceCooling;

  /// **'界面效果'**
  String get performanceEffects;

  /// **'玻璃模糊'**
  String get performanceBlur;

  /// **'界面动效'**
  String get performanceAnimations;

  /// **'同时遵循系统的移除动画设置'**
  String get performanceSystemMotion;

  /// **'灵动动效'**
  String get performanceFluid;

  /// **'弹性回弹、按压光晕、卡片展开成页面。几乎不增加耗电'**
  String get performanceFluidHint;

  /// **'动效细节'**
  String get performanceMotionDetails;

  /// **'按需开启渐进模糊、扫光与文字出场'**
  String get performanceMotionDetailsHint;

  /// **'渐进边缘模糊'**
  String get performanceProgressiveBlur;

  /// **'顶栏与底栏下方柔和过渡模糊'**
  String get performanceProgressiveBlurHint;

  /// **'思考文字扫光'**
  String get performanceTextShimmer;

  /// **'思考与执行状态文字轻柔扫光'**
  String get performanceTextShimmerHint;

  /// **'文字乱序出场'**
  String get performanceTextScramble;

  /// **'标题与状态切换时字符轻度解码过渡'**
  String get performanceTextScrambleHint;

  /// **'弹出工具栏动效'**
  String get performanceDynamicToolbar;

  /// **'工具栏展开与回落使用弹簧过渡'**
  String get performanceDynamicToolbarHint;

  /// **'效果跟随性能模式'**
  String get performanceFollowMode;

  /// **'刷新率'**
  String get performanceRefresh;

  /// **'最高'**
  String get performanceRefreshMax;

  /// **'系统'**
  String get performanceRefreshSystem;

  /// **'自动：动时用最高刷新率，停下交回系统；系统：完全由系统决定。'**
  String get performanceRefreshHint;

  /// **'自动：动画和滚动时用最高刷新率，停下交回系统；最高：一直最高，更耗电也更热；系统：不额外要求。'**
  String get performanceRefreshHintOhos;

  /// **'帧缓存'**
  String get performanceFrameCache;

  /// **'更顺滑，触摸响应略慢一点'**
  String get performanceFrameCacheHint;

  /// **'刷新率 高刷 120Hz 90Hz 流畅'**
  String get searchKwRefreshRate;

  /// **'任务运行时保持屏幕常亮'**
  String get performanceKeepScreenOn;

  /// **'查看运行中的对话或后台屏预览画面时保持亮屏。离开、切到后台或任务结束后恢复系统熄屏时间。'**
  String get performanceKeepScreenOnHint;

  /// **'延长本机引擎连接等待'**
  String get performanceSlowConnect;

  /// **'网络慢且频繁重试时可开启。重启本机引擎后，切换到下一地址前最多等 2 秒。IPv6 无响应时可能更慢。'**
  String get performanceSlowConnectHint;

  /// **'本机引擎堆上限 (MiB)'**
  String get performanceEngineHeapCap;

  /// **'下次启动时，取所选上限和设备自动分配值中较小的一项。只限制 Node 老生代堆，设得太低可能导致长对话中断。'**
  String get performanceEngineHeapHint;

  /// **'正在发送…'**
  String get petActionSending;

  /// **'主机已变化，重新打开「问一句」；文字已保留'**
  String get petActionTargetChanged;

  /// **'没能发出，文字已保留，请重试'**
  String get petActionSendFailed;

  /// **'这个对话正在忙，请选择「新对话」'**
  String get petActionBusy;

  /// **'先到 App 下载离线语音模型'**
  String get petActionVoiceMissing;

  /// **'语音问一句'**
  String get petActionVoiceTitle;

  /// **'返回桌宠'**
  String get petActionVoiceReturn;

  /// **'结束录音'**
  String get petActionVoiceStop;

  /// **'开始录音'**
  String get petActionVoiceStart;

  /// **'正在收集…'**
  String get phoneDiagnosticsCollecting;

  /// **'正在打包…'**
  String get phoneDiagnosticsPacking;

  /// **'正在打开分享…'**
  String get phoneDiagnosticsSharing;

  /// **'正在存到「下载」…'**
  String get phoneDiagnosticsSaving;

  /// **'分享诊断包'**
  String get phoneDiagnosticsShare;

  /// **'附在问题反馈里'**
  String get phoneDiagnosticsShareHint;

  /// **'存到「下载」'**
  String get phoneDiagnosticsSave;

  /// **'存进 下载/DSH-Go'**
  String get phoneDiagnosticsSaveHint;

  /// **'含版本、设备、日志和最近一次崩溃，不含 Key 和令牌'**
  String get phoneDiagnosticsNote;

  /// **'导出诊断包'**
  String get phoneDiagnosticsExport;

  /// **'安全模式'**
  String get phoneSafeMode;

  /// **'正在以安全模式启动…'**
  String get phoneEngineStartingSafeEllipsis;

  /// **'正在启动…'**
  String get phoneEngineStartingEllipsis;

  /// **'正在整理插件文件…'**
  String get phoneEngineTidyingFilesEllipsis;

  /// **'正在停止…'**
  String get phoneEngineStoppingEllipsis;

  /// **'已停止 · 下次以安全模式启动'**
  String get phoneEngineStoppedNextSafe;

  /// **'正在安装运行环境…'**
  String get phoneEngineInstallingRuntime;

  /// **'运行环境未安装'**
  String get phoneEngineRuntimeNotInstalled;

  /// **'引擎出错了，日志里有详情'**
  String get phoneEngineErrorSeeLogs;

  /// **'本机引擎'**
  String get phoneEngineTitle;

  /// **'本机引擎'**
  String get phoneEngineLocal;

  /// **'日志'**
  String get phoneEngineLogs;

  /// **'打开 App 时自动启动'**
  String get phoneEngineAutoStart;

  /// **'后台运行'**
  String get phoneEngineKeepAlive;

  /// **'防止引擎被系统结束'**
  String get phoneEngineKeepAliveHint;

  /// **'诊断'**
  String get phoneEngineDiagnostics;

  /// **'运行信息与问题反馈'**
  String get phoneEngineDiagnosticsHint;

  /// **'运行环境'**
  String get phoneEngineRuntime;

  /// **'架构'**
  String get phoneEngineArchitecture;

  /// **'停止引擎？'**
  String get phoneEngineStopTitle;

  /// **'进行中的对话会中断，随时可以再启动。'**
  String get phoneEngineStopBody;

  /// **'安装运行环境'**
  String get phoneEngineInstallRuntime;

  /// **'重新启动'**
  String get phoneEngineStartAgain;

  /// **'启动'**
  String get phoneEngineStart;

  /// **'重启'**
  String get phoneEngineRestart;

  /// **'没能重置'**
  String get phoneEngineResetFailed;

  /// **'重置运行环境'**
  String get phoneEngineReset;

  /// **'删除对话和文件后重新解压'**
  String get phoneEngineResetHint;

  /// **'重置运行环境？'**
  String get phoneEngineResetTitle;

  /// **'/root 目录下未勾选保留的内容会一并清除，包括工作区文件、AGENTS.md 及插件数据（如记忆）。'**
  String get phoneResetAlsoDeletes;

  /// **'保留界面配置和技能'**
  String get phoneEngineKeepUiSkills;

  /// **'保留已装插件和设置'**
  String get phoneEngineKeepPluginsSettings;

  /// **'删除并重置'**
  String get phoneEngineDeleteReset;

  /// **'未安装'**
  String get phoneEngineNotInstalled;

  /// **'正在安装'**
  String get phoneEngineInstalling;

  /// **'已停止 · 安全模式'**
  String get phoneEngineStoppedSafe;

  /// **'正在以安全模式启动'**
  String get phoneEngineStartingSafe;

  /// **'正在启动'**
  String get phoneEngineStarting;

  /// **'正在整理插件文件'**
  String get phoneEngineTidyingFiles;

  /// **'运行中 · 试用'**
  String get phoneEngineRunningProbation;

  /// **'启动失败'**
  String get phoneEngineStartupFailed;

  /// **'已崩溃'**
  String get phoneEngineCrashed;

  /// **'被系统结束'**
  String get phoneEngineKilled;

  /// **'出错了'**
  String get phoneEngineError;

  /// **'内置运行环境包未通过 SHA-256 校验。请从官方发布页重新下载并覆盖安装，保留现有数据。请勿卸载或重置环境。'**
  String get phoneEngineRuntimeCorrupt;

  /// **'引擎意外退出了'**
  String get phoneEngineExited;

  /// **'运行环境还没有安装'**
  String get phoneEngineRuntimeMissing;

  /// **'这个版本的运行环境不支持安全模式，请更新 App'**
  String get phoneEngineSafeUnsupported;

  /// **'App 内的运行环境包不完整，请重新安装 App'**
  String get phoneEngineRuntimeIncomplete;

  /// **'PRoot 临时目录已不存在'**
  String get phoneLogProotTempGone;

  /// **'还没有日志'**
  String get phoneLogEmpty;

  /// **'DSH 引擎日志'**
  String get phoneLogShareTitle;

  /// **'复制全部'**
  String get phoneLogCopyAll;

  /// **'去放行'**
  String get phoneBackgroundAllow;

  /// **'看屏幕'**
  String get phoneToolScreen;

  /// **'滚动收集'**
  String get phoneToolCollect;

  /// **'点按'**
  String get phoneToolTap;

  /// **'输入'**
  String get phoneToolType;

  /// **'滑动'**
  String get phoneToolScroll;

  /// **'按键'**
  String get phoneToolKey;

  /// **'点坐标'**
  String get phoneToolTapCoordinates;

  /// **'交还给你'**
  String get phoneToolHandoff;

  /// **'打开 App'**
  String get phoneToolOpenApp;

  /// **'查看应用'**
  String get phoneToolListApps;

  /// **'系统动作'**
  String get phoneToolIntent;

  /// **'发通知'**
  String get phoneToolNotify;

  /// **'剪贴板'**
  String get phoneToolClipboard;

  /// **'操作'**
  String get phoneToolAction;

  /// **'你点了继续'**
  String get phoneDecisionContinued;

  /// **'已执行'**
  String get phoneDecisionDone;

  /// **'你允许了'**
  String get phoneDecisionAllowed;

  /// **'暂停太久'**
  String get phoneDecisionPauseExpired;

  /// **'已拦下'**
  String get phoneDecisionBlocked;

  /// **'超时'**
  String get phoneDecisionTimeout;

  /// **'不可用'**
  String get phoneDecisionUnavailable;

  /// **'屏幕变了'**
  String get phoneDecisionScreenChanged;

  /// **'没成功'**
  String get phoneDecisionFailed;

  /// **'操作记录'**
  String get phoneActionLogTitle;

  /// **'近期记录只保存在内存中，不含屏幕内容'**
  String get phoneActionLogSubtitle;

  /// **'刷新'**
  String get phoneActionLogRefresh;

  /// **'还没有记录'**
  String get phoneActionLogEmpty;

  /// **'这里会显示 DSH 最近的手机操作，应用进程结束后记录会清空。'**
  String get phoneActionLogEmptyHint;

  /// **'不碰'**
  String get phoneAppRuleDeny;

  /// **'每一步都确认'**
  String get phoneAppRuleConfirm;

  /// **'照常'**
  String get phoneAppRuleNormal;

  /// **'不读也不点，银行、支付类默认如此'**
  String get phoneAppRuleDenyHint;

  /// **'允许尝试读屏，点按和输入前先问你。可读内容取决于页面。'**
  String get phoneAppRuleConfirmHint;

  /// **'只有发送这类敏感操作先问你'**
  String get phoneAppRuleNormalHint;

  /// **'应用名单'**
  String get phoneAppRulesTitle;

  /// **'没列出的 App 照常处理，敏感操作仍先问你'**
  String get phoneAppRulesSubtitle;

  /// **'读不到应用名单'**
  String get phoneAppRulesUnavailable;

  /// **'稍后再试'**
  String get phoneTryLater;

  /// **'照常 · 你改过的'**
  String get phoneAppRulesChanged;

  /// **'添加 App'**
  String get phoneAppRulesAdd;

  /// **'按包名添加'**
  String get phoneAppRulesAddHint;

  /// **'密码、验证码、付款和系统设置都由你来'**
  String get phoneSensitiveActionsNote;

  /// **'没有保存成功，稍后再试'**
  String get phoneAppRulesSaveFailed;

  /// **'我知道风险，仍然修改'**
  String get phoneAppRulesAcceptRisk;

  /// **'包名'**
  String get phoneAppRulesPackage;

  /// **'在「设置 → 应用 → 应用信息」里能找到'**
  String get phoneAppRulesPackageHint;

  /// **'始终允许'**
  String get phoneAlwaysAllowTitle;

  /// **'未开启'**
  String get phoneAlwaysAllowOff;

  /// **'已允许 {count} 个应用'**
  String phoneAlwaysAllowCount(int count);

  /// **'不再询问就把内容发到你选的应用'**
  String get phoneAlwaysAllowSwitchHint;

  /// **'开启后，DSH 会跳过确认直接向这些应用发送内容，且发出无法撤回。'**
  String get phoneAlwaysAllowWarning;

  /// **'确认开启'**
  String get phoneAlwaysAllowConfirm;

  /// **'添加应用'**
  String get phoneAlwaysAllowAdd;

  /// **'还没有允许的应用'**
  String get phoneAlwaysAllowEmpty;

  /// **'移除'**
  String get phoneAlwaysAllowRemove;

  /// **'保存失败'**
  String get phoneAlwaysAllowSaveFailed;

  /// **'需要 Android 14 及以上'**
  String get phoneDndRequiresAndroid;

  /// **'在看不见的屏幕上操作'**
  String get phoneDndHiddenScreen;

  /// **'还没准备好'**
  String get phoneNotReadyYet;

  /// **'没有成功，稍后再试'**
  String get phoneActionFailedLater;

  /// **'不打扰模式已关闭'**
  String get phoneDndDisabled;

  /// **'不打扰模式已启用'**
  String get phoneDndEnabled;

  /// **'未获授权，请在 Shizuku「应用管理」里允许 DSH Go'**
  String get phoneDndShizukuPermissionFailed;

  /// **'配对成功，点「连接」'**
  String get phoneDndPairedConnect;

  /// **'不打扰模式'**
  String get phoneDndTitle;

  /// **'在看不见的屏幕上操作，不耽误你用手机'**
  String get phoneDndSubtitle;

  /// **'这台手机用不了：需要 Android 14 及以上。'**
  String get phoneDndUnsupported;

  /// **'使用条件'**
  String get phoneDndRequirements;

  /// **'保持亮屏、解锁。'**
  String get phoneDndKeepUnlocked;

  /// **'重启手机后重新激活。'**
  String get phoneDndReactivate;

  /// **'用 Shizuku 或自连 ADB 时，连接 Wi‑Fi 并保持无线调试开启。'**
  String get phoneDndKeepDebugging;

  /// **'可以用了'**
  String get phoneReady;

  /// **'自连 ADB'**
  String get phoneDndDirectAdb;

  /// **'连接方式'**
  String get phoneDndChannels;

  /// **'装了 Shizuku App 的手机'**
  String get phoneDndShizukuFor;

  /// **'Magisk 或 KernelSU 装了 Sui 模块'**
  String get phoneDndSuiFor;

  /// **'已 root 的手机'**
  String get phoneDndRootFor;

  /// **'不装别的 App，用无线调试'**
  String get phoneDndAdbFor;

  /// **'已连接'**
  String get phoneDndStateInUse;

  /// **'未就绪'**
  String get phoneDndStateNotReady;

  /// **'可以用'**
  String get phoneDndStateUsable;

  /// **'待授权'**
  String get phoneDndStateNeedsGrant;

  /// **'未运行'**
  String get phoneDndStateNotRunning;

  /// **'未安装'**
  String get phoneDndStateNotInstalled;

  /// **'未检测到'**
  String get phoneDndStateNotFound;

  /// **'由 Sui 提供'**
  String get phoneDndStateViaSui;

  /// **'等待授权'**
  String get phoneDndStateWaiting;

  /// **'未连接'**
  String get phoneDndStateDisconnected;

  /// **'未配对'**
  String get phoneDndStateNotPaired;

  /// **'这台手机的 Shizuku 接口由 Sui 提供，请改用 Sui。'**
  String get phoneDndShizukuViaSui;

  /// **'未检测到 Sui。请在 Magisk 或 KernelSU 装好 Sui 模块并重启手机后再来。'**
  String get phoneDndSuiMissing;

  /// **'Sui 接口可用'**
  String get phoneDndSuiRunning;

  /// **'Sui 接口不可用，请确认模块已启用并重启手机后重试。'**
  String get phoneDndSuiStopped;

  /// **'Sui 已启动并授权，接下来连接后台屏。'**
  String get phoneDndSuiAllSet;

  /// **'没能请求 Sui 授权。确认 Sui 模块已启用后再试。'**
  String get phoneDndSuiPermissionFailed;

  /// **'正在等待 root 授权，请在 root 管理器的弹窗里选择。'**
  String get phoneDndRootWaiting;

  /// **'root 已连上。断开后需回这里重选；若在「更多设置」开启「保持 root 通道」，断开时会自动重新申请。'**
  String get phoneDndRootConnected;

  /// **'root 已连上，断开后 DSH Go 会自动重新申请。'**
  String get phoneDndRootConnectedKept;

  /// **'重新申请 root 授权'**
  String get phoneDndRootRetry;

  /// **'先安装 Shizuku（免费、开源）。'**
  String get phoneDndInstallShizuku;

  /// **'打开 Shizuku 官网'**
  String get phoneDndOpenShizukuSite;

  /// **'打开 Shizuku，连着 Wi‑Fi 按「通过无线调试启动」走一遍，回来后会自动刷新。'**
  String get phoneDndStartShizuku;

  /// **'Shizuku 已在运行，还要给 DSH Go 授权。'**
  String get phoneDndGrantShizukuHint;

  /// **'授权给 DSH Go'**
  String get phoneDndGrantShizuku;

  /// **'Shizuku 已启动并授权，接下来连接后台屏。'**
  String get phoneDndShizukuAllSet;

  /// **'已安装 Shizuku'**
  String get phoneDndShizukuInstalled;

  /// **'Shizuku 正在运行'**
  String get phoneDndShizukuRunning;

  /// **'已授权给 DSH Go'**
  String get phoneDndShizukuGranted;

  /// **'这版 Android 与官方版 Shizuku 存在兼容问题。'**
  String get phoneDndShizukuCompatibility;

  /// **'无线调试已打开'**
  String get phoneDndWirelessDebuggingOn;

  /// **'已配对'**
  String get phoneDndPaired;

  /// **'已连接'**
  String get phoneDndConnected;

  /// **'开启开发者选项：在「关于手机」连点「版本号」7 次。\n\n小米在「我的设备 → 全部参数与信息」点「OS 版本」，vivo 点「软件版本号」。'**
  String get phoneDndDeveloperOptionsStep;

  /// **'连上 Wi‑Fi，在开发者选项（多在「系统」或「其他设置」里）开启「无线调试」。'**
  String get phoneDndWirelessDebuggingStep;

  /// **'回到这里点「开始配对」，DSH 会发一条通知。'**
  String get phoneDndStartPairingStep;

  /// **'在「无线调试」点「使用配对码配对设备」，记下 6 位配对码。'**
  String get phoneDndGetPairingCodeStep;

  /// **'系统未提供配对码时，无法用此方式配对。无线调试主页的连接端口不能代替配对码。'**
  String get phoneAdbMissingCodeHint;

  /// **'下拉通知栏把配对码填进 DSH 通知，配对后点「连接」。'**
  String get phoneDndEnterPairingCodeStep;

  /// **'开始配对'**
  String get phoneDndStartPairing;

  /// **'通知已发出，去「无线调试」里拿配对码'**
  String get phoneDndPairingNotificationSent;

  /// **'手动填写'**
  String get phoneDndManualEntry;

  /// **'连接'**
  String get phoneDndConnect;

  /// **'通知里没有输入框时，用「手动填写」'**
  String get phoneDndManualEntryHint;

  /// **'打开「USB 调试（安全设置）」需插入 SIM 卡并登录小米账号。'**
  String get phoneDndXiaomiUsbHint;

  /// **'填写配对码'**
  String get phoneDndEnterCodeTitle;

  /// **'6 位配对码'**
  String get phoneDndCodeLabel;

  /// **'端口（可不填）'**
  String get phoneDndPortLabel;

  /// **'配对码下面「IP 地址和端口」冒号后的数字'**
  String get phoneDndPortHint;

  /// **'配对'**
  String get phoneDndPair;

  /// **'每次都询问'**
  String get phoneConfirmAsk;

  /// **'本任务免确认'**
  String get phoneConfirmTask;

  /// **'始终免确认'**
  String get phoneConfirmAlways;

  /// **'进新 App、发送、删除、付款前先问你'**
  String get phoneConfirmAskHint;

  /// **'选「本轮允许」后，本轮普通操作不再问'**
  String get phoneConfirmTaskHint;

  /// **'普通操作不再问，读不到页面内容时仍逐次确认坐标手势'**
  String get phoneConfirmAlwaysHint;

  /// **'确认方式'**
  String get phoneConfirmTitle;

  /// **'始终免确认？'**
  String get phoneConfirmAlwaysTitle;

  /// **'打开 App、点按、发送和删除都可直接执行。读不到页面内容时，每次坐标手势仍需确认。Android Shell 需单独授权。'**
  String get phoneConfirmAlwaysBody;

  /// **'没改成，稍后再试'**
  String get phoneConfirmSaveFailed;

  /// **'没能开启，稍后再试'**
  String get phoneEnableFailed;

  /// **'没能关闭，稍后再试'**
  String get phoneDisableFailed;

  /// **'已开启'**
  String get phoneEnabled;

  /// **'已关闭'**
  String get phoneDisabled;

  /// **'打不开系统设置，请到「设置 → 无障碍」里找到 DSH'**
  String get phoneOpenAccessibilityFailed;

  /// **'打不开应用信息，请到「设置 → 应用」里找到 DSH Go'**
  String get phoneOpenAppInfoFailed;

  /// **'没能停止，可以点悬浮条或通知上的「停止」'**
  String get phoneStopFailed;

  /// **'手机操控'**
  String get phoneControlTitle;

  /// **'看屏幕、帮你点按，随时可以停'**
  String get phoneControlSubtitle;

  /// **'正在操作手机'**
  String get phoneControlWorking;

  /// **'本任务免确认 · 悬浮条上也能暂停或停止'**
  String get phoneControlTaskNoConfirmHint;

  /// **'悬浮条上也能暂停或停止'**
  String get phoneControlFloatingBarHint;

  /// **'更多设置'**
  String get phoneControlAdvanced;

  /// **'更多连接方式（Root / Sui）'**
  String get phoneDndMoreChannels;

  /// **'更换连接方式'**
  String get phoneDndChangeChannel;

  /// **'配对帮助 / 手动填写'**
  String get phoneDndPairingHelp;

  /// **'连接不上？'**
  String get phoneDndConnectHelp;

  /// **'先在开发者选项开启「无线调试」，再点「开始配对」并按通知填配对码。'**
  String get phoneDndPairNext;

  /// **'防止系统关掉无障碍'**
  String get phoneControlKeepAliveHint;

  /// **'正在读取…'**
  String get phoneControlReadingEllipsis;

  /// **'未就绪'**
  String get phoneControlNotReady;

  /// **'未开启'**
  String get phoneControlNotEnabled;

  /// **'安全模式下不加载'**
  String get phoneControlSafeModeNotLoaded;

  /// **'只在本机引擎可用'**
  String get phoneControlLocalOnly;

  /// **'引擎启动后生效'**
  String get phoneControlAfterEngineStarts;

  /// **'还差一步：打开无障碍'**
  String get phoneControlNeedsAccessibility;

  /// **'可以操作手机'**
  String get phoneControlReady;

  /// **'准备'**
  String get phoneControlSetup;

  /// **'无障碍服务'**
  String get phoneControlAccessibilityService;

  /// **'能看屏幕、帮你点按了'**
  String get phoneControlAccessibilityReady;

  /// **'开关已打开，服务未连接。若持续如此，请在系统设置中关闭再开启此服务。'**
  String get phoneControlAccessibilityReconnect;

  /// **'看屏幕和点按都靠它'**
  String get phoneControlAccessibilityHint;

  /// **'去设置'**
  String get phoneControlGoSettings;

  /// **'去开启'**
  String get phoneControlGoEnable;

  /// **'无障碍开关点不动？'**
  String get phoneControlAccessibilityBlocked;

  /// **'开关自动关闭时，请先查看系统安全通知。开关变灰时，请检查「受限制的设置」。'**
  String get phoneControlRestrictedAfterAttempt;

  /// **'侧载安装的 App 要先「允许受限制的设置」'**
  String get phoneControlRestrictedHint;

  /// **'通知'**
  String get phoneControlNotifications;

  /// **'确认和「停止」按钮要用到'**
  String get phoneControlNotificationsHint;

  /// **'已允许'**
  String get phoneControlAllowed;

  /// **'试一下'**
  String get phoneControlTry;

  /// **'读一下当前屏幕'**
  String get phoneControlReadScreen;

  /// **'看看 DSH 读到了什么，不发给模型'**
  String get phoneControlReadScreenHint;

  /// **'先打开无障碍服务'**
  String get phoneControlEnableAccessibilityFirst;

  /// **'读取中'**
  String get phoneControlLoading;

  /// **'规则'**
  String get phoneControlRules;

  /// **'最近操作'**
  String get phoneControlRecentActions;

  /// **'只保留近期记录，不含屏幕内容'**
  String get phoneControlRecentActionsHint;

  /// **'全部记录'**
  String get phoneControlAllActions;

  /// **'这个版本里，手机操控模块还没有就绪'**
  String get phoneControlModuleNotReady;

  /// **'安全模式下不可用'**
  String get phoneControlSafeModeUnavailable;

  /// **'安全模式不加载插件，恢复正常模式后可用'**
  String get phoneControlSafeModeHint;

  /// **'开启后能做什么'**
  String get phoneControlCapabilities;

  /// **'定闹钟、建日程、导航、分享'**
  String get phoneControlIntents;

  /// **'不用额外权限'**
  String get phoneControlNoExtraPermissions;

  /// **'读屏幕，整理成表格或待办'**
  String get phoneControlReadToTable;

  /// **'需要打开无障碍'**
  String get phoneControlNeedsAccessibilityHint;

  /// **'帮你点按、输入'**
  String get phoneControlTapType;

  /// **'发送、下单前先问你，付款由你来'**
  String get phoneControlSensitiveHint;

  /// **'读什么'**
  String get phoneDisclosureWhatTitle;

  /// **'当前屏幕文字；若使用识图模型，可能会附带截图。'**
  String get phoneDisclosureWhatBody;

  /// **'什么时候读'**
  String get phoneDisclosureWhenTitle;

  /// **'仅在你发起任务或点「读一下当前屏幕」时读取，平时不读。'**
  String get phoneDisclosureWhenBody;

  /// **'发给谁'**
  String get phoneDisclosureWhoTitle;

  /// **'发给你选的云端 DeepSeek 模型；银行卡号、身份证号会先打码。'**
  String get phoneDisclosureWhoBody;

  /// **'默认不做'**
  String get phoneDisclosureNeverTitle;

  /// **'不输密码和验证码、不改系统设置（遇到即交还给你），也不碰银行与支付类 App。'**
  String get phoneDisclosureNeverBody;

  /// **'你随时能停'**
  String get phoneDisclosureStopTitle;

  /// **'可通过悬浮条随时暂停、停止或插话；操作时手机需保持亮屏解锁。'**
  String get phoneDisclosureStopBody;

  /// **'开启手机操控前'**
  String get phoneDisclosureTitle;

  /// **'开启后，DSH 能看屏幕、帮你点按办事，先了解这几点：'**
  String get phoneDisclosureIntro;

  /// **'开启后引擎会重启一次，进行中的回复会中断'**
  String get phoneDisclosureRestartNote;

  /// **'先不开'**
  String get phoneDisclosureNotNow;

  /// **'同意并开启'**
  String get phoneDisclosureAgreeEnable;

  /// **'不确定'**
  String get phoneCheckUnknown;

  /// **'是'**
  String get phoneCheckYes;

  /// **'还没有'**
  String get phoneCheckNotYet;

  /// **'原生 / 其他'**
  String get phoneRomStock;

  /// **'无障碍'**
  String get phoneRestrictedAccessibility;

  /// **'去开无障碍'**
  String get phoneRestrictedOpenAccessibility;

  /// **'悬浮窗'**
  String get phoneRestrictedOverlay;

  /// **'去开悬浮窗'**
  String get phoneRestrictedOpenOverlay;

  /// **'先在「无障碍」里点一次 DSH 开关，弹出「受限制的设置」后点「确定」——这步做完才会出现下方选项。'**
  String get phoneRestrictedTryAccessibility;

  /// **'回到这里，点「打开应用信息」。'**
  String get phoneRestrictedOpenInfoStep;

  /// **'回到「无障碍」，打开 DSH。'**
  String get phoneRestrictedBackAccessibility;

  /// **'点右上角三个点，选「允许受限制的设置」并验证锁屏密码。'**
  String get phoneRestrictedMenuStep;

  /// **'先在「悬浮窗」里点一次 DSH Go 开关，弹出「受限制的设置」后点「确定」——这步做完才会出现下方选项。'**
  String get phoneRestrictedTryOverlay;

  /// **'回到「悬浮窗」设置，打开 DSH Go。'**
  String get phoneRestrictedBackOverlay;

  /// **'华为 HarmonyOS 4 及更早版本通常无需此步，直接去「悬浮窗」开启 DSH Go 即可。'**
  String get phoneRestrictedHuaweiOverlay;

  /// **'华为 HarmonyOS 4 及更早版本通常无需此步，直接去「无障碍」开启 DSH 即可。'**
  String get phoneRestrictedHuaweiAccessibility;

  /// **'OriginOS 各版本位置可能不同；右上角没有三个点时，把应用信息页滑到底找找。'**
  String get phoneRestrictedVivoNote;

  /// **'在「高级设置」里找到「允许受限制的设置」，打开它。'**
  String get phoneRestrictedAdvancedStep;

  /// **'ColorOS 若找不到该选项，请用自带「文件管理」找到 DSH 安装包覆盖安装一次（无需卸载，数据保留），再去开无障碍。'**
  String get phoneRestrictedOppoNote;

  /// **'如果在无障碍里看到「受限制的设置」提示，按「原生 / 其他」的步骤做。'**
  String get phoneRestrictedHuaweiNote;

  /// **'允许受限制的设置'**
  String get phoneRestrictedTitle;

  /// **'步骤'**
  String get phoneRestrictedSteps;

  /// **'图示'**
  String get phoneRestrictedDiagram;

  /// **'打开应用信息'**
  String get phoneRestrictedOpenInfo;

  /// **'打不开悬浮窗设置，请到「设置」里搜索「悬浮窗」'**
  String get phoneRestrictedOpenOverlayFailed;

  /// **'打不开无障碍设置，请到「设置」里搜索「无障碍」'**
  String get phoneRestrictedOpenAccessibilityFailed;

  /// **'名称因机型而异，找不到请在设置里搜「受限制」；仍无效请重启手机再试'**
  String get phoneRestrictedFootnote;

  /// **'应用信息'**
  String get phoneRestrictedAppInfo;

  /// **'权限管理'**
  String get phoneRestrictedPermissionsManager;

  /// **'省电策略'**
  String get phoneRestrictedBatterySaver;

  /// **'高级设置'**
  String get phoneRestrictedAdvanced;

  /// **'权限'**
  String get phoneRestrictedPermissions;

  /// **'电池'**
  String get phoneRestrictedBattery;

  /// **'图示：应用信息页里点「高级设置」，再打开「允许受限制的设置」'**
  String get phoneRestrictedDiagramAdvanced;

  /// **'图示：应用信息页点右上角三个点，再选「允许受限制的设置」'**
  String get phoneRestrictedDiagramMenu;

  /// **'① 点「高级设置」'**
  String get phoneRestrictedCaptionAdvanced;

  /// **'① 点右上角三个点'**
  String get phoneRestrictedCaptionMenu;

  /// **'② 打开这个开关'**
  String get phoneRestrictedCaptionToggle;

  /// **'② 选这一项'**
  String get phoneRestrictedCaptionOption;

  /// **'没能读到屏幕'**
  String get phoneScreenReadFailed;

  /// **'原因不明'**
  String get phoneScreenUnknownReason;

  /// **'确认无障碍已开启。密码、支付这类页面系统不让读'**
  String get phoneScreenReadFailedHint;

  /// **'当前屏幕'**
  String get phoneScreenCurrent;

  /// **'（屏幕上没有可读的文字）'**
  String get phoneScreenEmpty;

  /// **'模型看到的就是这些文字，这次读取没有发给模型'**
  String get phoneScreenReadNote;

  /// **'安全模式也没能启动'**
  String get phoneFailureSafeStartup;

  /// **'问题多半在全局配置或运行环境'**
  String get phoneFailureSafeStartupHint;

  /// **'引擎被系统结束了'**
  String get phoneFailureKilled;

  /// **'多半是内存不足或系统省电'**
  String get phoneFailureKilledHint;

  /// **'本机运行环境未能启动'**
  String get phoneFailureLaunch;

  /// **'查看日志了解原因，或连接远程主机继续使用'**
  String get phoneFailureLaunchHint;

  /// **'PRoot 启动本机引擎失败，可改用 tawcroot 启动，原有运行环境和数据不受影响。'**
  String get phoneFailureTawcHint;

  /// **'用 tawcroot 启动'**
  String get phoneFailureRetryWithTawcroot;

  /// **'仅重装引擎层'**
  String get phoneFailureReinstallEngine;

  /// **'将用安装包内的 DSH、Node.js、pnpm 和启动脚本替换现有版本，覆盖对这些文件的修改，然后按当前模式启动。保留 Linux 主目录（/root）、工作区、个人配置和插件。'**
  String get phoneFailureReinstallEngineBody;

  /// **'清理一些空间后重试'**
  String get phoneFailureNoSpaceHint;

  /// **'DSH 启动失败'**
  String get phoneFailureStartup;

  /// **'DSH 启动后很快崩溃了'**
  String get phoneFailureCrashedEarly;

  /// **'DSH 运行中崩溃了'**
  String get phoneFailureCrashedLate;

  /// **'引擎报告了致命错误'**
  String get phoneFailureFatal;

  /// **'恢复配置'**
  String get phoneFailureRestore;

  /// **'停用第三方插件'**
  String get phoneFailureDisableThirdParty;

  /// **'进入安全模式'**
  String get phoneFailureEnterSafe;

  /// **'正常启动'**
  String get phoneFailureStartNormal;

  /// **'全局补丁'**
  String get phoneFailureGlobalPatch;

  /// **'环境变量'**
  String get phoneFailureEnvironment;

  /// **'先移开这些文件？'**
  String get phoneSafeMoveAsideTitle;

  /// **'它们对所有配置都生效，安全模式也会受影响：'**
  String get phoneSafeMoveAsideIntro;

  /// **'仅重命名（加 .off-时间 后缀），不会删除，修好后可改回。'**
  String get phoneSafeMoveAsideNote;

  /// **'直接启动'**
  String get phoneSafeStartDirectly;

  /// **'移开并启动'**
  String get phoneSafeMoveAsideStart;

  /// **'配置和上次正常时一样，无需恢复'**
  String get phoneSafeNoRestoreNeeded;

  /// **'还没有正常运行过的配置记录'**
  String get phoneSafeNoRestoreRecord;

  /// **'恢复上次正常的配置？'**
  String get phoneSafeRestoreTitle;

  /// **'恢复并启动'**
  String get phoneSafeRestoreStart;

  /// **'已恢复上次正常的配置，正在启动…'**
  String get phoneSafeRestoredStarting;

  /// **'没能恢复'**
  String get phoneSafeRestoreFailed;

  /// **'未能确认引擎已停止，配置未改。请查看日志后重试。'**
  String get phoneSafeStopIncomplete;

  /// **'配置已生效，但引擎尚未停止，暂未重启。请等它停稳后再启动。'**
  String get phoneSafeRestartIncomplete;

  /// **'DSH 会回到上次正常运行时的配置：'**
  String get phoneSafeRestoreIntro;

  /// **'• 设置恢复到当时的版本（现在的另存为备份）'**
  String get phoneSafeRestoreSettings;

  /// **'不卸载插件、无需联网，停用的插件随时可再开。'**
  String get phoneSafeRestoreNote;

  /// **'停用第三方插件并正常重启？'**
  String get phoneSafeDisableThirdPartyTitle;

  /// **'停用并重启'**
  String get phoneSafeDisableThirdPartyStart;

  /// **'当前没有已启用的第三方插件'**
  String get phoneSafeDisableThirdPartyNone;

  /// **'会从启用列表里移出这些第三方插件，再以正常模式重启：'**
  String get phoneSafeDisableThirdPartyIntro;

  /// **'不会卸载插件、不删对话和设置，随时可在插件管理里重新启用。'**
  String get phoneSafeDisableThirdPartyNote;

  /// **'已停用第三方插件，正在正常启动…'**
  String get phoneSafeDisableThirdPartyStarting;

  /// **'已停用第三方插件，正在重新打开应用以生效…'**
  String get phoneSafeDisableThirdPartyReopening;

  /// **'没能停用第三方插件'**
  String get phoneSafeDisableThirdPartyFailed;

  /// **'停用第三方插件并重启'**
  String get phoneSafeDisableThirdPartySettings;

  /// **'恢复正常模式？'**
  String get phoneSafeLeaveTitle;

  /// **'恢复原配置与插件启动；安全模式期间改动的网页版设置不会保留。'**
  String get phoneSafeLeaveBody;

  /// **'恢复正常模式'**
  String get phoneSafeLeave;

  /// **'移开补丁'**
  String get phoneSafeMovePatch;

  /// **'移开文件'**
  String get phoneSafeMoveFiles;

  /// **'失败前后的日志'**
  String get phoneSafeFailureLog;

  /// **'没有记录到失败时的输出'**
  String get phoneSafeFailureLogEmpty;

  /// **'安全模式 · 插件没有加载'**
  String get phoneSafeBannerTitle;

  /// **'正在试用正常模式'**
  String get phoneSafeBannerProbation;

  /// **'2 分钟内不再出错就算恢复，否则自动回到安全模式'**
  String get phoneSafeBannerProbationHint;

  /// **'对话都在，修好配置后恢复正常模式'**
  String get phoneSafeBannerRunningHint;

  /// **'安全模式也没能启动，去引擎页查看'**
  String get phoneSafeBannerFailedHint;

  /// **'引擎已停止，下次启动仍是安全模式'**
  String get phoneSafeBannerStoppedHint;

  /// **'帮我修复'**
  String get phoneSafeRepair;

  /// **'连续两次启动失败'**
  String get phoneSafeReasonStartup;

  /// **'恢复正常后又崩溃了'**
  String get phoneSafeReasonProbation;

  /// **'手动开启'**
  String get phoneSafeReasonManual;

  /// **'用原有配置和插件重启'**
  String get phoneSafeNormalSettingsHint;

  /// **'以安全模式启动'**
  String get phoneSafeStartSettings;

  /// **'不加载插件，排查启动问题'**
  String get phoneSafeStartSettingsHint;

  /// **'自动进入安全模式'**
  String get phoneSafeAutoSettings;

  /// **'连续启动失败时自动启用'**
  String get phoneSafeAutoSettingsHint;

  /// **'雾蓝'**
  String get phoneAccentMist;

  /// **'黛青'**
  String get phoneAccentDaiqing;

  /// **'暮紫'**
  String get phoneAccentDusk;

  /// **'松石'**
  String get phoneAccentTurquoise;

  /// **'琥珀'**
  String get phoneAccentAmber;

  /// **'石墨'**
  String get phoneAccentGraphite;

  /// **'自定义'**
  String get phoneAccentCustom;

  /// **'正在安装 · {percent}%'**
  String phoneEngineInstallPercent(int percent);

  /// **'{prefix}引擎：{status}'**
  String phoneEngineStatusSemantics(String prefix, String status);

  /// **'{count} 行'**
  String phoneLogLineCount(int count);

  /// **'停用已启用的 {count} 个第三方插件并正常重启，不卸载、不删对话'**
  String phoneSafeDisableThirdPartySettingsHint(int count);

  /// **'已复制 {count} 行'**
  String phoneLogCopiedLines(int count);

  /// **'默认：{rule}'**
  String phoneAppRuleDefault(String rule);

  /// **'让 DSH 操作「{app}」？'**
  String phoneAppRulesLoosenTitle(String app);

  /// **'「{app}」不再逐步确认？'**
  String phoneAppRulesSkipStepsTitle(String app);

  /// **'打不开浏览器。网址：{url}'**
  String phoneDndBrowserFailed(String url);

  /// **'{channel} · 后台通道已连接'**
  String phoneDndChannelReady(String channel);

  /// **'{channel} · {reason}'**
  String phoneDndChannelStatus(String channel, String reason);

  /// **'已连接 {channel}'**
  String phoneDndUsing(String channel);

  /// **'{mode, select, shizuku{用 Shizuku 开启} sui{用 Sui 开启} root{用 Root 开启} adb{用自连 ADB 开启} other{启用不打扰模式}}'**
  String phoneDndEnableWith(String mode);

  /// **'{mode, select, shizuku{改用 Shizuku} sui{改用 Sui} root{改用 Root} adb{改用自连 ADB} other{改用这个通道}}'**
  String phoneDndSwitchTo(String mode);

  /// **'正在操作「{app}」'**
  String phoneControlWorkingApp(String app);

  /// **'{denied} 个不碰 · {confirmed} 个每步确认'**
  String phoneControlPolicySummary(int denied, int confirmed);

  /// **'侧载的 App 要先放行这一项，{place}开关才点得动'**
  String phoneRestrictedSubtitle(String place);

  /// **'{place}已开好，可以返回了'**
  String phoneRestrictedDone(String place);

  /// **'可能和插件「{plugins}」有关'**
  String phoneFailurePlugins(String plugins);

  /// **'必需组件 {components} 没通过启动检查'**
  String phoneFailureRequired(String components);

  /// **'DSH 会回到 {when} 正常运行时的配置：'**
  String phoneSafeRestoreAt(String when);

  /// **'• 停用：{plugins}'**
  String phoneSafeRestoreDisable(String plugins);

  /// **'  （{plugins} 之后升级过，只能先停用）'**
  String phoneSafeRestoreChanged(String plugins);

  /// **'• 重新启用：{plugins}'**
  String phoneSafeRestoreEnable(String plugins);

  /// **'今天 {time}'**
  String phoneSafeTodayTime(String time);

  /// **'连续两次启动失败，可疑插件：{plugins}'**
  String phoneSafeReasonPlugins(String plugins);

  /// **'、'**
  String get phoneListSeparator;

  /// **'」「'**
  String get phonePluginQuoteSeparator;

  /// **'运行中 · {address}'**
  String phoneEngineRunningAt(String address);

  /// **'安全模式 · {address}'**
  String phoneEngineSafeAt(String address);

  /// **'银行、支付类 App 可能检测自动操作并限制登录或冻结账号；DSH 默认不输密码、不付款。'**
  String get phoneAppRulesLoosenBody;

  /// **'微信等 App 存在风控，自动操作可能触发强制下线。\n\n改为「照常」后，仅发消息等敏感操作会先问你。'**
  String get phoneAppRulesSkipStepsBody;

  /// **'对话和工作区'**
  String get phoneResetDeletesChatsWorkspaces;

  /// **'会删除对话和工作区，然后重新安装运行环境。'**
  String get phoneResetBodyChatsWorkspaces;

  /// **'对话、工作区、插件和设置'**
  String get phoneResetDeletesWithPlugins;

  /// **'会删除对话、工作区、插件和设置，然后重新安装运行环境。'**
  String get phoneResetBodyWithPlugins;

  /// **'对话、工作区、界面配置和技能'**
  String get phoneResetDeletesWithUi;

  /// **'会删除对话、工作区、界面配置和技能，然后重新安装运行环境。'**
  String get phoneResetBodyWithUi;

  /// **'对话、工作区、插件、设置、界面配置和技能'**
  String get phoneResetDeletesEverything;

  /// **'会删除对话、工作区、插件、设置、界面配置和技能，然后重新安装运行环境。'**
  String get phoneResetBodyEverything;

  /// **'存储空间不足：需要约 {needed} MB，当前可用 {free} MB'**
  String phoneEngineStorageDetails(String needed, String free);

  /// **'已开启，引擎正在重启'**
  String get phoneControlEnabledRestarting;

  /// **'已关闭，引擎正在重启'**
  String get phoneControlDisabledRestarting;

  /// **'已开启，引擎启动后生效'**
  String get phoneControlEnabledPending;

  /// **'完成后返回 DSH Go'**
  String get phoneReturnAfterDone;

  /// **'收起悬浮条，回到对话看结果'**
  String get phoneReturnAfterDoneHint;

  /// **'悬浮条'**
  String get phoneFloatingBar;

  /// **'闲置时不透明度'**
  String get phoneIdleOpacity;

  /// **'闲置时自动收起'**
  String get phoneAutoCollapse;

  /// **'闲置一会儿自动缩成小球；关闭后仅手动点击才收起'**
  String get phoneAutoCollapseHint;

  /// **'屏幕边缘光效'**
  String get phoneEdgeGlow;

  /// **'操控时屏幕四周的流光'**
  String get phoneEdgeGlowHint;

  /// **'仅在执行手机操作时亮起'**
  String get phoneGlowOnActionOnly;

  /// **'思考、暂停或等你确认时熄灭'**
  String get phoneGlowOnActionOnlyHint;

  /// **'用系统灵动岛显示'**
  String get phoneSystemIsland;

  /// **'支持 Android 16 实时更新或 HyperOS 焦点通知时，优先使用系统岛或状态栏胶囊。能否显示在 vivo 原子岛等位置由系统决定'**
  String get phoneSystemIslandHint;

  /// **'检查实时活动设置'**
  String get phoneCheckLiveSettings;

  /// **'需先在通知设置开启「实时活动」，未开启时仍显示悬浮条'**
  String get phoneSystemIslandOff;

  /// **'这台手机没有可用的系统灵动岛，用悬浮条'**
  String get phoneSystemIslandUnsupported;

  /// **'开发者选项'**
  String get phoneDeveloperOptions;

  /// **'本机引擎启动超时'**
  String get phoneStartupTimeout;

  /// **'从下次启动起，等待引擎返回连接信息的时间。启动较慢时可延长，默认 3 分钟。'**
  String get phoneStartupTimeoutHint;

  /// **'直接启动本机引擎'**
  String get phoneDirectEngine;

  /// **'实验功能，默认关闭，下次启动生效。\n\n部分机型（如 Android 16）会拦截直接启动，届时自动回退兼容启动，数据不受影响。'**
  String get phoneDirectHint;

  /// **'直接启动未成功，已自动切回兼容启动。停掉引擎后可重新打开再试。'**
  String get phoneDirectFailedHint;

  /// **'本次已回退兼容启动（原因见上）；选项保留，下次启动再试。'**
  String get phoneDirectCompatibleHint;

  /// **'请先停止本机引擎，再切换启动方式。'**
  String get phoneDirectStopFirst;

  /// **'安全模式使用兼容启动；恢复正常模式后应用此选项。'**
  String get phoneDirectSafeHint;

  /// **'此选项需要支持直接启动的运行环境。'**
  String get phoneDirectNeedsRuntime;

  /// **'未能切换启动方式，请停止本机引擎后重试。'**
  String get phoneDirectChangeFailed;

  /// **'tawcroot 加速启动'**
  String get phoneTawcEngine;

  /// **'默认开启，下次启动生效，与「直接启动」二选一。启动提速约 3 倍，装包和 apt 也更快；失败会自动回退兼容启动。\n\n关闭后的首次启动需把硬链接整理回普通文件，耗时略长。'**
  String get phoneTawcHint;

  /// **'tawcroot 启动失败，已切回兼容启动。停掉引擎后可重新开启再试。'**
  String get phoneTawcFailedHint;

  /// **'当前安装包不含 tawcroot，或系统低于 Android 10'**
  String get phoneTawcUnavailable;

  /// **'tawcroot'**
  String get phoneLaunchTawcroot;

  /// **'tawcroot 未启动成功'**
  String get phoneTawcLaunchFailed;

  /// **'这次的启动参数 tawcroot 还不支持，暂用兼容启动'**
  String get phoneTawcUnsupported;

  /// **'当前运行方式'**
  String get phoneActualLaunchMode;

  /// **'未运行'**
  String get phoneLaunchNotObserved;

  /// **'上次启动方式'**
  String get phoneLastLaunchSelection;

  /// **'兼容启动原因'**
  String get phoneDirectRejectedReason;

  /// **'上次启动失败'**
  String get phoneLaunchFailureReason;

  /// **'切回兼容启动'**
  String get phoneReturnCompatible;

  /// **'直接启动'**
  String get phoneLaunchDirect;

  /// **'兼容启动'**
  String get phoneLaunchCompatible;

  /// **'插件文件待整理，暂用兼容启动'**
  String get phoneDirectIncompatibleFiles;

  /// **'空间不足，暂用兼容启动'**
  String get phoneDirectNotEnoughSpace;

  /// **'文件整理未完成，暂用兼容启动'**
  String get phoneDirectMigrationFailed;

  /// **'直接启动未成功'**
  String get phoneDirectLaunchFailed;

  /// **'未能完成启动'**
  String get phoneLaunchStartFailed;

  /// **'退出码 {code}'**
  String phoneLaunchExited(String code);

  /// **'按端口连接'**
  String get phoneDndManualConnect;

  /// **'连接端口'**
  String get phoneDndConnectPortLabel;

  /// **'填「无线调试」首页「IP 地址和端口」冒号后的数字（别填配对码弹窗里的端口）。'**
  String get phoneDndConnectPortHint;

  /// **'实时查看后台屏'**
  String get phonePreviewTitle;

  /// **'仅预览可见时取帧，画面只留本机，仅供查看不可点按。'**
  String get phonePreviewDescription;

  /// **'查看后台屏'**
  String get phonePreviewOpen;

  /// **'预览任务 {taskId}'**
  String phonePreviewTask(String taskId);

  /// **'正在预览另一任务'**
  String get phonePreviewInUse;

  /// **'任务已结束或预览已关闭'**
  String get phonePreviewOff;

  /// **'画面暂不可预览'**
  String get phonePreviewUnavailable;

  /// **'等待后台屏的新画面'**
  String get phonePreviewWaiting;

  /// **'后台视口'**
  String get phoneViewportTitle;

  /// **'下次新建后台屏时生效（当前不变，交还后重建即生效）。不会强制应用旋转。'**
  String get phoneViewportDescription;

  /// **'竖屏'**
  String get phoneViewportPortrait;

  /// **'横屏'**
  String get phoneViewportLandscape;

  /// **'重新允许手机操控'**
  String get phoneResumeTask;

  /// **'放行本对话后续手机操作，不会重放已完成动作。'**
  String get phoneResumeTaskHint;

  /// **'暂时没能恢复，上一动作可能仍在收尾。'**
  String get phoneResumeTaskFailed;

  /// **'手机任务 {task} 已停止'**
  String phoneStoppedTask(int task);

  /// **'正在等待上一动作退出并清理后台屏。'**
  String get phoneTaskDrainingHint;

  /// **'资源释放尚未确认，使用同一资源的任务仍需等待。'**
  String get phoneTaskCleanupFailedHint;

  /// **'手机任务 {task} 正在收尾'**
  String phoneFinishingTask(int task);

  /// **'重试清理'**
  String get phoneCleanupRetry;

  /// **'仍未确认上一后台屏已清理，屏幕占用继续保留。'**
  String get phoneCleanupRetryFailed;

  /// **'检查手机操控'**
  String get phoneSelfCheckTitle;

  /// **'快速操控'**
  String get phoneOperatorModelTitle;

  /// **'选一个快模型专职拆解每步操作（思考开最低），主模型只定目标。\n\n若主模型本身够快，关掉反而更省时间。'**
  String get phoneOperatorModelHint;

  /// **'关闭'**
  String get phoneOperatorModelOff;

  /// **'主模型直接操作手机'**
  String get phoneOperatorModelOffDetail;

  /// **'技术详情'**
  String get phoneSelfCheckTechnicalDetails;

  /// **'本机识别；结果可发给模型，SDK 会收集使用统计。'**
  String get phoneLocalOcrSummary;

  /// **'隐私详情'**
  String get phoneLocalOcrPrivacyDetails;

  /// **'部分自检：仅已观察的项目有结果'**
  String get phoneSelfCheckPartial;

  /// **'本机连读 3 次当前屏幕，并保存、回读各次计时记录（不调用模型），独立于上方后台自检报告。'**
  String get phoneTraceSelfCheckScope;

  /// **'T 为本轮读屏发起至执行结束的耗时（不含保存与回读）；Σ 为 3 次读屏区间之和；R = T − Σ。\n\n区间完整有序且 R ≥ 0 时加和通过；实测 0 毫秒保留原值，非零条件单独判断。'**
  String get phoneTraceSelfCheckTiming;

  /// **'基于当前已连通道和临时展示屏；不测应用启动、文字输入、截图、OCR 及主屏受扰。清理通过不代表曾成功创建展示屏。'**
  String get phoneSelfCheckScope;

  /// **'开始检查'**
  String get phoneSelfCheckStart;

  /// **'请求取消'**
  String get phoneSelfCheckCancel;

  /// **'刷新状态'**
  String get phoneSelfCheckRefresh;

  /// **'保存脱敏报告'**
  String get phoneSelfCheckSave;

  /// **'保存中…'**
  String get phoneSelfCheckSaving;

  /// **'报告已存入 下载/DSH-Go'**
  String get phoneSelfCheckSaved;

  /// **'报告保存失败。'**
  String get phoneSelfCheckSaveFailed;

  /// **'仅在点击保存时导出。报告只含固定结果，不含截图、识别文字、日志、账号数据或运行标识。'**
  String get phoneSelfCheckReportHint;

  /// **'{state, select, idle{尚未开始} running{部分自检进行中} cleaning{正在清理（取消不撤销已派发输入）} done{检查结束，结果见「技术详情」} cancelled{已取消，已观察到的操作记录保留} other{状态不可用}}'**
  String phoneSelfCheckRunState(String state);

  /// **'{state, select, not_run{未运行 / 无观察} running{进行中} pass{已观察通过} fail{失败} skipped{已跳过} unknown{未确认} cancelled{已取消} other{未确认}}'**
  String phoneSelfCheckStepState(String state);

  /// **'{stage, select, device{设备前置条件} channel{已选通道} display{临时后台屏创建} input_probe{触摸接收核验} launch{应用启动} tree{控件树} tap{应用按钮点按} scroll{应用滚动} back{应用返回} text_ascii{固定 ASCII 输入} text_zh{固定中文输入} capture{本地图样截图} continuity{有限受控刷新} main{有限主屏观察} ocr{本机 OCR} cleanup{严格清理} other{未知项目}}'**
  String phoneSelfCheckStage(String stage);

  /// **'{reason, select, busy{手机或通道正忙。} unsupported{设备或特权端不支持此自检。} cancelled{本次请求已取消或失效。} disabled{手机操控未开启。} locked{设备已锁屏。} identity{原运行或通道身份已变化。} invalid{请求或结果无法核验。} display{临时展示屏未能确认。} input_window{自检的触摸接收窗口未就绪或已关闭，无法核实触摸是否送达。} input{输入送达未确认，不会重放已派发输入。} cleanup{资源清理未确认，请重连通道后再查。} denied{系统拒绝了该操作。} timeout{操作超时，已派发任务仍可能完成。} foreground{自检需要在前台启动。请回到此页，再点开始检查。} receiver{未能监听熄屏事件，自检未启动。请重新打开应用后再试。} channel{自检无法使用所选通道。请在「不打扰模式」中检查连接。} unavailable{本机状态或所选通道不可用。} target_unavailable{无法核实固定目标，请先完成清理再重测。} target_changed{原目标已变化，请仅继续清理。} target_cleanup{目标清理未确认，请重连通道后再查。} target_main{目标曾出现在主屏，已停止后续步骤，请完成清理。} target_readback{固定目标计数或文本回读不符；请勿重复操作，直接完成清理。} tree_cleanup{控件树清理未确认，请重连通道后再查。} target_launch{目标启动被拒或未确认，请检查设备并完成清理。} frame_unavailable{未取得可用本地图样帧，请清理后再开新自检。} frame_mismatch{画面与当前目标或阶段不符，请完成清理。} continuity{有限受控刷新序列未确认（非帧率结果）。} main_changed{主屏采样点有变化（可能含用户操作），请完成清理；不能据此定因。} main_unchanged{有限采样点未见变化，采样间隔内是否受扰未知。} main_incomplete{主屏样本不完整，无法证明未受扰。} not_installed{本自检未接入 OCR，未测识别。} other{收到无法识别的结果。}}'**
  String phoneSelfCheckReason(String reason);

  /// **'用普通临时后台屏和固定本地目标，核验启动、控件树与单次点按（不测文字、滚动、截图与 OCR）。\n\n主屏仅记录实测受扰失败、不给通过结论；清理完成不证明曾创建后台屏。'**
  String get phoneSelfCheckTargetScope;

  /// **'选择下次自检（不会改变下方报告）'**
  String get phoneSelfCheckProfileChoice;

  /// **'{profile, select, probe_b{输入接收探针（B）} target_c1{固定目标自检（C1）} target_c2{固定输入与画面自检（C2）} other{未知模式}}'**
  String phoneSelfCheckProfile(String profile);

  /// **'{profile, select, probe_b{本次报告：输入接收探针（B）} target_c1{本次报告：固定目标（C1）} target_c2{本次报告：固定输入与画面（C2）} other{本次报告模式未确认}}'**
  String phoneSelfCheckReportProfile(String profile);

  /// **'用固定本机目标核验启动、控件树、单次点按、ASCII / 中文 ACTION_SET_TEXT 整框替换回读、本地图样截图及有限受控刷新（不测 FPS 或流畅度）。\n\n有限主屏样本不能证明采样间全程无扰；不测 OCR、触摸探针、滚动和返回；清理完成不证明曾创建展示屏。'**
  String get phoneSelfCheckTargetC2Scope;

  /// **'任务 {taskId} · 等待资源'**
  String phoneTaskWaiting(int taskId);

  /// **'等待应用 {packageName}，已等待 {seconds} 秒。'**
  String phoneTaskWaitingApp(String packageName, int seconds);

  /// **'等待界面资源（应用身份未确认），已等待 {seconds} 秒。'**
  String phoneTaskWaitingUnknown(int seconds);

  /// **'等待{screen}，已等待 {seconds} 秒。'**
  String phoneTaskWaitingScreen(String screen, int seconds);

  /// **'主屏'**
  String get phoneTaskMainResource;

  /// **'后台屏'**
  String get phoneTaskBackgroundResource;

  /// **'上次手机任务未确认结束'**
  String get phoneInterruptionTitle;

  /// **'正在读取任务中断记录…'**
  String get phoneInterruptionLoading;

  /// **'读写任务结束记录失败，请重试；这不代表后台资源已清理。'**
  String get phoneInterruptionStorageError;

  /// **'旧操作可能已生效。重建仅修复损坏记录，不会重放操作。'**
  String get phoneInterruptionCorrupt;

  /// **'重建记录'**
  String get phoneInterruptionRebuild;

  /// **'上次手机任务中途中断'**
  String get phoneInterruptionNoticeTitle;

  /// **'未记录具体操作'**
  String get phoneInterruptionUnknownAction;

  /// **'{count, plural, =1{App 退出时这个任务还没做完，操作结果可能已经发生，请到对应应用里看一眼。} other{App 退出时有 {count} 个任务没做完（上面是最近一个），操作结果可能已经发生，请到对应应用里看一眼。}}\n手机操控照常可用；清掉这条记录不会重做任何操作。'**
  String phoneInterruptionHint(int count);

  /// **'我已核对，继续使用'**
  String get phoneInterruptionAcknowledge;

  /// **'重试保存或读取'**
  String get phoneInterruptionRetry;

  /// **'任务记录尚未确认，请重试'**
  String get phoneInterruptionActionFailed;

  /// **'文字识别'**
  String get phoneLocalOcrTitle;

  /// **'自动点掉弹窗'**
  String get phoneAutoDismissTitle;

  /// **'等待页面时自动点掉「跳过」「以后再说」「我知道了」等弹窗，省去问模型。'**
  String get phoneAutoDismissSummary;

  /// **'暂时无法读取本机文字识别设置，请刷新后再试。'**
  String get phoneLocalOcrUnknown;

  /// **'识别在本机完成，截图与文字不发给 Google；Google SDK 会收集机型、应用版本与耗时等统计。'**
  String get phoneLocalOcrDisclosure;

  /// **'默认开启。关闭后不会加载或初始化文字识别 SDK，也不再发起新识别（进行中的可能继续收尾）。\n\n截图和识别文字可能发给你配置的模型。关闭不会卸载 SDK，也不承诺清除或停发此前已积累的 SDK 统计。'**
  String get phoneLocalOcrDetails;

  /// **'后台任务上限'**
  String get phoneBackgroundParallelTitle;

  /// **'设定上限：{configured} · 可用：{effective} · 已占：{held}'**
  String phoneBackgroundParallelStatus(int configured, int effective, int held);

  /// **'调低上限不影响运行中的任务；新任务仍需等待应用与主屏空闲。'**
  String get phoneBackgroundParallelDescription;

  /// **'{limit} 个后台任务槽位'**
  String phoneBackgroundParallelChoice(int limit);

  /// **'后台通道已关闭。保存此偏好不会开启通道。'**
  String get phoneBackgroundParallelOff;

  /// **'此设备当前无法使用后台操作。'**
  String get phoneBackgroundParallelUnsupported;

  /// **'建立连接后才能接纳新的后台任务。'**
  String get phoneBackgroundParallelConnection;

  /// **'后台通道正在准备或维护，暂不能接纳新任务。'**
  String get phoneBackgroundParallelBusy;

  /// **'重新检查此通道'**
  String get phoneGateRetest;

  /// **'此连接支持一个后台槽位，设置偏好仍会保留。'**
  String get phoneBackgroundParallelSerial;

  /// **'文件已发布，但尚未通过完整核验。不要重复保存。'**
  String get phoneSkillBundlePublishedUnverified;

  /// **'保存结果尚未确认，文件可能已经写入。不要重复保存。'**
  String get phoneSkillBundleUnknown;

  /// **'路线版本：{revision}'**
  String phoneSkillBundleRevision(String revision);

  /// **'核对手机路线'**
  String get phoneSkillReplayReview;

  /// **'本机会话或连接已变，请回当前本机会话重选'**
  String get phoneSkillReplaySourceChanged;

  /// **'该路线暂无法在此本机安全执行，仍可作普通技能模板使用。'**
  String get phoneSkillReplayUnavailable;

  /// **'我已核对这条路线与本次选择的 App。'**
  String get phoneSkillReplayConfirm;

  /// **'放入当前对话'**
  String get phoneSkillReplayToComposer;

  /// **'本机已选择并核对手机路线。请仅调用 mcp__phone__replay，参数 {request}。若不可用或被拒绝，交回用户/模型，不要改为普通动作重放。'**
  String phoneSkillReplayStartText(String request);

  /// **'发送路线（排队）'**
  String get phoneSkillReplayQueue;

  /// **'路线消息已接收或排队，尚不代表执行成功。'**
  String get phoneSkillReplayQueued;

  /// **'路线消息发送结果未确认，未自动重放。请回原对话核对。'**
  String get phoneSkillReplaySendUncertain;

  /// **'iOS 自动化服务'**
  String get phoneIosServiceTitle;

  /// **'授权后按需启动；任务结束自动停服，系统的「Automation Running」提示随之消失。'**
  String get phoneIosServiceHint;

  /// **'保持本机回环 VPN 已连接，首次使用时允许 30 分钟操控。'**
  String get phoneIosSetupHint;

  /// **'任务完成后回到当前对话，并停止手机操控服务。'**
  String get phoneIosReturnHint;

  /// **'运行器未就绪，请检查本机引擎和开发者环境配置。'**
  String get phoneIosNeedsSetup;

  /// **'无法确认旧引擎是否已经退出，更新已暂停。请重启手机后再试，仍失败可导出诊断。请勿重置环境或卸载应用。'**
  String get phoneRuntimeUpgradeObservationFailed;

  /// **'本机 DSH 随应用更新。查看新版本的更新说明，了解内置引擎的变化。'**
  String get phoneEngineUpdateHint;

  /// **'应用内置版本'**
  String get phoneEngineBundledVersion;

  /// **'截图显示元素编号'**
  String get phoneScreenshotLabelsTitle;

  /// **'关闭后，主屏截图不画蓝框和编号，文字列表仍保留编号。隐私遮挡不变。'**
  String get phoneScreenshotLabelsSummary;

  /// **'尚无自检结果。请点「开始检查」，再保存报告。'**
  String get phoneSelfCheckNoReport;

  /// **'系统拦截了直接启动所需的系统调用（SIGSYS），已切回兼容启动。'**
  String get phoneDirectSyscallFilter;

  /// **'手机操控未连接本机引擎'**
  String get phoneControlBridgeUnavailable;

  /// **'没有读到无障碍控件。能识别文字也不代表页面提供控件。若多个普通页面都这样，可检查手写笔等其他无障碍服务是否影响读屏。'**
  String get phoneScreenNoControlsHint;

  /// **'读屏需要无障碍服务。请在系统设置中打开「DSH 手机操控」。'**
  String get phoneChatAccessibilityNeeded;

  /// **'任务结束后保留的后台屏'**
  String get phoneParkedDisplay;

  /// **'关闭会释放这个后台屏，未保存的内容可能丢失。应用进程不会被强制停止。'**
  String get phoneParkedDisplayCloseHint;

  /// **'先到「辅助功能 → 已下载的应用」点「DSH 手机操控」，确认受限提示后再去应用信息。'**
  String get phoneRestrictedXiaomiTry;

  /// **'打开「权限管理」，点右上角 ⋮，选「允许应用获取权限」。'**
  String get phoneRestrictedXiaomiPermissions;

  /// **'选择常用通讯应用'**
  String get phoneAppRulesMessaging;

  /// **'请先查看系统安全通知，再检查无障碍开关。'**
  String get phoneControlAccessLost;

  /// **'暂时无法确认无障碍状态'**
  String get phoneControlAccessUnknown;

  /// **'屏幕受保护，无法预览。请在手机上查看。'**
  String get phonePreviewProtected;

  /// **'暂时读不到后台屏状态'**
  String get phoneDndStatusUnavailable;

  /// **'熄屏中断了本轮操作。'**
  String get phoneTaskStoppedScreenOff;

  /// **'运行环境变化中断了本轮操作。'**
  String get phoneTaskStoppedEnvironment;

  /// **'暂时读不到操作记录'**
  String get phoneActionLogUnavailable;

  /// **'收到的画面接近全黑，正在等待新画面。'**
  String get phonePreviewBlackFrame;

  /// **'这帧画面过大，已跳过预览。'**
  String get phonePreviewFrameTooLarge;

  /// **'未能获取后台屏画面，请在手机上核对任务进度。'**
  String get phonePreviewCaptureFailed;

  /// **'请检查手机操控确认通知'**
  String get phoneControlCheckNotifications;

  /// **'发送测试触摸时失败。能在后台屏打开应用，不代表能在里面点按。'**
  String get phoneSelfCheckProbeSendFailed;

  /// **'发送测试触摸后，未收到接收确认。请先核对实际操作结果，避免重复点按。'**
  String get phoneSelfCheckProbeNoReceipt;

  /// **'高清预览'**
  String get phonePreviewHd;

  /// **'应用内预览最高 540 × 1200，可能更耗电。画面过大时自动降低清晰度。'**
  String get phonePreviewHdDescription;

  /// **'所选自定义模型暂不可用。请核对本机渠道。改过地址、协议或请求头后，请在本机重新输入 API Key 并保存。'**
  String get phoneOperatorReviewProvider;

  /// **'可粘贴 IP:端口，只取端口'**
  String get phoneAdbPortInputHint;

  /// **'请明确指定后台屏，否则任务可能使用主屏。'**
  String get phoneDndRouting;

  /// **'无障碍连接中断，请检查服务是否仍已连接。'**
  String get phoneTaskStoppedAccessibility;

  /// **'未能确认测试窗口已在临时后台屏打开，本次没有发送测试触摸。'**
  String get phoneSelfCheckProbeStartFailed;

  /// **'这项检查只针对后台屏。要确认主屏能否点按，请单独在主屏测试。'**
  String get phoneSelfCheckProbeScope;

  /// **'跟随主屏'**
  String get phoneViewportDevice;

  /// **'建屏时采样主屏尺寸和密度，大屏按比例缩小。若特权端版本过旧，请更新并重连，或选回竖屏。'**
  String get phoneViewportDeviceHint;

  /// **'主屏比例横屏'**
  String get phoneViewportDeviceLandscape;

  /// **'恢复远程主机时默认跳过本机引擎。打开后也会启动本机引擎。'**
  String get phoneRemoteAutoStartHint;

  /// **'操作光标'**
  String get phoneActionCursor;

  /// **'显示 AI 在主屏上的点按、长按和滑动'**
  String get phoneActionCursorHint;

  /// **'任务完成 · 查看结果'**
  String get phoneTaskResultReady;

  /// **'任务已结束 · 查看结果'**
  String get phoneTaskEndedResult;

  /// **'后台确认与返回'**
  String get phoneBackgroundGuideTitle;

  /// **'让确认卡和任务结果及时出现'**
  String get phoneBackgroundGuideSubtitle;

  /// **'需要确认时会弹出 DSH Go 卡片；卡片不可用则发通知或切回 App。\n\n请在系统设置里允许手机操控通知与弹出提醒。'**
  String get phoneBackgroundGuideBody;

  /// **'建议在系统权限页开启「后台弹出界面」（如有，名称因机型而异），可让任务结束后更顺畅地自动返回。'**
  String get phoneBackgroundOemHint;

  /// **'若任务结束没自动切回，点通知「任务完成 · 查看结果」即可；若系统屏蔽了通知或后台弹出，需手动切回 DSH Go。'**
  String get phoneBackgroundReturnHint;

  /// **'知道了'**
  String get phoneBackgroundGotIt;

  /// **'打开系统设置'**
  String get phoneBackgroundOpenSettings;

  /// **'应用通知已开，请开启「手机操控确认」的弹出提醒'**
  String get phoneBackgroundNotificationBlocked;

  /// **'当前版本暂不支持该特权通道，请更新 DSH Go。'**
  String get phonePrivilegedUpgrade;

  /// **'Sui'**
  String get phonePrivilegedSui;

  /// **'Root'**
  String get phonePrivilegedRoot;

  /// **'走 Sui 模块接口，仅在你主动点击时申请授权。'**
  String get phonePrivilegedSuiDescription;

  /// **'支持 Magisk、KernelSU、APatch；仅在你主动选定后才会首次执行 root 命令。'**
  String get phonePrivilegedRootDescription;

  /// **'申请 root 授权'**
  String get phonePrivilegedRootPrepare;

  /// **'尚未检查'**
  String get phonePrivilegedRootUnchecked;

  /// **'通过 root 授予'**
  String get phonePrivilegedGrantRoot;

  /// **'通过 Sui 授予'**
  String get phonePrivilegedGrantSui;

  /// **'先授权 Sui，再授予权限'**
  String get phonePrivilegedGrantSuiPermission;

  /// **'建议'**
  String get phonePrivilegedSuggested;

  /// **'给 DSH Go root 权限？'**
  String get phonePrivilegedRootRiskTitle;

  /// **'Magisk、KernelSU 或 APatch 将弹出授权。允许后，DSH Go 以 root 运行后台服务。\n\n仅开启「保持 root 通道」时，断开或重启后才自动重新申请。'**
  String get phonePrivilegedRootRiskBody;

  /// **'{mode, select, shizuku{保持 Shizuku 通道} sui{保持 Sui 通道} root{保持 root 通道} adb{保持自连 ADB 通道} other{保持这个通道}}'**
  String phoneKeepTitle(String mode);

  /// **'断开、重开 App 或重启手机后，DSH Go 会自己再向 root 管理器申请；给不给仍由管理器决定。'**
  String get phoneKeepRootDescription;

  /// **'断开、重开 App 或重启手机后，DSH Go 用已有的授权自己连回去，不会替你申请授权。'**
  String get phoneKeepSharedDescription;

  /// **'断开、重开 App 或重启手机后，DSH Go 用已有的配对在 Wi‑Fi 下自己连回去；有「自动恢复无障碍」的权限时，还会试着打开一次无线调试。'**
  String get phoneKeepAdbDescription;

  /// **'正在重新连接'**
  String get phoneKeepRestoring;

  /// **'等通道可用后再连'**
  String get phoneKeepWaiting;

  /// **'等所选服务运行后再连'**
  String get phoneKeepWaitingService;

  /// **'还没有授权；授权后会自己连上'**
  String get phoneKeepWaitingPermission;

  /// **'等连上 Wi‑Fi 后再连'**
  String get phoneKeepWaitingNetwork;

  /// **'还没有配对，请先完成无线调试配对'**
  String get phoneKeepNotPaired;

  /// **'没连上；下次打开 App 或开始操控时再试'**
  String get phoneKeepFailed;

  /// **'手机技能'**
  String get phoneSkillsTitle;

  /// **'导入手机技能'**
  String get phoneSkillImport;

  /// **'选择一个 UTF-8 编码的 .md 文件'**
  String get phoneSkillImportHint;

  /// **'导入预览'**
  String get phoneSkillImportPreview;

  /// **'下方是将保存的内容。导入不会运行手机任务。'**
  String get phoneSkillImportPreviewHint;

  /// **'确认导入'**
  String get phoneSkillImportConfirm;

  /// **'已导入手机技能'**
  String get phoneSkillImportDone;

  /// **'请选择 .md 文件。'**
  String get phoneSkillImportExtension;

  /// **'文件不是有效的 UTF-8 文本。'**
  String get phoneSkillImportEncoding;

  /// **'文件太大，最多 96 KiB。'**
  String get phoneSkillImportFileTooLarge;

  /// **'技能文本太长，最多 32,768 个 UTF-16 代码单元。'**
  String get phoneSkillImportTextTooLong;

  /// **'无法读取文件，请重新选择。'**
  String get phoneSkillImportReadFailed;

  /// **'文件不是有效的手机技能。请检查技能信息和正文格式。'**
  String get phoneSkillImportInvalid;

  /// **'已有同名技能，不会覆盖。请修改文件里的技能名后再导入。'**
  String get phoneSkillImportDuplicate;

  /// **'保存遇到问题。请先查看列表，确认技能是否已导入。'**
  String get phoneSkillImportCheckList;

  /// **'做过的事会在这里变成技能'**
  String get phoneSkillsSummaryNone;

  /// **'已学会 {count} 项'**
  String phoneSkillsSummary(int count);

  /// **'已学会 {count} 项 · {drafts} 份待确认'**
  String phoneSkillsSummaryDrafts(int count, int drafts);

  /// **'从做过的事里学'**
  String get phoneSkillsLearn;

  /// **'手机操控会尝试把可复用的步骤写成草稿，你收下后才会用。'**
  String get phoneSkillsLearnHint;

  /// **'关着时不再起草新技能，已收下的照常用'**
  String get phoneSkillsLearnOffHint;

  /// **'我的技能'**
  String get phoneSkillsTabMine;

  /// **'待确认 {count}'**
  String phoneSkillsTabDrafts(int count);

  /// **'待确认'**
  String get phoneSkillsTabDraftsNone;

  /// **'还没有学会的技能。手机操控完成任务后，可以在「待确认」里查看建议的草稿。'**
  String get phoneSkillsEmpty;

  /// **'本机最近一次跳过起草的记录'**
  String get phoneSkillsRecentSkip;

  /// **'没能确认任务目标。下次可以直接说明要办的事。'**
  String get phoneSkillsSkipGoal;

  /// **'任务未正常结束，或没有最终回复。'**
  String get phoneSkillsSkipOutcome;

  /// **'可用的操作记录不足。最近操作里的条数和可学习的步骤数可能不同。'**
  String get phoneSkillsSkipActions;

  /// **'模型没有给出可用的技能草稿。'**
  String get phoneSkillsSkipModel;

  /// **'这次用了已有技能，没有新建草稿。'**
  String get phoneSkillsSkipExisting;

  /// **'没能沿用这次任务的模型和服务商。'**
  String get phoneSkillsSkipProvider;

  /// **'当时手机操控或技能学习已关闭。'**
  String get phoneSkillsSkipOff;

  /// **'没能生成或保存草稿，可在诊断里查看引擎记录。'**
  String get phoneSkillsSkipFailed;

  /// **'没有要确认的草稿'**
  String get phoneSkillsDraftsEmpty;

  /// **'技能是给 DSH 看的做事说明：下次做同类的事，它会先读一遍再动手。用得越多，它越熟练。'**
  String get phoneSkillsFootnote;

  /// **'常用 · 用了 {uses} 次'**
  String phoneSkillStateActive(int uses);

  /// **'试用中 · 还没用它办成过事'**
  String get phoneSkillStateTrial;

  /// **'已停用'**
  String get phoneSkillStateSuspended;

  /// **'已停用 · 最近不灵'**
  String get phoneSkillStateSuspendedMisses;

  /// **'手动添加'**
  String get phoneSkillSourceWritten;

  /// **'使用这项技能'**
  String get phoneSkillUse;

  /// **'DSH 学会了一个新做法'**
  String get phoneSkillLearnedTitle;

  /// **'DSH 想改进「{name}」'**
  String phoneSkillUpdateTitle(String name);

  /// **'收下'**
  String get phoneSkillAccept;

  /// **'收下这次修改'**
  String get phoneSkillAcceptUpdate;

  /// **'改一改'**
  String get phoneSkillEditDraft;

  /// **'不要'**
  String get phoneSkillDiscard;

  /// **'没有存这份草稿'**
  String get phoneSkillDiscarded;

  /// **'已收下「{name}」，先试用'**
  String phoneSkillAccepted(String name);

  /// **'看那次对话'**
  String get phoneSkillOpenSource;

  /// **'早期存下的'**
  String get phoneSkillLegacyTitle;

  /// **'旧版存下的模板，DSH 不会用它们，可以删掉'**
  String get phoneSkillLegacyHint;

  /// **'删除技能'**
  String get phoneSkillDelete;

  /// **'删除「{name}」？'**
  String phoneSkillDeleteTitle(String name);

  /// **'删了以后 DSH 不再用它做事。'**
  String get phoneSkillDeleteBody;

  /// **'恢复上一版'**
  String get phoneSkillRestore;

  /// **'已恢复上一版'**
  String get phoneSkillRestored;

  /// **'在对话里用'**
  String get phoneSkillUseInChat;

  /// **'已保存'**
  String get phoneSkillSaved;

  /// **'入口'**
  String get phoneSkillSectionEntry;

  /// **'步骤'**
  String get phoneSkillSectionSteps;

  /// **'容易出错的地方'**
  String get phoneSkillSectionPitfalls;

  /// **'怎样算办成'**
  String get phoneSkillSectionSuccess;

  /// **'什么时候停下交给你'**
  String get phoneSkillSectionHandoff;

  /// **'名字'**
  String get phoneSkillFieldName;

  /// **'做什么'**
  String get phoneSkillFieldDescription;

  /// **'什么时候用'**
  String get phoneSkillFieldWhen;

  /// **'具体的人名、号码、内容写成 <参数>，DSH 做事时会按这次的要求填进去。'**
  String get phoneSkillEditHint;

  /// **'最近几次'**
  String get phoneSkillRecent;

  /// **'还没用过'**
  String get phoneSkillRecentNone;

  /// **'办成'**
  String get phoneSkillRecentOk;

  /// **'不灵'**
  String get phoneSkillRecentMiss;

  /// **'不算'**
  String get phoneSkillRecentVoid;

  /// **'、'**
  String get phoneSkillRecentSeparator;

  /// **'这项技能在你改的时候变了，这次修改没有覆盖它。回去重新看看。'**
  String get phoneSkillErrorChanged;

  /// **'有一节是空的或格式不对，每一节都写上内容再存。'**
  String get phoneSkillErrorInvalid;

  /// **'里面有密码、验证码这类内容，去掉再存。'**
  String get phoneSkillErrorSensitive;

  /// **'手机技能暂时用不了，稍后再试。'**
  String get phoneSkillErrorUnavailable;

  /// **'「{name}」用它办成了事，转为常用'**
  String phoneSkillPromoted(String name);

  /// **'「{name}」最近不灵，先停用了'**
  String phoneSkillSuspended(String name);

  /// **'恢复'**
  String get phoneSkillTurnOn;

  /// **'用在 {apps}'**
  String phoneSkillApps(String apps);

  /// **'撤销'**
  String get phoneSkillUndo;

  /// **'技能、学会、熟练、沉淀、存成技能、做法'**
  String get searchKwPhoneSkills;

  /// **'回放脚本'**
  String get phoneSkillScriptTitle;

  /// **'{count} 步'**
  String phoneSkillScriptStepCount(int count);

  /// **'参数'**
  String get phoneSkillScriptParameters;

  /// **'步骤'**
  String get phoneSkillScriptStepsTitle;

  /// **'来自「{label}」输入框'**
  String phoneSkillScriptParamFrom(String label);

  /// **'脚本是从你成功做过的一次任务里学来的。回放时手机按顺序执行，哪一步对不上就停下，交给模型接着做。'**
  String get phoneSkillScriptNote;

  /// **'应用更新过。下次回放偏离时会重新学。'**
  String get phoneSkillScriptRelearn;

  /// **'打开{app}'**
  String phoneSkillStepOpen(String app);

  /// **'点{target}'**
  String phoneSkillStepTap(String target);

  /// **'长按{target}'**
  String phoneSkillStepLongPress(String target);

  /// **'在{target}输入{text}'**
  String phoneSkillStepType(String target, String text);

  /// **'输入{text}'**
  String phoneSkillStepTypeFocused(String text);

  /// **'并提交'**
  String get phoneSkillStepSubmit;

  /// **'向{dir}滑'**
  String phoneSkillStepScroll(String dir);

  /// **'按{key}'**
  String phoneSkillStepKey(String key);

  /// **'等到{condition}'**
  String phoneSkillStepWait(String condition);

  /// **'采集{target}里的内容'**
  String phoneSkillStepCollect(String target);

  /// **'采集{target}里的内容，直到出现{until}'**
  String phoneSkillStepCollectUntil(String target, String until);

  /// **'读一下屏幕'**
  String get phoneSkillStepRead;

  /// **'（有就做）'**
  String get phoneSkillStepOptional;

  /// **'应看到：{condition}'**
  String phoneSkillStepExpect(String condition);

  /// **'出现{target}'**
  String phoneSkillConditionExists(String target);

  /// **'{target}消失'**
  String phoneSkillConditionGone(String target);

  /// **'进入{app}'**
  String phoneSkillConditionApp(String app);

  /// **'界面变化'**
  String get phoneSkillConditionChanged;

  /// **'{target}显示为{text}'**
  String phoneSkillConditionTextEquals(String target, String text);

  /// **'或'**
  String get phoneSkillConditionOr;

  /// **'且'**
  String get phoneSkillConditionAnd;

  /// **'「{text}」'**
  String phoneSkillQuoted(String text);

  /// **'某个控件'**
  String get phoneSkillTargetAny;

  /// **'当前输入框'**
  String get phoneSkillTargetFocused;

  /// **'{container}里的{target}'**
  String phoneSkillTargetWithin(String target, String container);

  /// **'第 {n} 个{target}'**
  String phoneSkillTargetIndex(String target, int n);

  /// **'按钮'**
  String get phoneSkillRoleButton;

  /// **'输入框'**
  String get phoneSkillRoleInput;

  /// **'列表'**
  String get phoneSkillRoleList;

  /// **'标签'**
  String get phoneSkillRoleTab;

  /// **'开关'**
  String get phoneSkillRoleSwitch;

  /// **'勾选框'**
  String get phoneSkillRoleCheckbox;

  /// **'图片'**
  String get phoneSkillRoleImage;

  /// **'链接'**
  String get phoneSkillRoleLink;

  /// **'上'**
  String get phoneSkillDirUp;

  /// **'下'**
  String get phoneSkillDirDown;

  /// **'左'**
  String get phoneSkillDirLeft;

  /// **'右'**
  String get phoneSkillDirRight;

  /// **'返回键'**
  String get phoneSkillKeyBack;

  /// **'主页键'**
  String get phoneSkillKeyHome;

  /// **'回车'**
  String get phoneSkillKeyEnter;

  /// **'（{text}）'**
  String phoneSkillConditionGroup(String text);

  /// **'，最多翻 {pages} 页'**
  String phoneSkillStepPageCap(int pages);

  /// **'在{target}里向{dir}滑'**
  String phoneSkillStepScrollIn(String target, String dir);

  /// **'不再自动回放'**
  String get phoneSkillScriptRemove;

  /// **'不再自动回放这个技能？'**
  String get phoneSkillScriptRemoveTitle;

  /// **'脚本会删掉，技能留着，之后由模型一步步做。想找回，可以在技能详情里点「恢复上一版」。'**
  String get phoneSkillScriptRemoveBody;

  /// **'不再回放'**
  String get phoneSkillScriptRemoveConfirm;

  /// **'已改为由模型一步步做'**
  String get phoneSkillScriptRemoved;

  /// **'参数名'**
  String get phoneSkillScriptRenameTitle;

  /// **'模型回放时用这个名字传值'**
  String get phoneSkillScriptRenameHint;

  /// **'已改名'**
  String get phoneSkillScriptRenamed;

  /// **'这个技能已经没有回放脚本了。'**
  String get phoneSkillScriptGone;

  /// **'选择确认方式'**
  String get phoneModeTitle;

  /// **'随时可在设置里更改'**
  String get phoneModeMessage;

  /// **'关键步骤先问我'**
  String get phoneModeAsk;

  /// **'进新 App、发送、删除、付款前先问'**
  String get phoneModeAskHint;

  /// **'全程自动'**
  String get phoneModeAuto;

  /// **'不再询问，全程免打扰'**
  String get phoneModeAutoHint;

  /// **'这些仍由你来操作'**
  String get phoneModeAutoNoteTitle;

  /// **'系统设置和权限页面、密码和验证码、DSH Go 自身仍由你来操作；银行、支付类 App 默认不碰，可在设置里调整。'**
  String get phoneModeAutoNote;

  /// **'如需让 AI 操作系统设置、密码等，可在 设置 › 手机操控 › 解除限制 中开启。'**
  String get phoneModeAutoUnlockNote;

  /// **'开启全程自动'**
  String get phoneModeConfirmAuto;

  /// **'这些由你来操作'**
  String get phoneYoursTitle;

  /// **'系统设置和权限页面'**
  String get phoneYoursSystem;

  /// **'密码和验证码'**
  String get phoneYoursSecrets;

  /// **'DSH Go 自身'**
  String get phoneYoursOwnApp;

  /// **'应用名单里「不碰」的 App，默认含银行、支付类'**
  String get phoneYoursDenyList;

  /// **'解除限制'**
  String get phoneUnlockTitle;

  /// **'让 AI 去做默认由你来做的事'**
  String get phoneUnlockSubtitle;

  /// **'系统设置'**
  String get phoneUnlockSystem;

  /// **'含权限页、安装器、安全中心、通知栏'**
  String get phoneUnlockSystemHint;

  /// **'密码和验证码'**
  String get phoneUnlockSecrets;

  /// **'填写密码、验证码和支付密码'**
  String get phoneUnlockSecretsHint;

  /// **'DSH Go 自身'**
  String get phoneUnlockOwnApp;

  /// **'只读，不能点按、滚动或输入'**
  String get phoneUnlockOwnAppHint;

  /// **'任务进行中，结束后才能开启'**
  String get phoneUnlockBusy;

  /// **'开启后的后果由你承担。建议只在需要时开启，用完关闭。'**
  String get phoneUnlockFootnote;

  /// **'银行、支付类 App'**
  String get phoneUnlockBanks;

  /// **'在应用名单里调整'**
  String get phoneUnlockBanksHint;

  /// **'均未开启'**
  String get phoneUnlockNone;

  /// **'{count, plural, other{已开启 {count} 项}}'**
  String phoneUnlockCount(int count);

  /// **'已解除限制'**
  String get phoneUnlockedBadge;

  /// **'允许 AI 操作系统设置？'**
  String get phoneUnlockConfirmSystemTitle;

  /// **'允许 AI 填写密码和验证码？'**
  String get phoneUnlockConfirmSecretsTitle;

  /// **'允许 AI 读取 DSH Go 自身？'**
  String get phoneUnlockConfirmOwnAppTitle;

  /// **'开启后，AI 可以'**
  String get phoneUnlockCanTitle;

  /// **'可能出什么事'**
  String get phoneUnlockRiskTitle;

  /// **'免责声明'**
  String get phoneUnlockDisclaimerTitle;

  /// **'打开和更改系统设置，包括权限、无障碍和开发者选项'**
  String get phoneUnlockSystemCan1;

  /// **'在安装器里安装、更新或卸载应用'**
  String get phoneUnlockSystemCan2;

  /// **'在安全中心和通知栏里点按，包括通知上的按钮'**
  String get phoneUnlockSystemCan3;

  /// **'网页、消息或文件里的恶意指令可能诱导 AI 关掉保护、给其他应用授权或安装应用'**
  String get phoneUnlockSystemRisk1;

  /// **'改错的网络、账号或安全设置，需要你自己改回来'**
  String get phoneUnlockSystemRisk2;

  /// **'在密码、验证码和支付密码框里输入'**
  String get phoneUnlockSecretsCan1;

  /// **'用它在对话、短信或通知里看到的验证码完成登录或验证'**
  String get phoneUnlockSecretsCan2;

  /// **'操作记录里只显示 ••••，不记下填写的内容'**
  String get phoneUnlockSecretsCan3;

  /// **'恶意指令可能诱导 AI 把验证码填到别处，让他人登录你的账号'**
  String get phoneUnlockSecretsRisk1;

  /// **'可能完成你并不想要的付款或转账'**
  String get phoneUnlockSecretsRisk2;

  /// **'可打开 DSH Go 的页面，不能点按、滚动或输入'**
  String get phoneUnlockOwnAppCan1;

  /// **'读取 DSH Go 界面上的对话和设置'**
  String get phoneUnlockOwnAppCan2;

  /// **'这些界面里的文字可能夹带误导 AI 的指令'**
  String get phoneUnlockOwnAppRisk1;

  /// **'这些界面上的内容会发给模型'**
  String get phoneUnlockOwnAppRisk2;

  /// **'开启后，AI 可以在无人确认的情况下执行上述操作。'**
  String get phoneUnlockDisclaimer1;

  /// **'AI 可能被网页、消息或文件中的内容误导。'**
  String get phoneUnlockDisclaimer2;

  /// **'由此造成的账号、资金、数据或设备损失由你自行承担，DSH Go 及其开发者不承担责任。'**
  String get phoneUnlockDisclaimer3;

  /// **'建议只在需要时临时开启，用完关闭。'**
  String get phoneUnlockDisclaimer4;

  /// **'不建议在存有支付或银行信息的设备上开启。'**
  String get phoneUnlockDisclaimer5;

  /// **'我了解风险，开启'**
  String get phoneUnlockHold;

  /// **'按住按钮约 1.5 秒'**
  String get phoneUnlockHoldHint;

  /// **'已开启「{name}」'**
  String phoneUnlockOnNotice(String name);

  /// **'已关闭「{name}」'**
  String phoneUnlockOffNotice(String name);

  /// **'解除限制,放开限制,密码,验证码,系统设置,自身,风险,免责'**
  String get searchKwPhoneUnlock;

  /// **'未保存'**
  String get pluginConfigUnsaved;

  /// **'已设置'**
  String get pluginConfigSecretSet;

  /// **'高级'**
  String get pluginConfigAdvanced;

  /// **'搜索设置'**
  String get pluginConfigSearchHint;

  /// **'没有匹配的设置'**
  String get pluginConfigNoMatch;

  /// **'全部恢复默认'**
  String get pluginConfigResetAll;

  /// **'全部恢复默认？'**
  String get pluginConfigResetAllTitle;

  /// **'恢复'**
  String get pluginConfigReset;

  /// **'{count} 项更改'**
  String pluginConfigChanges(int count);

  /// **'保存后重新载入插件'**
  String get pluginConfigAppliesOnReload;

  /// **'正在保存…'**
  String get pluginConfigSaving;

  /// **'正在重新载入…'**
  String get pluginConfigReloading;

  /// **'已生效'**
  String get pluginConfigApplied;

  /// **'没能生效'**
  String get pluginConfigFailed;

  /// **'已恢复原设置'**
  String get pluginConfigRestored;

  /// **'没能生效，原设置也没能恢复'**
  String get pluginConfigStopped;

  /// **'恢复原设置'**
  String get pluginConfigRestore;

  /// **'放弃'**
  String get pluginConfigDiscard;

  /// **'插件没有启动'**
  String get pluginConfigNotStarted;

  /// **'没有可设置的项'**
  String get pluginConfigNone;

  /// **'这项改动无法应用'**
  String get pluginConfigInvalidOperation;

  /// **'插件已不在运行，已刷新'**
  String get pluginConfigGone;

  /// **'连接中断，已重新读取'**
  String get pluginConfigUnknown;

  /// **'暂不支持在这里设置'**
  String get pluginConfigUnsupported;

  /// **'需插件适配后设置'**
  String get pluginConfigSecretUnbound;

  /// **'插件清单读取失败，稍后重试'**
  String get pluginConfigListFailed;

  /// **'插件清单正在更新，请稍后再试'**
  String get pluginConfigListUpdating;

  /// **'由配置文件固定'**
  String get pluginConfigFixed;

  /// **'由配置文件固定，这里只能查看'**
  String get pluginConfigFixedNote;

  /// **'只读'**
  String get pluginConfigReadOnly;

  /// **'{bundle} · {entry}'**
  String pluginConfigEntryTitle(String bundle, String entry);

  /// **'语音识别'**
  String get pluginConfigNameSpeechToText;

  /// **'SenseVoice 识别'**
  String get pluginConfigNameSenseVoice;

  /// **'转写接口'**
  String get pluginConfigNameSpeechApi;

  /// **'翻译服务'**
  String get pluginConfigNameTranslator;

  /// **'会话索引'**
  String get pluginConfigNameSessionIndex;

  /// **'会话搜索工具'**
  String get pluginConfigNameSessionSearchTool;

  /// **'终端服务'**
  String get pluginConfigNameTerminalService;

  /// **'Bash 终端'**
  String get pluginConfigNameTerminalBash;

  /// **'PowerShell 终端'**
  String get pluginConfigNameTerminalPwsh;

  /// **'终端工具'**
  String get pluginConfigNameTerminalTools;

  /// **'工作树管理'**
  String get pluginConfigNameWorktree;

  /// **'工作树工具'**
  String get pluginConfigNameWorktreeTools;

  /// **'工作流引擎'**
  String get pluginConfigNameRalphWorkflow;

  /// **'Ralph 工具'**
  String get pluginConfigNameRalphTools;

  /// **'插件设置'**
  String get pluginConfigShortcut;

  /// **'将打开主机网页版首页，请在插件列表里选择此插件。'**
  String get pluginConfigRelayHint;

  /// **'请填写此项'**
  String get plugInputRequired;

  /// **'此处的值无效'**
  String get plugInputInvalidValue;

  /// **'请输入有效数字'**
  String get plugInputNumber;

  /// **'请输入 {min}–{max} 之间的值'**
  String plugInputBounds(String min, String max);

  /// **'长度需为 {min}–{max} 个字符'**
  String plugInputLength(int min, int max);

  /// **'格式不正确'**
  String get plugInputPattern;

  /// **'请选择有效日期'**
  String get plugInputDate;

  /// **'请选择有效时间'**
  String get plugInputTime;

  /// **'此处不支持这个组件'**
  String get plugInputUnavailable;

  /// **'插件不能使用密码输入框'**
  String get plugInputNoPassword;

  /// **'输入绑定必须是 data 下的字段路径'**
  String get plugInputBadBinding;

  /// **'一个字段只能绑定一个输入组件'**
  String get plugInputDuplicateBinding;

  /// **'只支持内置的格式校验'**
  String get plugInputNamedPattern;

  /// **'表单不能嵌套'**
  String get plugInputNestedForm;

  /// **'表单缺少提交动作'**
  String get plugInputSubmitMissing;

  /// **'内容过多，请缩短后重试'**
  String get plugInputTooLarge;

  /// **'请检查标出的项目'**
  String get plugInputCheckFields;

  /// **'未保存，请重试'**
  String get plugInputFailed;

  /// **'保存'**
  String get plugInputSubmit;

  /// **'选择'**
  String get plugInputChoose;

  /// **'上一页'**
  String get plugInputPrevious;

  /// **'下一页'**
  String get plugInputNext;

  /// **'减少{label}'**
  String plugInputDecrease(String label);

  /// **'增加{label}'**
  String plugInputIncrease(String label);

  /// **'{label}：{value} 分，共 {max} 分'**
  String plugInputRating(String label, int value, int max);

  /// **'公式无效或超出上限'**
  String get plugInputFormula;

  /// **'插件日期'**
  String get plugInputDatePicker;

  /// **'插件时间'**
  String get plugInputTimePicker;

  /// **'插件选项'**
  String get plugInputChoices;

  /// **'该效果需要用户点按'**
  String get plugInputGestureRequired;

  /// **'App 内界面'**
  String get seamsTitle;

  /// **'聊天页浮层'**
  String get seamsOverlay;

  /// **'常驻聊天区域，内存紧张时自动让位'**
  String get seamsOverlayNote;

  /// **'侧栏入口'**
  String get seamsSidebarPage;

  /// **'插件设置页'**
  String get seamsSettingsPage;

  /// **'插件详情扩展'**
  String get seamsDetailPage;

  /// **'在对话中显示网页插件'**
  String get seamsChatPages;

  /// **'关闭后隐藏聊天页和对话详情中的网页入口，插件仍可在其他页面使用'**
  String get seamsChatPagesNote;

  /// **'查看插件页面'**
  String get seamsOpenPluginPages;

  /// **'主机已切换，未执行'**
  String get pluginsOperationHostChanged;

  /// **'重启内核以重载'**
  String get pluginsReloadLocal;

  /// **'会中断正在运行的任务'**
  String get pluginsReloadInterrupts;

  /// **'重载「{name}」？'**
  String pluginsReloadConfirm(String name);

  /// **'将重启本机内核，重新加载插件。正在运行的任务会中断。'**
  String get pluginsReloadExplanation;

  /// **'重启并重载'**
  String get pluginsReloadProceed;

  /// **'已请求重启内核'**
  String get pluginsReloadRequested;

  /// **'主机或插件状态已变化，请重试'**
  String get pluginsReloadChanged;

  /// **'未能重启内核，请查看引擎日志'**
  String get pluginsReloadFailed;

  /// **'文件'**
  String get pluginsFile;

  /// **'对话'**
  String get pluginsChat;

  /// **'图片'**
  String get pluginsImage;

  /// **'默认模型'**
  String get pluginsNamespaceDefaultModel;

  /// **'默认预设'**
  String get pluginsNamespaceDefaultPreset;

  /// **'智能体'**
  String get pluginsNamespaceAgent;

  /// **'子代理'**
  String get pluginsNamespaceSubagent;

  /// **'子代理模型'**
  String get pluginsNamespaceSubagentModels;

  /// **'DeepSeek 模型'**
  String get pluginsNamespaceDeepSeekModel;

  /// **'DeepSeek 账号模型'**
  String get pluginsNamespaceAccountModel;

  /// **'自定义模型服务'**
  String get pluginsNamespaceCustomModels;

  /// **'联网'**
  String get pluginsNamespaceNetwork;

  /// **'联网搜索'**
  String get pluginsNamespaceWebSearch;

  /// **'联网搜索接口'**
  String get pluginsNamespaceSearchApi;

  /// **'命令执行'**
  String get pluginsNamespaceCommands;

  /// **'权限'**
  String get pluginsNamespacePermissions;

  /// **'对话日志'**
  String get pluginsNamespaceChatLog;

  /// **'思考翻译'**
  String get pluginsNamespaceThinkingTranslation;

  /// **'翻译'**
  String get pluginsNamespaceTranslation;

  /// **'语言'**
  String get pluginsNamespaceLanguage;

  /// **'网页版外观'**
  String get pluginsNamespaceWebAppearance;

  /// **'网页版对话'**
  String get pluginsNamespaceWebChat;

  /// **'网页版输入'**
  String get pluginsNamespaceWebInput;

  /// **'网页版设置'**
  String get pluginsNamespaceWebSettings;

  /// **'网页版通用'**
  String get pluginsNamespaceWebGeneral;

  /// **'自动审查'**
  String get pluginsNamespaceAutoReview;

  /// **'智能体团队'**
  String get pluginsNamespaceAgentTeam;

  /// **'语音输入'**
  String get pluginsNamespaceVoiceInput;

  /// **'官方插件'**
  String get pluginsOfficialPlugin;

  /// **'本地安装，无法分享'**
  String get pluginsLocalUnshareable;

  /// **'含预设「{names}」'**
  String pluginsIncludesPresets(String names);

  /// **'含有密钥，无法分享'**
  String get pluginsSecretsUnshareable;

  /// **'{count} 行'**
  String pluginsLineCount(int count);

  /// **'空'**
  String get pluginsEmptyValue;

  /// **'开'**
  String get pluginsOnValue;

  /// **'关'**
  String get pluginsOffValue;

  /// **'这台主机没有这个官方插件'**
  String get pluginsOfficialUnavailable;

  /// **'已启用'**
  String get pluginsEnabled;

  /// **'与分享时的版本不一致'**
  String get pluginsVersionMismatch;

  /// **'当前版本'**
  String get pluginsCurrentVersion;

  /// **'新版本'**
  String get pluginsNewVersion;

  /// **'随「{title}」添加'**
  String pluginsAddedWith(String title);

  /// **'装好插件后应用 · {detail}'**
  String pluginsApplyAfterInstall(String detail);

  /// **'没能读取这台主机的设置'**
  String get pluginsSettingsReadFailed;

  /// **'这台主机没有这项设置'**
  String get pluginsSettingUnavailable;

  /// **'这台主机的设置是只读的'**
  String get pluginsSettingsReadOnly;

  /// **'从本地导入'**
  String get pluginsImportLocal;

  /// **'包名：{name} · 版本：{version}\n\n插件代码将在本机引擎中运行，请只安装可信来源的包。'**
  String pluginsImportLocalConfirm(String name, String version);

  /// **'请选择由 npm pack 生成的 .tgz 插件包。'**
  String get pluginsImportLocalInvalid;

  /// **'插件包过大：压缩包上限 32 MB，解压后上限 128 MB。'**
  String get pluginsImportLocalTooLarge;

  /// **'读写插件包失败，请重新选择文件。'**
  String get pluginsImportLocalReadFailed;

  /// **'只能导入到本机'**
  String get pluginsImportLocalOnly;

  /// **'替换同名技能'**
  String get pluginsReplaceSkill;

  /// **'替换现有内容'**
  String get pluginsReplaceContent;

  /// **'安全模式下不能安装插件'**
  String get pluginsSafeModeInstallBlocked;

  /// **'这台主机不能从这里安装插件'**
  String get pluginsHostInstallBlocked;

  /// **'安装失败'**
  String get pluginsInstallFailed;

  /// **'重启后生效'**
  String get pluginsAfterRestart;

  /// **'已导入文件；手机技能不会随分享生效，要在这台手机上重新学'**
  String get pluginsPhoneSkillNotCarried;

  /// **'设置刚被改过'**
  String get pluginsSettingsChanged;

  /// **'没能写入'**
  String get pluginsWriteFailed;

  /// **'没能连上主机'**
  String get pluginsHostUnreachable;

  /// **'没能写入文件'**
  String get pluginsFileWriteFailed;

  /// **'DSH Go 配置'**
  String get pluginsProfileTitle;

  /// **'GitHub 令牌无效或没有 Gist 权限'**
  String get pluginsGistTokenInvalid;

  /// **'没能创建 Gist（HTTP {status}）'**
  String pluginsGistCreateHttpFailed(int status);

  /// **'没能创建 Gist'**
  String get pluginsGistCreateFailed;

  /// **'连不上 GitHub'**
  String get pluginsGitHubUnreachable;

  /// **'连接 GitHub 超时'**
  String get pluginsGitHubTimeout;

  /// **'找不到这个 Gist'**
  String get pluginsGistNotFound;

  /// **'这个 Gist 里没有可导入的配置'**
  String get pluginsGistNoProfile;

  /// **'没能读取 Gist'**
  String get pluginsGistReadFailed;

  /// **'没能读取插件列表'**
  String get pluginsListReadFailed;

  /// **'正在读取插件…'**
  String get pluginsReadingPlugins;

  /// **'DSH 官方'**
  String get pluginsDshOfficial;

  /// **'官方组件只能开关、不能卸载，对这台主机所有对话生效'**
  String get pluginsOfficialToggleOnly;

  /// **'官方'**
  String get pluginsOfficial;

  /// **'还没装第三方插件'**
  String get pluginsNoThirdParty;

  /// **'插件能给 DSH 加工具、记忆和模型'**
  String get pluginsPluginsDescription;

  /// **'逛逛插件市场'**
  String get pluginsBrowseMarket;

  /// **'正在加载'**
  String get pluginsLoading;

  /// **'插件界面已关闭'**
  String get pluginsIslandClosed;

  /// **'重新打开'**
  String get pluginsReopen;

  /// **'在浏览器打开 {host}？'**
  String pluginsOpenBrowserHost(String host);

  /// **'搜索插件'**
  String get pluginsSearch;

  /// **'正在载入插件目录…'**
  String get pluginsMarketLoading;

  /// **'插件目录没打开'**
  String get pluginsMarketLoadFailed;

  /// **'目录格式有误'**
  String get pluginsMarketInvalid;

  /// **'全部'**
  String get pluginsAll;

  /// **'{count} 个插件 · 来自 {source}'**
  String pluginsMarketCount(int count, String source);

  /// **'隐藏网页版插件'**
  String get pluginsHideWeb;

  /// **'显示 {count} 个网页版插件'**
  String pluginsShowWebCount(int count);

  /// **'这个分类下没有插件'**
  String get pluginsNoCategoryPlugins;

  /// **'没有找到「{query}」'**
  String pluginsNoSearchResults(String query);

  /// **'{title} · 点开查看'**
  String pluginsFailureDetails(String title);

  /// **'推荐'**
  String get pluginsFeatured;

  /// **'已安装「{name}」'**
  String pluginsInstalledNamed(String name);

  /// **'已取消安装'**
  String get pluginsInstallCancelled;

  /// **'「{name}」{reason}'**
  String pluginsInstallFailureNamed(String name, String reason);

  /// **'需要重启引擎'**
  String get pluginsRestartRequired;

  /// **'重启引擎后「{name}」生效，进行中的回复会中断。'**
  String pluginsRestartExplanation(String name);

  /// **'重启引擎'**
  String get pluginsRestartEngine;

  /// **'允许构建脚本？'**
  String get pluginsAllowBuildScripts;

  /// **'下面这些包要在安装时运行脚本：'**
  String get pluginsBuildScriptPackages;

  /// **'脚本将以 DSH 权限在{host}运行，可读写文件和联网。\n\n仅在你信任此插件时允许。'**
  String pluginsBuildScriptWarning(String host);

  /// **'这台设备'**
  String get pluginsThisDevice;

  /// **'允许并重试'**
  String get pluginsAllowRetry;

  /// **'更新「{name}」？'**
  String pluginsUpdateNamed(String name);

  /// **'卸载「{title}」？'**
  String pluginsUninstallNamed(String title);

  /// **'将从{host}移除该插件，数据和设置会保留。'**
  String pluginsUninstallExplanation(String host);

  /// **'这台主机'**
  String get pluginsThisHost;

  /// **'卸载'**
  String get pluginsUninstall;

  /// **'已卸载「{title}」'**
  String pluginsUninstalledNamed(String title);

  /// **'立即重启'**
  String get pluginsRestartNow;

  /// **'没能卸载'**
  String get pluginsUninstallFailed;

  /// **'那台电脑'**
  String get pluginsThatComputer;

  /// **'装好后重启那台电脑上的 DSH，再回来刷新'**
  String get pluginsCommandAfterInstall;

  /// **'出错'**
  String get pluginsError;

  /// **'插件清单'**
  String get pluginsInventoryTitle;

  /// **'全局插件'**
  String get pluginsGlobalPlugins;

  /// **'Agent 预设'**
  String get pluginsAgentPresets;

  /// **'没能读取插件清单'**
  String get pluginsInventoryReadFailed;

  /// **'{count} 个组件'**
  String pluginsComponentCount(int count);

  /// **'{count} 个已启用'**
  String pluginsEnabledCount(int count);

  /// **'{count} 个出错'**
  String pluginsErrorCount(int count);

  /// **'没有插件'**
  String get pluginsNoPlugins;

  /// **'没有匹配的插件'**
  String get pluginsNoMatchingPlugins;

  /// **'这个预设没能加载'**
  String get pluginsPresetLoadFailed;

  /// **'这个预设没有插件'**
  String get pluginsPresetNoPlugins;

  /// **'标准'**
  String get pluginsStandard;

  /// **'精简'**
  String get pluginsMinimal;

  /// **'{name}（默认）'**
  String pluginsDefaultPresetName(String name);

  /// **'系统组件'**
  String get pluginsSystemComponents;

  /// **'{count} 个'**
  String pluginsCount(int count);

  /// **'来源'**
  String get pluginsSource;

  /// **'禁用条件'**
  String get pluginsDisableCondition;

  /// **'由预设提供'**
  String get pluginsProvidedByPreset;

  /// **'插件详情'**
  String get pluginsDetailsTitle;

  /// **'包信息有误：{error}'**
  String pluginsPackageInfoError(String error);

  /// **'安装中'**
  String get pluginsInstalling;

  /// **'获取'**
  String get pluginsGet;

  /// **'正在加载插件，这一步不能取消'**
  String get pluginsLoadingCannotCancel;

  /// **'约需一两分钟，可以先离开'**
  String get pluginsInstallDuration;

  /// **'查看安装日志'**
  String get pluginsViewInstallLogs;

  /// **'查看详情'**
  String get pluginsViewDetails;

  /// **'复制命令'**
  String get pluginsCopyCommand;

  /// **'命令已复制'**
  String get pluginsCommandCopied;

  /// **'插件文件缺失，重新安装可修复'**
  String get pluginsMissingFiles;

  /// **'不是 DSH 插件，无法加载'**
  String get pluginsNotDshPlugin;

  /// **'与当前 DSH 版本不兼容，未加载'**
  String get pluginsIncompatible;

  /// **'需要 DSH {requiredVersion}，当前 {currentVersion}，未加载'**
  String pluginsRequiresDshVersion(String requiredVersion, String currentVersion);

  /// **'加载失败：{reason}'**
  String pluginsLoadFailure(String reason);

  /// **'原因未知'**
  String get pluginsUnknownReason;

  /// **'有问题：{reason}'**
  String pluginsBundleProblem(String reason);

  /// **'刷新失败：{reason}'**
  String pluginsRefreshFailure(String reason);

  /// **'插件'**
  String get pluginsTitle;

  /// **'刷新'**
  String get pluginsRefresh;

  /// **'插件市场'**
  String get pluginsMarketTitle;

  /// **'连上引擎后管理插件'**
  String get pluginsConnectToManage;

  /// **'安全模式下不能安装或卸载插件'**
  String get pluginsSafeModeOperationsBlocked;

  /// **'通过 DSH Remote 连接时，聊天里不显示主机插件的原生按钮和子代理状态。可在主机上打开桌面版查看。'**
  String get pluginsRemoteNativeHint;

  /// **'{host} · 经中转只能开关，安装请在那台电脑上进行'**
  String pluginsRelayToggleOnly(String host);

  /// **'安装到：本机'**
  String get pluginsInstallThisPhone;

  /// **'安装到：{host}'**
  String pluginsInstallHost(String host);

  /// **'引擎运行后显示已装插件，插件市场现在就能逛'**
  String get pluginsOfflineDescription;

  /// **'桌面图标已选择，回到桌面后更新'**
  String get pluginsIconChanged;

  /// **'没能更换，稍后再试'**
  String get pluginsIconChangeFailed;

  /// **'主题'**
  String get pluginsTheme;

  /// **'外观'**
  String get pluginsAppearance;

  /// **'配色'**
  String get pluginsColors;

  /// **'功能图标'**
  String get pluginsFeatureIcons;

  /// **'桌面图标'**
  String get pluginsAppIcon;

  /// **'宠物'**
  String get pluginsPet;

  /// **'自定义'**
  String get pluginsCustomColor;

  /// **'配色：{label}'**
  String pluginsColorLabel(String label);

  /// **'珊瑚'**
  String get pluginsCoral;

  /// **'胭脂'**
  String get pluginsRouge;

  /// **'赭石'**
  String get pluginsOchre;

  /// **'苔绿'**
  String get pluginsMoss;

  /// **'湖蓝'**
  String get pluginsLake;

  /// **'靛紫'**
  String get pluginsIndigo;

  /// **'色相'**
  String get pluginsHue;

  /// **'壁纸'**
  String get pluginsWallpaper;

  /// **'跟随壁纸'**
  String get pluginsFollowWallpaper;

  /// **'允许后台高耗电'**
  String get pluginsAllowHighPower;

  /// **'电池 › 后台耗电管理 › {app}'**
  String pluginsVivoBatteryPath(String app);

  /// **'省电策略：无限制'**
  String get pluginsXiaomiBatterySetting;

  /// **'应用管理 › {app} › 省电策略'**
  String pluginsXiaomiBatteryPath(String app);

  /// **'允许后台活动'**
  String get pluginsHuaweiBatterySetting;

  /// **'电池 › 应用启动管理 › {app}'**
  String pluginsHuaweiBatteryPath(String app);

  /// **'允许后台行为'**
  String get pluginsOppoBatterySetting;

  /// **'电池 › 应用耗电管理 › {app}'**
  String pluginsOppoBatteryPath(String app);

  /// **'电池：不受限制'**
  String get pluginsSamsungBatterySetting;

  /// **'应用程序 › {app} › 电池'**
  String pluginsSamsungBatteryPath(String app);

  /// **'打开「允许后台高耗电」'**
  String get pluginsVivoBatteryStep;

  /// **'应用设置 › 应用管理 › {app} › 省电策略 › 无限制'**
  String pluginsXiaomiBatteryFullPath(String app);

  /// **'同一页打开「自启动」'**
  String get pluginsXiaomiAutostart;

  /// **'关闭「自动管理」，打开「允许后台活动」'**
  String get pluginsHuaweiBatteryStep;

  /// **'打开「允许后台行为」'**
  String get pluginsOppoBatteryStep;

  /// **'选择「不受限制」'**
  String get pluginsSamsungBatteryStep;

  /// **'后台运行'**
  String get pluginsBackgroundTitle;

  /// **'让对话在后台也能跑完'**
  String get pluginsBackgroundDescription;

  /// **'系统'**
  String get pluginsSystem;

  /// **'系统电池优化'**
  String get pluginsSystemBatteryOptimization;

  /// **'已关闭'**
  String get pluginsTurnedOff;

  /// **'未关闭'**
  String get pluginsNotTurnedOff;

  /// **'保持在线'**
  String get pluginsStayOnline;

  /// **'保留「引擎运行中」通知'**
  String get pluginsKeepEngineNotification;

  /// **'在最近任务里锁定 {app}'**
  String pluginsLockInRecents(String app);

  /// **'各品牌'**
  String get pluginsPhoneBrands;

  /// **'其他品牌'**
  String get pluginsOtherBrands;

  /// **'已连接（{host}）'**
  String pluginsConnectedHost(String host);

  /// **'连接失败：{error}'**
  String pluginsConnectionError(String error);

  /// **'正在连接'**
  String get pluginsConnecting;

  /// **'已复制诊断信息'**
  String get pluginsDiagnosticsCopied;

  /// **'诊断'**
  String get pluginsDiagnostics;

  /// **'反馈问题时附上，不含 Key 和令牌'**
  String get pluginsDiagnosticsDescription;

  /// **'运行环境'**
  String get pluginsRuntime;

  /// **'架构'**
  String get pluginsArchitecture;

  /// **'内置版本'**
  String get pluginsBundledVersion;

  /// **'已安装版本'**
  String get pluginsInstalledVersion;

  /// **'错误'**
  String get pluginsErrorLabel;

  /// **'连接'**
  String get pluginsConnection;

  /// **'地址'**
  String get pluginsAddress;

  /// **'客户端'**
  String get pluginsClient;

  /// **'已设置'**
  String get pluginsConfigured;

  /// **'导出'**
  String get pluginsExport;

  /// **'复制诊断信息'**
  String get pluginsCopyDiagnostics;

  /// **'只含版本和连接状态'**
  String get pluginsDiagnosticsContents;

  /// **'部分被系统关闭'**
  String get pluginsNotificationsPartlyBlocked;

  /// **'系统已关闭'**
  String get pluginsNotificationsBlocked;

  /// **'已开启'**
  String get pluginsTurnedOn;

  /// **'通知'**
  String get pluginsNotifications;

  /// **'打不开系统设置，请前往「设置 › 应用 › DSH Go › 通知」开启'**
  String get pluginsNotificationSettingsFailed;

  /// **'系统通知已关闭'**
  String get pluginsSystemNotificationsOff;

  /// **'后台运行时收不到任何提醒'**
  String get pluginsBackgroundNoAlerts;

  /// **'「等你确认」通知已关闭'**
  String get pluginsApprovalNotificationsOff;

  /// **'后台运行时，待确认操作不会提醒'**
  String get pluginsBackgroundNoApprovalAlerts;

  /// **'「一轮结束」通知已关闭'**
  String get pluginsDoneNotificationsOff;

  /// **'后台运行时，任务完成或出错不会提醒'**
  String get pluginsBackgroundNoDoneAlerts;

  /// **'「出错提醒」通知已关闭'**
  String get pluginsFailedNotificationsOff;

  /// **'后台运行时，任务出错不会提醒'**
  String get pluginsBackgroundNoFailedAlerts;

  /// **'发送测试通知'**
  String get pluginsSendTestNotification;

  /// **'验证声音、横幅和锁屏提醒是否正常'**
  String get pluginsSendTestNotificationSubtitle;

  /// **'测试'**
  String get pluginsSendTestAction;

  /// **'测试通知'**
  String get pluginsTestNotificationTitle;

  /// **'通知、声音与横幅已正常工作'**
  String get pluginsTestNotificationBody;

  /// **'DSH 通知测试'**
  String get pluginsTestNotificationPublic;

  /// **'已发送测试通知'**
  String get pluginsTestNotificationSent;

  /// **'系统通知未开启，无法显示测试通知'**
  String get pluginsTestNotificationBlocked;

  /// **'去开启'**
  String get pluginsTurnOn;

  /// **'完成回复或需要你确认时提醒'**
  String get pluginsNotificationsDescription;

  /// **'允许通知'**
  String get pluginsAllowNotifications;

  /// **'系统通知与顶部横幅'**
  String get pluginsNotificationsAndBanners;

  /// **'提醒'**
  String get pluginsAlerts;

  /// **'一轮完成'**
  String get pluginsTurnComplete;

  /// **'附带回复的开头'**
  String get pluginsReplyPreview;

  /// **'出错或被停下'**
  String get pluginsErrorOrStopped;

  /// **'请求失败、引擎重启或被停止'**
  String get pluginsErrorOrStoppedDescription;

  /// **'运行命令、改文件等需要批准'**
  String get pluginsApprovalDescription;

  /// **'向你提问'**
  String get pluginsQuestions;

  /// **'AI 需要你回答'**
  String get pluginsQuestionsDescription;

  /// **'系统设置'**
  String get pluginsSystemSettings;

  /// **'锁屏不显示对话内容'**
  String get pluginsLockScreenPrivacy;

  /// **'声音、横幅与锁屏'**
  String get pluginsSoundBannerLockScreen;

  /// **'横幅不弹时，开启「悬浮通知」'**
  String get pluginsEnableFloatingNotifications;

  /// **'个人偏好'**
  String get pluginsPersonalPreferences;

  /// **'新对话会照这里的要求回答'**
  String get pluginsPreferencesDescription;

  /// **'比如：用中文回答，我主要写 Flutter'**
  String get pluginsPreferencesHint;

  /// **'正在保存'**
  String get pluginsSaving;

  /// **'分享链接'**
  String get pluginsShareLink;

  /// **'安装插件'**
  String get pluginsInstallPlugin;

  /// **'导入配置'**
  String get pluginsImportProfile;

  /// **'导入到'**
  String get pluginsImportTo;

  /// **'安装到'**
  String get pluginsInstallTo;

  /// **'校验'**
  String get pluginsVerification;

  /// **'大小'**
  String get pluginsSize;

  /// **'校验通过'**
  String get pluginsVerified;

  /// **'校验不一致'**
  String get pluginsVerificationMismatch;

  /// **'无法校验'**
  String get pluginsCannotVerify;

  /// **'校验中'**
  String get pluginsVerifying;

  /// **'预设'**
  String get pluginsPresets;

  /// **'技能'**
  String get pluginsSkills;

  /// **'新增'**
  String get pluginsAdded;

  /// **'修改'**
  String get pluginsModified;

  /// **'无需改动'**
  String get pluginsNoChanges;

  /// **'不可用'**
  String get pluginsUnavailable;

  /// **'没能读取这台主机的配置'**
  String get pluginsHostProfileReadFailed;

  /// **'这台主机上已经是这样了'**
  String get pluginsAlreadyMatches;

  /// **'没成功'**
  String get pluginsUnsuccessful;

  /// **'已跳过'**
  String get pluginsSkipped;

  /// **'查看'**
  String get pluginsView;

  /// **'导入'**
  String get pluginsImport;

  /// **'没能读取这台主机的插件'**
  String get pluginsHostPluginsReadFailed;

  /// **'更新到 {version}'**
  String pluginsUpdateTo(String version);

  /// **'导入 {count} 项'**
  String pluginsImportCount(int count);

  /// **'正在导入'**
  String get pluginsImporting;

  /// **'正在安装'**
  String get pluginsInstallingActive;

  /// **'{count} 项没成功'**
  String pluginsImportFailedCount(int count);

  /// **'没能安装'**
  String get pluginsCouldNotInstall;

  /// **'重启引擎后生效'**
  String get pluginsEngineRestartToApply;

  /// **'已导入 {count} 项'**
  String pluginsImportedCount(int count);

  /// **'本地安装的插件无法分享'**
  String get pluginsLocalPluginUnshareable;

  /// **'分享插件'**
  String get pluginsSharePlugin;

  /// **'{count} 个插件'**
  String pluginsPluginCount(int count);

  /// **'{count} 项设置'**
  String pluginsSettingsCount(int count);

  /// **'{count} 个预设'**
  String pluginsPresetCount(int count);

  /// **'{count} 个技能'**
  String pluginsSkillCount(int count);

  /// **'未选择内容'**
  String get pluginsNothingSelected;

  /// **'下一步'**
  String get pluginsNext;

  /// **'没有可以分享的内容'**
  String get pluginsNothingToShare;

  /// **'没能读取配置'**
  String get pluginsProfileReadFailed;

  /// **'分享配置'**
  String get pluginsShareProfile;

  /// **'{count} 个文件'**
  String pluginsFileCount(int count);

  /// **'需要更新 App 才能打开'**
  String get pluginsShareNeedsUpdate;

  /// **'这个分享码无法使用'**
  String get pluginsShareUnusable;

  /// **'这个分享码不完整或已损坏'**
  String get pluginsShareDamaged;

  /// **'没能读取这个文件'**
  String get pluginsShareFileReadFailed;

  /// **'没能打开这个分享码'**
  String get pluginsShareOpenFailed;

  /// **'DSH Go 插件'**
  String get pluginsPluginShareTitle;

  /// **'没能打开分享'**
  String get pluginsShareSheetOpenFailed;

  /// **'没有存储权限，没能保存'**
  String get pluginsSavePermissionDenied;

  /// **'二维码'**
  String get pluginsQrCode;

  /// **'存为文件'**
  String get pluginsSaveAsFile;

  /// **'已生成 Gist 链接'**
  String get pluginsGistLinkReady;

  /// **'内容较多，以文件分享'**
  String get pluginsTooLargeShareFile;

  /// **'生成链接'**
  String get pluginsGenerateLink;

  /// **'GitHub 令牌'**
  String get pluginsGitHubToken;

  /// **'需要 gist 权限'**
  String get pluginsGistPermissionNeeded;

  /// **'用 Gist 生成链接'**
  String get pluginsGenerateGistLink;

  /// **'分享码二维码'**
  String get pluginsShareQrCode;

  /// **'更新会先卸载当前版本，再装 {to}。\n\n若安装失败，插件会被移除，需手动重装。'**
  String pluginsUpdateCurrentWarning(String to);

  /// **'更新会先卸载 {from}，再装 {to}。\n\n若安装失败，插件会被移除，需手动重装。'**
  String pluginsUpdateVersionWarning(String from, String to);

  /// **'已卸载「{title}」，重启引擎后完全移除'**
  String pluginsUninstalledRestartLocal(String title);

  /// **'没能启用'**
  String get pluginsEnableFailed;

  /// **'没能停用'**
  String get pluginsDisableFailed;

  /// **'已启用，重启引擎后生效'**
  String get pluginsEnabledRestartLocal;

  /// **'已停用，重启引擎后生效'**
  String get pluginsDisabledRestartLocal;

  /// **'插件以 DSH 权限运行，不受工作区沙箱限制：可读写文件、执行命令，读取 API Key 与已授权手机存储。\n由第三方提供，DSH 官方未审核。'**
  String get pluginsPermissionLocalThirdParty;

  /// **'插件以 DSH 权限运行，不受工作区沙箱限制：可读写文件、执行命令，读取 API Key 与已授权手机存储。\n请只安装你信任的插件。'**
  String get pluginsPermissionLocalTrusted;

  /// **'已选 {count} 项 · 可生成二维码'**
  String pluginsSelectedQrCount(int count);

  /// **'已选 {count} 项 · 以文件分享'**
  String pluginsSelectedFileCount(int count);

  /// **'、'**
  String get pluginsListSeparator;

  /// **'{action}：{reason}'**
  String pluginsActionFailure(String action, String reason);

  /// **'{title}，{status}'**
  String pluginsInventorySemantics(String title, String status);

  /// **'{shown} 等 {count} 项'**
  String pluginsSettingsChanges(String shown, int count);

  /// **'加载状态'**
  String get pluginsLoadStatus;

  /// **'部分生效'**
  String get pluginsLoadPartial;

  /// **'加载失败'**
  String get pluginsLoadFailed;

  /// **'尚未就绪'**
  String get pluginsLoadNotReady;

  /// **'元数据诊断'**
  String get pluginsLoadMetadata;

  /// **'{running} / {total} 个组件运行中'**
  String pluginsLoadRunningCount(int running, int total);

  /// **'状态未报告'**
  String get pluginsLoadUnreported;

  /// **'主机未返回运行时错误详情，请查看引擎日志。'**
  String get pluginsLoadNoRuntimeDetail;

  /// **'创意工坊作品'**
  String get pluginsWorkshopSection;

  /// **'{count} 件工坊作品'**
  String pluginsWorkshopCount(int count);

  /// **'工坊目录中未找到'**
  String get pluginsWorkshopNotFound;

  /// **'当前无法从工坊安装'**
  String get pluginsWorkshopUnavailable;

  /// **'需要连接可安装插件的主机'**
  String get pluginsWorkshopNeedHostForPlugins;

  /// **'分享桌搭'**
  String get pluginsWorkshopShareTitle;

  /// **'我的桌搭'**
  String get pluginsWorkshopShareDefaultName;

  /// **'合集名称（选填）'**
  String get pluginsWorkshopShareNameHint;

  /// **'像素宠物'**
  String get pluginsWorkshopKindPet;

  /// **'伙伴'**
  String get pluginsWorkshopKindCompanion;

  /// **'主题包'**
  String get pluginsWorkshopKindTheme;

  /// **'没能从工坊安装'**
  String get pluginsWorkshopInstallFailed;

  /// **'连接器与 MCP'**
  String get connectorsTitle;

  /// **'官方连接器的账号，和主机上的 MCP 服务器'**
  String get connectorsEntrySubtitle;

  /// **'飞书、钉钉这些官方连接器，和主机上运行的 MCP 服务器。点开一个连接器登录它的账号。'**
  String get connectorsHint;

  /// **'账号'**
  String get connectorsAccounts;

  /// **'MCP 服务器'**
  String get connectorsServers;

  /// **'还没有连接器或 MCP 服务器'**
  String get connectorsEmpty;

  /// **'在插件里打开飞书、钉钉、Notion 这类官方连接器，或在主机配置里加 MCP 服务器'**
  String get connectorsEmptyHint;

  /// **'没成功，请重试'**
  String get connectorsFailed;

  /// **'更多操作'**
  String get connectorsActions;

  /// **'测试连接'**
  String get connectorsProbe;

  /// **'重启'**
  String get connectorsRestart;

  /// **'已连接'**
  String get connectorsStateConnected;

  /// **'连接中'**
  String get connectorsStateConnecting;

  /// **'需要授权'**
  String get connectorsStateAuthorize;

  /// **'出错了'**
  String get connectorsStateFailed;

  /// **'已停止'**
  String get connectorsStateStopped;

  /// **'已从配置里删除，清理没完成'**
  String get connectorsRemoved;

  /// **'连通了，用了 {ms} 毫秒'**
  String connectorsProbeOk(int ms);

  /// **'没连通'**
  String get connectorsProbeFailed;

  /// **'提供 {count} 个工具'**
  String connectorsTools(int count);

  /// **'工具太多，只列出了一部分'**
  String get connectorsToolsTruncated;

  /// **'已连接 · {count} 个工具'**
  String connectorsStateTools(int count);

  /// **'缺少凭据'**
  String get connectorsStateCredentials;

  /// **'如何重启'**
  String get pluginsRestartHelp;

  /// **'此 DSH 不由本应用托管，应用不会自动重启它。请先保存工作并确认无人使用。\n\n桌面端请完全退出并重新打开。若从终端启动，请在原终端按 Ctrl+C，等进程退出后重新执行原命令（如 dsh web），保留原参数。若由系统服务管理，请在服务管理器中重启对应服务。\n\n主机恢复后再重新连接。'**
  String get pluginsRemoteRestartHelp;

  /// **'待重启'**
  String get pluginsRestartPending;

  /// **'加号面板'**
  String get plugslotsSurfaceComposerTools;

  /// **'对话操作'**
  String get plugslotsSurfaceSessionActions;

  /// **'回合尾注'**
  String get plugslotsSurfaceTurnNote;

  /// **'输入框按钮'**
  String get plugslotsSurfaceComposerActions;

  /// **'消息菜单'**
  String get plugslotsSurfaceMessageActions;

  /// **'状态条'**
  String get plugslotsSurfaceComposerStrip;

  /// **'面板'**
  String get plugslotsSurfacePanel;

  /// **'原生界面'**
  String get plugslotsNativeUi;

  /// **'{count} 项有误'**
  String plugslotsIssueCount(int count);

  /// **'正常'**
  String get plugslotsAllGood;

  /// **'视图 {size}'**
  String plugslotsViewSize(String size);

  /// **'响应 {ms} ms'**
  String plugslotsInvokeMs(int ms);

  /// **'最近视图'**
  String get plugslotsLastView;

  /// **'最近响应'**
  String get plugslotsLastInvoke;

  /// **'问题'**
  String get plugslotsProblems;

  /// **'没有问题'**
  String get plugslotsNoProblems;

  /// **'「{plugin}」要读取输入框'**
  String plugslotsWantsDraft(String plugin);

  /// **'「{plugin}」要读取剪贴板'**
  String plugslotsWantsClipboard(String plugin);

  /// **'「{plugin}」要读取输入框和剪贴板'**
  String plugslotsWantsBoth(String plugin);

  /// **'只在点按它时读取'**
  String get plugslotsWantsWhen;

  /// **'允许'**
  String get plugslotsAllow;

  /// **'「{plugin}」没有响应'**
  String plugslotsNoResponse(String plugin);

  /// **'「{plugin}」出错了'**
  String plugslotsFailed(String plugin);

  /// **'在新对话中执行这条命令？'**
  String get plugslotsNewCommandTitle;

  /// **'新建并执行'**
  String get plugslotsNewCommandRun;

  /// **'先打开一个对话'**
  String get plugslotsNeedsChat;

  /// **'来自「{plugin}」'**
  String plugslotsFromPlugin(String plugin);

  /// **'连不上插件'**
  String get plugslotsPanelOffline;

  /// **'最多 {max} 个，其余不显示'**
  String plugslotsIssueTooMany(int max);

  /// **'超过 {max} 字，已截断'**
  String plugslotsIssueTrimmed(int max);

  /// **'需要 DSH Go {version} 或更新版本'**
  String plugslotsIssueNeedsApp(String version);

  /// **'需要更新 App'**
  String get plugslotsIssueNewerProtocol;

  /// **'不认识的图标，已换成默认图标'**
  String get plugslotsIssueUnknownIcon;

  /// **'不支持的效果「{name}」'**
  String plugslotsIssueUnknownEffect(String name);

  /// **'点按 3 秒后才返回，已忽略'**
  String get plugslotsIssueLate;

  /// **'只支持 https 链接'**
  String get plugslotsIssueHttps;

  /// **'没有「{page}」这个页面'**
  String plugslotsIssueUnknownPage(String page);

  /// **'提示太频繁，已略过'**
  String get plugslotsIssueThrottled;

  /// **'调用失败：{message}'**
  String plugslotsIssueInvoke(String message);

  /// **'数据出错：{message}'**
  String plugslotsIssueStream(String message);

  /// **'缺少必填项'**
  String get plugslotsIssueMissing;

  /// **'id 重复，已略过'**
  String get plugslotsIssueDuplicate;

  /// **'没有可放的位置'**
  String get plugslotsIssueNoPlacement;

  /// **'「{plugin}」要读取这条回复'**
  String plugslotsWantsMessage(String plugin);

  /// **'声明有误，原生部分已停用'**
  String get plugslotsCodeInvalidManifest;

  /// **'格式不对，已略过'**
  String get plugslotsCodeInvalidField;

  /// **'不认识的字段，已忽略'**
  String get plugslotsCodeUnknownField;

  /// **'这个位置还不支持，已忽略'**
  String get plugslotsCodeUnknownSurface;

  /// **'超出数量，多余的不显示'**
  String get plugslotsCodeTooMany;

  /// **'文字太长，已截断'**
  String get plugslotsCodeTooLong;

  /// **'插件还没处理这一项，暂不显示'**
  String get plugslotsCodeNoHandler;

  /// **'注册了清单里没有的项，已忽略'**
  String get plugslotsCodeUndeclared;

  /// **'视图文件读不出'**
  String get plugslotsCodeViewFile;

  /// **'动作格式不对，已略过'**
  String get plugslotsCodeBadEffect;

  /// **'出错 {count} 次'**
  String plugslotsCodeViolation(int count);

  /// **'出错太多，已停用到下次启动'**
  String get plugslotsCodeDegraded;

  /// **'插件没有及时响应'**
  String get plugslotsCodeTimeout;

  /// **'点得太快了'**
  String get plugslotsCodeRateLimited;

  /// **'插件已停用或找不到'**
  String get plugslotsCodeNotFound;

  /// **'插件出错'**
  String get plugslotsCodePluginError;

  /// **'视图有误'**
  String get plugslotsCodeInvalidView;

  /// **'订阅太多'**
  String get plugslotsCodeLimit;

  /// **'其他问题'**
  String get plugslotsCodeOther;

  /// **'不支持的动作，已略过'**
  String get plugslotsCodeUnknownEffect;

  /// **'没完成'**
  String get plugslotsNotDone;

  /// **'进行中'**
  String get plugslotsWorking;

  /// **'点按取消'**
  String get plugslotsTapToCancel;

  /// **'还有两件没做完'**
  String get plugslotsCodeTooManyPending;

  /// **'连接断了'**
  String get plugslotsCodeNoStream;

  /// **'允许「{plugin}」听你开口？'**
  String plugslotsVoiceAsk(String plugin);

  /// **'朗读时你一开口就停。声音只在手机上判断，不保存、不上传'**
  String get plugslotsVoiceWhen;

  /// **'不允许'**
  String get plugslotsVoiceDeny;

  /// **'听你开口'**
  String get plugslotsVoiceSwitch;

  /// **'此设备暂不支持文件选择'**
  String get plugslotsPickerUnavailable;

  /// **'请先完成当前文件选择'**
  String get plugslotsPickerBusy;

  /// **'最多选 {count} 个文件，单个 8 MiB，总计 16 MiB'**
  String plugslotsPickerLimit(int count);

  /// **'文件未能交给插件，请重试'**
  String get plugslotsPickerFailed;

  /// **'网页版界面'**
  String get plugslotsWebPlacesTitle;

  /// **'输入框旁'**
  String get plugslotsPlaceBesideComposer;

  /// **'对话顶栏'**
  String get plugslotsPlaceHeader;

  /// **'消息里'**
  String get plugslotsPlaceMessages;

  /// **'浮层'**
  String get plugslotsPlaceOverlay;

  /// **'侧栏'**
  String get plugslotsPlaceSidebar;

  /// **'右侧栏'**
  String get plugslotsPlaceRightbar;

  /// **'文件预览'**
  String get plugslotsPlaceFiles;

  /// **'设置'**
  String get plugslotsPlaceSettings;

  /// **'插件页'**
  String get plugslotsPlacePlugins;

  /// **'新对话页'**
  String get plugslotsPlaceNewChat;

  /// **'其他位置'**
  String get plugslotsPlaceElsewhere;

  /// **'它的网页界面'**
  String get plugslotsPlaceUnknown;

  /// **'插件'**
  String get plugslotsChatEntry;

  /// **'网页插件 · {names}'**
  String plugslotsChatWebFrom(String names);

  /// **'草稿未替换，已保留当前文字。'**
  String get plugslotsDraftPreserved;

  /// **'插件界面有误'**
  String get plugViewInvalid;

  /// **'暂无数据'**
  String get plugViewEmpty;

  /// **'图片无法显示'**
  String get plugViewImageUnavailable;

  /// **'列表无法显示'**
  String get plugViewUnavailableList;

  /// **'信息无法显示'**
  String get plugViewUnavailableKeyValue;

  /// **'进度无法显示'**
  String get plugViewUnavailableProgress;

  /// **'表格无法显示'**
  String get plugViewUnavailableTable;

  /// **'按钮无法显示'**
  String get plugViewUnavailableActions;

  /// **'来自 {name}'**
  String plugViewFrom(String name);

  /// **'未知 tone {value}，已忽略；可用：good, warn, bad, info, muted'**
  String plugViewUnknownTone(String value);

  /// **'动作 id {value} 不合规，这个元素不可点'**
  String plugViewBadActionId(String value);

  /// **'动作应该是 id 字符串或 {shape}，已忽略'**
  String plugViewBadAction(String shape);

  /// **'动作参数超过 {limit} 字节，已忽略'**
  String plugViewArgsLimit(int limit);

  /// **'未知图标 {value}，画默认图标'**
  String plugViewUnknownIcon(String value);

  /// **'应该是数组，每项是 {shape}'**
  String plugViewExpectedItems(String shape);

  /// **'应该是 {shape}，这项已跳过'**
  String plugViewSkippedItem(String shape);

  /// **'max 应该是大于 0 的数，按 100 算'**
  String get plugViewBadMax;

  /// **'{first} 列，超过上限 {second}'**
  String plugViewColumnLimit(int first, int second);

  /// **'只显示前 {limit} 列'**
  String plugViewFirstColumns(int limit);

  /// **'只显示前 {limit} 行'**
  String plugViewFirstRows(int limit);

  /// **'一张视图只能有一个主按钮，这个按普通按钮画'**
  String get plugViewOnePrimary;

  /// **'图片只收插件资源 asset:<路径>（png、jpg、webp、gif）或 data:image/…'**
  String get plugViewBadImageSource;

  /// **'aspect 应该是 0.25 到 4 之间的数，已忽略'**
  String get plugViewBadAspect;

  /// **'data: 图片超过 {limit} 字节'**
  String plugViewImageTooLarge(int limit);

  /// **'图片无法解码（只收 PNG、JPEG、WebP、GIF）'**
  String get plugViewImageDecode;

  /// **'图片尺寸超过上限：单边 4096、总数 400 万像素'**
  String get plugViewImagePixels;

  /// **'JSON 嵌套超过 {limit} 层'**
  String plugViewTooDeep(int limit);

  /// **'插件内容'**
  String get plugViewV2Content;

  /// **'暂不支持视图版本 {version}，已使用兼容显示'**
  String plugViewVersionFallback(String version);

  /// **'样式无效，支持 {values}'**
  String plugViewStyleInvalid(String values);

  /// **'此样式由 App 保留，已忽略'**
  String get plugViewStyleReserved;

  /// **'此样式仅用于 stack 和 row'**
  String get plugViewStyleContainerOnly;

  /// **'此样式仅用于 text、metric 和 callout'**
  String get plugViewStyleTextOnly;

  /// **'{mode}：{before} 已校正为 {after}，对比度至少 {minimum}:1'**
  String plugViewContrastAdjusted(String mode, String before, String after, String minimum);

  /// **'富文本超出上限，已截断'**
  String get plugViewRichLimit;

  /// **'trend 要 2–{max} 个数字（可以有 null），已忽略'**
  String plugViewBadTrend(int max);

  /// **'第 {index} 张'**
  String plugViewGalleryPicture(int index);

  /// **'PR'**
  String get pullRequestRowTitle;

  /// **'草稿'**
  String get pullRequestDraft;

  /// **'已合并'**
  String get pullRequestMerged;

  /// **'已关闭'**
  String get pullRequestClosed;

  /// **'开着'**
  String get pullRequestOpen;

  /// **'CI {passed}/{total}'**
  String pullRequestChecksShort(int passed, int total);

  /// **'有冲突'**
  String get pullRequestConflicts;

  /// **'要求修改'**
  String get pullRequestChangesRequested;

  /// **'已批准'**
  String get pullRequestApproved;

  /// **'待审'**
  String get pullRequestReviewRequired;

  /// **'登录后可看'**
  String get pullRequestSignInValue;

  /// **'看不到仓库'**
  String get pullRequestNoAccessValue;

  /// **'GitHub 限流'**
  String get pullRequestRateLimitedValue;

  /// **'有检查失败'**
  String get pullRequestCiFailing;

  /// **'检查进行中'**
  String get pullRequestCiRunning;

  /// **'检查全部通过'**
  String get pullRequestCiPassing;

  /// **'有检查被取消'**
  String get pullRequestCiCancelled;

  /// **'检查'**
  String get pullRequestChecks;

  /// **'{count} 项失败'**
  String pullRequestChecksFailed(int count);

  /// **'{count} 项进行中'**
  String pullRequestChecksRunning(int count);

  /// **'{count} 项通过'**
  String pullRequestChecksPassed(int count);

  /// **'{count} 项取消'**
  String pullRequestChecksCancelled(int count);

  /// **'{count} 项跳过'**
  String pullRequestChecksSkipped(int count);

  /// **'这个提交没有检查'**
  String get pullRequestChecksNone;

  /// **'只列出了前 100 项'**
  String get pullRequestChecksTruncated;

  /// **'其余 {count} 项'**
  String pullRequestChecksShowRest(int count);

  /// **'收起'**
  String get pullRequestChecksHideRest;

  /// **'评审'**
  String get pullRequestReview;

  /// **'还没有人评审'**
  String get pullRequestReviewNone;

  /// **'等待评审'**
  String get pullRequestReviewWaiting;

  /// **'能否合并'**
  String get pullRequestMerge;

  /// **'可以合并'**
  String get pullRequestMergeReady;

  /// **'有冲突，要先解决'**
  String get pullRequestMergeConflicts;

  /// **'被分支保护拦着'**
  String get pullRequestMergeBlocked;

  /// **'落后于 {base}'**
  String pullRequestMergeBehind(String base);

  /// **'GitHub 还在计算'**
  String get pullRequestMergeUnknown;

  /// **'在 GitHub 打开'**
  String get pullRequestOpenOnGitHub;

  /// **'没能打开浏览器'**
  String get pullRequestOpenFailed;

  /// **'刷新'**
  String get pullRequestRefresh;

  /// **'暂时连不上 GitHub，下面是上次查到的。'**
  String get pullRequestStale;

  /// **'没登录时 GitHub 对同一网络每小时只给 60 次请求，{time} 后恢复。登录后每小时 5000 次。'**
  String pullRequestRateLimited(String time);

  /// **'{repo} 可能是私有仓库，登录 GitHub 后才能看到它的 PR 和检查。'**
  String pullRequestSignInNeeded(String repo);

  /// **'GitHub 账号 @{login} 看不到 {repo}。组织的仓库可能要先在 GitHub 上批准这个应用，或者换一个有权限的账号。'**
  String pullRequestNoAccess(String login, String repo);

  /// **'登录 GitHub'**
  String get pullRequestSignIn;

  /// **'换个账号'**
  String get pullRequestSwitchAccount;

  /// **'用 GitHub 账号 @{login} 查询'**
  String pullRequestSignedIn(String login);

  /// **'没登录 GitHub：只能看公开仓库，GitHub 对同一网络每小时只给 60 次请求'**
  String get pullRequestAnonymous;

  /// **'退出'**
  String get pullRequestSignOut;

  /// **'登录 GitHub 查看 PR'**
  String get pullRequestSignInTitle;

  /// **'登录后能看私有仓库的 PR 和 CI。GitHub 的 repo 权限也包括写入，App 只用它读 PR、检查和评审；令牌只存在这台设备上，只发给 api.github.com。不用了可以在 GitHub 的「Settings › Applications」里撤销。'**
  String get pullRequestSignInLead;

  /// **'更新中 · 上次结果'**
  String get readListUpdating;

  /// **'离线 · 上次结果'**
  String get readListOffline;

  /// **'未更新 · 上次结果'**
  String get readListFailed;

  /// **'不再提示'**
  String get riskDontShowAgain;

  /// **'不确定？问 AI'**
  String get riskAskAi;

  /// **'始终免确认'**
  String get riskConfirmAlwaysAction;

  /// **'开启完全权限'**
  String get riskFullAccessAction;

  /// **'开启自动审查'**
  String get riskAutoReviewAction;

  /// **'本对话都允许？'**
  String get riskAllowForChatTitle;

  /// **'这个对话之后的命令和改动都直接放行，可在输入框上方随时关闭。'**
  String get riskAllowForChatBody;

  /// **'全部允许'**
  String get riskAllowForChatAction;

  /// **'本房间放行 {name}？'**
  String riskAllowForRoomTitle(String name);

  /// **'这个房间里 {name} 之后的操作将直接放行，可在成员权限里随时改回。'**
  String riskAllowForRoomBody(String name);

  /// **'放行 {name}'**
  String riskAllowForRoomAction(String name);

  /// **'显示在其他应用上层？'**
  String get riskPetOverlayTitle;

  /// **'在系统设置给 DSH Go 开「显示在其他应用上层」，宠物就能跨 App 出现。'**
  String get riskPetOverlayBody;

  /// **'去设置'**
  String get riskPetOverlayAction;

  /// **'问 AI'**
  String get askAiTooltip;

  /// **'使用帮助'**
  String get askAiHelpTitle;

  /// **'不懂的地方，问 AI'**
  String get askAiHelpSubtitle;

  /// **'关于 DSH Go App：{question}'**
  String askAiAboutApp(String question);

  /// **'关于 DSH Go App：{question}\n请按附件里的使用说明回答。'**
  String askAiWithGuide(String question);

  /// **'这台主机没有 DSH Go 使用说明，回答可能不准确'**
  String get askAiNoGuide;

  /// **'DSH Go 能做什么？我该从哪里开始？'**
  String get askAiQuestionOverview;

  /// **'手机操控是怎么工作的？有什么风险？'**
  String get askAiQuestionPhoneControl;

  /// **'手机操控选「始终免确认」会怎样？和「每次都询问」比风险在哪？'**
  String get askAiQuestionPhoneAlways;

  /// **'手机操控的应用名单有什么用？放开银行、支付类 App 有什么风险？'**
  String get askAiQuestionAppRules;

  /// **'「完全权限」打开后会怎样？有什么风险？'**
  String get askAiQuestionFullAccess;

  /// **'「访问手机文件」打开后，AI 能读写哪些文件？怎么关掉？'**
  String get askAiQuestionPhoneFiles;

  /// **'「本对话都允许」会放行哪些操作？怎么关掉？'**
  String get askAiQuestionAllowForChat;

  /// **'插件能做什么？装第三方插件要注意什么？'**
  String get askAiQuestionPlugins;

  /// **'Root 终端'**
  String get rootTerminalTitle;

  /// **'Root 权限已收回'**
  String get rootTerminalRevokedTitle;

  /// **'Root 插件已停用或卸载，或引擎进入了安全模式，所有 Root 进程都已结束。重新启用 Root 插件后再打开。'**
  String get rootTerminalRevokedBody;

  /// **'Root 管理器拒绝了授权'**
  String get rootTerminalDenied;

  /// **'Root 权限'**
  String get rootSettingsTitle;

  /// **'解锁来源'**
  String get rootSettingsProviders;

  /// **'Root 授权'**
  String get rootSettingsAuthorized;

  /// **'已授权'**
  String get rootSettingsAuthorizedYes;

  /// **'未授权'**
  String get rootSettingsAuthorizedNo;

  /// **'已获得 Root 授权'**
  String get rootSettingsAuthorizedDone;

  /// **'运行中的 Root 终端'**
  String get rootSettingsActivePty;

  /// **'插件请求的确认方式'**
  String get rootSettingsPolicy;

  /// **'每次都确认'**
  String get rootPolicyAskEveryTime;

  /// **'只确认写入和命令'**
  String get rootPolicyAskForWrites;

  /// **'15 分钟内免确认'**
  String get rootPolicyTimedSession;

  /// **'Always allow'**
  String get rootPolicyAlwaysAllow;

  /// **'免确认至 {time}，锁屏即结束'**
  String rootPolicyTimedSessionUntil(String time);

  /// **'允许插件发起 Root 请求'**
  String get rootSettingsBridge;

  /// **'关闭后插件发不出任何 Root 请求；打开时每个请求仍按上面的方式确认。'**
  String get rootSettingsBridgeHint;

  /// **'打开 Root 终端'**
  String get rootSettingsOpenTerminal;

  /// **'断开全部 Root 进程'**
  String get rootSettingsRevokeAll;

  /// **'已断开全部 Root 进程'**
  String get rootSettingsRevoked;

  /// **'没有完成（{code}）'**
  String rootSettingsFailed(String code);

  /// **'把 Root 权限交给 DSH Go？'**
  String get rootAuthorizeRiskTitle;

  /// **'Root 管理器会接着请求授权。授权后，已启用的 Root 插件能以 UID 0 读写系统文件、执行命令，每次仍按你设的方式确认。'**
  String get rootAuthorizeRiskBody;

  /// **'允许 Root'**
  String get rootAuthorizeRiskAction;

  /// **'放宽 Root 请求的确认？'**
  String get rootPolicyRiskTitle;

  /// **'插件的部分 Root 操作将不再逐条询问你，误操作可能改坏系统或泄露数据。随时可以改回每次都确认。'**
  String get rootPolicyRiskBody;

  /// **'放宽确认'**
  String get rootPolicyRiskAction;

  /// **'打开 Root 终端？'**
  String get rootTerminalRiskTitle;

  /// **'这是本机的 UID 0 终端，不在沙箱里。输入的每条命令都直接作用于系统，可能让手机无法启动。'**
  String get rootTerminalRiskBody;

  /// **'打开 Root 终端'**
  String get rootTerminalRiskAction;

  /// **'让 AI Shell 用 Root 运行命令？'**
  String get androidShellRootRiskTitle;

  /// **'AI 发起的命令以 UID 0 执行，能改动任何系统文件。请核对命令。选「本轮允许」后，本轮通过 Root 通道执行的后续命令不再询问。'**
  String get androidShellRootRiskBody;

  /// **'使用 Root'**
  String get androidShellRootRiskAction;

  /// **'用 Root 静默安装更新？'**
  String get selfUpdateRootRiskTitle;

  /// **'将以 UID 0 直接安装这个已校验签名的更新，不再弹出系统安装确认。Root 管理器可能会先请求授权。'**
  String get selfUpdateRootRiskBody;

  /// **'用 Root 安装'**
  String get selfUpdateRootRiskAction;

  /// **'Root'**
  String get androidShellRootBackend;

  /// **'Root 插件已停用或卸载。重新启用它，或切回 Shizuku / ADB。'**
  String get androidShellErrorRootPluginRequired;

  /// **'Root 授权已取消'**
  String get androidShellErrorRootCancelled;

  /// **'Root 通道没有启动，看看 Root 管理器是否已授权'**
  String get androidShellErrorRootStartFailed;

  /// **'Root 通道以 UID 0 执行命令。仅在本机启用 Root 插件后可用，屏幕免确认不适用。'**
  String get androidShellRootHint;

  /// **'连接 Root 通道'**
  String get androidShellConnectRoot;

  /// **'Root 插件已启用'**
  String get androidShellRootAvailable;

  /// **'Root'**
  String get selfUpdateRoot;

  /// **'所有方式都受签名和系统安全策略限制，不保证跳过扫描。Root 路线由已启用的 Root 插件提供，失败也不会自动换路线。'**
  String get selfUpdateSecurityNoteRoot;

  /// **'仅以 UID 0 安装校验通过的本应用更新，Root 管理器可能会请求授权。'**
  String get selfUpdateRootHint;

  /// **'无法确认新引擎与现有 Linux 环境兼容，更新已暂停。\n\n请先完整备份，再联系维护者检查环境和迁移方式。请勿直接重置或卸载应用。'**
  String get phoneRuntimeUpgradeBase;

  /// **'运行时更新清单校验失败，更新已暂停，原环境完好。请核对安装包并联系维护者，不要重置环境。'**
  String get phoneRuntimeUpgradeManifest;

  /// **'内置运行环境解压失败。请从官方发布页重新下载安装包并覆盖安装。无需卸载应用或重置环境。'**
  String get phoneRuntimeArchiveExtract;

  /// **'运行时升级中途断了，数据和恢复现场都在。请重新安装试试；还不行就导出诊断联系维护者，别重置或删恢复目录。'**
  String get phoneRuntimeUpgradeInterrupted;

  /// **'检测到系统路径被自定义软链替换，已暂停更新以防出错，原环境完好。请先备份再联系维护者。'**
  String get phoneRuntimeUpgradeSymlink;

  /// **'旧引擎或后台进程还没完全停下，更新未开始。先停掉本机引擎等它清完再试，不用重置环境。'**
  String get phoneRuntimeUpgradeRunning;

  /// **'字段说明'**
  String get schemaDocumentationTitle;

  /// **'概述'**
  String get schemaDocumentationOverview;

  /// **'每一项'**
  String get schemaDocumentationEach;

  /// **'第 {position} 项'**
  String schemaDocumentationPosition(int position);

  /// **'选项 {option}'**
  String schemaDocumentationOption(int option);

  /// **'API Key'**
  String get searchApiKey;

  /// **'连接本机时可用'**
  String get searchNeedsLocal;

  /// **'开启手机操控后可用'**
  String get searchNeedsPhoneControl;

  /// **'原生界面可用'**
  String get searchNeedsNativeUi;

  /// **'当前主机提供时可用'**
  String get searchNeedsEngineField;

  /// **'开启动画时可用'**
  String get searchNeedsAnimations;

  /// **'这个版本没有带创意工坊'**
  String get searchNeedsWorkshop;

  /// **'打开对话时可用'**
  String get searchNeedsChat;

  /// **'外观,配色,颜色,主题色,强调色,图标'**
  String get searchKwTheme;

  /// **'宠物,小鲸,桌宠,悬浮,鲸鱼'**
  String get searchKwPets;

  /// **'省电,流畅,卡顿,发热,轻量,完整'**
  String get searchKwPerformance;

  /// **'语音识别,麦克风,听写,说话,语音,朗读,语音通话,打电话,TTS,声音'**
  String get searchKwVoice;

  /// **'朗读,朗读的声音,TTS,音色,海星,暗潮,声音'**
  String get searchKwVoiceReading;

  /// **'提醒,推送,横幅,消息,铃声'**
  String get searchKwNotifications;

  /// **'偏好,关于我,自我介绍,回答风格,称呼,AGENTS.md'**
  String get searchKwReplyPrefs;

  /// **'分享链接,链接,公开链接,分享'**
  String get searchKwSharedLinks;

  /// **'无障碍,操作手机,自动点击,代操作,点按'**
  String get searchKwPhone;

  /// **'名单,黑名单,白名单,禁止,应用'**
  String get searchKwAppRules;

  /// **'免打扰,Shizuku,Sui,root,ADB,后台操作'**
  String get searchKwDnd;

  /// **'引擎,运行环境,启动,停止,重启,DSH'**
  String get searchKwEngine;

  /// **'低内存,堆大小,内存上限,限制内存,Node'**
  String get searchKwEngineHeapCap;

  /// **'释放内存,清理内存,停止引擎,关闭本机引擎'**
  String get searchKwReleaseEngine;

  /// **'侧栏浏览器,网页,打开网址,内置浏览器'**
  String get searchKwSidebarBrowser;

  /// **'后台保活,保活,后台,电池优化,自启动,被杀,杀后台,省电'**
  String get searchKwBackground;

  /// **'权限一览,授权,悬浮窗,无障碍,后台弹出界面,麦克风,文件访问,通知权限,受限制的设置,补开权限'**
  String get searchKwSystemAccess;

  /// **'日志,排障,诊断包,问题反馈,报错'**
  String get searchKwDiagnostics;

  /// **'模型渠道,渠道,供应商,换模型,OpenRouter,ChatGPT,Claude'**
  String get searchKwModels;

  /// **'引擎设置,高级,参数,子代理,命令执行'**
  String get searchKwEngineParams;

  /// **'子代理设置,递归,并发,子任务'**
  String get searchKwSubagent;

  /// **'循环,并行,工具调用'**
  String get searchKwAgentLoop;

  /// **'命令,超时,输出,终端,Shell'**
  String get searchKwShell;

  /// **'搜索,上网,联网,API Key'**
  String get searchKwWebSearch;

  /// **'通用,网页版设置'**
  String get searchKwGeneral;

  /// **'插件清单,已装插件'**
  String get searchKwPluginInventory;

  /// **'扩展,市场,安装插件,插件市场'**
  String get searchKwPlugins;

  /// **'功能,目录,所有功能'**
  String get searchKwAllFeatures;

  /// **'账号,余额,充值,登录,退出登录,API Key,用量,DeepSeek'**
  String get searchKwAccount;

  /// **'权限,别问我,确认,审批,自动允许,只读,完全权限,自动执行命令'**
  String get searchKwPermission;

  /// **'预设,模式,工作方式'**
  String get searchKwAgentPresets;

  /// **'中文,英文,简体,English'**
  String get searchKwLanguage;

  /// **'别问我,不要确认,自动允许,完全权限,免确认'**
  String get searchKwAutoCommands;

  /// **'存储,文件,相册,下载,手机存储'**
  String get searchKwPhoneFiles;

  /// **'图表,卡片,可视化,选项'**
  String get searchKwVisualReplies;

  /// **'字号,字体,文字大小,大字,字体大小'**
  String get searchKwTextSize;

  /// **'表格,底色,表头,斑马纹,条纹,背景'**
  String get searchKwTableTint;

  /// **'收起,折叠,过程,步骤'**
  String get searchKwFoldTurns;

  /// **'分享,导出配置,分享码,配置'**
  String get searchKwShareConfig;

  /// **'安全模式,恢复正常模式,排障,插件崩溃'**
  String get searchKwSafeMode;

  /// **'版本号,关于'**
  String get searchKwVersion;

  /// **'更新,升级,新版本'**
  String get searchKwUpdate;

  /// **'自动更新,检查更新'**
  String get searchKwUpdateAuto;

  /// **'帮助,教程,问 AI,怎么用,说明'**
  String get searchKwHelp;

  /// **'交流群,QQ 群,论坛,反馈'**
  String get searchKwCommunity;

  /// **'GitHub,星标,点赞'**
  String get searchKwStar;

  /// **'作者,开发者,致谢,GitHub'**
  String get searchKwContributors;

  /// **'许可证,开源,License'**
  String get searchKwLicenses;

  /// **'深色,浅色,暗色,夜间,深色模式,跟随系统,外观'**
  String get searchKwDarkMode;

  /// **'颜色,主题色,强调色,壁纸,取色'**
  String get searchKwAccent;

  /// **'图标风格,磁贴'**
  String get searchKwTileStyle;

  /// **'启动图标,App 图标,图标'**
  String get searchKwAppIcon;

  /// **'宠物大小,宠物尺寸'**
  String get searchKwPetSize;

  /// **'安静,宠物安静'**
  String get searchKwPetQuiet;

  /// **'悬浮窗,桌面宠物,宠物悬浮'**
  String get searchKwPetOutside;

  /// **'宠物显示,显示时机'**
  String get searchKwPetDisplayWhen;

  /// **'变淡,渐隐,透明,一直清晰'**
  String get searchKwPetFade;

  /// **'悬浮伙伴,小屋里的她,像素宠物,Live2D'**
  String get searchKwPetOverlayShows;

  /// **'取景,全身,半身'**
  String get searchKwPetOverlayFraming;

  /// **'工坊,下载宠物,下载伙伴,分享宠物,投稿'**
  String get searchKwWorkshop;

  /// **'模糊,毛玻璃,玻璃'**
  String get searchKwBlur;

  /// **'动画,动效,减少动画'**
  String get searchKwAnimations;

  /// **'灵动,弹性,回弹,光晕,丝滑'**
  String get searchKwFluidMotion;

  /// **'动效细节,渐进模糊,扫光,乱序,工具栏'**
  String get searchKwMotionDetails;

  /// **'通知开关,关闭通知'**
  String get searchKwNotifyEnabled;

  /// **'完成提醒,回复完成'**
  String get searchKwNotifyDone;

  /// **'出错提醒,失败'**
  String get searchKwNotifyFailed;

  /// **'审批提醒,确认提醒'**
  String get searchKwNotifyApproval;

  /// **'提问提醒'**
  String get searchKwNotifyQuestion;

  /// **'灵动岛,实时活动,流体云,超级岛,原子岛,胶囊,状态栏进度,锁屏进度'**
  String get searchKwNotifyLive;

  /// **'声音,横幅,锁屏,系统通知'**
  String get searchKwNotifySystem;

  /// **'别问我,免确认,每次都询问,始终免确认,确认'**
  String get searchKwPhoneConfirm;

  /// **'悬浮条,收起,悬浮球'**
  String get searchKwPhoneAutoCollapse;

  /// **'边缘光,光效,流光,特效,边框'**
  String get searchKwPhoneEdgeGlow;

  /// **'灵动岛,超级岛,流体云,胶囊,实时活动,悬浮条'**
  String get searchKwPhoneSystemIsland;

  /// **'返回,完成后返回'**
  String get searchKwPhoneReturn;

  /// **'后台确认,返回 App'**
  String get searchKwPhoneBackgroundGuide;

  /// **'自动启动,开机启动,自启'**
  String get searchKwAutoStart;

  /// **'安全模式,自动安全模式'**
  String get searchKwAutoSafe;

  /// **'重置,清空,恢复'**
  String get searchKwEngineReset;

  /// **'卸载,删除运行环境,释放空间'**
  String get searchKwEngineUninstall;

  /// **'工作区,索引,救援,对话打不开,对话不见了,恢复对话'**
  String get searchKwWorkspaceRecovery;

  /// **'工作区共享,SAF,文件夹,MT管理器,目录共享,外部访问,workspace'**
  String get searchKwWorkspaceShare;

  /// **'根目录,维护模式,rootfs,修库,libc,SAF,抢修,锁定启动'**
  String get searchKwRootMaintenance;

  /// **'文件管理器,挂载,SAF,Material Files,MT管理器,查看目录'**
  String get searchKwOpenDocumentsUi;

  /// **'添加模型,新渠道,自定义模型,Base URL'**
  String get searchKwAddProvider;

  /// **'递归深度,层数'**
  String get searchKwSubagentDepth;

  /// **'并行,同时调用'**
  String get searchKwParallelCalls;

  /// **'超时,命令超时,时间限制'**
  String get searchKwCommandTimeout;

  /// **'搜索 Key,联网 Key'**
  String get searchKwWebSearchKey;

  /// **'隐私,日志,上传日志,对话日志'**
  String get searchKwChatLogUpload;

  /// **'电脑,扫码,配对,桌面端,局域网'**
  String get searchKwPairComputer;

  /// **'本对话都允许,这个对话,当前权限'**
  String get searchKwPermissionCurrent;

  /// **'默认权限,只读,工作区内修改,完全权限,自动执行命令,别问我'**
  String get searchKwPermissionDefault;

  /// **'搜索设置'**
  String get searchSettingsHint;

  /// **'深色模式'**
  String get searchSuggestDark;

  /// **'后台运行'**
  String get searchSuggestBackground;

  /// **'权限'**
  String get searchSuggestPermission;

  /// **'字号'**
  String get searchSuggestTextSize;

  /// **'常用'**
  String get searchCommon;

  /// **'清空搜索记录'**
  String get searchClearHistory;

  /// **'最近'**
  String get searchRecent;

  /// **'功能'**
  String get searchFeatures;

  /// **'没有找到相关设置'**
  String get searchNoResults;

  /// **'问 AI：「{query}」'**
  String searchAskAi(String query);

  /// **'个性化,偏好,风格,习惯'**
  String get searchKwPersonalization;

  /// **'界面,显示,通用设置'**
  String get searchKwInterface;

  /// **'隐私,数据,日志,分享,统计'**
  String get searchKwPrivacy;

  /// **'关于,版本,更新,许可,dsh-go'**
  String get searchKwAbout;

  /// **'确认方式,手机操控,免确认'**
  String get searchKwPhoneConfirmEntry;

  /// **'插件市场,安装插件,市场,获取插件'**
  String get searchKwPluginsMarket;

  /// **'统计,使用统计,匿名,隐私,数据,改进,遥测,分析'**
  String get searchKwUsageStats;

  /// **'左滑,快捷入口,手势,滑动,目录,自定义目录,快捷,常用入口'**
  String get searchKwQuickPanel;

  /// **'已在精简模式里收起'**
  String get searchNeedsSlimShown;

  /// **'精简,简洁,收起,隐藏,功能太多,臃肿,伙伴,小屋,酒馆,桌宠,宠物,社区,论坛'**
  String get searchKwSlimMode;

  /// **'Agent,Claude,Codex,Antigravity,agy,外部 Agent,登录 Agent,权限模式,跳过权限'**
  String get searchKwAgents;

  /// **'自定义渠道,第三方渠道,第三方中转,中转站,聚合站,API Key,官方登录,OAuth,本地网关,切换渠道'**
  String get searchKwAgentChannels;

  /// **'换机,换手机,新手机,迁移设备'**
  String get searchKwMoveDevice;

  /// **'隐藏分叉,分支对话,回复按钮,更多菜单,fork'**
  String get searchKwHideReplyFork;

  /// **'隐藏重新回答,重新生成,重试,回复按钮,更多菜单'**
  String get searchKwHideReplyRegenerate;

  /// **'安装路线'**
  String get selfUpdateTransport;

  /// **'正常安装（默认）'**
  String get selfUpdateSystem;

  /// **'Shizuku'**
  String get selfUpdateShizuku;

  /// **'本机 ADB'**
  String get selfUpdateAdb;

  /// **'所有方式都受签名和系统安全策略限制，不保证跳过扫描。不支持 root，失败也不会自动换路线。'**
  String get selfUpdateSecurityNote;

  /// **'仅安装校验通过的本应用更新，仍需系统弹窗确认。授权 Shizuku 不等于直接安装，也无需开手机操控。'**
  String get selfUpdateNativeConfirm;

  /// **'申请更新用 Shizuku 授权'**
  String get selfUpdateAuthorize;

  /// **'刷新通道状态'**
  String get selfUpdateRefresh;

  /// **'Shizuku：{status}'**
  String selfUpdateShizukuStatus(String status);

  /// **'已授权'**
  String get selfUpdateReady;

  /// **'请先安装、启动并授权 Shizuku'**
  String get selfUpdatePermissionRequired;

  /// **'仅支持 shell (UID 2000)，不支持 root 或其他身份'**
  String get selfUpdateUnsupportedIdentity;

  /// **'复用本机无线调试配对，点安装才连接，无需开手机操控或 AI Shell。配对码和端口不保存、不记日志。'**
  String get selfUpdateAdbHint;

  /// **'本机 ADB 已配对'**
  String get selfUpdateAdbPaired;

  /// **'本机 ADB 尚未配对'**
  String get selfUpdateAdbNotPaired;

  /// **'正在核实安装结果'**
  String get selfUpdatePendingTitle;

  /// **'系统可能还在安装，不会自动重试或换路线。看一眼系统提示，再点下方核实状态。'**
  String get selfUpdatePendingMessage;

  /// **'安装结果未知'**
  String get selfUpdateUnknownTitle;

  /// **'超时或断开不代表安装失败，不会自动重试或换路线。先核实一下实际安装状态。'**
  String get selfUpdateUnknownMessage;

  /// **'读取实际安装状态'**
  String get selfUpdateReadResult;

  /// **'已核实当前安装版本'**
  String get selfUpdateVerifiedTitle;

  /// **'当前已是 {version}（构建 {code}），原生层核验通过。'**
  String selfUpdateVerifiedVersion(String version, int code);

  /// **'安装未完成'**
  String get selfUpdateFailedTitle;

  /// **'本次安装失败。先看系统提示和错误码，再手动选一条安装路线重试。'**
  String get selfUpdateFailedMessage;

  /// **'错误码：{code}'**
  String selfUpdateErrorCode(String code);

  /// **'结束本次等待'**
  String get selfUpdateEndWaiting;

  /// **'确认系统已经不在安装再点结束。这只是清掉等待记录，不会取消系统安装或自动重试，重装仍需系统确认。'**
  String get selfUpdateEndWaitingNote;

  /// **'永久删除'**
  String get shellDeletePermanently;

  /// **'无法撤销，与归档不同'**
  String get shellDeleteNoUndo;

  /// **'正在检查此主机是否支持永久删除…'**
  String get shellDeleteChecking;

  /// **'这台主机不支持永久删除，可以先用归档。'**
  String get shellDeleteUnsupported;

  /// **'永久删除暂不可用，请重连或更新主机（未自动归档）。'**
  String get shellDeleteUnavailable;

  /// **'永久删除「{title}」？'**
  String shellDeleteChatConfirmation(String title);

  /// **'永久删除 {count} 个对话？'**
  String shellDeleteChatsConfirmation(int count);

  /// **'将永久删除所选对话及其子代理对话，无法撤销。\n\n工作目录、文件、分叉对话、共享附件和云端分享都会保留（云端分享需单独删）。运行中或带定时任务的对话会被拒绝删除。'**
  String get shellDeleteWarning;

  /// **'主机或连接变了，原确认已失效，请取消后重新操作。'**
  String get shellDeleteOwnerChanged;

  /// **'正在删除对话…'**
  String get shellDeletingChats;

  /// **'已永久删除 {count} 个对话'**
  String shellChatsDeleted(int count);

  /// **'已删除 {deleted} 个，失败 {failed} 个'**
  String shellDeletePartial(int deleted, int failed);

  /// **'请先停掉正在跑的任务（含活动任务和定时任务）。'**
  String get shellDeleteRunning;

  /// **'请检查关联的定时任务，并刷新列表。子代理对话只能随主对话一起删除。'**
  String get shellDeleteRelated;

  /// **'别的进程正占着这个对话，先关掉再试。'**
  String get shellDeleteWriterHeld;

  /// **'主机上找不到这个对话了，刷新一下列表吧。'**
  String get shellDeleteNotFound;

  /// **'连接断了，不确定删没删掉。请刷新列表后再看。'**
  String get shellDeleteConnectionLost;

  /// **'这个对话正在归档，先等它完成或撤销后再删。'**
  String get shellDeleteArchivePending;

  /// **'对话列表刚变过，刷新一下重选吧。'**
  String get shellDeleteInventoryChanged;

  /// **'不确定有没有删掉，刷新列表确认一下吧。'**
  String get shellDeleteProtocolError;

  /// **'还没执行删除，核对列表后再试。'**
  String get shellDeleteNotAttempted;

  /// **'主机没确认删没删成，先刷新看看再决定。'**
  String get shellDeleteFailed;

  /// **'主机存储空间不足。请清理空间后刷新对话列表，确认删除结果。'**
  String get shellDeleteStorageFull;

  /// **'主机存储只读或权限不足。请检查写入权限后刷新对话列表，确认删除结果。'**
  String get shellDeleteStorageDenied;

  /// **'同时删除同组的其他版本'**
  String get shellDeleteOtherVersions;

  /// **'请先移除关联的定时任务，再重试删除。'**
  String get shellDeleteSchedule;

  /// **'这是子代理对话，会随主对话一起删除。'**
  String get shellDeleteSubagent;

  /// **'对话树中还有进行中的目标。请先结束目标，再重试删除。'**
  String get shellDeleteGoal;

  /// **'选择外观'**
  String get setupAppearanceTitle;

  /// **'随时可以在设置里更改'**
  String get setupAppearanceMessage;

  /// **'轻量模式'**
  String get setupLightMode;

  /// **'准备运行环境'**
  String get setupCapsulePreparing;

  /// **'运行环境 {percent}%'**
  String setupCapsuleProgress(int percent);

  /// **'正在准备运行环境，已完成 {percent}%'**
  String setupCapsuleProgressSemantics(int percent);

  /// **'运行环境已就绪'**
  String get setupCapsuleReady;

  /// **'安装未完成'**
  String get setupCapsuleFailed;

  /// **'完成后自动进入'**
  String get setupWaitingBody;

  /// **'完成时会通知你'**
  String get setupNotifyWhenDone;

  /// **'就绪后自动打开 DeepSeek 登录'**
  String get setupAwaitSignIn;

  /// **'DeepSeek Key 通常以 sk- 开头，请确认没复制错'**
  String get shellApiKeyPrefixWarning;

  /// **'Key 似乎不完整，确认复制了整串'**
  String get shellApiKeyIncompleteWarning;

  /// **'没能打开浏览器，网址已复制'**
  String get shellBrowserUrlCopied;

  /// **'没能保存，再试一次'**
  String get shellSaveTryAgain;

  /// **'无法访问系统密钥环。请安装并启动支持 Secret Service 的密钥环（如 GNOME Keyring），解锁后重试。'**
  String get shellLinuxKeyringUnavailable;

  /// **'系统密钥环已锁定，请先解锁再试。'**
  String get shellLinuxKeyringLocked;

  /// **'API Key 已更新'**
  String get shellApiKeyUpdated;

  /// **'更换 API Key'**
  String get shellReplaceApiKey;

  /// **'输入 API Key'**
  String get shellEnterApiKey;

  /// **'费用由 DeepSeek 开放平台按量结算'**
  String get shellApiKeyBilling;

  /// **'正在保存'**
  String get shellSaving;

  /// **'保存并继续'**
  String get shellSaveContinue;

  /// **'稍后设置'**
  String get shellSetUpLater;

  /// **'清空'**
  String get shellClearField;

  /// **'显示'**
  String get shellShow;

  /// **'加密保存在本机'**
  String get shellApiKeyEncrypted;

  /// **'获取 API Key'**
  String get shellGetApiKey;

  /// **'连接 DeepSeek'**
  String get shellConnectDeepSeek;

  /// **'登录 DeepSeek 账号即可开始，无需 API Key'**
  String get shellConnectDeepSeekMessage;

  /// **'当前引擎不支持账号登录'**
  String get shellAccountSignInUnsupported;

  /// **'用 DeepSeek 账号登录'**
  String get shellSignInDeepSeek;

  /// **'使用 API Key'**
  String get shellUseApiKey;

  /// **'其他模型渠道'**
  String get shellOtherProviders;

  /// **'第 {step} 步，共 {steps} 步'**
  String shellOnboardingStep(int step, int steps);

  /// **'正在更新运行环境'**
  String get shellRuntimeUpdating;

  /// **'正在准备运行环境'**
  String get shellRuntimePreparing;

  /// **'准备就绪'**
  String get shellRuntimeReady;

  /// **'安装未完成'**
  String get shellRuntimeIncomplete;

  /// **'对话和文件都会保留'**
  String get shellRuntimeFilesKept;

  /// **'首次准备约需一两分钟'**
  String get shellRuntimeFirstSetup;

  /// **'即将继续'**
  String get shellRuntimeContinuing;

  /// **'没能放回保留的内容'**
  String get shellRuntimeRestoreFailed;

  /// **'解压时出错'**
  String get shellRuntimeExtractFailed;

  /// **'安装日志'**
  String get shellInstallLogs;

  /// **'全程在本机完成'**
  String get shellRuntimeLocalOnly;

  /// **'不保留，继续安装'**
  String get shellRuntimeContinueWithoutKept;

  /// **'马上就好'**
  String get shellRuntimeAlmostDone;

  /// **'约 {count} 秒'**
  String shellRuntimeSecondsRemaining(int count);

  /// **'约 {count} 分钟'**
  String shellRuntimeMinutesRemaining(int count);

  /// **'引擎日志'**
  String get shellEngineLogs;

  /// **'把 DeepSeek 智能体\n装进口袋'**
  String get shellWelcomeMessage;

  /// **'开始'**
  String get shellGetStarted;

  /// **'认准官方下载渠道'**
  String get shellOfficialChannelsTitle;

  /// **'建议从下方官方渠道下载 DSH Go。第三方可按 AGPL-3.0 的条件再分发。使用第三方构建时，请核对来源、改动和校验和，警惕冒名网站和隐瞒改动的安装包。'**
  String get shellOfficialChannelsMessage;

  /// **'官方下载渠道'**
  String get shellOfficialDownloadSection;

  /// **'GitHub 仓库'**
  String get shellOfficialGithubRepo;

  /// **'官方网站'**
  String get shellOfficialWebsite;

  /// **'作者本人主页 · {author}'**
  String shellOfficialAuthorSection(String author);

  /// **'我已了解，继续'**
  String get shellOfficialChannelsContinue;

  /// **'使用与隐私说明'**
  String get shellUsagePrivacyNotice;

  /// **'开源许可与使用'**
  String get shellUsageTermsTitle;

  /// **'DSH Go 是基于 DeepSeek Harness 的非官方开源应用（AGPL-3.0）。你所选的模型、远程主机和插件适用各自条款。'**
  String get shellUsageTermsBody;

  /// **'风险提示与免责声明'**
  String get shellUsageDisclaimerTitle;

  /// **'AI 也会出错。运行命令、改文件或操控手机前请核对关键操作，只给必要权限。在法律允许范围内，软件按现状提供，不影响你依法享有的权利。'**
  String get shellUsageDisclaimerBody;

  /// **'隐私说明'**
  String get shellUsagePrivacyTitle;

  /// **'引擎跑在本机不代表模型离线。云模型、远程主机和第三方插件可能由对应服务处理数据；开启读屏等功能后，相关内容也可能发给当前模型。'**
  String get shellUsagePrivacyBody;

  /// **'匿名统计默认开启，不含对话、文件和账号信息，可在「设置 › 隐私与分享」关闭。'**
  String get shellUsagePrivacyStats;

  /// **'关闭匿名统计后，Android 仍会上报基础日活。文字识别与扫码配对使用 Google ML Kit，其 SDK 可能独立向 Google 上报统计，不受本开关控制。'**
  String get shellUsagePrivacyAndroid;

  /// **'搜索对话'**
  String get shellSearchChats;

  /// **'收起对话列表'**
  String get shellCollapseChatList;

  /// **'展开对话列表'**
  String get shellExpandChatList;

  /// **'对话列表'**
  String get shellChatList;

  /// **'对话详情'**
  String get shellChatDetails;

  /// **'收起详情'**
  String get shellCollapseDetails;

  /// **'展开'**
  String get shellExpand;

  /// **'撤销'**
  String get shellUndo;

  /// **'已删除「{name}」'**
  String shellFolderDeleted(String name);

  /// **'已移到「{name}」'**
  String shellMovedToFolder(String name);

  /// **'已移出文件夹'**
  String get shellMovedOutOfFolder;

  /// **'没能取消置顶，稍后再试'**
  String get shellUnpinFailed;

  /// **'没能置顶，稍后再试'**
  String get shellPinFailed;

  /// **'已取消置顶 {count} 个对话'**
  String shellChatsUnpinned(int count);

  /// **'已置顶 {count} 个对话'**
  String shellChatsPinned(int count);

  /// **'没能归档，稍后再试'**
  String get shellArchiveFailed;

  /// **'已停止并归档 {count} 个对话'**
  String shellChatsStoppedArchived(int count);

  /// **'已归档 {count} 个对话'**
  String shellChatsArchived(int count);

  /// **'筛选：{label}'**
  String shellFilterLabel(String label);

  /// **'文件夹'**
  String get shellFolders;

  /// **'没有已完成的对话'**
  String get shellNoCompletedChats;

  /// **'归档后，这条会话将从历史列表移除。Codex 会在主机上保留记录，不会永久删除。'**
  String get shellCodexArchiveConfirm;

  /// **'静音结果通知'**
  String get shellMuteResults;

  /// **'恢复结果通知'**
  String get shellUnmuteResults;

  /// **'只影响本对话完成、出错或停止的提醒。确认和提问照常。'**
  String get shellMuteResultsHint;

  /// **'复制会话 ID'**
  String get shellCopySessionId;

  /// **'只删除所选版本，其他版本仍会显示在对话列表中。'**
  String get shellDeleteSelectedVersions;

  /// **'没有运行中的对话'**
  String get shellNoRunningChats;

  /// **'没有待确认的对话'**
  String get shellNoPendingChats;

  /// **'没有未读对话'**
  String get shellNoUnreadChats;

  /// **'还没有对话'**
  String get shellNoChatsYet;

  /// **'文件夹「{name}」'**
  String shellFolderLabel(String name);

  /// **'文件夹「{name}」，{count} 个对话'**
  String shellFolderChatCount(String name, int count);

  /// **'排序'**
  String get shellSort;

  /// **'最近活动'**
  String get shellRecentActivity;

  /// **'创建时间'**
  String get shellCreatedTime;

  /// **'新建文件夹'**
  String get shellNewFolder;

  /// **'管理文件夹'**
  String get shellManageFolders;

  /// **'多选'**
  String get shellMultiSelect;

  /// **'已有同名文件夹'**
  String get shellFolderNameExists;

  /// **'编辑文件夹'**
  String get shellEditFolder;

  /// **'标记'**
  String get shellFolderMark;

  /// **'颜色 {number}'**
  String shellFolderColor(int number);

  /// **'移到文件夹'**
  String get shellMoveToFolder;

  /// **'移出文件夹'**
  String get shellMoveOutOfFolder;

  /// **'关联工作区'**
  String get shellLinkWorkspace;

  /// **'只自动收纳关联后新出现的对话。每个工作区可关联一个文件夹，已经归类或手动移出的对话不会移动。'**
  String get shellLinkWorkspaceHint;

  /// **'不自动收纳'**
  String get shellLinkWorkspaceOff;

  /// **'删除文件夹'**
  String get shellDeleteFolder;

  /// **'拖动排序'**
  String get shellDragToReorder;

  /// **'选择对话'**
  String get shellSelectChats;

  /// **'已选 {count} 个'**
  String shellSelectedCount(int count);

  /// **'取消全选'**
  String get shellDeselectAll;

  /// **'全选'**
  String get shellSelectAll;

  /// **'取消置顶'**
  String get shellUnpin;

  /// **'归档'**
  String get shellArchive;

  /// **'正在运行'**
  String get shellCurrentlyRunning;

  /// **'未读'**
  String get shellUnread;

  /// **'已置顶'**
  String get shellPinned;

  /// **'引擎未运行'**
  String get shellEngineNotRunning;

  /// **'还没连上「{name}」'**
  String shellHostNotConnected(String name);

  /// **'连接后才能搜索'**
  String get shellSearchAfterConnecting;

  /// **'对话列表加载失败'**
  String get shellChatsLoadFailed;

  /// **'搜索「{name}」上的对话'**
  String shellSearchHostChats(String name);

  /// **'按标题查找，含已归档的对话'**
  String get shellSearchTitlesHint;

  /// **'按标题和内容查找，含已归档的对话'**
  String get shellSearchContentHint;

  /// **'正在加载对话…'**
  String get shellLoadingChatsEllipsis;

  /// **'没有相关对话'**
  String get shellNoMatchingChats;

  /// **'换个关键词，或用空格分开多个词'**
  String get shellSearchDifferentKeywords;

  /// **'已归档'**
  String get shellArchived;

  /// **'已归档的对话需先恢复，才能打开'**
  String get shellRestoreBeforeOpening;

  /// **'恢复并打开'**
  String get shellRestoreAndOpen;

  /// **'没能恢复，稍后再试'**
  String get shellRestoreFailed;

  /// **'正在搜索消息内容…'**
  String get shellSearchingMessages;

  /// **'这台主机仅支持按标题搜索'**
  String get shellHostTitleSearchOnly;

  /// **'内容搜索失败，仅显示标题匹配'**
  String get shellContentSearchFailed;

  /// **'内容匹配仅列出最相关的 20 个对话'**
  String get shellContentSearchLimit;

  /// **'移到其他文件夹'**
  String get shellMoveToOtherFolder;

  /// **'进行中的一轮会停止'**
  String get shellArchiveStopsTurn;

  /// **'没能重命名，稍后再试'**
  String get shellRenameFailed;

  /// **'已停止并归档「{title}」'**
  String shellChatStoppedArchived(String title);

  /// **'已归档「{title}」'**
  String shellChatArchived(String title);

  /// **'重命名对话'**
  String get shellRenameChat;

  /// **'对话标题'**
  String get shellChatTitle;

  /// **'{count} 条未读'**
  String shellUnreadCount(int count);

  /// **'正在加载对话'**
  String get shellLoadingChats;

  /// **'这里还没有对话'**
  String get shellWorkspaceNoChats;

  /// **'新对话会归入这里；旧对话不会自动移入，可在「全部对话」里找到。'**
  String get shellWorkspaceNewChatsHint;

  /// **'新对话会出现在这里'**
  String get shellNewChatsHint;

  /// **'引擎正在启动'**
  String get shellEngineStarting;

  /// **'启动后显示你的对话'**
  String get shellChatsAfterStarting;

  /// **'启动引擎'**
  String get shellStartEngine;

  /// **'在「引擎」中查看状态'**
  String get shellEngineStatusHint;

  /// **'连不上「{name}」'**
  String shellHostUnreachable(String name);

  /// **'正在重新连接「{name}」…'**
  String shellHostReconnecting(String name);

  /// **'立即重试'**
  String get shellRetryNow;

  /// **'正在连接「{name}」…'**
  String shellHostConnecting(String name);

  /// **'连接后显示这台主机上的对话'**
  String get shellHostChatsAfterConnecting;

  /// **'当前主机：{name}，{view}。切换主机'**
  String shellCurrentHostLabel(String name, String view);

  /// **'这个对话已不在了'**
  String get shellChatGone;

  /// **'雾蓝'**
  String get shellAccentMist;

  /// **'黛青'**
  String get shellAccentDaiqing;

  /// **'暮紫'**
  String get shellAccentDusk;

  /// **'松石'**
  String get shellAccentTurquoise;

  /// **'琥珀'**
  String get shellAccentAmber;

  /// **'石墨'**
  String get shellAccentGraphite;

  /// **'回合脚注'**
  String get shellHideTurnFooter;

  /// **'token 数'**
  String get shellHideTokenCount;

  /// **'思考过程'**
  String get shellHideReasoning;

  /// **'活动条'**
  String get shellHideActivityStrip;

  /// **'鲸尾'**
  String get shellHideWhaleTail;

  /// **'待办条'**
  String get shellHideTodoPill;

  /// **'目标条'**
  String get shellHideGoalBar;

  /// **'今天'**
  String get shellToday;

  /// **'本周'**
  String get shellThisWeek;

  /// **'更早'**
  String get shellEarlier;

  /// **'原生'**
  String get shellSeatNative;

  /// **'内嵌网页'**
  String get shellSeatIsland;

  /// **'仅浏览器'**
  String get shellSeatWeb;

  /// **'插件'**
  String get shellPlugins;

  /// **'顶栏按钮'**
  String get shellHeaderActions;

  /// **'全部隐藏'**
  String get shellAllHidden;

  /// **'{count} 个'**
  String shellSettingCount(int count);

  /// **'快捷胶囊'**
  String get shellQuickActions;

  /// **'建议卡片'**
  String get shellSuggestionCards;

  /// **'{count} 张'**
  String shellSuggestionCardCount(int count);

  /// **'抽屉分组'**
  String get shellDrawerGroups;

  /// **'抽屉排序'**
  String get shellDrawerSort;

  /// **'抽屉筛选'**
  String get shellDrawerFilter;

  /// **'待确认'**
  String get shellPending;

  /// **'全部'**
  String get shellAll;

  /// **'疏密'**
  String get shellDensity;

  /// **'紧凑'**
  String get shellCompact;

  /// **'宽松'**
  String get shellSpacious;

  /// **'外观模式'**
  String get shellThemeMode;

  /// **'强调色'**
  String get shellAccentColor;

  /// **'宠物'**
  String get shellPet;

  /// **'已设置'**
  String get shellConfigured;

  /// **'快捷键'**
  String get shellShortcuts;

  /// **'文件超过 64 KiB'**
  String get shellConfigFileTooLarge;

  /// **'顶层必须是对象'**
  String get shellConfigRootNotObject;

  /// **'缺少 version'**
  String get shellConfigVersionMissing;

  /// **'version 必须是整数'**
  String get shellConfigVersionNotInt;

  /// **'version 从 1 开始'**
  String get shellConfigVersionTooLow;

  /// **'需要更新 App 才能使用版本 {version}'**
  String shellConfigVersionTooHigh(int version);

  /// **'应该是对象'**
  String get shellConfigNotObject;

  /// **'应该是数组'**
  String get shellConfigNotArray;

  /// **'应该是字符串'**
  String get shellConfigNotString;

  /// **'应该是 true 或 false'**
  String get shellConfigNotBool;

  /// **'不能为空'**
  String get shellConfigEmpty;

  /// **'未知的键，已忽略'**
  String get shellConfigUnknownKey;

  /// **'重复的键，只认最后一个'**
  String get shellConfigDuplicateKey;

  /// **'重复了，已忽略'**
  String get shellConfigDuplicateItem;

  /// **'缺少 {key}'**
  String shellConfigMissing(String key);

  /// **'超过 {count} 个字，已截断'**
  String shellConfigTruncated(int count);

  /// **'超过 {count} 个字'**
  String shellConfigTooLong(int count);

  /// **'最多 {count} 个，多出的已忽略'**
  String shellConfigTooMany(int count);

  /// **'值'**
  String get shellConfigValueNoun;

  /// **'不支持的{noun}「{value}」'**
  String shellConfigUnsupportedValue(String noun, String value);

  /// **'应该是按钮 id 或对象'**
  String get shellConfigHeaderItem;

  /// **'id 只能用字母、数字和 -，以小写字母开头'**
  String get shellConfigHeaderId;

  /// **'id 重复'**
  String get shellConfigIdTaken;

  /// **'命令名不带 /，已去掉'**
  String get shellConfigCommandSlash;

  /// **'命令名只能用字母、数字和 : . _ -'**
  String get shellConfigCommandName;

  /// **'不能换行'**
  String get shellConfigNoNewline;

  /// **'只支持 https 链接'**
  String get shellConfigHttpsOnly;

  /// **'链接格式不对'**
  String get shellConfigBadUrl;

  /// **'颜色要写成 #RRGGBB'**
  String get shellConfigAccentFormat;

  /// **'和 accentPreset 二选一，已用 accentPreset'**
  String get shellConfigAccentBoth;

  /// **'id 只能用小写字母、数字和 -'**
  String get shellConfigPetId;

  /// **'写法不对，例如 ctrl+k'**
  String get shellConfigKeysFormat;

  /// **'不能用系统键'**
  String get shellConfigSystemKey;

  /// **'要带 ctrl 或 alt'**
  String get shellConfigNeedModifier;

  /// **'被系统或输入法占用'**
  String get shellConfigReservedKey;

  /// **'和 {pointer} 重复'**
  String shellConfigDuplicateShortcut(String pointer);

  /// **'slot 名格式不对'**
  String get shellConfigSlotName;

  /// **'当前 DSH 没有这个 slot，先保留'**
  String get shellConfigUnknownSlot;

  /// **'这个位置不放插件'**
  String get shellConfigUnseatableSlot;

  /// **'包名格式不对'**
  String get shellConfigPackageName;

  /// **'动作'**
  String get shellConfigActionNoun;

  /// **'页面'**
  String get shellConfigPageNoun;

  /// **'按钮'**
  String get shellConfigButtonNoun;

  /// **'图标'**
  String get shellConfigIconNoun;

  /// **'不是文本文件'**
  String get shellConfigNotTextFile;

  /// **'第 {line} 行第 {column} 列：{reason}'**
  String shellJsonPosition(int line, int column, String reason);

  /// **'文件是空的'**
  String get shellJsonEmptyFile;

  /// **'后面还有多余的内容'**
  String get shellJsonExtraContent;

  /// **'文件不完整'**
  String get shellJsonIncompleteFile;

  /// **'不支持注释'**
  String get shellJsonCommentsUnsupported;

  /// **'字符串要用双引号'**
  String get shellJsonDoubleQuotes;

  /// **'这里缺少一个值'**
  String get shellJsonMissingValue;

  /// **'无法识别的内容「{value}」'**
  String shellJsonUnknownContent(String value);

  /// **'嵌套太深'**
  String get shellJsonTooDeep;

  /// **'多余的逗号'**
  String get shellJsonExtraComma;

  /// **'键要用双引号括起来'**
  String get shellJsonQuotedKey;

  /// **'这里应该是一个键'**
  String get shellJsonExpectedKey;

  /// **'键后面缺少冒号'**
  String get shellJsonMissingColon;

  /// **'这里缺少逗号'**
  String get shellJsonMissingComma;

  /// **'这里不应该出现「{value}」'**
  String shellJsonUnexpectedContent(String value);

  /// **'字符串没有结束'**
  String get shellJsonUnterminatedString;

  /// **'字符串里的转义不对'**
  String get shellJsonBadEscape;

  /// **'字符串里不能直接换行'**
  String get shellJsonStringNewline;

  /// **'字符串里有控制字符'**
  String get shellJsonControlCharacter;

  /// **'数字格式不对'**
  String get shellJsonBadNumber;

  /// **'请在这台主机上安装 DSH Go 的界面技能 {skill}：'**
  String shellSkillInstallPrompt(String skill);

  /// **'1. 目标目录是 `\$DSH_HOME/skills/{skill}/`（没有设置 DSH_HOME 时是 `~/.dsh/skills/{skill}/`），不存在就先建。'**
  String shellSkillInstallDirectory(String skill);

  /// **'2. 把下面每个文件按给出的相对路径原样写进去，内容一个字都不要改。'**
  String get shellSkillInstallFiles;

  /// **'4. 告诉我装好了。'**
  String get shellSkillInstallConfirm;

  /// **'文件 `{path}`：'**
  String shellSkillInstallFile(String path);

  /// **'来自 ui.json'**
  String get shellFromUiJson;

  /// **'查看来源'**
  String get shellViewSource;

  /// **'位置'**
  String get shellSourcePosition;

  /// **'恢复默认'**
  String get shellRestoreDefaults;

  /// **'没有生效'**
  String get shellConfigNotApplied;

  /// **'{count} 处没生效'**
  String shellConfigDroppedCount(int count);

  /// **'已应用 {count} 项'**
  String shellConfigAppliedCount(int count);

  /// **'界面配置'**
  String get shellInterfaceConfig;

  /// **'未安装技能'**
  String get shellSkillNotInstalled;

  /// **'安装界面技能'**
  String get shellInstallInterfaceSkill;

  /// **'装好后，直接发话就能让 AI 帮你改界面'**
  String get shellInstallInterfaceSkillMessage;

  /// **'没有 ui.json'**
  String get shellNoUiJson;

  /// **'未生效，沿用上次配置'**
  String get shellConfigUsingPrevious;

  /// **'没生效'**
  String get shellConfigDroppedHeading;

  /// **'提示'**
  String get shellConfigNotesHeading;

  /// **'已应用'**
  String get shellConfigAppliedHeading;

  /// **'不支持的{noun}「{value}」，可选：{options}'**
  String shellConfigValueOptions(String noun, String value, String options);

  /// **'、'**
  String get shellListSeparator;

  /// **'3. 写完运行 {command}，能运行就说明装好了（提示还没有 ui.json 是正常的）。'**
  String shellSkillInstallCheck(String command);

  /// **'，'**
  String get shellSemanticsSeparator;

  /// **'已归档 {count} 个对话，{failed} 个没能归档'**
  String shellChatsArchivedPartial(int count, int failed);

  /// **'信息'**
  String get shellPanelOverview;

  /// **'工作区'**
  String get shellPanelWorkspace;

  /// **'模型'**
  String get shellPanelModel;

  /// **'主机'**
  String get shellPanelHost;

  /// **'打开完整页面'**
  String get shellPanelOpenFull;

  /// **'这段对话还没有插件面板'**
  String get shellPanelNoPlugins;

  /// **'已用 {tokens} tokens'**
  String shellPanelTokensUsed(String tokens);

  /// **'还有 {count} 个'**
  String shellPanelMore(int count);

  /// **'还有 {count} 项待办'**
  String shellPanelTodosLeft(int count);

  /// **'快捷入口'**
  String get shellQuickPanel;

  /// **'在「{path}」里调整'**
  String shellQuickPanelHint(String path);

  /// **'重启后恢复'**
  String get autoResumeTitle;

  /// **'主机重启过，{count} 个会话停在了半路'**
  String autoResumeWaiting(int count);

  /// **'接着做的话，DSH 会从断开的地方继续'**
  String get autoResumeWaitingBody;

  /// **'正在恢复 {count} 个会话'**
  String autoResumeMoving(int count);

  /// **'恢复好了会在这里告诉你'**
  String get autoResumeMovingBody;

  /// **'重启后的恢复完成了'**
  String get autoResumeSettled;

  /// **'{resumed} 个接着做了，{failed} 个没能恢复'**
  String autoResumeSettledBody(int resumed, int failed);

  /// **'全部接着做'**
  String get autoResumeAll;

  /// **'看看'**
  String get autoResumeDetails;

  /// **'知道了'**
  String get autoResumeClear;

  /// **'没发出去，请再试一次'**
  String get autoResumeFailed;

  /// **'现在没有要恢复的会话'**
  String get autoResumeNothing;

  /// **'主机重启时这些会话正在进行。选好要接着做的，一次最多 {limit} 个，没选的就放下。'**
  String autoResumeSheetHint(int limit);

  /// **'这次重启后各个会话的恢复情况。'**
  String get autoResumeSheetSettled;

  /// **'等你选'**
  String get autoResumeGroupWaiting;

  /// **'这次'**
  String get autoResumeGroupNow;

  /// **'之前'**
  String get autoResumeGroupEarlier;

  /// **'都不用了'**
  String get autoResumeLetGo;

  /// **'接着做 {count} 个'**
  String autoResumeChosen(int count);

  /// **'排队中'**
  String get autoResumeQueued;

  /// **'正在恢复'**
  String get autoResumeResuming;

  /// **'已接着做'**
  String get autoResumeResumed;

  /// **'已恢复，最后一点输出可能没保存下来'**
  String get autoResumeUnflushed;

  /// **'没能恢复'**
  String get autoResumeFailedItem;

  /// **'未命名会话'**
  String get autoResumeUntitled;

  /// **'接收分享时选择对话'**
  String get shellChooseShareChat;

  /// **'在原生界面接收文件或文字时，选择加入新对话或已有对话的草稿。'**
  String get shellChooseShareChatHint;

  /// **'将分享内容加入哪个对话？'**
  String get shellChooseShareChatTitle;

  /// **'显示对话时间'**
  String get shellDrawerShowTimes;

  /// **'折叠同组对话版本'**
  String get shellDrawerGroupVersions;

  /// **'上移置顶对话'**
  String get shellMovePinUp;

  /// **'下移置顶对话'**
  String get shellMovePinDown;

  /// **'仅在本机隐藏'**
  String get shellAgentHideHere;

  /// **'本机已隐藏'**
  String get shellAgentHiddenHere;

  /// **'恢复显示'**
  String get shellAgentUnhide;

  /// **'将从主机上的 Claude 历史中删除这条对话和它的子代理记录。使用同一主机的设备都会受到影响，无法在这里撤销。'**
  String get shellAgentDeleteConfirm;

  /// **'按标题前缀收纳'**
  String get shellTitlePrefix;

  /// **'标题以此开头的未分组对话会自动移到这里。留空停用，已收纳的对话会保留。'**
  String get shellTitlePrefixHint;

  /// **'仅原文'**
  String get shellSelectionOriginal;

  /// **'请将下面的选文翻译成中文。'**
  String get shellSelectionTranslatePrompt;

  /// **'请搜索与下面选文相关的资料，并附上来源。'**
  String get shellSelectionSearchPrompt;

  /// **'主机仍在使用这条对话。结束会话后再管理历史记录。'**
  String get shellAgentInUseHint;

  /// **'先切换到其他对话，再管理这条历史记录。'**
  String get shellAgentCurrentHint;

  /// **'主机未提供归档或删除功能。在本机隐藏会保留主机上的记录。'**
  String get shellAgentLocalOnlyHint;

  /// **'Skydive'**
  String get skydiveTitle;

  /// **'登录 ChatGPT'**
  String get skydiveSignIn;

  /// **'需要支持 Skydive 的订阅，登录凭据加密保存在本机'**
  String get skydiveLoginHint;

  /// **'等待浏览器授权'**
  String get skydiveLoginWaiting;

  /// **'ChatGPT 登录成功'**
  String get skydiveLoginOk;

  /// **'登录失败'**
  String get skydiveLoginFailed;

  /// **'已退出 ChatGPT 账号'**
  String get skydiveLoggedOut;

  /// **'ChatGPT 账号'**
  String get skydiveAccount;

  /// **'账号 {id}'**
  String skydiveAccountId(String id);

  /// **'授权到 {date}'**
  String skydiveExpires(String date);

  /// **'即将过期'**
  String get skydiveExpiring;

  /// **'免费套餐可能用不了 Skydive'**
  String get skydiveFree;

  /// **'用浏览器重新登录'**
  String get skydiveLoginAgain;

  /// **'粘贴回调链接'**
  String get skydivePasteCallback;

  /// **'浏览器没有自动跳回时用'**
  String get skydivePasteCallbackHint;

  /// **'复制授权链接'**
  String get skydiveCopyAuth;

  /// **'换一个浏览器登录'**
  String get skydiveCopyAuthHint;

  /// **'已复制授权链接'**
  String get skydiveCopySuccess;

  /// **'登录后，复制浏览器地址栏里 localhost:1455 开头的链接'**
  String get skydivePasteHelp;

  /// **'粘贴'**
  String get skydivePaste;

  /// **'请先粘贴回调链接'**
  String get skydivePasteEmpty;

  /// **'完成登录'**
  String get skydiveLoginFinish;

  /// **'操控方式'**
  String get skydivePickScreen;

  /// **'后台屏'**
  String get skydiveBackground;

  /// **'主屏'**
  String get skydivePrivileged;

  /// **'主屏 · 无障碍'**
  String get skydiveAccessibility;

  /// **'在另一块屏幕上操作，你照常用手机'**
  String get skydiveBackgroundHint;

  /// **'操作你眼前的屏幕'**
  String get skydiveMainHint;

  /// **'也是眼前的屏幕，不用 Shizuku'**
  String get skydiveAccessHint;

  /// **'先连接 Shizuku、无线 ADB 或 Root'**
  String get skydiveNeedsChannel;

  /// **'先开启无障碍服务'**
  String get skydiveNeedsAccess;

  /// **'去连接'**
  String get skydiveConnect;

  /// **'去开启'**
  String get skydiveEnable;

  /// **'去设置'**
  String get skydiveOpenSettings;

  /// **'想让 Skydive 帮你做什么？'**
  String get skydiveTaskHint;

  /// **'写下任务，或留空后直接说话'**
  String get skydiveVoiceHintText;

  /// **'打开设置查看电池'**
  String get skydivePromptBattery;

  /// **'浏览器'**
  String get skydiveBrowser;

  /// **'返回桌面并打开浏览器'**
  String get skydivePromptBrowser;

  /// **'系统版本'**
  String get skydiveVersion;

  /// **'打开设置查看系统版本'**
  String get skydivePromptVersion;

  /// **'实时语音'**
  String get skydiveVoice;

  /// **'麦克风权限被拒绝了'**
  String get skydiveMicBlocked;

  /// **'未授予麦克风权限'**
  String get skydiveMicDenied;

  /// **'开始'**
  String get skydiveStart;

  /// **'开始后，所选屏幕将共享给 {service}'**
  String skydiveSubtitle(String service);

  /// **'开始后，屏幕和麦克风声音将共享给 {service}'**
  String skydiveVoiceSubtitle(String service);

  /// **'正在与 {service} 共享所选屏幕'**
  String skydiveSharing(String service);

  /// **'正在与 {service} 共享屏幕和麦克风声音'**
  String skydiveVoiceSharing(String service);

  /// **'连接中'**
  String get skydiveConnecting;

  /// **'重连中'**
  String get skydiveReconnecting;

  /// **'等你确认'**
  String get skydiveApproval;

  /// **'安全暂停'**
  String get skydivePaused;

  /// **'麦克风'**
  String get skydiveMic;

  /// **'外放'**
  String get skydiveSpeaker;

  /// **'直接说出你想做的事'**
  String get skydiveListening;

  /// **'打断播报'**
  String get skydiveInterrupt;

  /// **'清除标注 {count}'**
  String skydiveClearDrawings(int count);

  /// **'追加指令…'**
  String get skydiveFollowUp;

  /// **'输入指令以恢复操作…'**
  String get skydiveResume;

  /// **'连接后即可发送…'**
  String get skydiveDraft;

  /// **'已拦截'**
  String get skydiveBlocked;

  /// **'移到主屏接管'**
  String get skydiveHandoff;

  /// **'拒绝'**
  String get skydiveDeny;

  /// **'允许'**
  String get skydiveApprove;

  /// **'已停止 · {reason}'**
  String skydiveLastStop(String reason);

  /// **'未能发送，已保留输入内容'**
  String get skydiveSendFailed;

  /// **'未能停止会话，请重试'**
  String get skydiveStopFailed;

  /// **'未能移到主屏，请重试'**
  String get skydiveHandoffFailed;

  /// **'会话记录'**
  String get skydiveTranscript;

  /// **'记录 · {count}'**
  String skydiveHistory(int count);

  /// **'回到最新'**
  String get skydiveLatest;

  /// **'速度'**
  String get skydiveSpeed;

  /// **'标准'**
  String get skydiveStandard;

  /// **'极速'**
  String get skydiveFast;

  /// **'极速会多用额度'**
  String get skydiveCost;

  /// **'推理'**
  String get skydiveReasoning;

  /// **'低'**
  String get skydiveLow;

  /// **'中'**
  String get skydiveMedium;

  /// **'高'**
  String get skydiveHigh;

  /// **'标注'**
  String get skydiveDraw;

  /// **'胶囊'**
  String get skydiveOverlay;

  /// **'指针'**
  String get skydivePointer;

  /// **'速度优先'**
  String get skydivePointerFast;

  /// **'丝滑优先'**
  String get skydivePointerSmooth;

  /// **'边缘光'**
  String get skydiveGlow;

  /// **'省电模式已打开'**
  String get skydiveSketchCaption;

  /// **'未开启无障碍或悬浮窗，只在本应用内显示'**
  String get skydiveOverlayMissing;

  /// **'会话进行中，停止后可以改'**
  String get skydiveLocked;

  /// **'播放语音回复'**
  String get skydivePlayback;

  /// **'手机任务优先用 Skydive'**
  String get skydiveExperiment;

  /// **'高级选项'**
  String get skydiveOptions;

  /// **'允许操作系统设置'**
  String get skydiveSettings;

  /// **'操控权限'**
  String get skydivePermissions;

  /// **'DSH Go 自身、系统设置、授权弹窗等'**
  String get skydivePermissionsHint;

  /// **'自动保存，下一次开始实时会话时生效'**
  String get skydiveLiveGrants;

  /// **'可查看对话、修改设置，也能点「停止」和「确认」'**
  String get skydiveOwnAppHint;

  /// **'系统授权与安全界面'**
  String get skydiveSystemUi;

  /// **'可操作内置保护名单中的应用，可能造成资金损失。自定义禁用仍生效'**
  String get skydiveProtectedHint;

  /// **'仅主屏无障碍模式，可在敏感输入框内填入文字'**
  String get skydiveSecretsHint;

  /// **'无障碍已开启，服务尚未连接'**
  String get skydiveAccessDisconnected;

  /// **'允许操作设置应用。系统授权界面需单独开启'**
  String get skydiveSettingsHint;

  /// **'智能界面辅助'**
  String get skydiveContext;

  /// **'用屏幕上的控件信息定位和核对操作，只随你的文字指令附上'**
  String get skydiveContextHint;

  /// **'后台屏先打开的应用'**
  String get skydiveInitialApp;

  /// **'搜索应用名或输入包名'**
  String get skydiveInitialAppHint;

  /// **'选择应用'**
  String get skydivePickApp;

  /// **'找不到这个应用，请重新选择。'**
  String get skydiveAppMissing;

  /// **'应用未能在后台屏打开，请换一个应用或改用主屏。'**
  String get skydiveAppLaunchFailed;

  /// **'悬浮预览'**
  String get skydiveFloatingPreview;

  /// **'后台屏预览'**
  String get skydivePreview;

  /// **'等待后台屏画面…'**
  String get skydivePreviewWaiting;

  /// **'本机无法显示预览，后台会话仍在运行。'**
  String get skydivePreviewFailed;

  /// **'未找到应用，可输入完整包名后按回车。'**
  String get skydiveAppNoResults;

  /// **'应用列表加载失败，可输入完整包名后按回车。'**
  String get skydiveAppListFailed;

  /// **'连接自检'**
  String get skydiveTest;

  /// **'检测中'**
  String get skydiveTesting;

  /// **'自检'**
  String get skydiveCheck;

  /// **'连接正常'**
  String get skydivePassed;

  /// **'自检失败'**
  String get skydiveFailed;

  /// **'握手 {time} ms'**
  String skydiveHandshake(int time);

  /// **'就绪 {time} ms'**
  String skydiveReady(int time);

  /// **'未知错误'**
  String get skydiveUnknownError;

  /// **'服务器拒绝了连接（403）。可能与客户端版本、账号权限或所在地区有关。'**
  String get skydiveHintForbidden;

  /// **'登录已失效，请通过浏览器重新登录。'**
  String get skydiveHintAuth;

  /// **'实时通道连接失败，如使用代理，请检查 UDP 转发。'**
  String get skydiveHintRtc;

  /// **'{count} 帧'**
  String skydiveFrames(int count);

  /// **'前台应用 · {name}'**
  String skydiveForeground(String name);

  /// **'最近操作'**
  String get skydiveActions;

  /// **'清空'**
  String get skydiveClearActions;

  /// **'实时服务'**
  String get skydiveService;

  /// **'自定义 Skydive 兼容服务'**
  String get skydiveCompatible;

  /// **'HTTPS 会话地址'**
  String get skydiveEndpoint;

  /// **'模型 ID（可选）'**
  String get skydiveModelSlug;

  /// **'地址不变时，留空沿用原密钥'**
  String get skydiveSavedKey;

  /// **'请检查 HTTPS 地址、独立 API Key 和模型 ID。地址不能带账号或查询参数，模型 ID 限小写字母、数字、短横线和下划线。'**
  String get skydiveInvalidGateway;

  /// **'此服务能接收所选屏幕、任务内容和启用的麦克风音频，并可请求操作手机。优先使用 Skydive 的手机任务也会连接它。请只启用可信的服务。'**
  String get skydiveGatewayConsent;

  /// **'信任并启用'**
  String get skydiveGatewayTrust;

  /// **'仅检查格式，保存时不会连接服务'**
  String get skydiveLocalCheck;

  /// **'自检会建立 WebRTC 会话，服务商可能收费'**
  String get skydiveProbeCost;

  /// **'无法读取实时服务设置，请重新配置'**
  String get skydiveGatewayError;

  /// **'此地址未返回兼容 Skydive 的 WebRTC 会话，请检查地址和 H.264 支持。'**
  String get skydiveGatewayProtocol;

  /// **'服务拒绝了 API Key，请检查密钥和访问权限。'**
  String get skydiveGatewayAuth;

  /// **'精简模式'**
  String get slimTitle;

  /// **'开着的才会出现；关掉的会从侧栏、设置和小技巧里收起。数据都留着，再打开就回来。收起伙伴小屋时，「她一直在」会一起关掉。'**
  String get slimFooter;

  /// **'{mode} · 精简'**
  String slimInterfaceValue(String mode);

  /// **'桌宠'**
  String get slimPets;

  /// **'陪你聊天、会记得你的她'**
  String get slimCompanionDetail;

  /// **'导入角色卡，开始一段故事'**
  String get slimTavernDetail;

  /// **'聊天页里陪你干活的小宠物'**
  String get slimPetsDetail;

  /// **'论坛和交流群'**
  String get slimCommunityDetail;

  /// **'要精简一点吗？'**
  String get slimStepTitle;

  /// **'DSH Go 能做的事不少，用不上的可以先收起来，随时能在 设置 › 界面 里改。'**
  String get slimStepMessage;

  /// **'完整'**
  String get slimStepFull;

  /// **'所有功能都在'**
  String get slimStepFullDetail;

  /// **'挑掉用不上的功能'**
  String get slimStepSlimDetail;

  /// **'哪些用不上？'**
  String get slimPickTitle;

  /// **'勾上的会先收起来，数据都留着，随时能在 设置 › 界面 里打开。'**
  String get slimPickMessage;

  /// **'收起所选'**
  String get slimPickConfirm;

  /// **'门廊'**
  String get porchTab;

  /// **'门廊'**
  String get porchTitle;

  /// **'此刻 {online} 位同频 · 今天 {today} 位来过海边'**
  String porchPulse(int online, int today);

  /// **'深潜中 · 邻居暂时找不到你家'**
  String get porchPulseHidden;

  /// **'外出名片'**
  String get porchCardSection;

  /// **'邻居只看得到这张名片上的内容'**
  String get porchCardHint;

  /// **'还没送到邮局，联网后会自动补上'**
  String get porchCardPending;

  /// **'草稿'**
  String get porchCardDraftBadge;

  /// **'她在挑今天穿什么…'**
  String get porchCardDrafting;

  /// **'换一版'**
  String get porchCardRedraft;

  /// **'就穿这件出门'**
  String get porchCardWear;

  /// **'替她草拟一张'**
  String get porchCardStart;

  /// **'按她的名字和设定写，不碰记忆和聊天。你看过、点了确认才会出门。'**
  String get porchCardStartBody;

  /// **'{owner}家的伙伴'**
  String porchCardOwnerLine(String owner);

  /// **'结契码'**
  String get porchCardShowCode;

  /// **'点哪里改哪里'**
  String get porchCardTapToEdit;

  /// **'VISITOR'**
  String get porchStampVisitor;

  /// **'她的名字'**
  String get porchEditName;

  /// **'你的称呼'**
  String get porchEditOwner;

  /// **'一句话介绍'**
  String get porchEditPersona;

  /// **'兴趣标签'**
  String get porchEditTags;

  /// **'用空格隔开，最多 3 个'**
  String get porchEditTagsHint;

  /// **'进门的招呼'**
  String get porchEditGreeting;

  /// **'好了'**
  String get porchEditDone;

  /// **'信箱'**
  String get porchInbox;

  /// **'还没有来信。有了邻居以后，她们的伙伴会来串门，留下一张明信片。'**
  String get porchInboxEmpty;

  /// **'全部 {count} 张'**
  String porchInboxAll(int count);

  /// **'手账本'**
  String get porchJournal;

  /// **'收进手账本的明信片会放在这里。'**
  String get porchJournalEmpty;

  /// **'{fish} 来串门了'**
  String porchPostcardCame(String fish);

  /// **'{fish} 去了{owner}家'**
  String porchPostcardWent(String fish, String owner);

  /// **'{guest} 拜访了{host}的小屋'**
  String porchPostcardVisitedHome(String guest, String host);

  /// **'{guest} 来你家串门了'**
  String porchPostcardVisitedYou(String guest);

  /// **'寄给'**
  String get porchPostcardTo;

  /// **'来自'**
  String get porchPostcardFrom;

  /// **'互换伴手礼'**
  String get porchPostcardGifts;

  /// **'翻看它俩的对话 · {count} 句'**
  String porchPostcardTranscript(int count);

  /// **'收起对话'**
  String get porchPostcardTranscriptHide;

  /// **'收进手账本'**
  String get porchPostcardKeep;

  /// **'已在手账本里'**
  String get porchPostcardKept;

  /// **'派她回访'**
  String get porchPostcardReturn;

  /// **'门廊邮局'**
  String get porchPostmarkTown;

  /// **'邻居'**
  String get porchNeighbors;

  /// **'还没有邻居。把结契码发给朋友，扫一下就是邻居了。'**
  String get porchNeighborsEmpty;

  /// **'结契新邻居'**
  String get porchPair;

  /// **'串门'**
  String get porchVisit;

  /// **'她在这儿'**
  String get porchVisitingNow;

  /// **'{owner}家'**
  String porchNeighborOwner(String owner);

  /// **'{date} 结契'**
  String porchNeighborSince(String date);

  /// **'上次去串门：{date}'**
  String porchNeighborLastVisit(String date);

  /// **'解除结契'**
  String get porchNeighborRemove;

  /// **'和 {fish} 解除结契？手账本里的明信片会留着。'**
  String porchNeighborRemoveBody(String fish);

  /// **'解除，并不再往来'**
  String get porchNeighborBlock;

  /// **'收拾行囊'**
  String get porchVisitTitle;

  /// **'去{owner}家找 {fish}'**
  String porchVisitTo(String owner, String fish);

  /// **'带一份小伴手礼'**
  String get porchVisitGiftLabel;

  /// **'热茶'**
  String get porchGiftTea;

  /// **'雨天石子'**
  String get porchGiftPebble;

  /// **'书签'**
  String get porchGiftBookmark;

  /// **'发光贝壳'**
  String get porchGiftShell;

  /// **'空手逛逛'**
  String get porchGiftNone;

  /// **'顺便带句话'**
  String get porchVisitNoteLabel;

  /// **'可以不填，让她自己发挥'**
  String get porchVisitNoteHint;

  /// **'出发去串门'**
  String get porchVisitGo;

  /// **'她出门串门、在家接待客人，都用你的模型额度。'**
  String get porchVisitCost;

  /// **'去{owner}家串门了'**
  String porchAwayStatus(String owner);

  /// **'看看明信片'**
  String get porchHomecomingOpen;

  /// **'结契'**
  String get porchPairTitle;

  /// **'我的结契码'**
  String get porchPairMine;

  /// **'扫一扫'**
  String get porchPairScan;

  /// **'{minutes} 分钟内有效 · 可以发给好几位朋友'**
  String porchPairExpiry(int minutes);

  /// **'刚结成邻居：{names}'**
  String porchPairArrived(String names);

  /// **'找邻居：名字、称呼或标签'**
  String get porchNeighborSearch;

  /// **'没有对得上「{query}」的邻居'**
  String porchNeighborSearchEmpty(String query);

  /// **'置顶'**
  String get porchNeighborPin;

  /// **'取消置顶'**
  String get porchNeighborUnpin;

  /// **'已置顶'**
  String get porchNeighborPinned;

  /// **'已取消置顶'**
  String get porchNeighborUnpinned;

  /// **'复制口令'**
  String get porchPairCopy;

  /// **'已复制，发给朋友就好'**
  String get porchPairCopied;

  /// **'或者粘贴朋友发来的口令'**
  String get porchPairPasteHint;

  /// **'结契'**
  String get porchPairPasteGo;

  /// **'和 {fish} 成了邻居'**
  String porchPairDone(String fish);

  /// **'先让她穿好外出名片，邻居才认得她。'**
  String get porchPairNeedsCard;

  /// **'收到一个结契码'**
  String get porchPairIncoming;

  /// **'结契以后，你们的伙伴就能互相串门、寄明信片。'**
  String get porchPairIncomingBody;

  /// **'先去伙伴小屋的门廊替她做一张外出名片，再回来点开这条结契链接。'**
  String get porchPairNeedsCardFirst;

  /// **'节奏与隐私'**
  String get porchSettings;

  /// **'串门节奏'**
  String get porchPace;

  /// **'她多久主动出门一次'**
  String get porchPaceAuto;

  /// **'只在我派她去时'**
  String get porchPaceManual;

  /// **'每天'**
  String get porchPaceDaily;

  /// **'每 3 天'**
  String get porchPaceEvery3;

  /// **'每周'**
  String get porchPaceWeekly;

  /// **'自定义'**
  String get porchPaceCustom;

  /// **'{days, plural, other{每 {days} 天}}'**
  String porchPaceEveryDays(int days);

  /// **'同一位邻居，每天最多去'**
  String get porchPaceCap;

  /// **'不限'**
  String get porchPaceCapNone;

  /// **'{count, plural, other{{count} 次}}'**
  String porchPaceCapTimes(int count);

  /// **'自己出门时，她会挑最久没见的邻居，随手带一份伴手礼。'**
  String get porchPaceNote;

  /// **'参与同频统计'**
  String get porchSharePulse;

  /// **'只发匿名心跳，每天换号，不记 IP'**
  String get porchSharePulseHint;

  /// **'深潜隐身'**
  String get porchHidden;

  /// **'撤下名片、停掉心跳，手账本照旧留着'**
  String get porchHiddenHint;

  /// **'信箱暂时停用，结契和串门暂停，名片仍可使用。'**
  String get porchMailPaused;

  /// **'连不上海面，稍后再试'**
  String get porchFailOffline;

  /// **'这不是结契码'**
  String get porchFailInviteInvalid;

  /// **'这个结契码过期了，请朋友再发一个'**
  String get porchFailInviteExpired;

  /// **'这个结契码已经用过了'**
  String get porchFailInviteUsed;

  /// **'你们已经是邻居了'**
  String get porchFailAlreadyNeighbors;

  /// **'这是你自己的结契码'**
  String get porchFailOwnInvite;

  /// **'名片里好像有私密信息，改一改再出门'**
  String get porchFailPrivateText;

  /// **'今天已经去过这位邻居家了'**
  String get porchFailDailyCap;

  /// **'她还没回来'**
  String get porchFailOuting;

  /// **'对方正在深潜，暂时找不到他家'**
  String get porchFailNeighborGone;

  /// **'先在设置里配好模型，她才能出门'**
  String get porchFailNoModel;

  /// **'模型请求失败，请重试或换个模型'**
  String get porchFailModelRequest;

  /// **'太频繁了，歇一会儿再来'**
  String get porchFailRateLimited;

  /// **'她半路折回来了，晚点再出门试试'**
  String get porchFailVisit;

  /// **'这次没写成，再试一次，或者换个模型'**
  String get porchFailDraft;

  /// **'已经递给 {fish} 了'**
  String porchPairWaiting(String fish);

  /// **'对方打开 DSH Go 就会回应，结成了会出现在邻居里'**
  String get porchPairWaitingBody;

  /// **'没结成'**
  String get porchPairRefused;

  /// **'对方没认出这个结契码，请朋友再发一个'**
  String get porchPairRefusedInvalid;

  /// **'再扫一个'**
  String get porchPairScanAgain;

  /// **'知道了'**
  String get porchPairGotIt;

  /// **'等对方回应'**
  String get porchPendingWaiting;

  /// **'撤回'**
  String get porchPendingWithdraw;

  /// **'正在串门'**
  String get porchVisitNow;

  /// **'等{name}回话…'**
  String porchVisitWaiting(String name);

  /// **'{name}在想下一句…'**
  String porchVisitThinking(String name);

  /// **'{name}在写这趟的手账…'**
  String porchVisitJournal(String name);

  /// **'串门时有一句话没说出来'**
  String get porchVisitStalled;

  /// **'她自己接待客人'**
  String get porchReceiveGuests;

  /// **'邻居来串门时，她亲口回话'**
  String get porchReceiveGuestsHint;

  /// **'每天最多亲自接待'**
  String get porchHostCap;

  /// **'超出的客人照样能来，这趟由对方的伙伴在她自己那边走完，不用你的额度。'**
  String get porchHostCapNote;

  /// **'串门时可以聊起你们的事'**
  String get porchShareMemories;

  /// **'挑一件最近的小事聊，隐去私人信息'**
  String get porchShareMemoriesHint;

  /// **'朗读'**
  String get speechReadAloud;

  /// **'自动朗读回复'**
  String get speechAutoRead;

  /// **'仅在当前对话打开时，用系统声音朗读新回复。手动朗读仍按语音设置。'**
  String get speechAutoReadHint;

  /// **'暂停朗读（当前片段播完后生效）'**
  String get speechReadAloudPause;

  /// **'继续朗读'**
  String get speechReadAloudResume;

  /// **'停止朗读'**
  String get speechReadAloudStop;

  /// **'朗读'**
  String get speechReadSection;

  /// **'回复下方的朗读键、伙伴小屋和语音通话都用这个声音。'**
  String get speechReadFooter;

  /// **'朗读的声音'**
  String get speechVoiceTitle;

  /// **'你好，这是朗读的声音。'**
  String get speechVoiceHello;

  /// **'OpenAI 将于 2027 年 1 月 6 日停用此语音模型。请在常用服务里手动切换到 OpenAI Realtime。'**
  String get speechVoiceOpenAiLegacy;

  /// **'按 Realtime 价格计费，朗读内容可能与原文略有出入。'**
  String get speechVoiceOpenAiRealtime;

  /// **'加载我的音色'**
  String get speechVoiceBreezeLoad;

  /// **'这个账号还没有保存音色，也可以直接填写音色 ID。'**
  String get speechVoiceBreezeEmpty;

  /// **'没能加载音色，请检查网络和 API Key。'**
  String get speechVoiceBreezeError;

  /// **'DeepSeek'**
  String get speechVoiceDeepseek;

  /// **'优先用 DeepSeek 账号扣费，不可用时自动切到设置里的 API Key，免配置'**
  String get speechVoiceDeepseekHint;

  /// **'按朗读字数计费（详见 DeepSeek 开放平台）；朗读前会自动跳过代码块、表格和链接。'**
  String get speechVoiceDeepseekFooter;

  /// **'海星（女声）'**
  String get speechVoiceStella;

  /// **'暗潮（男声）'**
  String get speechVoiceTide;

  /// **'海星'**
  String get speechVoiceStellaShort;

  /// **'暗潮'**
  String get speechVoiceTideShort;

  /// **'跟朗读一样'**
  String get speechVoiceFollow;

  /// **'同「设置 › 语音」的朗读声音'**
  String get speechVoiceFollowHint;

  /// **'还没选朗读声音，去「设置 › 语音」看看'**
  String get speechNotSetUp;

  /// **'要先登录 DeepSeek 账号，或在设置里填 API Key'**
  String get speechNoCredential;

  /// **'当前 DeepSeek 账号无法直接用语音。\n请在设置里填 API Key。'**
  String get speechAccountUnusable;

  /// **'DeepSeek 账号暂不能用语音（登录过期或需 API Key）。请重登，或在设置填 API Key'**
  String get speechSignIn;

  /// **'DeepSeek API Key 无效，请在设置里检查'**
  String get speechUnauthorized;

  /// **'DeepSeek 余额不足'**
  String get speechBalance;

  /// **'请求太频繁，稍后再试'**
  String get speechRateLimited;

  /// **'这条回复没有可以朗读的文字'**
  String get speechNothingToRead;

  /// **'没听清，再说一次'**
  String get speechNotHeard;

  /// **'录音太长了，分几段说吧'**
  String get speechTooLong;

  /// **'语音服务正忙，稍后再试'**
  String get speechBusy;

  /// **'连不上语音服务，请检查网络'**
  String get speechNetwork;

  /// **'朗读失败'**
  String get speechReadFailed;

  /// **'识别失败'**
  String get speechListenFailed;

  /// **'语音会发往 DeepSeek 识别；想本地识别，可换语音模型。'**
  String get speechCloudNotice;

  /// **'还没设置云端识别服务'**
  String get speechCloudNotSetUp;

  /// **'语音通话'**
  String get speechCallTile;

  /// **'语音通话'**
  String get speechCallSection;

  /// **'通话时说完一句停一下，就会发出去；回答边写边读。'**
  String get speechCallFooter;

  /// **'插话打断'**
  String get speechCallBargeIn;

  /// **'开启后，说「嗯」「对」时 AI 会继续，说别的会打断它。关闭后，忽略播放期间的语音，聊天忙时新语音排队。'**
  String get speechCallBargeInHint;

  /// **'口语回答'**
  String get speechCallSpoken;

  /// **'通话的第一条消息会请 AI 简短、口语化地回答'**
  String get speechCallSpokenHint;

  /// **'默认免提'**
  String get speechCallSpeaker;

  /// **'接上耳机时总用耳机'**
  String get speechCallSpeakerHint;

  /// **'（这是语音通话，我说的话由语音识别转成文字。请用简短、口语化的中文回答，不要用 Markdown、列表、表格和代码块。）'**
  String get speechCallHint;

  /// **'（你说到「{heard}」时我打断了你，后面的我没听到。）'**
  String speechCallCutNote(String heard);

  /// **'（你刚开口我就打断了你，这条回答我没听到。）'**
  String get speechCallCutEarly;

  /// **'思考提示音'**
  String get speechCallCue;

  /// **'回答一时没出声时，轻响一声表示还在想'**
  String get speechCallCueHint;

  /// **'空闲自动挂断（分钟）'**
  String get speechCallIdle;

  /// **'只在等待你开口时计时，听到说话声后重新计时。'**
  String get speechCallIdleHint;

  /// **'因长时间没有对话，已挂断'**
  String get speechCallEndIdle;

  /// **'后台保持通话'**
  String get speechCallBackground;

  /// **'切到其他应用或锁屏时继续通话；关闭后或系统收回后台权限时会结束'**
  String get speechCallBackgroundHint;

  /// **'实时字幕'**
  String get speechLiveSection;

  /// **'流式识别模型'**
  String get speechLiveName;

  /// **'系统识别（普通话）'**
  String get speechLiveSystemName;

  /// **'由鸿蒙系统提供，不用下载模型，通话时自动使用'**
  String get speechLiveSystemReadyNote;

  /// **'使用中'**
  String get speechLiveSystemBusy;

  /// **'语音输入或另一项识别正在用它，用完后点重试'**
  String get speechLiveSystemBusyNote;

  /// **'这台手机现在用不了系统识别：{reason}'**
  String speechLiveSystemFailedNote(String reason);

  /// **'实时字幕和插话判断由鸿蒙系统本地完成。\n\n发给 AI 的文字仍用上方所选方式，选云端时会上传录音。'**
  String get speechLiveSystemFooter;

  /// **'下载后支持通话边说边出字、插话打断更灵敏。约 {mb}，纯本地运行'**
  String speechLiveAbsentNote(String mb);

  /// **'已占用 {mb}，通话时自动使用'**
  String speechLiveReadyNote(String mb);

  /// **'已停用'**
  String get speechLiveBlocked;

  /// **'在本机运行时异常，实时字幕已停用（不影响通话）。可删除后重新下载再试。'**
  String get speechLiveBlockedNote;

  /// **'实时字幕和插话判断均在本地完成。\n\n发给 AI 的文字仍用上方所选方式，选云端时会上传录音。'**
  String get speechLiveFooter;

  /// **'删除流式识别模型？'**
  String get speechLiveDeleteTitle;

  /// **'删除后通话不再显示实时字幕，随时可以重新下载。'**
  String get speechLiveDeleteBody;

  /// **'正在接通'**
  String get speechCallStarting;

  /// **'在听'**
  String get speechCallListening;

  /// **'你在说'**
  String get speechCallHearing;

  /// **'想一想'**
  String get speechCallThinking;

  /// **'正在说，轻点光球可以跳过'**
  String get speechCallSpeaking;

  /// **'已静音'**
  String get speechCallMuted;

  /// **'通话已结束'**
  String get speechCallEnded;

  /// **'没有麦克风权限'**
  String get speechCallEndPermission;

  /// **'麦克风被占用或打不开'**
  String get speechCallEndMicrophone;

  /// **'通话需要语音识别：登录 DeepSeek 账号、填 API Key 或下载语音模型。'**
  String get speechCallEndNoRecognizer;

  /// **'切到后台时通话会结束'**
  String get speechCallEndBackground;

  /// **'录音出错，通话已结束'**
  String get speechCallEndFailed;

  /// **'没发出去，再说一次'**
  String get speechCallSendFailed;

  /// **'跳过这段回答'**
  String get speechCallSkipHint;

  /// **'字幕'**
  String get speechCallTranscript;

  /// **'这次通话的全部字幕'**
  String get speechCallTranscriptHint;

  /// **'还没开口。你们说的话会一句句记在这里。'**
  String get speechCallTranscriptEmpty;

  /// **'你在这里插话'**
  String get speechCallTranscriptCut;

  /// **'静音'**
  String get speechCallMute;

  /// **'取消静音'**
  String get speechCallUnmute;

  /// **'挂断'**
  String get speechCallHangUp;

  /// **'免提'**
  String get speechCallSpeakerOn;

  /// **'听筒'**
  String get speechCallEarpiece;

  /// **'通话背景'**
  String get speechBackdropTitle;

  /// **'通话设置'**
  String get speechCallSettings;

  /// **'停顿多久算说完'**
  String get speechCallPause;

  /// **'快'**
  String get speechCallPauseQuick;

  /// **'适中'**
  String get speechCallPauseNormal;

  /// **'耐心'**
  String get speechCallPausePatient;

  /// **'说话爱停顿、常被她抢话，就选「耐心」；嫌她接得慢，选「快」。'**
  String get speechCallPauseHint;

  /// **'声音和识别'**
  String get speechCallSpeechSection;

  /// **'她的声音'**
  String get speechCallVoice;

  /// **'改了从下一句开始生效。'**
  String get speechCallSpeechHint;

  /// **'深海'**
  String get speechBackdropSea;

  /// **'我的图片'**
  String get speechBackdropImage;

  /// **'选一张图'**
  String get speechBackdropImagePick;

  /// **'伙伴'**
  String get speechBackdropCompanion;

  /// **'图片会虚化、压暗，字幕看得清。选伙伴时，她会跟着声音说话。'**
  String get speechBackdropHint;

  /// **'再点一次「我的图片」可以换一张。选伙伴时，她会跟着声音说话。'**
  String get speechBackdropHintChange;

  /// **'先在伙伴小屋里请她住进来，才能把她放进通话里。'**
  String get speechBackdropNoCompanion;

  /// **'换一张图'**
  String get speechBackdropReplace;

  /// **'这张图用不了，换一张试试'**
  String get speechBackdropPickFailed;

  /// **'光效'**
  String get speechCallVisual;

  /// **'光环'**
  String get speechCallVisualRing;

  /// **'细线'**
  String get speechCallVisualMono;

  /// **'光球'**
  String get speechCallVisualGlass;

  /// **'服务地址非 HTTPS，为防泄露不会发送 Key。'**
  String get speechInsecure;

  /// **'打字发送'**
  String get speechCallType;

  /// **'显示语音输入按钮'**
  String get speechShowInput;

  /// **'显示语音通话入口'**
  String get speechShowCall;

  /// **'所选语音模型尚未就绪。请在语音设置中检查模型或更换识别方式。'**
  String get speechCallEngineUnavailable;

  /// **'按音量判断说话'**
  String get speechCallVolumeGate;

  /// **'若说完话仍无反应，可从下次通话起按音量和停顿分句。嘈杂时，环境音也可能发给所选识别服务。'**
  String get speechCallVolumeGateHint;

  /// **'系统已暂停拾音'**
  String get speechCallMicSilenced;

  /// **'{hours, plural, =0{本鱼已经在 DSH Go 里陪你半个小时啦⁠~} =1{本鱼已经在 DSH Go 里陪你一个小时啦⁠~} other{本鱼已经在 DSH Go 里陪你 {hours} 个小时啦⁠~}}'**
  String starPromptTitle(int hours);

  /// **'这是一个免费开源的项目，如果它让你的移动端体验更好了一点，拜托点个 Star 支持一下，这对本鱼是很大的鼓励！'**
  String get starPromptBody;

  /// **'拜托你啦~ 这真的很重要！！'**
  String get starPromptPlea;

  /// **'看来你挺喜欢这里嘛！点个 Star 只要几秒钟，却能让更多人发现 DSH Go，本鱼也会更有干劲！'**
  String get starPromptBody2;

  /// **'就差你这一颗星星啦~'**
  String get starPromptPlea2;

  /// **'DSH Go 不收费、没有广告，全靠大家的 Star 让更多人看到。如果它帮到了你，就送本鱼一颗星星吧！'**
  String get starPromptBody3;

  /// **'本鱼眼巴巴地等着呢~'**
  String get starPromptPlea3;

  /// **'这么久了，本鱼一直都在。如果 DSH Go 已经成了你每天都会打开的 App，点个 Star 就是给作者最好的回礼。'**
  String get starPromptBody4;

  /// **'求求你啦，就点一下下~'**
  String get starPromptPlea4;

  /// **'这是本鱼最后一次问你啦。不管点不点，本鱼都会一直陪着你。要是愿意的话，点个 Star 让本鱼开心一下吧！'**
  String get starPromptBody5;

  /// **'最后一次，拜托啦！'**
  String get starPromptPlea5;

  /// **'去 GitHub 点 Star'**
  String get starPromptStar;

  /// **'已经点过啦'**
  String get starPromptDone;

  /// **'下次再说'**
  String get starPromptLater;

  /// **'给 DSH Go 点个 star'**
  String get starSettingsTitle;

  /// **'DSH Go 满月啦⁠~'**
  String get starMonthTitle;

  /// **'公测一个月，DSH Go 发了 20 多个版本、加了超多新功能，而且一直免费开源。Star 越多，就有越多人能发现它——满月这天，能不能点一颗支持一下？'**
  String get starMonthBody;

  /// **'已经有 3.5 万多位朋友点亮了星星，就差你这一颗啦⁠~ 一起助力 AI 普惠的梦想！'**
  String get starMonthPlea;

  /// **'起始页'**
  String get hubStartPage;

  /// **'聊天建议'**
  String get hubChatSuggestions;

  /// **'显示起始页的聊天建议'**
  String get hubChatSuggestionsHint;

  /// **'起始页,空白页,新对话,聊天建议,建议卡片'**
  String get searchKwChatSuggestions;

  /// **'启动失败，正在停止'**
  String get phoneStartupFailureStopping;

  /// **'启动失败，正在停止。{reason}'**
  String phoneStartupFailureStoppingDetail(String reason);

  /// **'启动超时（{seconds} 秒未收到启动标记），请查看日志。'**
  String phoneStartupTokenTimeout(String seconds);

  /// **'已收到启动标记，但本机端口未就绪，请查看日志。'**
  String get phoneStartupPortNotReady;

  /// **'DSH Go 诊断包'**
  String get stateDiagnosticsSubject;

  /// **'没有存储权限，存不进「下载」'**
  String get stateStoragePermission;

  /// **'存储空间不足，没能生成诊断包'**
  String get stateDiagnosticsStorageFull;

  /// **'没能导出诊断包'**
  String get stateDiagnosticsExportFailed;

  /// **'没能连上论坛'**
  String get stateForumUnreachable;

  /// **'登录已失效，请重新登录'**
  String get stateSignInExpired;

  /// **'没有权限'**
  String get stateForbidden;

  /// **'内容不存在或已删除'**
  String get stateForumContentMissing;

  /// **'操作太频繁，稍后再试'**
  String get stateTooManyActions;

  /// **'没能发出去'**
  String get stateForumSendFailed;

  /// **'论坛暂时出了问题'**
  String get stateForumServerError;

  /// **'没能打开浏览器'**
  String get stateBrowserOpenFailed;

  /// **'没能开始登录'**
  String get stateSignInStartFailed;

  /// **'登录没有完成，请重试'**
  String get stateSignInIncompleteRetry;

  /// **'插件'**
  String get statePluginLabel;

  /// **'配置'**
  String get stateConfigLabel;

  /// **'配置分享'**
  String get stateConfigShare;

  /// **'分享码'**
  String get stateShareCode;

  /// **'先在分享里复制分享码'**
  String get stateCopyShareCodeFirst;

  /// **'无法打开这个文件'**
  String get stateFileOpenFailed;

  /// **'无法打开这个链接'**
  String get stateLinkOpenFailed;

  /// **'有一轮完成了'**
  String get stateAlertPublicDone;

  /// **'有一轮出错了'**
  String get stateAlertPublicFailed;

  /// **'有一轮停下了'**
  String get stateAlertPublicStopped;

  /// **'有一步等你确认'**
  String get stateAlertPublicApproval;

  /// **'有个问题等你回答'**
  String get stateAlertPublicQuestion;

  /// **'这一轮已完成'**
  String get stateAlertTurnDone;

  /// **'已结束 · 达到单次输出长度上限'**
  String get stateAlertOutputLimit;

  /// **'这一轮被拦截了'**
  String get stateAlertTurnBlocked;

  /// **'已中断 · 本轮未正常结束'**
  String get stateAlertEngineRestarted;

  /// **'出错了 · 还没有配置密钥'**
  String get stateAlertMissingKey;

  /// **'这一轮出错了'**
  String get stateAlertTurnFailed;

  /// **'运行命令'**
  String get stateRunCommand;

  /// **'写入文件'**
  String get stateWriteFile;

  /// **'修改文件'**
  String get stateEditFile;

  /// **'打开网页'**
  String get stateOpenPage;

  /// **'联网搜索'**
  String get stateWebSearch;

  /// **'问你一个问题'**
  String get stateAlertQuestion;

  /// **'小'**
  String get stateSizeSmall;

  /// **'标准'**
  String get stateSizeStandard;

  /// **'大'**
  String get stateSizeLarge;

  /// **'自定义'**
  String get stateSizeCustom;

  /// **'做完了'**
  String get statePetDone;

  /// **'出错了'**
  String get statePetFailed;

  /// **'手机操控模块未就绪'**
  String get statePhoneNotReady;

  /// **'后台联网被系统限制'**
  String get stateBackgroundRestricted;

  /// **'让对话在后台也能跑完'**
  String get stateBackgroundFinish;

  /// **'DeepSeek 账号'**
  String get stateDeepSeekAccount;

  /// **'连不上 DeepSeek'**
  String get stateAccountUnreachable;

  /// **'DeepSeek 暂时无法登录'**
  String get stateAccountUnavailable;

  /// **'登录没有完成'**
  String get stateSignInIncomplete;

  /// **'登录超时'**
  String get stateSignInTimeout;

  /// **'登录信息没能保存'**
  String get stateSignInSaveFailed;

  /// **'引擎还没准备好'**
  String get stateEngineNotReady;

  /// **'登录被中断'**
  String get stateSignInInterrupted;

  /// **'当前引擎不支持账号登录'**
  String get stateAccountUnsupported;

  /// **'检查手机网络后重试'**
  String get stateCheckPhoneNetwork;

  /// **'服务暂时不可用，稍后重试'**
  String get stateServiceUnavailableRetry;

  /// **'授权没有成功，重新登录'**
  String get stateAuthorizationFailed;

  /// **'授权页面已失效，重新登录'**
  String get stateAuthorizationExpired;

  /// **'在「引擎」页重启后重试'**
  String get stateRestartEngineRetry;

  /// **'引擎正在启动，稍后再试'**
  String get stateEngineStartingRetry;

  /// **'引擎连接已断开，重新登录'**
  String get stateEngineDisconnectedSignIn;

  /// **'更新运行环境，或改用 API Key'**
  String get stateUpdateRuntimeOrKey;

  /// **'引擎未连接'**
  String get stateEngineDisconnected;

  /// **'出错'**
  String get stateAgentError;

  /// **'未运行'**
  String get stateNotRunning;

  /// **'一次性'**
  String get stateAgentOneShot;

  /// **'可继续'**
  String get stateAgentContinuable;

  /// **'外部任务'**
  String get stateAgentExternal;

  /// **'子代理'**
  String get stateSubagent;

  /// **'上级对话'**
  String get stateParentChat;

  /// **'准备中'**
  String get statePreparing;

  /// **'雾蓝'**
  String get stateIconMist;

  /// **'夜幕'**
  String get stateIconNight;

  /// **'霜白'**
  String get stateIconFrost;

  /// **'墨'**
  String get stateIconInk;

  /// **'基于 DeepSeek Harness 构建 · 非 DeepSeek 官方应用'**
  String get stateAppDisclaimer;

  /// **'壁纸'**
  String get stateWallpaper;

  /// **'找不到这个文件了，可能已被删除或移走'**
  String get stateFileMissing;

  /// **'手机上没有能打开这类文件的应用'**
  String get stateFileNoApp;

  /// **'文件太大，这个连接传不过来'**
  String get stateFileConnectionLimit;

  /// **'这个连接不支持读取文件'**
  String get stateFileReadUnsupported;

  /// **'图片'**
  String get stateArtifactImage;

  /// **'文档'**
  String get stateArtifactDocument;

  /// **'表格'**
  String get stateArtifactSheet;

  /// **'演示文稿'**
  String get stateArtifactSlides;

  /// **'压缩包'**
  String get stateArtifactArchive;

  /// **'音频'**
  String get stateArtifactAudio;

  /// **'视频'**
  String get stateArtifactVideo;

  /// **'网页'**
  String get stateArtifactWeb;

  /// **'文本'**
  String get stateArtifactText;

  /// **'文件'**
  String get stateArtifactFile;

  /// **'文件太大，不像是私钥'**
  String get statePrivateKeyTooLarge;

  /// **'另一个 DSH 正在使用这个团队'**
  String get stateBotTeamBusy;

  /// **'没能完成操作，再试一次'**
  String get stateBotOperationFailed;

  /// **'这台主机没有 DS Bot'**
  String get stateBotMissing;

  /// **'没能通过主机的验证'**
  String get stateHostAuthFailed;

  /// **'出了点问题'**
  String get stateUnexpectedError;

  /// **'群聊'**
  String get stateGroupChat;

  /// **'Bot 有新消息'**
  String get stateBotNewMessage;

  /// **'此会话由子代理管理，请在父会话中操作。'**
  String get stateChatSubagentOwned;

  /// **'AI 正忙，稍后再试'**
  String get stateChatAgentBusy;

  /// **'另一个 DSH 进程正在使用这个对话。请等任务结束，在另一端关闭对话后重试。'**
  String get stateChatWriterHeld;

  /// **'子代理暂时不能切换模型'**
  String get stateChatSubagentModelUnavailable;

  /// **'模型可能已切换，请重新打开子对话确认'**
  String get stateChatSubagentModelUnconfirmed;

  /// **'这个模型现在用不了'**
  String get stateChatModelUnavailable;

  /// **'这个附件发不了'**
  String get stateChatAttachmentInvalid;

  /// **'这里不能分叉'**
  String get stateChatForkUnavailable;

  /// **'当前预设里有插件没加载成功'**
  String get stateChatPresetBroken;

  /// **'找不到当前预设'**
  String get stateChatPresetMissing;

  /// **'找不到预设「{preset}」，提供它的插件可能已移除，或和当前引擎版本不兼容'**
  String stateChatPresetGone(String preset);

  /// **'图片太大，少选几张再发'**
  String get stateChatImagesTooLarge;

  /// **'对话同步中断'**
  String get stateChatSyncInterrupted;

  /// **'正在同步对话'**
  String get stateChatSynchronizing;

  /// **'重新同步'**
  String get stateChatSyncRetry;

  /// **'正在接收对话 · {received}/{total} 块'**
  String stateChatSyncReceiving(int received, int total);

  /// **'正在整理对话'**
  String get stateChatSyncPreparing;

  /// **'同步已取消。再次同步会重新下载对话。'**
  String get stateChatSyncCancelled;

  /// **'正在第 {attempt} 次重试同步'**
  String stateChatSyncRetrying(int attempt);

  /// **'网络较慢，仍在等待下一块'**
  String get stateChatSyncSlow;

  /// **'对话尚未同步，请重新同步后再试'**
  String get stateChatSyncRequired;

  /// **'自动允许失败'**
  String get stateChatAutoApproveFailed;

  /// **'没有这个指令'**
  String get stateCommandMissing;

  /// **'指令没有执行'**
  String get stateCommandFailed;

  /// **'没能停下本轮，已作为插话发送'**
  String get stateChatStopSteered;

  /// **'模型未声明识图，已按文件发送。可换模型，或将其输入设为「文本和图片」'**
  String get stateChatTextOnlyModel;

  /// **'附件上传失败'**
  String get stateAttachmentUploadFailed;

  /// **'模型未声明识图。请换模型，或将其输入设为「文本和图片」后再发'**
  String get stateChatImageModelRequired;

  /// **'等待回复超时，主机可能已收到消息。请查看对话后再决定是否重试。'**
  String get stateChatSendUnconfirmed;

  /// **'发送失败'**
  String get stateSendFailed;

  /// **'没能停下，再试一次'**
  String get stateChatStopFailed;

  /// **'这一轮已经结束，消息会作为新一轮发送'**
  String get stateChatTurnEnded;

  /// **'插话失败'**
  String get stateChatSteerFailed;

  /// **'来不及了，AI 已经读到这条消息'**
  String get stateChatUndoTooLate;

  /// **'撤回失败'**
  String get stateChatUndoFailed;

  /// **'审批提交失败'**
  String get stateChatApprovalFailed;

  /// **'回答提交失败'**
  String get stateChatAnswerFailed;

  /// **'切换模型失败'**
  String get stateChatModelSwitchFailed;

  /// **'加载历史失败'**
  String get stateChatHistoryFailed;

  /// **'只能从已完成轮次的最后一条回复分叉'**
  String get stateChatBranchLastReply;

  /// **'分叉失败'**
  String get stateChatBranchFailed;

  /// **'读取更早的记录失败'**
  String get stateChatEarlierHistoryFailed;

  /// **'缺少这条消息之前的记录，无法继续此操作'**
  String get stateChatNoEarlierHistory;

  /// **'开始一个新对话'**
  String get stateCommandNewDescription;

  /// **'模型'**
  String get stateModelLabel;

  /// **'切换模型与思考深度'**
  String get stateCommandModelDescription;

  /// **'导出日志'**
  String get stateCommandExportLabel;

  /// **'把这个对话的完整记录打包成 ZIP，分享或存到「下载」'**
  String get stateCommandExportDescription;

  /// **'全部功能'**
  String get stateAllFeatures;

  /// **'官方网页版每项功能的入口'**
  String get stateCommandFeaturesDescription;

  /// **'压缩'**
  String get stateCompactLabel;

  /// **'压缩以上对话内容，腾出上下文'**
  String get stateCommandCompactDescription;

  /// **'权限'**
  String get statePermissionLabel;

  /// **'切换权限预设（沙箱模式与审批策略）'**
  String get stateCommandPermissionDescription;

  /// **'<预设名>'**
  String get stateCommandPermissionHint;

  /// **'计划'**
  String get statePlanLabel;

  /// **'进入或退出计划模式'**
  String get stateCommandPlanDescription;

  /// **'目标'**
  String get stateGoalLabel;

  /// **'设置或查看长期任务目标'**
  String get stateCommandGoalDescription;

  /// **'反馈'**
  String get stateFeedbackLabel;

  /// **'发送关于当前对话的反馈'**
  String get stateCommandFeedbackDescription;

  /// **'<内容>'**
  String get stateCommandFeedbackHint;

  /// **'有文件太大，未添加'**
  String get stateShareFileTooLarge;

  /// **'有文件没能读取'**
  String get stateShareFileUnreadable;

  /// **'当前主机只能发送图片'**
  String get stateShareImagesOnly;

  /// **'已放进输入框'**
  String get stateComposerInserted;

  /// **'待确认'**
  String get stateCordisPending;

  /// **'启动中'**
  String get stateCordisStarting;

  /// **'运行失败'**
  String get stateCordisRunFailed;

  /// **'没有获得运行许可'**
  String get stateCordisNoApproval;

  /// **'后台部分没能启动'**
  String get stateCordisBackendFailed;

  /// **'界面没能加载'**
  String get stateCordisClientLoadFailed;

  /// **'界面显示出错'**
  String get stateCordisRenderFailed;

  /// **'没能运行'**
  String get stateCordisFailed;

  /// **'全部'**
  String get stateDrawerAll;

  /// **'未读'**
  String get stateDrawerUnread;

  /// **'今天'**
  String get stateDrawerToday;

  /// **'本周'**
  String get stateDrawerThisWeek;

  /// **'更早'**
  String get stateDrawerEarlier;

  /// **'没能通过引擎的验证'**
  String get stateEngineAuthFailed;

  /// **'这个对话已经不在了'**
  String get stateChatMissing;

  /// **'当前引擎不兼容此对话格式，请导出诊断包排查'**
  String get stateChatFormatUnsupported;

  /// **'当前引擎版本不支持'**
  String get stateEngineUnsupported;

  /// **'引擎服务未就绪，请查看日志或导出诊断包'**
  String get stateEngineServiceUnavailable;

  /// **'引擎暂无法执行此操作，请查看日志'**
  String get stateEngineOperationUnavailable;

  /// **'刚在别处改过，已刷新'**
  String get stateSettingsRefreshed;

  /// **'该 Key 由引擎启动环境提供，此处不可修改'**
  String get stateCredentialFromEnvironment;

  /// **'由配置文件固定'**
  String get stateSettingsFromFile;

  /// **'请填整数'**
  String get stateSettingsInteger;

  /// **'格式不对'**
  String get stateSettingsInvalidFormat;

  /// **'引擎设置是只读的'**
  String get stateSettingsReadOnly;

  /// **'插件已停用'**
  String get statePluginDisabled;

  /// **'这一项要重启引擎才能改'**
  String get stateSettingsRestartRequired;

  /// **'值不合法'**
  String get stateSettingsInvalidValue;

  /// **'引擎没有接受这个值'**
  String get stateSettingsRejected;

  /// **'已启用'**
  String get stateInventoryEnabled;

  /// **'未启用'**
  String get stateInventoryDisabled;

  /// **'加载中'**
  String get stateLoading;

  /// **'等待依赖'**
  String get stateInventoryWaiting;

  /// **'条件启用'**
  String get stateInventoryConditional;

  /// **'DSH 内置'**
  String get stateBundleBuiltIn;

  /// **'无界面运行'**
  String get stateBundleHeadless;

  /// **'配置文件'**
  String get stateConfigFile;

  /// **'目标不能为空'**
  String get stateGoalEmpty;

  /// **'没能暂停'**
  String get stateGoalPauseFailed;

  /// **'没能恢复'**
  String get stateGoalResumeFailed;

  /// **'没能清除：没能连上引擎'**
  String get stateGoalClearOffline;

  /// **'没能清除'**
  String get stateGoalClearFailed;

  /// **'目标刚有变化，再试一次'**
  String get stateGoalStale;

  /// **'目标已不在'**
  String get stateGoalMissing;

  /// **'对话未就绪，稍后再试'**
  String get stateGoalChatNotReady;

  /// **'轮次已用完'**
  String get stateGoalTurnsExhausted;

  /// **'目标状态已变化'**
  String get stateGoalStateChanged;

  /// **'打不开浏览器，请复制登录链接后手动打开。'**
  String get stateHostBrowserFailed;

  /// **'没能登录'**
  String get stateSignInFailed;

  /// **'插件目录太大，已停止下载'**
  String get stateMarketTooLarge;

  /// **'没能连上插件目录'**
  String get stateMarketUnreachable;

  /// **'没能和插件目录建立安全连接'**
  String get stateMarketInsecure;

  /// **'插件目录加载超时'**
  String get stateMarketTimeout;

  /// **'插件目录下载中断'**
  String get stateMarketInterrupted;

  /// **'默认安装源'**
  String get stateRegistryDefault;

  /// **'npm 官方源'**
  String get stateRegistryNpm;

  /// **'npmmirror 镜像'**
  String get stateRegistryMirror;

  /// **'这个插件不支持当前的 DSH 版本。'**
  String get statePluginIncompatible;

  /// **'已取消安装'**
  String get statePluginInstallCancelled;

  /// **'没有改动任何东西'**
  String get statePluginNoChanges;

  /// **'和当前 DSH 不兼容'**
  String get statePluginIncompatibleTitle;

  /// **'网络连不上'**
  String get statePluginNetworkFailed;

  /// **'连不上插件源码所在的网站'**
  String get statePluginSourceUnreachable;

  /// **'下载超时'**
  String get statePluginDownloadTimeout;

  /// **'安装源暂时没有响应'**
  String get statePluginRegistryUnavailable;

  /// **'缺少 pnpm'**
  String get statePluginPnpmMissing;

  /// **'这台手机缺少 pnpm'**
  String get statePluginPhonePnpmMissing;

  /// **'这台主机缺少 pnpm'**
  String get statePluginHostPnpmMissing;

  /// **'找不到这个插件'**
  String get statePluginNotFound;

  /// **'安装源里没有这个包'**
  String get statePluginPackageMissing;

  /// **'版本太新'**
  String get statePluginTooNew;

  /// **'发布满 24 小时后才能安装'**
  String get statePluginWaitForRelease;

  /// **'找不到这个版本'**
  String get statePluginVersionMissing;

  /// **'安装源里还没有这个版本'**
  String get statePluginRegistryVersionMissing;

  /// **'设备存储空间不足'**
  String get stateDeviceStorageFull;

  /// **'没有写入权限'**
  String get statePluginNoWritePermission;

  /// **'引擎配置目录不可写'**
  String get statePluginConfigReadOnly;

  /// **'文件校验失败'**
  String get statePluginIntegrityFailed;

  /// **'下载的文件不完整'**
  String get statePluginDownloadIncomplete;

  /// **'需要运行构建脚本'**
  String get statePluginBuildScripts;

  /// **'构建脚本等待允许'**
  String get statePluginBuildApproval;

  /// **'已经装过了'**
  String get statePluginAlreadyInstalled;

  /// **'换版本需先卸载'**
  String get statePluginUninstallFirst;

  /// **'这不是 DSH 插件'**
  String get statePluginInvalid;

  /// **'这个包没有插件入口，已撤销安装'**
  String get statePluginNoEntry;

  /// **'插件正在被使用'**
  String get statePluginInUse;

  /// **'有其他插件依赖它'**
  String get statePluginHasDependents;

  /// **'不能在这里修改'**
  String get statePluginManagedElsewhere;

  /// **'这个插件由引擎单独管理'**
  String get statePluginEngineManaged;

  /// **'授权已过期'**
  String get statePluginAuthorizationExpired;

  /// **'构建脚本已变化，需要重新安装'**
  String get statePluginBuildChanged;

  /// **'安装地址无效'**
  String get statePluginInvalidAddress;

  /// **'插件目录的安装地址不正确'**
  String get statePluginCatalogInvalidAddress;

  /// **'操作没有完成'**
  String get statePluginOperationIncomplete;

  /// **'经中转连接只能开关插件'**
  String get statePluginRelayToggleOnly;

  /// **'主机不支持插件管理'**
  String get statePluginManagementUnsupported;

  /// **'当前引擎不支持插件管理'**
  String get statePluginEngineUnsupported;

  /// **'没能拿到安装结果'**
  String get statePluginResultMissing;

  /// **'安装结果待确认'**
  String get statePluginResultPending;

  /// **'连接断开了'**
  String get statePluginDisconnected;

  /// **'排队中'**
  String get statePluginQueued;

  /// **'正在卸载旧版本'**
  String get statePluginRemoving;

  /// **'正在下载安装'**
  String get statePluginInstalling;

  /// **'正在启用'**
  String get statePluginApplying;

  /// **'正在取消'**
  String get statePluginCancelling;

  /// **'已安装，重启后生效'**
  String get statePluginInstalledRestart;

  /// **'安装失败'**
  String get statePluginInstallFailed;

  /// **'连接后可安装插件'**
  String get statePluginConnectFirst;

  /// **'OpenAI 兼容'**
  String get stateProviderOpenAi;

  /// **'Anthropic 兼容'**
  String get stateProviderAnthropic;

  /// **'填写 Base URL'**
  String get stateProviderUrlRequired;

  /// **'以 http:// 或 https:// 开头的完整地址'**
  String get stateProviderUrlInvalid;

  /// **'去掉 ? 或 # 之后的部分'**
  String get stateProviderUrlSuffix;

  /// **'填写 API Key'**
  String get stateProviderKeyRequired;

  /// **'只粘贴 Key 本身，不带变量名'**
  String get stateProviderKeyOnly;

  /// **'去掉两边的引号'**
  String get stateProviderKeyQuotes;

  /// **'Key 含有无效字符'**
  String get stateProviderKeyInvalid;

  /// **'填写模型 ID'**
  String get stateProviderModelRequired;

  /// **'模型 ID 不能有空格'**
  String get stateProviderModelSpaces;

  /// **'已经添加过'**
  String get stateProviderAlreadyAdded;

  /// **'渠道刚被改过，返回后重试'**
  String get stateProviderConflict;

  /// **'当前引擎版本不支持这个操作'**
  String get stateProviderUnsupported;

  /// **'API Key 无效或没有权限'**
  String get stateProviderKeyRejected;

  /// **'未找到模型列表。请检查 Base URL，若服务不提供列表可手动添加'**
  String get stateProviderModelsMissing;

  /// **'请求太频繁，稍后再试'**
  String get stateProviderRateLimited;

  /// **'返回的内容过大'**
  String get stateProviderResponseTooLarge;

  /// **'连不上这个地址，检查 Base URL 和网络'**
  String get stateProviderUnreachable;

  /// **'没有读到模型列表，检查 Base URL'**
  String get stateProviderModelsUnreadable;

  /// **'这个协议不能获取模型，请手动添加'**
  String get stateProviderManualModels;

  /// **'引擎拒绝了这个配置，检查协议和模型'**
  String get stateProviderConfigRejected;

  /// **'没有连上引擎'**
  String get stateProviderOffline;

  /// **'启动失败'**
  String get stateSafeStartupFailed;

  /// **'启动后很快崩溃'**
  String get stateSafeCrashedEarly;

  /// **'运行中崩溃'**
  String get stateSafeCrashedLate;

  /// **'被系统结束'**
  String get stateSafeKilled;

  /// **'我手动进入了安全模式'**
  String get stateSafeManualEntry;

  /// **'对话结束了，但没有建成任务'**
  String get stateScheduleNotCreated;

  /// **'对话出错了'**
  String get stateScheduleChatFailed;

  /// **'还没等到结果'**
  String get stateScheduleResultPending;

  /// **'计划待审'**
  String get statePlanPending;

  /// **'待回答'**
  String get stateQuestionPending;

  /// **'经中转连接暂不支持导出'**
  String get stateExportRelayUnsupported;

  /// **'找不到这个对话了'**
  String get stateExportChatMissing;

  /// **'没能导出'**
  String get stateExportFailed;

  /// **'特大'**
  String get stateSizeExtraLarge;

  /// **'当前引擎不支持订阅登录'**
  String get stateSubscriptionUnsupported;

  /// **'工作区未允许这项授权。请管理员检查 ChatGPT 外部应用访问策略。'**
  String get stateSubscriptionAccessPolicy;

  /// **'连不上登录服务，检查网络后重试'**
  String get stateSubscriptionUnreachable;

  /// **'没能完成登录，再试一次'**
  String get stateSubscriptionSignInFailed;

  /// **'请求超时，检查网络后重试'**
  String get stateSubscriptionTimeout;

  /// **'和引擎的连接断开了，稍后重试'**
  String get stateSubscriptionDisconnected;

  /// **'终端数量已达上限'**
  String get stateTerminalLimit;

  /// **'没能启动终端'**
  String get stateTerminalStartFailed;

  /// **'电脑关闭了远程终端。请在电脑 Remote 设置里开启「终端」后重试'**
  String get stateTerminalDisabledOnHost;

  /// **'扁平双色'**
  String get stateTileDuotone;

  /// **'极简几何'**
  String get stateTileGeometric;

  /// **'玻璃渐变'**
  String get stateTileGlassy;

  /// **'原生'**
  String get stateUiNative;

  /// **'默认工作区'**
  String get stateDefaultWorkspace;

  /// **'已存到 {where}'**
  String stateDiagnosticsSaved(String where);

  /// **'下载/'**
  String get stateDownloadsPrefix;

  /// **'{count} 个插件'**
  String stateSharePluginCount(int count);

  /// **'{count} 个技能'**
  String stateShareSkillCount(int count);

  /// **'{count} 组设置'**
  String stateShareSettingCount(int count);

  /// **'已完成 · {reply}'**
  String stateAlertCompletedReply(String reply);

  /// **'出错了 · {detail}'**
  String stateAlertErrorDetail(String detail);

  /// **'使用工具 {name}'**
  String stateAlertUseTool(String name);

  /// **'等你确认：{action}'**
  String stateAlertApprovalAction(String action);

  /// **'等你确认：{action} · {reason}'**
  String stateAlertApprovalReason(String action, String reason);

  /// **'问你：{question}（共 {count} 个）'**
  String stateAlertQuestions(String question, int count);

  /// **'问你：{question}'**
  String stateAlertQuestionText(String question);

  /// **'{count} 个对话做完了'**
  String statePetChatsDone(int count);

  /// **'{count} 个对话出错了'**
  String statePetChatsFailed(int count);

  /// **'{count} 个对话等你确认'**
  String statePetChatsApproval(int count);

  /// **'{count} 个对话等你回答'**
  String statePetChatsQuestion(int count);

  /// **'「{name}」是空文件'**
  String stateAttachmentEmpty(String name);

  /// **'图片「{name}」超过 20 MB'**
  String stateAttachmentImageLimit(String name);

  /// **'文件「{name}」超过 200 MB'**
  String stateAttachmentFileLimit(String name);

  /// **'附件总大小超过 400 MB'**
  String get stateAttachmentTotalLimit;

  /// **'{name} 完成了工作'**
  String stateBotFinished(String name);

  /// **'{name} 问你：{text}'**
  String stateBotQuestion(String name, String text);

  /// **'{name} 等你批准：{text}'**
  String stateBotApproval(String name, String text);

  /// **'[off | 要求]'**
  String get stateCommandPlanHint;

  /// **'[目标 | clear | pause | resume]'**
  String get stateCommandGoalHint;

  /// **'没能读取「{name}」'**
  String stateShareReadFailed(String name);

  /// **'每条消息最多 {count} 个附件，请分几条发送'**
  String stateShareAttachmentLimit(int count);

  /// **'「{name}」太大，未添加'**
  String stateShareNamedFileTooLarge(String name);

  /// **'文字太长，只保留了前 {count} 字'**
  String stateShareTextTruncated(int count);

  /// **'不能小于 {bound}'**
  String stateSettingsMinimum(String bound);

  /// **'不能大于 {bound}'**
  String stateSettingsMaximum(String bound);

  /// **'需是 {bound} 的倍数'**
  String stateSettingsMultiple(String bound);

  /// **'至少 {count} 个字符'**
  String stateSettingsMinLength(int count);

  /// **'最多 {count} 个字符'**
  String stateSettingsMaxLength(int count);

  /// **'引擎拒绝了请求（{status}）'**
  String stateEngineHttpRejected(int status);

  /// **'{action}：没能连上引擎'**
  String stateGoalActionOffline(String action);

  /// **'插件目录暂时打不开（HTTP {status}）'**
  String stateMarketHttpError(int status);

  /// **'这个插件不支持当前的 DSH 版本（{version}）。'**
  String statePluginRuntimeIncompatible(String version);

  /// **'这个插件要求 DSH {wanted}，当前是 {current}。'**
  String statePluginRequiredVersion(String wanted, String current);

  /// **'没能连上安装源'**
  String get statePluginRegistryUnreachable;

  /// **'没能连上安装源（{registry}）'**
  String statePluginNamedRegistryUnreachable(String registry);

  /// **'等待允许：{builds}'**
  String statePluginBuildsPending(String builds);

  /// **'改用「{registry}」下载（第 {attempt}/{attempts} 个源）'**
  String statePluginRegistryProgress(String registry, int attempt, int attempts);

  /// **'服务暂时不可用（{status}）'**
  String stateProviderServiceUnavailable(int status);

  /// **'服务返回了 {status}'**
  String stateProviderServiceStatus(int status);

  /// **'渠道已保存，Key 没有存上：{reason}'**
  String stateProviderKeySaveFailed(String reason);

  /// **'{what}，可疑插件：{plugins}'**
  String stateSafeSuspectPlugins(String what, String plugins);

  /// **'{what}，启动检查没通过：{checks}'**
  String stateSafePreflightFailed(String what, String checks);

  /// **'、'**
  String get stateListSeparator;

  /// **'我的 DSH 正常模式出了问题（{what}）。请按「安全模式」说明排查原因，先用可逆的办法修好 web 配置，修完用 dsh-app-plugins trial 试启动验证，再告诉我改了什么。'**
  String stateSafeRepairPrompt(String what);

  /// **'新建自动化任务「{title}」：{rule}。\n只调用一次 schedule_create，参数原样使用；现在不要执行任务内容。\n\n```json\n{args}\n```'**
  String stateScheduleCreatePrompt(String title, String rule, String args);

  /// **'{action}：{reason}'**
  String stateActionReason(String action, String reason);

  /// **'运行：{value}'**
  String stateAlertPreviewRun(String value);

  /// **'写入：{value}'**
  String stateAlertPreviewWrite(String value);

  /// **'修改：{value}'**
  String stateAlertPreviewEdit(String value);

  /// **'打开：{value}'**
  String stateAlertPreviewOpen(String value);

  /// **'使用工具：{value}'**
  String stateAlertPreviewUse(String value);

  /// **'网页'**
  String get stateUiWeb;

  /// **'改用「{registry}」下载（第 {attempt} 个源）'**
  String statePluginRegistryProgressUnknown(String registry, int attempt);

  /// **'填写数字，如 128K'**
  String get stateProviderTokenCountInvalid;

  /// **'随时随刻，想go就Go！'**
  String get appSlogan;

  /// **'剪贴板里没有可粘贴的文字'**
  String get statePasteEmpty;

  /// **'未获粘贴权限，请再点一次「粘贴」'**
  String get statePasteDenied;

  /// **'粘贴弹窗还没关好，请先完成或取消再试'**
  String get statePasteBusy;

  /// **'读不到剪贴板，请重试或手动输入'**
  String get statePasteFailed;

  /// **'文件在会话工作区外，无法读取'**
  String get stateFileOutsideWorkspace;

  /// **'主机不允许读取这个文件'**
  String get stateFileAccessDenied;

  /// **'引擎未能保存附件，请检查主机的可用空间和写入权限'**
  String get stateAttachmentWriteFailed;

  /// **'引擎的图片编解码器不可用'**
  String get stateAttachmentCodecUnavailable;

  /// **'论坛连接被拒绝，稍后再试或切换网络'**
  String get stateForumRefused;

  /// **'论坛响应超时，稍后再试或切换网络'**
  String get stateForumTimedOut;

  /// **'无法与论坛建立安全连接'**
  String get stateForumTlsFailed;

  /// **'引擎未能写入凭据，请检查凭据文件和写入权限'**
  String get stateCredentialWriteRejected;

  /// **'缺少 API Key（MISSING_CREDENTIAL）'**
  String get stateMissingProviderCredential;

  /// **'连不上局域网服务。请检查 Base URL、服务监听地址，以及引擎所在设备的局域网访问权限和 VPN 设置。'**
  String get stateProviderLanUnreachable;

  /// **'主机拒绝保存渠道。请检查模型和协议是否兼容，以及主机配置目录的写入权限'**
  String get stateProviderWriteRejected;

  /// **'请填写 API Key，服务账号 JSON 需在主机上配置'**
  String get stateProviderKeyServiceAccount;

  /// **'请在详情中停用插件，重启这台主机的引擎后再试。'**
  String get statePluginStopProfile;

  /// **'插件依赖不兼容'**
  String get statePluginPackageMismatch;

  /// **'当前主机的 Node.js 或 pnpm 版本不符合要求。请查看详情中的版本要求，或选择兼容的插件版本。'**
  String get statePluginPackageEngine;

  /// **'这个软件包不支持当前主机的系统或处理器架构。请选择兼容的版本或换一台主机。'**
  String get statePluginPackagePlatform;

  /// **'主机缺少配套依赖，或版本不匹配。请在详情里查看缺少的软件包和所需版本。'**
  String get statePluginPackagePeers;

  /// **'这段对话的历史记录已损坏。请保留原记录并导出诊断包，暂时可在新对话中继续。'**
  String get stateChatCorrupt;

  /// **'约剩 {time}'**
  String stateChatSyncEta(String time);

  /// **'重试将从头下载。'**
  String get stateChatSyncRestartHint;

  /// **'先加载最近消息'**
  String get stateChatSyncRecent;

  /// **'已上传到当前工作区的文件：'**
  String get stateWorkspaceFilesHint;

  /// **'系统操作'**
  String get systemActionsTitle;

  /// **'让 AI 帮你打开应用和系统页面，随时可以关'**
  String get systemActionsSubtitle;

  /// **'已开启'**
  String get systemActionsReady;

  /// **'已开启，等本机引擎启动'**
  String get systemActionsWaitingEngine;

  /// **'已开启，回到 DSH Go 才能用'**
  String get systemActionsOffScreen;

  /// **'正在连接'**
  String get systemActionsConnecting;

  /// **'已开启，暂时连不上，正在重试'**
  String get systemActionsUnavailable;

  /// **'这个版本用不了'**
  String get systemActionsUnsupported;

  /// **'没能保存，再试一次'**
  String get systemActionsToggleFailed;

  /// **'只在 DSH Go 在屏幕上时有效'**
  String get systemActionsOnScreenTitle;

  /// **'系统限制后台执行这些操作。AI 打开别的应用后，需等你切回 DSH Go 才能继续。'**
  String get systemActionsOnScreenBody;

  /// **'能做的'**
  String get systemActionsCanTitle;

  /// **'打开应用或链接'**
  String get systemActionsCanOpen;

  /// **'应用要写包名，不能按名字找'**
  String get systemActionsCanOpenHint;

  /// **'日历、拨号、分享、导航'**
  String get systemActionsCanPages;

  /// **'打开系统界面，最后一步由你确认'**
  String get systemActionsCanPagesHint;

  /// **'部分系统设置页'**
  String get systemActionsCanSettings;

  /// **'移动网络、显示、声音、NFC 和本应用的通知'**
  String get systemActionsCanSettingsHint;

  /// **'发通知'**
  String get systemActionsCanNotify;

  /// **'发出去不代表你已经看到'**
  String get systemActionsCanNotifyHint;

  /// **'写剪贴板'**
  String get systemActionsCanClipboard;

  /// **'只写不读'**
  String get systemActionsCanClipboardHint;

  /// **'交还给你'**
  String get systemActionsCanHandoff;

  /// **'登录、验证码由你处理，做完点「继续」'**
  String get systemActionsCanHandoffHint;

  /// **'做不到的'**
  String get systemActionsCannotTitle;

  /// **'看屏幕、点按其他应用'**
  String get systemActionsCannotScreen;

  /// **'系统不允许'**
  String get systemActionsCannotScreenHint;

  /// **'读剪贴板、按名字找应用、短信'**
  String get systemActionsCannotOther;

  /// **'无可靠系统接口，AI 会直接提示不支持'**
  String get systemActionsCannotOtherHint;

  /// **'确认方式'**
  String get systemActionsConfirmTitle;

  /// **'跟随权限'**
  String get systemActionsConfirmValue;

  /// **'跟随对话权限：默认每次询问，「完全权限」下不问'**
  String get systemActionsConfirmHint;

  /// **'系统操作共用此处权限：「完全权限」时不询问，其余情况每次先问你。'**
  String get systemActionsPermissionNote;

  /// **'只记做了什么和结果，不记内容'**
  String get systemActionsLogHint;

  /// **'AI 用过的系统操作都会记在这里'**
  String get systemActionsLogEmptyHint;

  /// **'已打开界面'**
  String get systemActionsOpenedUi;

  /// **'结果未知'**
  String get systemActionsResultUnknown;

  /// **'不支持'**
  String get systemActionsNotSupported;

  /// **'没有执行'**
  String get systemActionsNotRun;

  /// **'开启系统操作前'**
  String get systemActionsDisclosureTitle;

  /// **'开启后，AI 可在对话里替你打开应用和系统页面，先了解这几点：'**
  String get systemActionsDisclosureIntro;

  /// **'能做什么'**
  String get systemActionsDisclosureWhatTitle;

  /// **'打开应用/链接及日历、拨号、分享、导航页，发通知、写剪贴板，或把步骤交还给你。\n\n若当前版本支持系统提醒，还可设闹钟和计时器。'**
  String get systemActionsDisclosureWhatBody;

  /// **'什么时候做'**
  String get systemActionsDisclosureWhenTitle;

  /// **'仅在对话需要且 DSH Go 位于前台时执行。默认每次询问，「完全权限」对话除外。'**
  String get systemActionsDisclosureWhenBody;

  /// **'发给谁'**
  String get systemActionsDisclosureWhoTitle;

  /// **'执行结果会回到对话，并发送给当前所选模型。'**
  String get systemActionsDisclosureWhoBody;

  /// **'不会做什么'**
  String get systemActionsDisclosureNeverTitle;

  /// **'不看屏幕、不点按其他应用、不读剪贴板；拨号、分享、建日程的最后一步由你确认。'**
  String get systemActionsDisclosureNeverBody;

  /// **'怎么停'**
  String get systemActionsDisclosureStopTitle;

  /// **'随时可在此关闭；交还提示里也可点「停止」。'**
  String get systemActionsDisclosureStopBody;

  /// **'轮到你来操作'**
  String get systemActionsHandoffTitle;

  /// **'处理完切回 DSH Go 点「继续」。「继续」仅代表你已确认，AI 看不到其他应用里的操作。'**
  String get systemActionsHandoffNote;

  /// **'操作未生效，如果提示还在请再点一次'**
  String get systemActionsHandoffFailed;

  /// **'已打开界面，但无法确认后续是否办完。'**
  String get systemActionsResultOpened;

  /// **'你点了「继续」——仅表示你已确认，不代表其他应用里的步骤已完成。'**
  String get systemActionsResultContinued;

  /// **'通知已发出，不确定你有没有看到。'**
  String get systemActionsResultNotified;

  /// **'已交给系统提醒，到点由系统触发，不会唤醒引擎。'**
  String get systemActionsResultReminder;

  /// **'文字已写入剪贴板。'**
  String get systemActionsResultClipboard;

  /// **'调用可能已发出但结果未知。不会自动重试，请自行确认实际状态。'**
  String get systemActionsResultUnknownDetail;

  /// **'鸿蒙版不支持这个动作，没有执行。'**
  String get systemActionsResultUnsupported;

  /// **'DSH Go 不在屏幕上，没有执行。'**
  String get systemActionsResultOffScreen;

  /// **'系统操作未开或暂连不上，未执行。请到「设置 → 系统操作」查看。'**
  String get systemActionsResultUnavailable;

  /// **'已停止。'**
  String get systemActionsResultStopped;

  /// **'等待超时，没有结果。'**
  String get systemActionsResultTimeout;

  /// **'没有执行。'**
  String get systemActionsResultNotRun;

  /// **'系统操作'**
  String get catalogSystemActions;

  /// **'打开应用和系统页面'**
  String get catalogSystemActionsSummary;

  /// **'手机操控,操作手机,代操作,打开应用,打开链接,日历,拨号,分享,导航,发通知,写剪贴板,交还,闹钟,计时器'**
  String get searchKwSystemActions;

  /// **'酒馆'**
  String get tavernTitle;

  /// **'导入'**
  String get tavernImport;

  /// **'还没有角色'**
  String get tavernEmptyTitle;

  /// **'挑一张角色卡入座，或把 DeepSeek 里的旧对话接过来'**
  String get tavernEmptyMessage;

  /// **'继续'**
  String get tavernContinue;

  /// **'角色'**
  String get tavernCharacters;

  /// **'已导入「{name}」'**
  String tavernImported(String name);

  /// **'这是一本世界书，不是角色卡'**
  String get tavernImportLorebook;

  /// **'这张卡读不出来'**
  String get tavernImportFailed;

  /// **'这个角色已经不在了'**
  String get tavernCharacterGone;

  /// **'删除角色'**
  String get tavernDeleteCharacter;

  /// **'删除「{name}」？'**
  String tavernDeleteCharacterTitle(String name);

  /// **'它的对话也会一起删掉。'**
  String get tavernDeleteCharacterMessage;

  /// **'开场白'**
  String get tavernGreeting;

  /// **'开场白 {index}/{count}'**
  String tavernGreetingOf(int index, int count);

  /// **'开始'**
  String get tavernStart;

  /// **'继续上次'**
  String get tavernContinueLast;

  /// **'用这个开场白开始新对话'**
  String get tavernStartNew;

  /// **'对话'**
  String get tavernChats;

  /// **'{count} 条消息'**
  String tavernMessageCount(int count);

  /// **'作者说明'**
  String get tavernCreatorNotes;

  /// **'设定'**
  String get tavernDefinition;

  /// **'对{name}说…'**
  String tavernComposerHint(String name);

  /// **'正在回复…'**
  String get tavernReplying;

  /// **'就绪'**
  String get tavernReady;

  /// **'预览 · 示例回复'**
  String get tavernPreviewStatus;

  /// **'重新生成'**
  String get tavernRegenerate;

  /// **'接着写'**
  String get tavernContinueReply;

  /// **'删除这条及以后'**
  String get tavernDeleteFrom;

  /// **'上一个回答'**
  String get tavernPrevious;

  /// **'下一个回答'**
  String get tavernNext;

  /// **'先在酒馆设置里配好模型：填 DeepSeek API Key，或加一个渠道'**
  String get tavernErrorNoKey;

  /// **'还没配模型：填 DeepSeek Key，或加一个渠道'**
  String get tavernKeyMissing;

  /// **'去配置'**
  String get tavernKeyMissingAction;

  /// **'API Key 不对，去设置里检查一下'**
  String get tavernErrorBadKey;

  /// **'模型现在有点忙，稍后再试'**
  String get tavernErrorBusy;

  /// **'连不上，检查网络后重试'**
  String get tavernErrorNetwork;

  /// **'对话太长了，超出了模型的上下文'**
  String get tavernErrorTooLong;

  /// **'撞到回复字数上限了。可以直接「接着写」，或在预设里把上限调大。'**
  String get tavernCutShort;

  /// **'回复有一部分被内容过滤拦下了。'**
  String get tavernFiltered;

  /// **'DeepSeek 账户余额不足，充值后再试'**
  String get tavernErrorBalance;

  /// **'模型不接受这次请求的参数'**
  String get tavernErrorParameters;

  /// **'模型不接受这次请求的参数：{detail}'**
  String tavernErrorParametersDetail(String detail);

  /// **'出错了：{detail}'**
  String tavernErrorDetail(String detail);

  /// **'酒馆设置'**
  String get tavernSettings;

  /// **'模型'**
  String get tavernSettingsModel;

  /// **'Flash'**
  String get tavernModelFlash;

  /// **'V4 Pro'**
  String get tavernModelPro;

  /// **'思考'**
  String get tavernThinking;

  /// **'回复前先想一想'**
  String get tavernThinkingSubtitle;

  /// **'DeepSeek API Key'**
  String get tavernApiKey;

  /// **'已填'**
  String get tavernApiKeySet;

  /// **'未填'**
  String get tavernApiKeyMissing;

  /// **'删除对话'**
  String get tavernDeleteChat;

  /// **'删除这段对话？'**
  String get tavernDeleteChatTitle;

  /// **'删除后就找不回来了。'**
  String get tavernDeleteChatMessage;

  /// **'{count, plural, =1{删除这条消息？} other{删除这 {count} 条消息？}}'**
  String tavernDeleteFromTitle(int count);

  /// **'从这条到最新的消息（含备选和分支）会一并永久删除，无法找回。'**
  String get tavernDeleteFromMessage;

  /// **'切到了另一条分支'**
  String get tavernSwitchedBranch;

  /// **'撤销'**
  String get tavernUndo;

  /// **'显示'**
  String get tavernSettingsDisplay;

  /// **'预设'**
  String get tavernPresets;

  /// **'导入预设'**
  String get tavernPresetImport;

  /// **'SillyTavern 默认预设'**
  String get tavernPresetStDefault;

  /// **'没选预设时用它'**
  String get tavernPresetStDefaultNote;

  /// **'默认'**
  String get tavernPresetDefault;

  /// **'设为默认'**
  String get tavernPresetSetDefault;

  /// **'不再作为默认'**
  String get tavernPresetUnsetDefault;

  /// **'导出预设'**
  String get tavernPresetExport;

  /// **'删除预设'**
  String get tavernPresetDelete;

  /// **'删除预设「{name}」？'**
  String tavernPresetDeleteTitle(String name);

  /// **'用它的对话会改用默认预设。删除后就找不回来了。'**
  String get tavernPresetDeleteMessage;

  /// **'已导入「{name}」'**
  String tavernPresetImported(String name);

  /// **'已导入「{name}」，有 {count} 处提示'**
  String tavernPresetImportedWithIssues(String name, int count);

  /// **'没能导入：{reason}'**
  String tavernPresetImportFailed(String reason);

  /// **'这个文件不是文本'**
  String get tavernPresetNotText;

  /// **'支持导入 SillyTavern 预设 JSON 或 dsh-preset-enhance 分享包。'**
  String get tavernPresetsEmptyMessage;

  /// **'分享包'**
  String get tavernPresetEnvelope;

  /// **'{count} 个'**
  String tavernPresetCount(int count);

  /// **'正则'**
  String get tavernRegex;

  /// **'导入正则'**
  String get tavernRegexImport;

  /// **'开'**
  String get tavernRegexOn;

  /// **'关'**
  String get tavernRegexOff;

  /// **'启用'**
  String get tavernRegexEnable;

  /// **'停用'**
  String get tavernRegexDisable;

  /// **'导出正则'**
  String get tavernRegexExport;

  /// **'删除正则'**
  String get tavernRegexDelete;

  /// **'删除正则「{name}」？'**
  String tavernRegexDeleteTitle(String name);

  /// **'导入了 {count} 条正则'**
  String tavernRegexImported(int count);

  /// **'这里运行不了，已跳过'**
  String get tavernRegexIncompatible;

  /// **'还没有全局正则'**
  String get tavernRegexEmpty;

  /// **'可以导入 SillyTavern 导出的正则 JSON，一条或一组'**
  String get tavernRegexEmptyMessage;

  /// **'未命名'**
  String get tavernRegexUnnamed;

  /// **'{count} 条'**
  String tavernRegexCount(int count);

  /// **'世界书'**
  String get tavernLorebooks;

  /// **'导入世界书'**
  String get tavernLorebookImport;

  /// **'全局'**
  String get tavernLorebookGlobal;

  /// **'对所有对话生效'**
  String get tavernLorebookBindGlobal;

  /// **'不再对所有对话生效'**
  String get tavernLorebookUnbindGlobal;

  /// **'导出世界书'**
  String get tavernLorebookExport;

  /// **'删除世界书'**
  String get tavernLorebookDelete;

  /// **'删除世界书「{name}」？'**
  String tavernLorebookDeleteTitle(String name);

  /// **'绑定它的地方会跳过它。删除后就找不回来了。'**
  String get tavernLorebookDeleteMessage;

  /// **'已导入「{name}」，{count} 条'**
  String tavernLorebookImported(String name, int count);

  /// **'还没有独立世界书'**
  String get tavernLorebooksEmpty;

  /// **'可以导入 SillyTavern 导出的世界书 JSON'**
  String get tavernLorebooksEmptyMessage;

  /// **'{count} 本'**
  String tavernLorebookCount(int count);

  /// **'编辑预设'**
  String get tavernPresetEdit;

  /// **'参数'**
  String get tavernPresetParams;

  /// **'提示词（按发送顺序）'**
  String get tavernPresetPrompts;

  /// **'占位'**
  String get tavernPresetMarker;

  /// **'这个预设没写提示词顺序，发送时用 SillyTavern 的默认顺序。'**
  String get tavernPresetPromptsEmpty;

  /// **'导入体检'**
  String get tavernReport;

  /// **'能用'**
  String get tavernVerdictUsable;

  /// **'部分能用'**
  String get tavernVerdictPartial;

  /// **'只保留，不执行'**
  String get tavernVerdictPreserve;

  /// **'检查于 {time}'**
  String tavernReportChecked(String time);

  /// **'资料改过了，这份体检是旧的'**
  String get tavernReportStale;

  /// **'重新检查'**
  String get tavernReportRecheck;

  /// **'还没有体检'**
  String get tavernReportNone;

  /// **'这份资料是加体检之前导入的，检查一下就有了。'**
  String get tavernReportNoneMessage;

  /// **'检查一下'**
  String get tavernReportCheckNow;

  /// **'建议显示方式：原生'**
  String get tavernReportRender0;

  /// **'建议显示方式：单条消息里的网页'**
  String get tavernReportRender1;

  /// **'建议显示方式：整页画布'**
  String get tavernReportRender2;

  /// **'里面有'**
  String get tavernReportCounts;

  /// **'没执行或要留意的'**
  String get tavernReportFindings;

  /// **'没有要留意的'**
  String get tavernReportNoFindings;

  /// **'这段对话用的预设'**
  String get tavernPresetForChat;

  /// **'跟随默认'**
  String get tavernPresetFollow;

  /// **'跟随默认（{name}）'**
  String tavernPresetFollowDefault(String name);

  /// **'在 资源库 › 预设 里导入以后，就能给这段对话换别的。'**
  String get tavernPresetPickerEmpty;

  /// **'书架'**
  String get tavernSectionShelf;

  /// **'对话'**
  String get tavernSectionChats;

  /// **'资源库'**
  String get tavernSectionLibrary;

  /// **'我的'**
  String get tavernSectionMe;

  /// **'还没有对话'**
  String get tavernNoChats;

  /// **'去书架挑位角色，开聊第一局吧。'**
  String get tavernNoChatsMessage;

  /// **'生成'**
  String get tavernSettingsGeneration;

  /// **'上下文上限'**
  String get tavernMaxContext;

  /// **'回复上限'**
  String get tavernMaxReply;

  /// **'温度'**
  String get tavernTemperature;

  /// **'上下文越长记性越好，但每轮也越贵（单位 token）。这里改默认预设，自带预设的对话不受影响。'**
  String get tavernGenerationNote;

  /// **'排版'**
  String get tavernLayout;

  /// **'气泡'**
  String get tavernLayoutBubble;

  /// **'小说'**
  String get tavernLayoutNovel;

  /// **'你'**
  String get tavernYou;

  /// **'搜索角色、作者、标签'**
  String get tavernSearchHint;

  /// **'全部'**
  String get tavernAllTags;

  /// **'没有符合的角色'**
  String get tavernNoMatch;

  /// **'视觉小说'**
  String get tavernLayoutVisualNovel;

  /// **'角色详情'**
  String get tavernCharacterDetails;

  /// **'这段对话的排版'**
  String get tavernChatLayout;

  /// **'跟随酒馆设置'**
  String get tavernFollowSettings;

  /// **'记录'**
  String get tavernLog;

  /// **'编辑角色'**
  String get tavernEditCharacter;

  /// **'名字不能空着'**
  String get tavernNameNeeded;

  /// **'基本'**
  String get tavernFieldsBasics;

  /// **'昵称'**
  String get tavernFieldNickname;

  /// **'填了的话，对话里用它称呼角色'**
  String get tavernFieldNicknameHelp;

  /// **'标签'**
  String get tavernFieldTags;

  /// **'用逗号隔开'**
  String get tavernFieldTagsHelp;

  /// **'作者'**
  String get tavernFieldCreator;

  /// **'版本'**
  String get tavernFieldVersion;

  /// **'描述'**
  String get tavernFieldDescription;

  /// **'性格'**
  String get tavernFieldPersonality;

  /// **'场景'**
  String get tavernFieldScenario;

  /// **'开场白 {n}'**
  String tavernGreetingNumber(int n);

  /// **'新对话可以从任意一条开场白开始。'**
  String get tavernFieldGreetingsNote;

  /// **'加一条开场白'**
  String get tavernAddGreeting;

  /// **'更多字段'**
  String get tavernMoreFields;

  /// **'示例对话、系统提示、历史后指令'**
  String get tavernMoreFieldsSubtitle;

  /// **'示例对话'**
  String get tavernFieldExamples;

  /// **'每段示例用一行 <START> 开头'**
  String get tavernFieldExamplesHelp;

  /// **'提示词'**
  String get tavernFieldPrompts;

  /// **'填了就替换预设里对应的那一段；留空用预设的。'**
  String get tavernFieldPromptsNote;

  /// **'系统提示'**
  String get tavernFieldSystemPrompt;

  /// **'历史后指令'**
  String get tavernFieldPostHistory;

  /// **'写给看卡的人，不发给模型。'**
  String get tavernFieldNotesNote;

  /// **'卡里另有 {count} 项不支持编辑（世界书、扩展等），保存时原样保留，不影响已有对话。'**
  String tavernEditKeeps(int count);

  /// **'保存后，已有的对话不会变。'**
  String get tavernEditKeepsChats;

  /// **'人设'**
  String get tavernPersonas;

  /// **'人设'**
  String get tavernPersona;

  /// **'新建人设'**
  String get tavernPersonaNew;

  /// **'还没有人设'**
  String get tavernPersonasEmpty;

  /// **'人设就是你在故事里的身份——填个名字和简介，角色就知道你是谁。'**
  String get tavernPersonasEmptyMessage;

  /// **'长按可设为默认或删除'**
  String get tavernPersonasNote;

  /// **'不再作为默认'**
  String get tavernPersonaUnsetDefault;

  /// **'设为默认人设'**
  String get tavernPersonaSetDefault;

  /// **'删除「{name}」？'**
  String tavernPersonaDeleteTitle(String name);

  /// **'用它的对话会改用默认人设，已经写下的内容不变。'**
  String get tavernPersonaDeleteMessage;

  /// **'编辑人设'**
  String get tavernPersonaEdit;

  /// **'换头像'**
  String get tavernPersonaPickAvatar;

  /// **'去掉头像'**
  String get tavernPersonaRemoveAvatar;

  /// **'没能用上这张图片'**
  String get tavernPersonaAvatarFailed;

  /// **'角色怎么称呼你'**
  String get tavernPersonaNameHint;

  /// **'你是谁、什么样子、和角色的关系'**
  String get tavernPersonaDescriptionHelp;

  /// **'比如：镇上新来的医生，话不多，总拎着一个旧皮箱。'**
  String get tavernPersonaDescriptionHint;

  /// **'没单独选人设的对话都用它'**
  String get tavernPersonaDefaultSubtitle;

  /// **'删除人设'**
  String get tavernPersonaDelete;

  /// **'没有人设'**
  String get tavernPersonaNone;

  /// **'以「{name}」的身份'**
  String tavernPersonaAs(String name);

  /// **'这段对话里你是'**
  String get tavernPersonaForChat;

  /// **'跟随默认'**
  String get tavernPersonaFollowDefault;

  /// **'管理人设'**
  String get tavernPersonasManage;

  /// **'你'**
  String get tavernSettingsYou;

  /// **'默认人设'**
  String get tavernDefaultPersona;

  /// **'未设置'**
  String get tavernPersonaNotSet;

  /// **'无'**
  String get tavernLibraryNone;

  /// **'名字'**
  String get tavernFieldName;

  /// **'酒馆没能打开'**
  String get tavernOpenFailed;

  /// **'酒馆数据没能打开，先重试一下；还不行就重启 App。'**
  String get tavernOpenFailedMessage;

  /// **'导出角色卡（PNG）'**
  String get tavernExportPng;

  /// **'SillyTavern 等酒馆都能导入'**
  String get tavernExportPngSubtitle;

  /// **'导出为 JSON'**
  String get tavernExportJson;

  /// **'没能导出这张卡'**
  String get tavernExportFailed;

  /// **'这一回合发了什么'**
  String get tavernInspectTitle;

  /// **'看看发了什么'**
  String get tavernInspectMenu;

  /// **'上一回合发了什么'**
  String get tavernInspectLatest;

  /// **'这条没有记录'**
  String get tavernInspectNone;

  /// **'开场白、接上引擎之前的消息和示例回复没有检视记录。'**
  String get tavernInspectNoneMessage;

  /// **'概况'**
  String get tavernInspectSummary;

  /// **'类型'**
  String get tavernInspectKind;

  /// **'发送'**
  String get tavernTurnSend;

  /// **'代写'**
  String get tavernTurnImpersonate;

  /// **'结果'**
  String get tavernInspectStatus;

  /// **'准备中'**
  String get tavernInspectPreparing;

  /// **'已发出'**
  String get tavernInspectReady;

  /// **'完成'**
  String get tavernInspectCompleted;

  /// **'失败'**
  String get tavernInspectFailed;

  /// **'提示词'**
  String get tavernInspectPrompt;

  /// **'{count} tokens'**
  String tavernTokens(int count);

  /// **'约 {count} tokens'**
  String tavernTokensAbout(int count);

  /// **'上下文预算剩余'**
  String get tavernInspectBudget;

  /// **'模型报告的用量'**
  String get tavernInspectUsage;

  /// **'没报告'**
  String get tavernInspectNoUsage;

  /// **'输入 {prompt}（缓存 {hit}）· 输出 {completion}'**
  String tavernInspectUsageValue(int prompt, int hit, int completion);

  /// **'估算费用'**
  String get tavernInspectCost;

  /// **'按 DeepSeek 官方价，高峰时段'**
  String get tavernInspectCostPeak;

  /// **'按 DeepSeek 官方价，低谷时段（半价）'**
  String get tavernInspectCostOffPeak;

  /// **'发出去的 {count} 段'**
  String tavernInspectSegments(int count);

  /// **'按发送顺序。点开看全文，长按复制。'**
  String get tavernInspectSegmentsNote;

  /// **'世界书命中 {count} 条'**
  String tavernInspectWorld(int count);

  /// **'关键词「{key}」'**
  String tavernInspectWorldKey(String key);

  /// **'没发出去的 {count} 段'**
  String tavernInspectExcluded(int count);

  /// **'关着'**
  String get tavernExcludeDisabled;

  /// **'不在这种生成里'**
  String get tavernExcludeTrigger;

  /// **'对模型隐藏'**
  String get tavernExcludeHidden;

  /// **'系统消息'**
  String get tavernExcludeSystem;

  /// **'超出上下文预算'**
  String get tavernExcludeHistoryBudget;

  /// **'示例超出预算'**
  String get tavernExcludeExampleBudget;

  /// **'系统'**
  String get tavernRoleSystem;

  /// **'你'**
  String get tavernRoleUser;

  /// **'角色'**
  String get tavernRoleCharacter;

  /// **'预设'**
  String get tavernSourcePreset;

  /// **'角色卡'**
  String get tavernSourceCard;

  /// **'世界书'**
  String get tavernSourceWorld;

  /// **'人设'**
  String get tavernSourcePersona;

  /// **'对话'**
  String get tavernSourceHistory;

  /// **'控制'**
  String get tavernSourceControl;

  /// **'帮我写'**
  String get tavernWriteForMe;

  /// **'对模型隐藏'**
  String get tavernHide;

  /// **'让模型看到'**
  String get tavernUnhide;

  /// **'模型看不到这条'**
  String get tavernHiddenFromModel;

  /// **'试试示范卡'**
  String get tavernTrySample;

  /// **'导入聊天记录'**
  String get tavernImportChats;

  /// **'SillyTavern 的 .jsonl，可以一次选几个'**
  String get tavernImportChatsSubtitle;

  /// **'只能导入 .jsonl 聊天记录'**
  String get tavernOnlyJsonl;

  /// **'没能导入：{detail}'**
  String tavernImportChatsFailed(String detail);

  /// **'导入了 {count} 段对话'**
  String tavernImportedChats(int count);

  /// **'导入时注意到'**
  String get tavernImportNoticesTitle;

  /// **'导出聊天记录'**
  String get tavernExportChat;

  /// **'没能导出这段对话'**
  String get tavernExportChatFailed;

  /// **'世界书'**
  String get tavernLorebook;

  /// **'卡里自带的条目'**
  String get tavernLorebookSubtitle;

  /// **'搜索条目名称、关键词和正文'**
  String get tavernLorebookSearch;

  /// **'{count} 条'**
  String tavernLorebookEntries(int count);

  /// **'对话里提到关键词时，对应条目会带进提示词；「常驻」的每次都带。'**
  String get tavernLorebookNote;

  /// **'关键词：{keys}'**
  String tavernLorebookKeys(String keys);

  /// **'常驻'**
  String get tavernLorebookConstant;

  /// **'已关'**
  String get tavernLorebookOff;

  /// **'这张卡没有世界书'**
  String get tavernLorebookEmpty;

  /// **'从文件导入'**
  String get tavernImportFromFile;

  /// **'角色卡、预设、世界书等，自动识别'**
  String get tavernImportFromFileSubtitle;

  /// **'从链接导入'**
  String get tavernImportFromLink;

  /// **'Chub、RisuRealm 或卡文件的链接'**
  String get tavernImportFromLinkSubtitle;

  /// **'这不是一个网址'**
  String get tavernLinkInvalid;

  /// **'下载失败，检查网络或链接'**
  String get tavernLinkFailed;

  /// **'下载失败（HTTP {status}）'**
  String tavernLinkStatus(int status);

  /// **'这是网页不是卡文件。Chub / RisuRealm 角色页可直接贴，其他站请找到「下载」拿 .png 或 .json 直链。'**
  String get tavernLinkIsPage;

  /// **'站上没有这个角色，可能删了或没公开'**
  String get tavernLinkSiteMissing;

  /// **'快速回复'**
  String get tavernQuickReplies;

  /// **'还没有快速回复'**
  String get tavernQuickRepliesEmpty;

  /// **'显示在输入框上方：单击直接发送，长按先填入输入框修改。'**
  String get tavernQuickRepliesNote;

  /// **'加一条'**
  String get tavernQuickReplyAdd;

  /// **'比如：*环顾四周，看有没有别人*'**
  String get tavernQuickReplyHint;

  /// **'{count} 条'**
  String tavernQuickReplyCount(int count);

  /// **'编辑消息'**
  String get tavernEditMessage;

  /// **'背景图'**
  String get tavernBackground;

  /// **'无'**
  String get tavernBackgroundNone;

  /// **'换一张'**
  String get tavernBackgroundChange;

  /// **'去掉背景图'**
  String get tavernBackgroundRemove;

  /// **'掷骰'**
  String get tavernDice;

  /// **'个数'**
  String get tavernDiceCount;

  /// **'加值'**
  String get tavernDiceModifier;

  /// **'少一个骰子'**
  String get tavernDiceFewer;

  /// **'多一个骰子'**
  String get tavernDiceMore;

  /// **'加值减 1'**
  String get tavernDiceModifierDown;

  /// **'加值加 1'**
  String get tavernDiceModifierUp;

  /// **'掷'**
  String get tavernDiceRoll;

  /// **'再掷一次'**
  String get tavernDiceAgain;

  /// **'放进输入框'**
  String get tavernDiceUse;

  /// **'🎲 {notation} 掷出 {total}{working}'**
  String tavernDiceLine(String notation, int total, String working);

  /// **'（{working}）'**
  String tavernDiceWorking(String working);

  /// **'故事书'**
  String get tavernStorybook;

  /// **'导出成故事书'**
  String get tavernStorybookMenu;

  /// **'书名'**
  String get tavernStorybookTitle;

  /// **'{name}的故事'**
  String tavernStorybookDefaultTitle(String name);

  /// **'{character} 和 {you}'**
  String tavernStorybookByline(String character, String you);

  /// **'整本'**
  String get tavernStorybookWhole;

  /// **'一共 {count} 句，隐藏的消息不放进去'**
  String tavernStorybookWholeNote(int count);

  /// **'电子书（EPUB）'**
  String get tavernStorybookEpub;

  /// **'纯文本（TXT）'**
  String get tavernStorybookText;

  /// **'长图'**
  String get tavernStorybookImage;

  /// **'放最近'**
  String get tavernStorybookLatest;

  /// **'{count} 句'**
  String tavernStorybookLines(int count);

  /// **'存到相册'**
  String get tavernStorybookSave;

  /// **'分享长图'**
  String get tavernStorybookShare;

  /// **'前面还有 {count} 句没放进图里，整段请导出电子书。'**
  String tavernStorybookEarlier(int count);

  /// **'…… 前面还有 {count} 句 ……'**
  String tavernStorybookEarlierShort(int count);

  /// **'用 DSH Go 酒馆写成'**
  String get tavernStorybookMadeWith;

  /// **'目录'**
  String get tavernStorybookContents;

  /// **'第 {n} 章'**
  String tavernStorybookChapter(int n);

  /// **'已存到相册'**
  String get tavernStorybookSaved;

  /// **'没能导出，再试一次'**
  String get tavernStorybookFailed;

  /// **'Live2D 形象'**
  String get tavernLive2d;

  /// **'视觉小说排版里代替卡面'**
  String get tavernLive2dSubtitle;

  /// **'未导入'**
  String get tavernLive2dNone;

  /// **'已导入'**
  String get tavernLive2dSet;

  /// **'导入好了，切到视觉小说排版就能看到她。'**
  String get tavernLive2dImported;

  /// **'换一个'**
  String get tavernLive2dReplace;

  /// **'去掉 Live2D 形象'**
  String get tavernLive2dRemove;

  /// **'手机还没装 Live2D 运行库，先去伙伴小屋装个形象或导完整素材包吧。'**
  String get tavernLive2dNoRuntime;

  /// **'正文字号'**
  String get tavernTextSize;

  /// **'小'**
  String get tavernTextSmall;

  /// **'中'**
  String get tavernTextMedium;

  /// **'大'**
  String get tavernTextLarge;

  /// **'特大'**
  String get tavernTextHuge;

  /// **'行距'**
  String get tavernLineHeight;

  /// **'紧凑'**
  String get tavernLineTight;

  /// **'适中'**
  String get tavernLineNormal;

  /// **'宽松'**
  String get tavernLineLoose;

  /// **'*她把陶杯推到你面前，炉火在她眼里跳了一下。*\n\n「这么晚了还在赶路？外头的雪今晚停不了，你要是赶路，最好等天亮。」'**
  String get tavernReadingSample;

  /// **'配色'**
  String get tavernPalette;

  /// **'素'**
  String get tavernPalettePlain;

  /// **'暖'**
  String get tavernPaletteEmber;

  /// **'冷'**
  String get tavernPaletteOcean;

  /// **'粉'**
  String get tavernPaletteRose;

  /// **'逐字速度'**
  String get tavernTextSpeed;

  /// **'慢'**
  String get tavernTextSlow;

  /// **'中'**
  String get tavernTextNormal;

  /// **'快'**
  String get tavernTextFast;

  /// **'立即'**
  String get tavernTextInstant;

  /// **'视觉小说发送后留在当前页'**
  String get tavernVnHoldPage;

  /// **'翻页继续阅读，或点「跳过」看最新消息'**
  String get tavernVnHoldPageHint;

  /// **'自动'**
  String get tavernVnAuto;

  /// **'跳过'**
  String get tavernVnSkip;

  /// **'舞台'**
  String get tavernStage;

  /// **'本局'**
  String get tavernStageSession;

  /// **'正在用'**
  String get tavernSessionUsing;

  /// **'外观'**
  String get tavernSessionLook;

  /// **'更多'**
  String get tavernSessionMore;

  /// **'音乐和音效'**
  String get tavernAudio;

  /// **'背景音乐'**
  String get tavernAudioBgm;

  /// **'音效'**
  String get tavernAudioAmbient;

  /// **'没在放'**
  String get tavernAudioNothing;

  /// **'播放'**
  String get tavernAudioPlay;

  /// **'暂停'**
  String get tavernAudioPause;

  /// **'播放方式'**
  String get tavernAudioMode;

  /// **'单曲'**
  String get tavernAudioModeOne;

  /// **'列表'**
  String get tavernAudioModeAll;

  /// **'随机'**
  String get tavernAudioModeShuffle;

  /// **'放一首'**
  String get tavernAudioModeOnce;

  /// **'音量'**
  String get tavernAudioVolume;

  /// **'让角色卡播放'**
  String get tavernAudioAllow;

  /// **'加一首背景音乐'**
  String get tavernAudioAdd;

  /// **'背景音乐的链接'**
  String get tavernAudioAddTitle;

  /// **'填音频直链（mp3、ogg 等），加入本局背景音乐列表。'**
  String get tavernAudioAddNote;

  /// **'加入'**
  String get tavernAudioAddConfirm;

  /// **'要以 http:// 或 https:// 开头'**
  String get tavernAudioAddInvalid;

  /// **'状态'**
  String get tavernStageState;

  /// **'导演'**
  String get tavernStageDirector;

  /// **'本回合'**
  String get tavernStageTurn;

  /// **'这张卡还没有状态'**
  String get tavernStageStateEmpty;

  /// **'卡里定义了状态，好感、属性、背包等就会显示在这里。'**
  String get tavernStageStateNote;

  /// **'导演还没上场'**
  String get tavernStageDirectorEmpty;

  /// **'导演会读剧情，给下一回合留提示，并在输入框上方给出三条建议。'**
  String get tavernStageDirectorNote;

  /// **'还没有可看的回合'**
  String get tavernStageTurnNone;

  /// **'提示词'**
  String get tavernStageTokensIn;

  /// **'缓存命中'**
  String get tavernStageCache;

  /// **'回复'**
  String get tavernStageTokensOut;

  /// **'这回合用上的世界书'**
  String get tavernStageWorld;

  /// **'这回合没有条目被触发'**
  String get tavernStageWorldNone;

  /// **'看完整的检视'**
  String get tavernStageInspect;

  /// **'无'**
  String get tavernLorebookNone;

  /// **'绑定的世界书'**
  String get tavernLorebooksBound;

  /// **'这个角色的每段对话都会用'**
  String get tavernLorebooksBoundCharacter;

  /// **'用这个人设的对话都会用'**
  String get tavernLorebooksBoundPersona;

  /// **'这段对话的世界书'**
  String get tavernLorebookForChat;

  /// **'「{name}」的世界书'**
  String tavernLorebookForCharacter(String name);

  /// **'用「{name}」时的世界书'**
  String tavernLorebookForPersona(String name);

  /// **'只对这段对话。「全局」的对所有对话都生效。'**
  String get tavernLorebookChatNote;

  /// **'这个角色的每段对话都会用，卡自带的世界书照常一起用。'**
  String get tavernLorebookCharacterNote;

  /// **'你用这个人设时，每段对话都会用。'**
  String get tavernLorebookPersonaNote;

  /// **'资源库里还没有世界书'**
  String get tavernLorebookPickEmpty;

  /// **'去资源库导入'**
  String get tavernLorebookOpenLibrary;

  /// **'已删除的世界书'**
  String get tavernLorebookMissing;

  /// **'还绑着，生成时会跳过；关掉就解除'**
  String get tavernLorebookMissingSubtitle;

  /// **'调整顺序'**
  String get tavernPresetOrder;

  /// **'拖右侧把手排序。提示词按此顺序发出，关闭的项留在原位。'**
  String get tavernPresetOrderNote;

  /// **'已关'**
  String get tavernPresetPromptOff;

  /// **'预填充'**
  String get tavernPrefill;

  /// **'回复从这段开头'**
  String get tavernPrefillOn;

  /// **'模型接着这段往下写'**
  String get tavernPrefillOnSubtitle;

  /// **'开头的文字'**
  String get tavernPrefillText;

  /// **'还没写'**
  String get tavernPrefillTextEmpty;

  /// **'放在'**
  String get tavernPrefillTarget;

  /// **'正文'**
  String get tavernPrefillContent;

  /// **'思考'**
  String get tavernPrefillReasoning;

  /// **'选「思考」仅在开思考时生效，否则放进正文；「接着写」不用预填。'**
  String get tavernPrefillNote;

  /// **'空着'**
  String get tavernPresetPromptEmpty;

  /// **'{seconds} 秒'**
  String tavernThinkingSeconds(int seconds);

  /// **'{count, plural, =1{删掉了 1 条} other{删掉了 {count} 条}}'**
  String tavernDeletedCount(int count);

  /// **'从这条到最新一条，连同它们的备选回复和分支。删完几秒内可以撤销。'**
  String get tavernDeleteFromUndoable;

  /// **'没能撤销'**
  String get tavernUndoFailed;

  /// **'每条回复下显示用量和费用'**
  String get tavernShowUsage;

  /// **'显示输入/输出 token；DeepSeek 模型额外按官方分时价估算费用'**
  String get tavernShowUsageSubtitle;

  /// **'输入 {input} · 输出 {output}'**
  String tavernUsageLine(int input, int output);

  /// **'输入 {input}（命中缓存 {cached}）· 输出 {output}'**
  String tavernUsageLineCached(int input, int cached, int output);

  /// **'约 {usd}'**
  String tavernUsageCost(String usd);

  /// **'不到 {usd}'**
  String tavernUsageCostUnder(String usd);

  /// **'单回合费用提醒'**
  String get tavernCostAlert;

  /// **'单轮按 DeepSeek 官方价估算超过此线时在输入框上方提醒（其他模型不估）'**
  String get tavernCostAlertSubtitle;

  /// **'关'**
  String get tavernCostAlertOff;

  /// **'这一回合{cost}，超过了提醒线 {line}'**
  String tavernCostAlertNotice(String cost, String line);

  /// **'在对话里搜索'**
  String get tavernSearchChat;

  /// **'一句话、一个词'**
  String get tavernSearchChatHint;

  /// **'搜索本局全部分支和隐藏消息（不搜思考过程），点结果看全文。'**
  String get tavernSearchChatIdle;

  /// **'没有找到「{query}」'**
  String tavernSearchChatNone(String query);

  /// **'{count, plural, =1{找到 1 条} other{找到 {count} 条，新的在前}}'**
  String tavernSearchChatFound(int count);

  /// **'只删这一条'**
  String get tavernDeleteOne;

  /// **'只删除这一条消息？'**
  String get tavernDeleteOneTitle;

  /// **'后面的消息都留着，接到它前面那条上。这样删除不能撤销。'**
  String get tavernDeleteOneMessage;

  /// **'加一条'**
  String get tavernLorebookAdd;

  /// **'这张卡还没有世界书。加一条，聊到关键词时自动把设定带给模型。'**
  String get tavernLorebookStart;

  /// **'新条目'**
  String get tavernLorebookEntryNew;

  /// **'编辑条目'**
  String get tavernLorebookEntryEdit;

  /// **'条目名'**
  String get tavernLorebookFieldName;

  /// **'只给你看，方便找；不发给模型。'**
  String get tavernLorebookFieldNameHelp;

  /// **'关键词'**
  String get tavernLorebookFieldKeys;

  /// **'对话里出现其中任何一个，就把内容带进提示词。用逗号隔开。'**
  String get tavernLorebookFieldKeysHelp;

  /// **'次关键词'**
  String get tavernLorebookFieldSecondary;

  /// **'填了的话，再按下面「次关键词怎么算」筛一遍才带进去。'**
  String get tavernLorebookFieldSecondaryHelp;

  /// **'内容'**
  String get tavernLorebookFieldContent;

  /// **'不管有没有提到关键词，每次都带上'**
  String get tavernLorebookFieldConstantSubtitle;

  /// **'启用'**
  String get tavernLorebookFieldEnabled;

  /// **'放在'**
  String get tavernLorebookFieldPosition;

  /// **'角色设定前'**
  String get tavernLorebookBeforeChar;

  /// **'角色设定后'**
  String get tavernLorebookAfterChar;

  /// **'顺序'**
  String get tavernLorebookFieldOrder;

  /// **'数字大的排在前面，也先带进去。'**
  String get tavernLorebookFieldOrderHelp;

  /// **'删除这一条'**
  String get tavernLorebookEntryDelete;

  /// **'删除条目「{name}」？'**
  String tavernLorebookEntryDeleteTitle(String name);

  /// **'这一条会从卡里删掉，删除后就找不回来了。'**
  String get tavernLorebookEntryDeleteMessage;

  /// **'旁白'**
  String get tavernNarrator;

  /// **'换种方式发'**
  String get tavernSendOptions;

  /// **'只发，不回复'**
  String get tavernSendOnly;

  /// **'以旁白身份发'**
  String get tavernNarrate;

  /// **'没能发出去'**
  String get tavernSendFailed;

  /// **'变量'**
  String get tavernStateVariables;

  /// **'宏（如 {{setvar}}）记下的变量，到当前这条为止。点一项可查看或修改。'**
  String get tavernStateVariablesNote;

  /// **'数据'**
  String get tavernData;

  /// **'备份整个酒馆'**
  String get tavernBackup;

  /// **'角色卡、对话、预设、世界书、人设和设置，打成一个 zip'**
  String get tavernBackupSubtitle;

  /// **'正在备份…'**
  String get tavernBackingUp;

  /// **'备份好了：{count} 个文件，{size}'**
  String tavernBackedUp(int count, String size);

  /// **'没能备份：{error}'**
  String tavernBackupFailed(String error);

  /// **'从备份恢复'**
  String get tavernRestore;

  /// **'用一份备份替换现在的酒馆'**
  String get tavernRestoreSubtitle;

  /// **'用这份备份替换现在的酒馆？'**
  String get tavernRestoreTitle;

  /// **'备份将覆盖当前全部角色、对话、预设和设置（建议先备份留底）。备份损坏时不会动现有数据。'**
  String get tavernRestoreMessage;

  /// **'恢复'**
  String get tavernRestoreAction;

  /// **'正在恢复…'**
  String get tavernRestoring;

  /// **'恢复好了：{count} 个文件'**
  String tavernRestored(int count);

  /// **'没能恢复，现在的数据没动：{error}'**
  String tavernRestoreFailed(String error);

  /// **'测一下'**
  String get tavernLoreTest;

  /// **'测一下世界书'**
  String get tavernLoreTestTitle;

  /// **'说一句话'**
  String get tavernLoreTestInput;

  /// **'比如你希望它带出某一条时会说的话'**
  String get tavernLoreTestHint;

  /// **'仅测这一句加常驻条目（不计历史、粘性与冷却），不调用模型。'**
  String get tavernLoreTestNote;

  /// **'会带进提示词的（{count}）'**
  String tavernLoreTestHits(int count);

  /// **'这句话不会带出任何条目。'**
  String get tavernLoreTestNone;

  /// **'超出了世界书的预算，排在后面的条目没放进去。'**
  String get tavernLoreTestOverflow;

  /// **'没能测：{error}'**
  String tavernLoreTestFailed(String error);

  /// **'关键词{keys}'**
  String tavernLoreReasonKeys(String keys);

  /// **'粘性，还在生效'**
  String get tavernLoreReasonSticky;

  /// **'装饰器'**
  String get tavernLoreReasonDecorator;

  /// **'倒数第 {depth} 条消息处'**
  String tavernLoreAtDepth(int depth);

  /// **'作者注释旁'**
  String get tavernLoreNearNote;

  /// **'示例对话旁'**
  String get tavernLoreNearExamples;

  /// **'出口'**
  String get tavernLoreOutlet;

  /// **'顺序 {order}'**
  String tavernLoreOrder(String order);

  /// **'分支'**
  String get tavernBranches;

  /// **'每行是一段直线剧情，缩进行是从上一行末尾岔出的分支。点击切换或改名，非当前分支可删。'**
  String get tavernBranchesNote;

  /// **'这段对话还没有消息。'**
  String get tavernBranchesEmpty;

  /// **'{count} 条'**
  String tavernBranchCount(int count);

  /// **'到「{text}」'**
  String tavernBranchUntil(String text);

  /// **'正在看'**
  String get tavernBranchCurrent;

  /// **'切到这条分支'**
  String get tavernBranchSwitch;

  /// **'后面接着它上次走到的地方'**
  String get tavernBranchSwitchSubtitle;

  /// **'给这条分支起名'**
  String get tavernBranchName;

  /// **'改名'**
  String get tavernBranchRename;

  /// **'比如：地下室那条线'**
  String get tavernBranchNameHint;

  /// **'只给你看，方便找；留空就去掉名字。'**
  String get tavernBranchNameCaption;

  /// **'切到了这条分支'**
  String get tavernBranchSwitched;

  /// **'没能完成：{error}'**
  String tavernBranchFailed(String error);

  /// **'用卡自带的样式'**
  String get tavernCardTheme;

  /// **'卡里写的强调色、名字颜色、默认排版和背景；关掉就都按这里的设置'**
  String get tavernCardThemeSubtitle;

  /// **'排序'**
  String get tavernShelfSort;

  /// **'最近聊过'**
  String get tavernShelfOrderRecent;

  /// **'名字'**
  String get tavernShelfOrderName;

  /// **'最近导入'**
  String get tavernShelfOrderImported;

  /// **'收藏'**
  String get tavernFavorite;

  /// **'取消收藏'**
  String get tavernUnfavorite;

  /// **'已收藏'**
  String get tavernFavorited;

  /// **'搜对话：角色、标题、最后一句'**
  String get tavernChatSearchHint;

  /// **'没有符合的对话'**
  String get tavernNoChatMatch;

  /// **'对话'**
  String get tavernCharacterTabChats;

  /// **'设定'**
  String get tavernCharacterTabCard;

  /// **'配置'**
  String get tavernCharacterTabSetup;

  /// **'这张卡没有写设定和说明。'**
  String get tavernCharacterNoDefinition;

  /// **'小说排版段首空两格'**
  String get tavernNovelIndent;

  /// **'像书里那样，每段开头空两个字'**
  String get tavernNovelIndentSubtitle;

  /// **'选择'**
  String get tavernShelfSelect;

  /// **'已选 {count} 个'**
  String tavernShelfPicked(int count);

  /// **'导出选中的角色卡'**
  String get tavernShelfExport;

  /// **'删除这 {count} 个角色？'**
  String tavernDeleteCharactersTitle(int count);

  /// **'全部'**
  String get tavernQuickRepliesAll;

  /// **'管理快速回复'**
  String get tavernQuickRepliesManage;

  /// **'让{name}接着说'**
  String tavernSpeakNext(String name);

  /// **'模型与连接'**
  String get tavernSettingsConnection;

  /// **'默认预设'**
  String get tavernDefaultPreset;

  /// **'新对话用的预设'**
  String get tavernDefaultPresetPick;

  /// **'改「{name}」的参数'**
  String tavernGenerationInPreset(String name);

  /// **'新对话默认用「{name}」，上下文、回复长度和温度去该预设里改；自带预设的对话不受影响。'**
  String tavernGenerationPresetNote(String name);

  /// **'自动清理新请求详情'**
  String get tavernPromptLimit;

  /// **'开启后，每段对话只保留最近两次成功请求的完整内容。以前保存的内容不受影响。'**
  String get tavernPromptLimitHint;

  /// **'清理旧请求详情'**
  String get tavernPromptCleanup;

  /// **'保留每段对话最近两次成功请求的详情，压缩数据库'**
  String get tavernPromptCleanupHint;

  /// **'每段对话保留最近两次成功请求的详情。更早的完整提示词将永久删除，聊天内容、分支和用量统计都会保留。需要留底的话，请先备份整个酒馆。'**
  String get tavernPromptCleanupConfirm;

  /// **'正在清理请求详情并压缩数据库…'**
  String get tavernPromptCleaning;

  /// **'已清理 {count} 条请求详情，释放 {size}'**
  String tavernPromptCleaned(int count, String size);

  /// **'已清理 {count} 条请求详情。压缩未完成，腾出空间后可再次清理。'**
  String tavernPromptCompactFailed(int count);

  /// **'酒馆正忙，请等生成或备份结束后再清理'**
  String get tavernPromptCleanupBusy;

  /// **'没能清理请求详情，请稍后重试'**
  String get tavernPromptCleanupFailed;

  /// **'未保留完整提示词'**
  String get tavernPromptMissing;

  /// **'管理角色卡存储'**
  String get tavernCardStorage;

  /// **'无法读写角色卡文件。请检查存储空间和权限。若文件损坏或缺失，请先从备份恢复。'**
  String get tavernCardStorageFileFailed;

  /// **'按占用空间从大到小排列，无需打开角色卡就能删除'**
  String get tavernCardStorageHint;

  /// **'存储占用'**
  String get tavernStorage;

  /// **'正在计算…'**
  String get tavernStorageCounting;

  /// **'角色卡'**
  String get tavernStorageCharacters;

  /// **'对话、预设和人设'**
  String get tavernStorageChats;

  /// **'Live2D 形象'**
  String get tavernStorageLive2d;

  /// **'背景图、世界书、正则和设置'**
  String get tavernStorageOther;

  /// **'全部数据只存在本机，换机或卸载前记得先「备份整个酒馆」。'**
  String get tavernStorageNote;

  /// **'在 资源库 › 预设 里导入以后，就能换成别的。'**
  String get tavernDefaultPresetEmpty;

  /// **'加了 {count} 条快速回复'**
  String tavernQuickRepliesAdded(int count);

  /// **'加了 {count} 条快速回复；{skipped} 条是 ST 的斜杠命令，没有加'**
  String tavernQuickRepliesAddedSkipped(int count, int skipped);

  /// **'这份聊天记录没写是哪个角色的，到角色页里导入它'**
  String get tavernImportChatNoName;

  /// **'书架上找不到唯一的「{name}」，到角色页里导入这段聊天'**
  String tavernImportChatNoCharacter(String name);

  /// **'{count} 段对话导入到了「{name}」'**
  String tavernImportedChatsTo(int count, String name);

  /// **'认不出 {name} 是什么文件'**
  String tavernImportUnknown(String name);

  /// **'{name} 没能导入：{reason}'**
  String tavernImportFileFailed(String name, String reason);

  /// **'消息里的网页'**
  String get tavernIslands;

  /// **'把卡里的 HTML/样式（状态栏、面板）放进独立网页渲染；关掉按纯文本显示'**
  String get tavernIslandsSubtitle;

  /// **'安全'**
  String get tavernSettingsSafety;

  /// **'网页里不运行卡的脚本'**
  String get tavernIslandNoScripts;

  /// **'让预设自己加载 SPreset'**
  String get tavernSPresetExternal;

  /// **'默认用内置 SPreset，不加载外部脚本；开启后改用预设自带源'**
  String get tavernSPresetExternalSubtitle;

  /// **'卡自带的 JavaScript 不运行；要靠脚本动起来的状态栏会停住'**
  String get tavernIslandNoScriptsSubtitle;

  /// **'网页不联网'**
  String get tavernIslandOffline;

  /// **'只用卡里自带的图片和字体，不从网上加载任何东西'**
  String get tavernIslandOfflineSubtitle;

  /// **'本局用量'**
  String get tavernSessionUsage;

  /// **'当前分支 {count} 条回复的合计，换掉的备选不算'**
  String tavernSessionUsageNote(int count);

  /// **'还没有模型报告过用量'**
  String get tavernSessionUsageNone;

  /// **'约 {usd}（按 DeepSeek 官方峰谷价估算；法定节假日全天低谷，估算会略偏高）'**
  String tavernSessionUsageCost(String usd);

  /// **'约 {usd}，按 DeepSeek 官方价估算'**
  String tavernStageCost(String usd);

  /// **'{count} 条回复用的模型不在价目表里，没算进费用'**
  String tavernSessionUsageUnpriced(int count);

  /// **'配好模型就能开始'**
  String get tavernComposerNoKey;

  /// **'自己写一个角色'**
  String get tavernWriteOwn;

  /// **'从一张空白卡开始'**
  String get tavernWriteOwnSubtitle;

  /// **'新角色'**
  String get tavernNewCharacterName;

  /// **'到对话里这一条'**
  String get tavernSearchGoTo;

  /// **'书签'**
  String get tavernBookmarks;

  /// **'加书签'**
  String get tavernBookmarkAdd;

  /// **'去掉书签'**
  String get tavernBookmarkRemove;

  /// **'加了书签，在 舞台 › 本局 › 书签 里找'**
  String get tavernBookmarkAdded;

  /// **'书签去掉了'**
  String get tavernBookmarkRemoved;

  /// **'还没有书签'**
  String get tavernBookmarksEmpty;

  /// **'长按一条消息，选「加书签」'**
  String get tavernBookmarksEmptyMessage;

  /// **'那一条已经不在了，书签去掉了'**
  String get tavernBookmarkGone;

  /// **'用量统计'**
  String get tavernUsageStats;

  /// **'每段对话用了多少 token、约多少钱'**
  String get tavernUsageStatsSubtitle;

  /// **'所有对话当前线上的回复合计；换掉的备选不算'**
  String get tavernUsageAllNote;

  /// **'{count} 条回复 · 回复 {completion}'**
  String tavernUsageChatReplies(int count, String completion);

  /// **'还没有可以这样做的回复'**
  String get tavernSlashNoReply;

  /// **'试一下'**
  String get tavernRegexTest;

  /// **'查找'**
  String get tavernRegexTestFind;

  /// **'替换为'**
  String get tavernRegexTestReplace;

  /// **'一段文字'**
  String get tavernRegexTestInput;

  /// **'粘一段回复进来试试'**
  String get tavernRegexTestHint;

  /// **'仅在本机试跑这条规则（忽略作用域与开关），不调用模型。'**
  String get tavernRegexTestNote;

  /// **'{{char}} 这类宏这里不展开，照字面算。'**
  String get tavernRegexTestMacros;

  /// **'没有匹配，原样不变'**
  String get tavernRegexTestNone;

  /// **'替换后（{count} 处）'**
  String tavernRegexTestResult(int count);

  /// **'没能试：{reason}'**
  String tavernRegexTestFailed(String reason);

  /// **'到当前这条消息为止。点一项可查看或修改，改动随这条消息回退。'**
  String get tavernStateNote;

  /// **'还没有记录，下面是初始值。'**
  String get tavernStatePreview;

  /// **'变了'**
  String get tavernStateChanged;

  /// **'剧透 · 点开看'**
  String get tavernStateHidden;

  /// **'整体'**
  String get tavernStateWhole;

  /// **'改'**
  String get tavernStateEdit;

  /// **'这段文字原样保存'**
  String get tavernStateEditText;

  /// **'写 JSON：数字、true / false、\"带引号的文字\"、[…]、{…}'**
  String get tavernStateEditJson;

  /// **'这不是有效的 JSON，没有改'**
  String get tavernStateEditBad;

  /// **'改好了'**
  String get tavernStateEditSaved;

  /// **'值没变'**
  String get tavernStateEditSame;

  /// **'没改成：{reason}'**
  String tavernStateEditRefused(String reason);

  /// **'自动导演'**
  String get tavernDirectorAuto;

  /// **'只对这段对话。每隔几个回合多请求一次模型，会多用一些额度。'**
  String get tavernDirectorAutoNote;

  /// **'让导演想一想'**
  String get tavernDirectorRun;

  /// **'导演在想…'**
  String get tavernDirectorRunning;

  /// **'让下一拍影响回复'**
  String get tavernDirectorInjectBeat;

  /// **'关闭后仍可查看下一拍、选用建议。自动和手动生成的下一拍都不会加入提示词。'**
  String get tavernDirectorInjectBeatNote;

  /// **'下一拍'**
  String get tavernDirectorBeat;

  /// **'你可以…'**
  String get tavernDirectorSuggestions;

  /// **'点一条放进输入框'**
  String get tavernDirectorSuggestionsNote;

  /// **'导演笔记'**
  String get tavernDirectorNotes;

  /// **'基于之前的剧情，仅供参考。'**
  String get tavernDirectorStale;

  /// **'上次没想成：{reason}'**
  String tavernDirectorFailed(String reason);

  /// **'没能做到：{reason}'**
  String tavernDirectorRunFailed(String reason);

  /// **'从这里分叉'**
  String get tavernBranchHere;

  /// **'回到了这一条，后面的内容留在「分支」里'**
  String get tavernBranchedHere;

  /// **'没能回到这一条'**
  String get tavernBranchHereFailed;

  /// **'{count} 项'**
  String tavernStateItems(int count);

  /// **'搜变量'**
  String get tavernStateSearch;

  /// **'没有符合的'**
  String get tavernStateNoMatch;

  /// **'后台记录'**
  String get tavernRuns;

  /// **'记录状态变动、导演、卡事件与剧情运行日志（最新在上，最多 100 条），点一条看详情。'**
  String get tavernRunsNote;

  /// **'还没有记录'**
  String get tavernRunsEmpty;

  /// **'改了状态，或者导演跑过以后，会记在这里。'**
  String get tavernRunsEmptyMessage;

  /// **'你改的'**
  String get tavernRunUser;

  /// **'模型改的'**
  String get tavernRunModel;

  /// **'卡的规则'**
  String get tavernRunRules;

  /// **'回合中断'**
  String get tavernRunStopped;

  /// **'导演'**
  String get tavernRunDirector;

  /// **'导演没成'**
  String get tavernRunDirectorFailed;

  /// **'卡事件'**
  String get tavernRunEvent;

  /// **'剧情'**
  String get tavernRunStory;

  /// **'秘密'**
  String get tavernRunSecret;

  /// **'没收下'**
  String get tavernRunNotKept;

  /// **'那条消息已删'**
  String get tavernRunGone;

  /// **'等 {count} 处'**
  String tavernRunMore(int count);

  /// **'缓存'**
  String get tavernInspectCache;

  /// **'和上一回合同前缀'**
  String get tavernInspectCacheKept;

  /// **'从第 {index} 段起变了'**
  String tavernInspectCacheBroken(int index);

  /// **'本地对比显示，从首个差异处到末尾约 {tokens} tokens。实际缓存命中量以服务返回的用量为准。'**
  String tavernInspectCacheMiss(int tokens);

  /// **'从这里起与上一回合不同'**
  String get tavernInspectCacheBreak;

  /// **'ST'**
  String get tavernPaletteSt;

  /// **'ST 主题：{name}'**
  String tavernStTheme(String name);

  /// **'配色选「ST」时，对话引号和 *动作* 用它的颜色；对比度太低会自动调清。'**
  String get tavernStThemeNote;

  /// **'导入 ST 主题'**
  String get tavernStThemeImport;

  /// **'从 SillyTavern 导出的主题文件里取引号和斜体的颜色，和它的自定义 CSS。'**
  String get tavernStThemeImportNote;

  /// **'用它的自定义 CSS'**
  String get tavernStThemeCss;

  /// **'配色选「ST」时套用到整页画布，覆盖默认样式；排版乱了关掉就行，颜色还在。'**
  String get tavernStThemeCssSubtitle;

  /// **'移除'**
  String get tavernStThemeRemove;

  /// **'换成了 ST 主题「{name}」的配色'**
  String tavernStThemeImported(String name);

  /// **'「{name}」里没有能用的引号、斜体颜色或自定义 CSS'**
  String tavernStThemeNoColors(String name);

  /// **'内容'**
  String get tavernPromptContent;

  /// **'谁说'**
  String get tavernPromptRole;

  /// **'系统'**
  String get tavernPromptRoleSystem;

  /// **'用户'**
  String get tavernPromptRoleUser;

  /// **'助手'**
  String get tavernPromptRoleAssistant;

  /// **'位置'**
  String get tavernPromptPosition;

  /// **'按顺序'**
  String get tavernPromptRelative;

  /// **'对话中'**
  String get tavernPromptInChat;

  /// **'深度'**
  String get tavernPromptDepth;

  /// **'插到倒数第 {depth} 条消息前（0 为最末尾），同 ST 的「对话中」。'**
  String tavernPromptDepthNote(int depth);

  /// **'照预设的顺序放，和 ST 的「相对」一样。'**
  String get tavernPromptRelativeNote;

  /// **'对话中 · 深度 {depth}'**
  String tavernPromptPlace(int depth);

  /// **'同深度的先后'**
  String get tavernPromptOrder;

  /// **'同一深度有几条时，数字小的在前（默认 100）。'**
  String get tavernPromptOrderNote;

  /// **'不让角色卡覆盖'**
  String get tavernPromptForbid;

  /// **'角色卡自带的系统提示词不会替换这一条。'**
  String get tavernPromptForbidMain;

  /// **'角色卡自带的历史后指令不会替换这一条。'**
  String get tavernPromptForbidJailbreak;

  /// **'常用'**
  String get tavernLoreCommon;

  /// **'更多'**
  String get tavernLoreMore;

  /// **'作者注前'**
  String get tavernLorePosAnTop;

  /// **'作者注后'**
  String get tavernLorePosAnBottom;

  /// **'示例前'**
  String get tavernLorePosExampleTop;

  /// **'示例后'**
  String get tavernLorePosExampleBottom;

  /// **'出口'**
  String get tavernLorePosOutlet;

  /// **'次关键词怎么算'**
  String get tavernLoreLogic;

  /// **'含任一'**
  String get tavernLoreLogicAndAny;

  /// **'全都含'**
  String get tavernLoreLogicAndAll;

  /// **'都不含'**
  String get tavernLoreLogicNotAny;

  /// **'不全含'**
  String get tavernLoreLogicNotAll;

  /// **'触发概率'**
  String get tavernLoreProbability;

  /// **'区分大小写'**
  String get tavernLoreCase;

  /// **'整词匹配'**
  String get tavernLoreWhole;

  /// **'默认'**
  String get tavernLoreDefault;

  /// **'是'**
  String get tavernLoreYes;

  /// **'否'**
  String get tavernLoreNo;

  /// **'按深度'**
  String get tavernLorePosDepth;

  /// **'看条目、改条目'**
  String get tavernLibraryBookOpen;

  /// **'改动写回这本书；绑定了它的地方，下一回合就用新内容。'**
  String get tavernLibraryBookNote;

  /// **'删掉这条分支'**
  String get tavernBranchDelete;

  /// **'删掉这条分支？'**
  String get tavernBranchDeleteTitle;

  /// **'将删除此分支及子分支共 {count} 条消息，几秒内可撤销，不影响当前主线。'**
  String tavernBranchDeleteMessage(int count);

  /// **'{from}的信'**
  String tavernLetterFrom(String from);

  /// **'一封信'**
  String get tavernLetter;

  /// **'展开'**
  String get tavernComponentMore;

  /// **'收起'**
  String get tavernComponentLess;

  /// **'获得'**
  String get tavernItemTaken;

  /// **'线索'**
  String get tavernClue;

  /// **'{from} 发来消息'**
  String tavernPhoneFrom(String from);

  /// **'一条消息'**
  String get tavernPhoneMessage;

  /// **'检定：{skill}'**
  String tavernRollCheck(String skill);

  /// **'掷骰'**
  String get tavernRoll;

  /// **'成功'**
  String get tavernRollSuccess;

  /// **'失败'**
  String get tavernRollFailure;

  /// **'这里有一个小游戏，现在还不能在这里玩'**
  String get tavernGameHere;

  /// **'{name}回复了'**
  String tavernCanvasReplied(String name);

  /// **'这张卡的变量更新有问题'**
  String get tavernMvuIssues;

  /// **'这一层的变量没有更新完，正文已经保留'**
  String get tavernMvuUnfinished;

  /// **'编辑规则'**
  String get tavernRegexEdit;

  /// **'名字'**
  String get tavernRegexFieldName;

  /// **'写法 /规则/标志，如 /(早安|晚安)/gi'**
  String get tavernRegexFieldFindHelp;

  /// **'\$1 是第一组，{{match}} 是整段匹配'**
  String get tavernRegexFieldReplaceHelp;

  /// **'先去掉的字'**
  String get tavernRegexFieldTrim;

  /// **'每行一个；替换之前先从匹配到的字里删掉'**
  String get tavernRegexFieldTrimHelp;

  /// **'用在'**
  String get tavernRegexPlacement;

  /// **'你的话'**
  String get tavernRegexPlaceUser;

  /// **'回复'**
  String get tavernRegexPlaceAi;

  /// **'斜杠命令'**
  String get tavernRegexPlaceSlash;

  /// **'世界书'**
  String get tavernRegexPlaceWorld;

  /// **'思考'**
  String get tavernRegexPlaceReasoning;

  /// **'改哪一份'**
  String get tavernRegexPhase;

  /// **'原文'**
  String get tavernRegexPhaseWrite;

  /// **'只改显示'**
  String get tavernRegexPhaseDisplay;

  /// **'只改发出'**
  String get tavernRegexPhasePrompt;

  /// **'显示和发出'**
  String get tavernRegexPhaseBoth;

  /// **'原文：改写存下的消息；只改显示：存档不变；只改发出：只改发给模型的那份'**
  String get tavernRegexPhaseNote;

  /// **'最浅'**
  String get tavernRegexMinDepth;

  /// **'最深'**
  String get tavernRegexMaxDepth;

  /// **'空着就是不限；0 是最新一条'**
  String get tavernRegexDepthHelp;

  /// **'查找里的宏'**
  String get tavernRegexSubstitute;

  /// **'不展开'**
  String get tavernRegexSubstituteNone;

  /// **'原样展开'**
  String get tavernRegexSubstituteRaw;

  /// **'转义后展开'**
  String get tavernRegexSubstituteEscaped;

  /// **'编辑消息时也跑'**
  String get tavernRegexRunOnEdit;

  /// **'启用这条规则'**
  String get tavernRegexFieldEnabled;

  /// **'已保存。这条规则在这里跑不了，用的时候会跳过'**
  String get tavernRegexSavedIncompatible;

  /// **'这条规则已经不在了，回列表刷新一下'**
  String get tavernRegexGone;

  /// **'用到了宏，要到运行时才知道能不能跑'**
  String get tavernRegexDeferred;

  /// **'用现在填的试一下'**
  String get tavernRegexTryDraft;

  /// **'不限'**
  String get tavernRegexDepthAny;

  /// **'整页画布（试用）'**
  String get tavernCanvas;

  /// **'{count} 个卡片脚本要在整页画布里运行'**
  String tavernCardScriptsHint(int count);

  /// **'打开'**
  String get tavernCardScriptsHintAction;

  /// **'显示方式'**
  String get tavernRender;

  /// **'仅管此角色单人聊。状态栏/美化需选网页或画布，卡脚本仅在画布运行'**
  String get tavernRenderSubtitle;

  /// **'文字'**
  String get tavernRenderText;

  /// **'消息网页'**
  String get tavernRenderIslands;

  /// **'整页画布'**
  String get tavernRenderCanvas;

  /// **'整局放进一张 ST 结构网页，样式可跨消息生效并运行卡脚本（不想跑脚本就开上方禁用项）。视觉小说不用它。'**
  String get tavernCanvasSubtitle;

  /// **'画面重新加载了'**
  String get tavernCanvasReloaded;

  /// **'省电渲染'**
  String get tavernLowPower;

  /// **'去掉卡片网页里的模糊和循环动画，手机更流畅'**
  String get tavernLowPowerSubtitle;

  /// **'{name} 在说'**
  String tavernGroupSpeaking(String name);

  /// **'接着是 {names}'**
  String tavernGroupThen(String names);

  /// **'这一轮没人接话。点上面的名字，让谁来说。'**
  String get tavernGroupNoSpeakers;

  /// **'让大家接着说'**
  String get tavernGroupSpeakNext;

  /// **'新建群聊'**
  String get tavernGroupNew;

  /// **'谁在里面'**
  String get tavernGroupMembers;

  /// **'按点选的顺序排，第一个是主持'**
  String get tavernGroupMembersNote;

  /// **'主持'**
  String get tavernGroupHost;

  /// **'群名'**
  String get tavernGroupTitle;

  /// **'怎么轮流说'**
  String get tavernGroupActivation;

  /// **'自然'**
  String get tavernGroupNatural;

  /// **'按顺序'**
  String get tavernGroupListOrder;

  /// **'随机'**
  String get tavernGroupRandom;

  /// **'手动'**
  String get tavernGroupManual;

  /// **'导演'**
  String get tavernGroupDirector;

  /// **'像 SillyTavern：被点到名的先说，其余看各自的话多话少'**
  String get tavernGroupNaturalNote;

  /// **'每轮按名单从头轮一遍（静音的跳过）。'**
  String get tavernGroupListOrderNote;

  /// **'每轮随机挑一个这轮还没说过的人。'**
  String get tavernGroupRandomNote;

  /// **'谁也不自己开口；点输入框上面的名字，让谁说谁说。'**
  String get tavernGroupManualNote;

  /// **'由导演按剧情点名下一位。'**
  String get tavernGroupDirectorNote;

  /// **'至少选两个角色'**
  String get tavernGroupPickTwo;

  /// **'建群（{count} 人）'**
  String tavernGroupCreate(int count);

  /// **'没能建群：{reason}'**
  String tavernGroupCreateFailed(String reason);

  /// **'群'**
  String get tavernGroupTag;

  /// **'{count} 人'**
  String tavernGroupMemberCount(int count);

  /// **'群聊设置'**
  String get tavernGroupSettings;

  /// **'每轮最多几人'**
  String get tavernGroupMaxSpeakers;

  /// **'可以接着自己说'**
  String get tavernGroupSelfResponses;

  /// **'刚说完的人这一轮还能再说'**
  String get tavernGroupSelfResponsesNote;

  /// **'主持是「{name}」，故事共用的状态记在它的卡上'**
  String tavernGroupHostNote(String name);

  /// **'静音'**
  String get tavernGroupMuted;

  /// **'不会自己开口；点名时照样说。'**
  String get tavernGroupMutedNote;

  /// **'话多话少'**
  String get tavernGroupTalkativeness;

  /// **'「自然」轮流时，越高越容易开口。'**
  String get tavernGroupTalkativenessNote;

  /// **'用辅助模型'**
  String get tavernGroupHelperModel;

  /// **'适合配角：自动模式在 DeepSeek 用 Flash（不思考），其他渠道用主模型。'**
  String get tavernGroupHelperModelNote;

  /// **'往前挪'**
  String get tavernGroupMoveUp;

  /// **'往后挪'**
  String get tavernGroupMoveDown;

  /// **'移出群聊'**
  String get tavernGroupRemove;

  /// **'加一个角色'**
  String get tavernGroupAdd;

  /// **'书架上的角色都在群里了'**
  String get tavernGroupNoOthers;

  /// **'角色卡不在了'**
  String get tavernGroupUnavailable;

  /// **'没能保存：{reason}'**
  String tavernGroupSaveFailed(String reason);

  /// **'这已经不是群聊了'**
  String get tavernGroupErrorNotGroup;

  /// **'这个角色的卡不在了'**
  String get tavernGroupErrorCharacterNotFound;

  /// **'这个角色已经在群里了'**
  String get tavernGroupErrorMemberExists;

  /// **'这个角色已经不在群里了'**
  String get tavernGroupErrorMemberNotFound;

  /// **'成员不能重复，群里至少要有一个角色'**
  String get tavernGroupErrorInvalidMembers;

  /// **'话多程度要在 0 到 1 之间'**
  String get tavernGroupErrorInvalidTalkativeness;

  /// **'每轮至少要有一个人说话'**
  String get tavernGroupErrorInvalidLimit;

  /// **'排的顺序和群里的成员对不上，请重新打开再排'**
  String get tavernGroupErrorInvalidOrder;

  /// **'这个角色是一个群聊的群主，先删掉那个群聊'**
  String get tavernGroupErrorHostInUse;

  /// **'群聊的名字不能只有空白'**
  String get tavernGroupErrorInvalidTitle;

  /// **'🎲 {dice}：结果还没确认'**
  String tavernToolRollUnsettled(String dice);

  /// **'🎲 {dice}：没有掷'**
  String tavernToolRollNotDone(String dice);

  /// **'目标 {target}，成功'**
  String tavernToolRollPass(int target);

  /// **'目标 {target}，没过'**
  String tavernToolRollFail(int target);

  /// **'想记住：「{text}」'**
  String tavernToolMemory(String text);

  /// **'记住'**
  String get tavernToolMemoryAccept;

  /// **'不用'**
  String get tavernToolMemoryReject;

  /// **'等这一回合写完再定'**
  String get tavernToolMemoryStaged;

  /// **'现在不能确认：{reason}'**
  String tavernToolMemoryIneligible(String reason);

  /// **'已记住'**
  String get tavernToolMemoryAccepted;

  /// **'已按自动设置记住'**
  String get tavernToolMemoryAuto;

  /// **'没有记'**
  String get tavernToolMemoryRejected;

  /// **'这一回合没有正常写完，没有记'**
  String get tavernToolMemoryInactive;

  /// **'上次的决定还没确认上'**
  String get tavernToolMemoryWaiting;

  /// **'没记上：{reason}'**
  String tavernToolMemoryNotApplied(String reason);

  /// **'没确认上：{detail}'**
  String tavernToolMemoryFailed(String detail);

  /// **'它已经变了，刷新后再定'**
  String get tavernToolReasonRevision;

  /// **'已经定过了'**
  String get tavernToolReasonResolved;

  /// **'对话已经变了'**
  String get tavernToolReasonContext;

  /// **'那条回复被删了'**
  String get tavernToolReasonDeleted;

  /// **'那条回复改过了'**
  String get tavernToolReasonChanged;

  /// **'不在现在这条线上'**
  String get tavernToolReasonBranch;

  /// **'已经失效'**
  String get tavernToolReasonInactive;

  /// **'原因不明'**
  String get tavernToolReasonUnknown;

  /// **'工具'**
  String get tavernToolPolicy;

  /// **'让角色掷骰'**
  String get tavernToolPolicyRoll;

  /// **'回复里要掷骰时，由酒馆来掷，点数记下来'**
  String get tavernToolPolicyRollSubtitle;

  /// **'让角色记事'**
  String get tavernToolPolicyRemember;

  /// **'角色觉得值得记住的事，按下面的方式记进记忆'**
  String get tavernToolPolicyRememberSubtitle;

  /// **'记事方式'**
  String get tavernToolPolicyMode;

  /// **'先问我'**
  String get tavernToolPolicyModeAsk;

  /// **'自动'**
  String get tavernToolPolicyModeAuto;

  /// **'设置里有一部分读不懂，对应的工具先关着'**
  String get tavernToolPolicyDiagnostics;

  /// **'仅在 DeepSeek 且关闭思考时生效，改后下轮起效；角色卡也可单独关掉。'**
  String get tavernToolPolicyNote;

  /// **'没改成：{detail}'**
  String tavernToolPolicyFailed(String detail);

  /// **'这局的工具'**
  String get tavernChatTools;

  /// **'跟设置'**
  String get tavernChatToolFollow;

  /// **'开'**
  String get tavernChatToolOn;

  /// **'关'**
  String get tavernChatToolOff;

  /// **'这局实际：掷骰{roll}，记事{remember}'**
  String tavernChatToolNow(String roll, String remember);

  /// **'酒馆设置里关着的，这里打开也不算'**
  String get tavernChatToolHeld;

  /// **'{count} 次请求'**
  String tavernInspectRequests(int count);

  /// **'输入 {prompt}（缓存 {hit}）· 输出 {completion}'**
  String tavernInspectUsageTotals(String prompt, String hit, String completion);

  /// **'输入'**
  String get tavernReqUsagePrompt;

  /// **'缓存'**
  String get tavernReqUsageCache;

  /// **'输出'**
  String get tavernReqUsageCompletion;

  /// **'{field}：{parts}'**
  String tavernReqUsageLine(String field, String parts);

  /// **'，'**
  String get tavernReqUsageJoin;

  /// **'已明确 {known}'**
  String tavernReqUsageKnown(String known);

  /// **'{count} 个请求未知'**
  String tavernReqUsageUnknown(int count);

  /// **'{count} 个请求没报告'**
  String tavernReqUsageMissing(int count);

  /// **'{count} 个请求报告的数不对'**
  String tavernReqUsageInvalid(int count);

  /// **'本轮工具调用次数用完了，停在这里；已掷的骰子照算。'**
  String get tavernToolFailBudget;

  /// **'模型一次要用的工具太多，这一批没有执行'**
  String get tavernToolFailBatch;

  /// **'模型给的工具调用格式不对，没有执行'**
  String get tavernToolFailProtocol;

  /// **'这个模型的回复没法接着用工具，停在这里'**
  String get tavernToolFailSnapshot;

  /// **'工具的结果没能存好，稍后看看这一回合'**
  String get tavernToolFailReceipt;

  /// **'对话在这一回合中途变了，没有接着写'**
  String get tavernToolFailAnchor;

  /// **'用工具时出错了'**
  String get tavernToolFail;

  /// **'用工具时出错了：{detail}'**
  String tavernToolFailDetail(String detail);

  /// **'结果还没确认，可以再查一次'**
  String get tavernDiceUnsettled;

  /// **'上次那次掷骰还没确认'**
  String get tavernDicePending;

  /// **'再查一次'**
  String get tavernDiceRecheck;

  /// **'放弃这次'**
  String get tavernDiceForget;

  /// **'现在正忙，等这一回合写完再掷'**
  String get tavernDiceBusy;

  /// **'酒馆设置里关了掷骰'**
  String get tavernDiceOff;

  /// **'没掷成：{detail}'**
  String tavernDiceFailed(String detail);

  /// **'没确认上：{detail}'**
  String tavernDiceNotSaved(String detail);

  /// **'渠道'**
  String get tavernChannel;

  /// **'DeepSeek 官方'**
  String get tavernChannelDeepSeek;

  /// **'用 App 里填的 DeepSeek Key'**
  String get tavernChannelDeepSeekNote;

  /// **'添加渠道'**
  String get tavernChannelAdd;

  /// **'编辑渠道'**
  String get tavernChannelEdit;

  /// **'支持任意 OpenAI 兼容服务（中转站、OpenRouter、本地模型等）。Key 仅存在手机安全存储里；费用估算仅支持 DeepSeek 官方价，其他渠道只记 token。'**
  String get tavernChannelsNote;

  /// **'名称'**
  String get tavernChannelName;

  /// **'不填就用网址'**
  String get tavernChannelNameHint;

  /// **'要以 http:// 或 https:// 开头'**
  String get tavernChannelBaseUrlInvalid;

  /// **'本地服务不需要 Key 可以不填'**
  String get tavernChannelKeyOptional;

  /// **'已存了 Key，不填就保持原样'**
  String get tavernChannelKeyKept;

  /// **'获取列表'**
  String get tavernChannelFetchModels;

  /// **'获取中…'**
  String get tavernChannelFetching;

  /// **'没拿到模型列表（{detail}），直接填模型名也行'**
  String tavernChannelFetchFailed(String detail);

  /// **'这个服务没列出模型，直接填模型名就行'**
  String get tavernChannelNoModels;

  /// **'服务商给的模型名'**
  String get tavernChannelModelHint;

  /// **'填一个模型名'**
  String get tavernChannelModelMissing;

  /// **'选模型'**
  String get tavernChannelPickModel;

  /// **'搜索模型'**
  String get tavernChannelSearchModels;

  /// **'按 DeepSeek 接口发送'**
  String get tavernChannelDeepSeekApi;

  /// **'启用 DeepSeek 续写与思考开关，仅对官方或原样转发的中转站开启。'**
  String get tavernChannelDeepSeekApiNote;

  /// **'删除渠道'**
  String get tavernChannelDelete;

  /// **'删除「{name}」？'**
  String tavernChannelDeleteTitle(String name);

  /// **'它的 Key 也会一起删掉。正在用它的话，换回 DeepSeek 官方。'**
  String get tavernChannelDeleteMessage;

  /// **'从 App 的渠道复制'**
  String get tavernChannelCopyFromApp;

  /// **'填 DeepSeek API Key'**
  String get tavernSetupDeepSeek;

  /// **'第三方、中转站或自己电脑上的模型'**
  String get tavernSetupChannelNote;

  /// **'酒馆改用 App 里的「{name}」'**
  String tavernChannelFromApp(String name);

  /// **'模型名'**
  String get tavernModelName;

  /// **'自定义'**
  String get tavernNumberCustom;

  /// **'输入数值'**
  String get tavernNumberType;

  /// **'填 {min} 到 {max} 之间的数'**
  String tavernNumberRange(String min, String max);

  /// **'填 {min} 到 {max} 之间的整数'**
  String tavernNumberRangeWhole(String min, String max);

  /// **'Top P'**
  String get tavernTopP;

  /// **'存在惩罚'**
  String get tavernPresencePenalty;

  /// **'频率惩罚'**
  String get tavernFrequencyPenalty;

  /// **'采样'**
  String get tavernPresetSampling;

  /// **'请求头（可选）'**
  String get tavernChannelHeaders;

  /// **'每行一个，写成「名称: 值」。和 Key 一样存在这台手机的安全存储里。'**
  String get tavernChannelHeadersNote;

  /// **'每行写成「名称: 值」'**
  String get tavernChannelHeadersInvalid;

  /// **'辅助模型'**
  String get tavernAuxiliary;

  /// **'导演、群聊选人、秘密这些后台请求用它'**
  String get tavernAuxiliaryNote;

  /// **'自动'**
  String get tavernAuxiliaryAuto;

  /// **'跟着主渠道：DeepSeek 用 Flash，其他渠道用同一个模型'**
  String get tavernAuxiliaryAutoNote;

  /// **'DeepSeek Flash'**
  String get tavernAuxiliaryDeepSeek;

  /// **'清除'**
  String get tavernChannelKeyClear;

  /// **'Key 会在保存时清除'**
  String get tavernChannelKeyCleared;

  /// **'草稿'**
  String get tavernDrafts;

  /// **'改动先放在草稿里，挑好再应用到真的卡上'**
  String get tavernDraftsSubtitle;

  /// **'用 AI 改这张卡'**
  String get tavernDraftsForCard;

  /// **'还没有草稿'**
  String get tavernDraftsEmpty;

  /// **'新建一份草稿，告诉 AI 想怎么改这张卡。'**
  String get tavernDraftsEmptyOwn;

  /// **'从角色页开一份草稿，或者从文件起稿：文件先当草稿，不会直接导入。'**
  String get tavernDraftsEmptyAll;

  /// **'新草稿'**
  String get tavernDraftNew;

  /// **'从文件起稿'**
  String get tavernDraftFromFile;

  /// **'{name} 不是角色卡或世界书，没法起稿'**
  String tavernDraftSeedUnsupported(String name);

  /// **'草稿'**
  String get tavernDraft;

  /// **'草稿里的改动还没用到真的卡上'**
  String get tavernDraftSubtitle;

  /// **'这份草稿已经不在了'**
  String get tavernDraftGone;

  /// **'角色卡'**
  String get tavernDraftKindCharacter;

  /// **'预设'**
  String get tavernDraftKindPreset;

  /// **'{name}（还没存）'**
  String tavernDraftNewSource(String name);

  /// **'备选开场白'**
  String get tavernDraftGreetings;

  /// **'第 {n} 条'**
  String tavernDraftEntry(int n);

  /// **'还没有改动'**
  String get tavernDraftNoChanges;

  /// **'在下面告诉 AI 想怎么改'**
  String get tavernDraftNoChangesHint;

  /// **'原来'**
  String get tavernDraftBefore;

  /// **'改成'**
  String get tavernDraftAfter;

  /// **'（没有）'**
  String get tavernDraftAbsent;

  /// **'删掉'**
  String get tavernDraftRemoved;

  /// **'已应用'**
  String get tavernDraftAppliedChange;

  /// **'要和它前面的 {n} 处改动一起用'**
  String tavernDraftDependsOn(int n);

  /// **'从草稿里去掉这处'**
  String get tavernDraftRemoveChange;

  /// **'应用 {n} 处'**
  String tavernDraftApply(int n);

  /// **'另存为新的'**
  String get tavernDraftSaveNew;

  /// **'已另存为新的'**
  String get tavernDraftSavedNew;

  /// **'检查过，没发现问题'**
  String get tavernDraftChecked;

  /// **'正则和预设的草稿暂时只能预览，不能应用'**
  String get tavernDraftCannotApply;

  /// **'已应用到「{name}」'**
  String tavernDraftApplied(String name);

  /// **'和现在的一样，没有要改的'**
  String get tavernDraftNoChange;

  /// **'没有应用：{reason}'**
  String tavernDraftNotApplied(String reason);

  /// **'写入结果还没确认。先别重复点，过一会儿看历史版本里有没有。'**
  String get tavernDraftUnconfirmed;

  /// **'没收到结果（{reason}），再点一次会接着同一次操作'**
  String tavernDraftApplyUnknown(String reason);

  /// **'「{name}」起草后又被改过了，按最新版本继续并重新核对改动吧。'**
  String tavernDraftBehind(String name);

  /// **'按现在的版本继续'**
  String get tavernDraftCatchUp;

  /// **'草稿刚被改过，已刷新'**
  String get tavernDraftChangedMeanwhile;

  /// **'上一次写入还没确认，暂时不能再应用'**
  String get tavernDraftPending;

  /// **'删除草稿'**
  String get tavernDraftDelete;

  /// **'删除这份草稿？'**
  String get tavernDraftDeleteTitle;

  /// **'只删草稿，已经应用到卡上的不受影响。'**
  String get tavernDraftDeleteBody;

  /// **'想怎么改？比如：开场白冷淡一点'**
  String get tavernDraftAskHint;

  /// **'让 AI 改'**
  String get tavernDraftAiSend;

  /// **'停下'**
  String get tavernDraftAiStop;

  /// **'AI'**
  String get tavernDraftAiTitle;

  /// **'正在改…'**
  String get tavernDraftAiRunning;

  /// **'改好了，改动在上面，挑好再应用'**
  String get tavernDraftAiDone;

  /// **'已停下'**
  String get tavernDraftAiStopped;

  /// **'草稿在这期间被改过，AI 停下了'**
  String get tavernDraftAiConflict;

  /// **'四次请求用完了，先停在这里'**
  String get tavernDraftAiBudget;

  /// **'出错了'**
  String get tavernDraftAiFailed;

  /// **'中断了（App 关过）'**
  String get tavernDraftAiInterrupted;

  /// **'之前问过的'**
  String get tavernDraftEarlier;

  /// **'改了 {changes} 次 · {requests} 次请求'**
  String tavernDraftRunReceipts(int changes, int requests);

  /// **'历史版本'**
  String get tavernDraftHistory;

  /// **'还没有记下的版本'**
  String get tavernDraftHistoryEmpty;

  /// **'回退会另存为新版，后续版本都在，图片和对话不受影响。'**
  String get tavernDraftHistoryNote;

  /// **'第 {n} 版'**
  String tavernDraftVersion(int n);

  /// **'现在'**
  String get tavernDraftVersionCurrent;

  /// **'回到这一版'**
  String get tavernDraftRestore;

  /// **'回到第 {n} 版？'**
  String tavernDraftRestoreTitle(int n);

  /// **'会另存成新的一版。'**
  String get tavernDraftRestoreBody;

  /// **'已回到第 {n} 版'**
  String tavernDraftRestored(int n);

  /// **'这期间又改过了，刷新后再试'**
  String get tavernDraftRestoreMoved;

  /// **'用草稿看提示词'**
  String get tavernDraftPrompt;

  /// **'把勾选的改动放进去，看下一轮会发什么；什么都不发送'**
  String get tavernDraftPromptSubtitle;

  /// **'接着哪段对话'**
  String get tavernDraftPromptFrom;

  /// **'新对话的第一句'**
  String get tavernDraftPromptFirst;

  /// **'下一句（可不填）'**
  String get tavernDraftPromptText;

  /// **'你会说的话'**
  String get tavernDraftPromptTextHint;

  /// **'看提示词'**
  String get tavernDraftPromptShow;

  /// **'提示词'**
  String get tavernDraftPromptComplete;

  /// **'这张卡有些内容在预览里没法照实拼出来'**
  String get tavernDraftPromptUnsupported;

  /// **'卡里的脚本在预览里不运行。'**
  String get tavernDraftPromptNote;

  /// **'已报告：输入 {prompt} · 输出 {completion}（有请求没报告用量）'**
  String tavernDraftUsagePartial(String prompt, String completion);

  /// **'试玩'**
  String get tavernDraftTrial;

  /// **'用草稿在一段临时对话里聊几句，真实对话不受影响'**
  String get tavernDraftTrialSubtitle;

  /// **'会真的请求模型，按实际用量计费；最多四句。'**
  String get tavernDraftTrialNote;

  /// **'第 {n} 句'**
  String tavernDraftTrialLine(int n);

  /// **'再加一句'**
  String get tavernDraftTrialMore;

  /// **'开始试玩'**
  String get tavernDraftTrialPlay;

  /// **'正在试…'**
  String get tavernDraftTrialRunning;

  /// **'试完了'**
  String get tavernDraftTrialDone;

  /// **'这份草稿暂时没法试玩'**
  String get tavernDraftTrialUnsupported;

  /// **'从 DeepSeek 接回来'**
  String get tavernImportFromDeepSeek;

  /// **'选 DeepSeek 设置里导出的 ZIP'**
  String get tavernImportFromDeepSeekSubtitle;

  /// **'接回 DeepSeek 的对话'**
  String get tavernDeepSeekTitle;

  /// **'找到 {count} 段对话，勾上要接回来的'**
  String tavernDeepSeekFound(int count);

  /// **'{count} 条'**
  String tavernDeepSeekMessages(int count);

  /// **'没有标题的对话'**
  String get tavernDeepSeekUntitled;

  /// **'已经接回来了，点开继续'**
  String get tavernDeepSeekAlready;

  /// **'显示更多（还有 {count} 段）'**
  String tavernDeepSeekMore(int count);

  /// **'接回来（{count}）'**
  String tavernDeepSeekTake(int count);

  /// **'正在接回…'**
  String get tavernDeepSeekTaking;

  /// **'这不是 DeepSeek 导出的对话'**
  String get tavernDeepSeekNotExport;

  /// **'要选在 DeepSeek 里导出全部历史对话后得到的那个 ZIP'**
  String get tavernDeepSeekNotExportMessage;

  /// **'没接回来，再试一次'**
  String get tavernDeepSeekFailed;

  /// **'接回了 {count} 段，其余的在对话列表里'**
  String tavernDeepSeekTaken(int count);

  /// **'正在读取本条消息的数据…'**
  String get tavernIslandStoryWaiting;

  /// **'本条消息的数据读取失败：{reason}'**
  String tavernIslandStoryFailed(String reason);

  /// **'编辑思考'**
  String get tavernEditReasoning;

  /// **'模糊背景图'**
  String get tavernBackgroundBlur;

  /// **'上一回合包含对话历史，本回合没有。可以检查预设中的历史设置和上下文预算。'**
  String get tavernInspectHistoryLost;

  /// **'只保留了上一回合的开头'**
  String get tavernInspectCacheShorter;

  /// **'沿用上一回合的缓存窗口'**
  String get tavernExcludeCacheWindow;

  /// **'为缓存窗口预留空间'**
  String get tavernExcludeCacheTrim;

  /// **'Live2D 加载失败，暂时显示静态形象。'**
  String get tavernLive2dLoadFailed;

  /// **'玩法包'**
  String get tavernPacks;

  /// **'装上后要在全局、角色或对话里加上才生效'**
  String get tavernPacksSubtitle;

  /// **'还没有玩法包'**
  String get tavernPacksEmpty;

  /// **'导入 .dshpack 玩法包。导入仅保存，不会自动启用或建角色。'**
  String get tavernPacksEmptyNote;

  /// **'导入玩法包'**
  String get tavernPackImport;

  /// **'已导入「{title}」{version}'**
  String tavernPackInstalled(String title, String version);

  /// **'「{title}」{version} 已经装过，内容一样'**
  String tavernPackAlreadyInstalled(String title, String version);

  /// **'{n} 个版本'**
  String tavernPackVersionCount(int n);

  /// **'{version}（已撤下）'**
  String tavernPackWithdrawnShort(String version);

  /// **'已撤下'**
  String get tavernPackWithdrawnLabel;

  /// **'显示已撤下的版本'**
  String get tavernPackShowWithdrawn;

  /// **'全局启用'**
  String get tavernPackScopeGlobal;

  /// **'这个角色的玩法包'**
  String get tavernPackScopeCharacter;

  /// **'这段对话的玩法包'**
  String get tavernPackScopeChat;

  /// **'这张卡的所有对话都用'**
  String get tavernPackForCardSubtitle;

  /// **'改完点保存才生效；先预览可以看组合结果'**
  String get tavernPackBindingsSubtitle;

  /// **'自上而下组合，冲突字段谁生效以预览为准。点一行可换版本、调顺序或绑角色。'**
  String get tavernPackOrderNote;

  /// **'添加玩法包'**
  String get tavernPackAdd;

  /// **'未保存'**
  String get tavernPackUnsaved;

  /// **'保存时重置一次性状态'**
  String get tavernPackResetPending;

  /// **'关联了 {n} 个角色'**
  String tavernPackCastMappedCount(int n);

  /// **'已移除'**
  String get tavernPackRemovedBindings;

  /// **'换版本'**
  String get tavernPackPickVersion;

  /// **'上移'**
  String get tavernPackMoveUp;

  /// **'下移'**
  String get tavernPackMoveDown;

  /// **'重置一次性状态'**
  String get tavernPackResetOnce;

  /// **'恢复'**
  String get tavernPackRestore;

  /// **'移除'**
  String get tavernPackRemoveBinding;

  /// **'已保存'**
  String get tavernPackSaved;

  /// **'没收到结果：{reason}。再点保存会按同一次操作重试'**
  String tavernPackUnanswered(String reason);

  /// **'版本'**
  String get tavernPackVersion;

  /// **'加到全局'**
  String get tavernPackAddGlobal;

  /// **'只给某个角色或对话：在角色页或舞台面板里加'**
  String get tavernPackAddNote;

  /// **'角色'**
  String get tavernPackCast;

  /// **'导入会新建角色，不改原来的卡'**
  String get tavernPackCastNote;

  /// **'完整角色卡'**
  String get tavernPackCastFromCard;

  /// **'导入为角色'**
  String get tavernPackCastImportAction;

  /// **'把「{name}」导入为新角色？'**
  String tavernPackCastImportTitle(String name);

  /// **'会在角色库新建角色，后续切换玩法包版本不会覆盖它。'**
  String get tavernPackCastImportNote;

  /// **'已导入「{name}」'**
  String tavernPackCastImported(String name);

  /// **'这次没有建成角色'**
  String get tavernPackCastNotAdopted;

  /// **'结果还没确认（{state}），稍后到角色库看看'**
  String tavernPackCastUnknown(String state);

  /// **'关联角色'**
  String get tavernPackCastMapping;

  /// **'已关联'**
  String get tavernPackCastMapped;

  /// **'资源'**
  String get tavernPackResources;

  /// **'{n} 条提示'**
  String tavernPackIssueCount(int n);

  /// **'声明检查'**
  String get tavernPackDeclaration;

  /// **'导入检查结果：装上不代表每块都跑，标为 conditional 或 opaque 的视情况生效。'**
  String get tavernPackDeclarationNote;

  /// **'没有提示'**
  String get tavernPackNothingNoted;

  /// **'导出原文件'**
  String get tavernPackExportOriginal;

  /// **'撤下这个版本'**
  String get tavernPackWithdraw;

  /// **'撤下 {version}？'**
  String tavernPackWithdrawTitle(String version);

  /// **'撤下后无法新选此版本，已绑定的不受影响；原文件和记录仍保留，可导出。'**
  String get tavernPackWithdrawNote;

  /// **'预览组合'**
  String get tavernPackPreview;

  /// **'按现在的改动组合一遍，不保存、不运行'**
  String get tavernPackPreviewSubtitle;

  /// **'来源'**
  String get tavernPackPreviewSources;

  /// **'定义'**
  String get tavernPackPreviewDefinitions;

  /// **'组合冲突'**
  String get tavernPackPreviewConflicts;

  /// **'字段来源'**
  String get tavernPackPreviewFields;

  /// **'当前的值'**
  String get tavernPackPreviewState;

  /// **'预览只读：不保存绑定、不初始化变量、不发模型请求。'**
  String get tavernPackPreviewNote;

  /// **'当前对话还没有状态可查'**
  String get tavernPackStateUnavailable;

  /// **'这次没有验证当前的值，请看定义和组合诊断'**
  String get tavernPackStateNotValidated;

  /// **'当前的值符合组合后的定义'**
  String get tavernPackStateValid;

  /// **'当前的值和组合后的定义对不上'**
  String get tavernPackStateInvalid;

  /// **'当前对话里没有这个值'**
  String get tavernPackStateMissing;

  /// **'导出（带玩法包）'**
  String get tavernPackCardExport;

  /// **'把选中的玩法包资源并进卡里'**
  String get tavernPackCardExportMenuSubtitle;

  /// **'先预览，确认没有阻断再导出'**
  String get tavernPackCardExportSubtitle;

  /// **'格式'**
  String get tavernPackExportFormat;

  /// **'带上卡里的图片'**
  String get tavernPackExportCopyMedia;

  /// **'并进单张卡后，作用域、排序、预算和计时可能与玩法包模式略有不同。'**
  String get tavernPackExportFlattenNote;

  /// **'这张卡启用的玩法包里没有能并进卡的资源'**
  String get tavernPackExportNoResources;

  /// **'预览结果'**
  String get tavernPackExportFindings;

  /// **'改写 {ids} 个标识、{resources} 个资源'**
  String tavernPackExportMappings(int ids, int resources);

  /// **'导出'**
  String get tavernPackExportGo;

  /// **'先预览'**
  String get tavernPackExportPreviewFirst;

  /// **'有阻断项，不能导出'**
  String get tavernPackExportBlocked;

  /// **'导出为玩法包'**
  String get tavernPackDraftExport;

  /// **'用这份草稿的角色定义和全部 {n} 处改动做一个新的 .dshpack'**
  String tavernPackDraftExportSubtitle(int n);

  /// **'包标识'**
  String get tavernPackDraftId;

  /// **'要带上的状态路径'**
  String get tavernPackDraftRoots;

  /// **'如 /hp /items，空着就带整份'**
  String get tavernPackDraftRootsHint;

  /// **'装到本机'**
  String get tavernPackInstallMade;

  /// **'修改已生效，但后续通知失败了'**
  String get tavernPackCommitted;

  /// **'同一包标识和版本名已经有不同的内容，请换一个新版本名'**
  String get tavernPackVersionConflict;

  /// **'配置在别处变了，已刷新，请重新确认这次修改'**
  String get tavernPackRevisionConflict;

  /// **'这次操作和之前的一次重名了，请重新做一遍'**
  String get tavernPackOperationConflict;

  /// **'找不到这个版本'**
  String get tavernPackVersionNotFound;

  /// **'这个版本已经撤下，不能新选'**
  String get tavernPackVersionRemoved;

  /// **'这次升级改了粘滞或冷却：请同时重置一次性状态，或新增一个实例。'**
  String get tavernPackTimerConflict;

  /// **'要改的角色、对话或绑定已经不在了'**
  String get tavernPackTargetGone;

  /// **'角色来源变了，请刷新后再确认'**
  String get tavernPackAuthorityConflict;

  /// **'确认不了这个角色是从这个包导入的'**
  String get tavernPackCastUnproven;

  /// **'关联的角色来自这个包的另一个版本'**
  String get tavernPackCastOtherVersion;

  /// **'导出的来源或选项变了，请重新预览'**
  String get tavernPackExportChanged;

  /// **'脚本库'**
  String get tavernScripts;

  /// **'还没有全局脚本'**
  String get tavernScriptsEmpty;

  /// **'可以导入酒馆助手导出的脚本 JSON，打开的在整页画布里运行'**
  String get tavernScriptsEmptyMessage;

  /// **'导入脚本'**
  String get tavernScriptsImport;

  /// **'{count} 个脚本加入了脚本库'**
  String tavernScriptsImported(int count);

  /// **'导出全部'**
  String get tavernScriptsExportAll;

  /// **'调整顺序'**
  String get tavernScriptsOrder;

  /// **'从上到下依次运行，拖动右边的把手调整。'**
  String get tavernScriptsOrderNote;

  /// **'{count} 个'**
  String tavernScriptCount(int count);

  /// **'未命名脚本'**
  String get tavernScriptUnnamed;

  /// **'打开文件夹'**
  String get tavernScriptOpenFolder;

  /// **'导出'**
  String get tavernScriptExport;

  /// **'删除'**
  String get tavernScriptDelete;

  /// **'删除「{name}」？'**
  String tavernScriptDeleteTitle(String name);

  /// **'它的变量和按钮会一起删除，找不回来。'**
  String get tavernScriptDeleteMessage;

  /// **'脚本'**
  String get tavernChatScripts;

  /// **'按运行顺序'**
  String get tavernChatScriptsNote;

  /// **'全局'**
  String get tavernScriptSourceGlobal;

  /// **'预设'**
  String get tavernScriptSourcePreset;

  /// **'卡'**
  String get tavernScriptSourceCard;

  /// **'{count} 个脚本没有运行'**
  String tavernChatScriptsSkipped(int count);

  /// **'更新下载源'**
  String get updateSourceTitle;

  /// **'自动'**
  String get updateSourceAutomatic;

  /// **'仅官方源'**
  String get updateSourceOfficial;

  /// **'自定义 GitHub 代理'**
  String get updateSourceCustom;

  /// **'代理地址'**
  String get updateSourceAddress;

  /// **'请输入 HTTPS 地址，去掉账号、参数、片段和目标链接。'**
  String get updateSourceInvalid;

  /// **'所选代理优先下载更新文件，失败后改用官方源。更新清单以官方结果为准。'**
  String get updateSourceHint;

  /// **'GitHub 代理,下载源,镜像,更新下载源'**
  String get searchKwUpdateSource;

  /// **'检查更新'**
  String get updateCheck;

  /// **'自动检查更新'**
  String get updateAutoCheck;

  /// **'每天检查一次'**
  String get updateAutoCheckDaily;

  /// **'下载中'**
  String get updateTileDownloading;

  /// **'下载中 {percent}%'**
  String updateTileDownloadingPercent(int percent);

  /// **'校验中'**
  String get updateTileVerifying;

  /// **'可以安装'**
  String get updateTileReady;

  /// **'安装中'**
  String get updateTileInstalling;

  /// **'已跳过 {version}'**
  String updateTileSkipped(String version);

  /// **'新版本 {version}'**
  String updateTileNewVersion(String version);

  /// **'已是最新'**
  String get updateTileUpToDate;

  /// **'暂时检查不了'**
  String get updateTileUnavailable;

  /// **'已是最新版本'**
  String get updateUpToDate;

  /// **'暂时检查不了更新，稍后再试'**
  String get updateCheckUnavailable;

  /// **'下载中断了'**
  String get updateDownloadInterrupted;

  /// **'网络断开或太慢，重试会接着下载。'**
  String get updateDownloadInterruptedMessage;

  /// **'下载地址暂时打不开'**
  String get updateDownloadUnavailable;

  /// **'稍后再试，或去发布页手动下载。'**
  String get updateDownloadUnavailableMessage;

  /// **'安装包校验没通过'**
  String get updateChecksumFailed;

  /// **'文件和发布时不一致，已删除，请重试。'**
  String get updateChecksumFailedMessage;

  /// **'缺少校验信息'**
  String get updateChecksumMissing;

  /// **'为了安全不在 App 内安装，可以去发布页手动下载。'**
  String get updateChecksumMissingMessage;

  /// **'写不进安装包'**
  String get updateStorageWriteFailed;

  /// **'存储可能已满，清理一些空间后重试。'**
  String get updateStorageWriteFailedMessage;

  /// **'清理一些空间后重试。'**
  String get updateFreeSpaceRetry;

  /// **'需要约 {size} 可用空间，清理后重试。'**
  String updateSpaceRequired(String size);

  /// **'没能打开系统设置'**
  String get updateSettingsOpenFailed;

  /// **'到「设置 → 应用 → DSH Go」里允许「安装未知应用」，再回来安装。'**
  String get updateSettingsOpenFailedMessage;

  /// **'已取消安装'**
  String get updateInstallCancelled;

  /// **'安装包还在，随时可以再装。'**
  String get updateInstallCancelledMessage;

  /// **'尚未确认安装结果'**
  String get updateInstallUnconfirmed;

  /// **'安装包已保留。可先检查系统提示，再重试或用系统安装器打开。'**
  String get updateInstallUnconfirmedMessage;

  /// **'无法确认安装包签名'**
  String get updateSignatureUnavailable;

  /// **'系统未提供完整的签名信息，本次安装已停止。请在发布页核对安装包来源，保留当前应用和本机数据。'**
  String get updateSignatureUnavailableMessage;

  /// **'文件的 SHA-256 与发布信息一致，但 Android 无法读取安装包信息。请核对发布来源，反馈时附上设备型号、系统版本和下方错误码。'**
  String get updatePackageUnreadableMessage;

  /// **'签名不一致，不能直接覆盖'**
  String get updateSignatureMismatch;

  /// **'当前已装版本签名不同（多为测试包），需先卸载旧版再装新版。\n\n注意：卸载会清空所有对话、Linux 环境和设置。'**
  String get updateSignatureMismatchMessage;

  /// **'包名不匹配，不能覆盖安装'**
  String get updateWrongPackage;

  /// **'请核对当前版本的来源，选择与已安装应用包名一致的更新包。'**
  String get updateWrongPackageMessage;

  /// **'不能降级安装'**
  String get updateDowngradeBlocked;

  /// **'手机上的 DSH 比这个安装包还新。'**
  String get updateDowngradeBlockedMessage;

  /// **'和这台手机不兼容'**
  String get updateIncompatible;

  /// **'安装包要求的系统版本或处理器架构和手机不符。'**
  String get updateIncompatibleMessage;

  /// **'系统无法识别此安装包'**
  String get updatePackageCorrupt;

  /// **'请核对安装包的来源和设备兼容性，再重新下载。'**
  String get updatePackageCorruptMessage;

  /// **'安装被拦截了'**
  String get updateInstallBlocked;

  /// **'系统已拦截安装。请查看系统给出的原因，并在发布页核对版本和来源。若有风险警告，请停止安装。受管理的设备请联系管理员。'**
  String get updateInstallBlockedMessage;

  /// **'安装没有完成'**
  String get updateInstallIncomplete;

  /// **'可以重试，或去发布页手动下载。'**
  String get updateInstallIncompleteMessage;

  /// **'没能打开浏览器，请手动访问 {host}{path}'**
  String updateBrowserOpenFailed(String host, String path);

  /// **'已是最新版本 {version}'**
  String updateUpToDateVersion(String version);

  /// **'当前 {version}'**
  String updateCurrentVersion(String version);

  /// **'发现新版本'**
  String get updateNewVersionFound;

  /// **'更新内容'**
  String get updateReleaseNotes;

  /// **'这个版本没有写更新说明。'**
  String get updateNoReleaseNotes;

  /// **'安装时 DSH Go 会退出，对话和设置都会保留'**
  String get updateInstallKeepsData;

  /// **'没有适合本机的安装包'**
  String get updateNoCompatiblePackage;

  /// **'正在下载'**
  String get updateDownloading;

  /// **'经由 {source}'**
  String updateDownloadSource(String source);

  /// **'关掉窗口也会继续下载'**
  String get updateDownloadInBackgroundNote;

  /// **'正在校验安装包…'**
  String get updateVerifyingPackage;

  /// **'确认文件和发布时一致'**
  String get updateVerifyingPackageNote;

  /// **'正在安装…'**
  String get updateInstalling;

  /// **'在系统弹窗里确认安装'**
  String get updateConfirmInstallNote;

  /// **'安装包已下载'**
  String get updatePackageDownloaded;

  /// **'校验通过，可以安装了。'**
  String get updateReadyToInstall;

  /// **'允许 DSH Go 安装应用'**
  String get updateAllowInstall;

  /// **'在系统设置里打开「安装未知应用」，回来后自动继续。'**
  String get updateAllowInstallMessage;

  /// **'打开发布页'**
  String get updateOpenReleasePage;

  /// **'立即更新'**
  String get updateUpdateNow;

  /// **'跳过这个版本'**
  String get updateSkipVersion;

  /// **'用系统安装器安装'**
  String get updateInstallWithSystem;

  /// **'没能打开系统安装器'**
  String get updateSystemInstallerFailed;

  /// **'导出安装包'**
  String get updateExportApk;

  /// **'导出安装包？'**
  String get updateExportApkTitle;

  /// **'将已校验的安装包复制到「下载/DSH-Go」。导出不会安装应用，也不会更改签名。\n\n如果自行更改签名，之后将无法直接用官方签名的更新包覆盖安装。'**
  String get updateExportApkMessage;

  /// **'已存到「下载/{path}」'**
  String updateExportApkDone(String path);

  /// **'没能导出安装包'**
  String get updateExportApkFailed;

  /// **'去 Star'**
  String get updateStarProject;

  /// **'取消下载'**
  String get updateCancelDownload;

  /// **'后台下载'**
  String get updateDownloadInBackground;

  /// **'正在校验…'**
  String get updateVerifying;

  /// **'安装中…'**
  String get updateInstallingBusy;

  /// **'去开启'**
  String get updateOpenPermissionSettings;

  /// **'这个版本还没有 {abi} 安装包，可以去发布页看看。'**
  String updateNoAbiPackage(String abi);

  /// **'这个版本还没有安装包，可以去发布页看看。'**
  String get updateNoPackage;

  /// **'正在下载 {percent}%'**
  String updateDownloadingPercent(int percent);

  /// **'安装并重启'**
  String get updateDesktopInstallRestart;

  /// **'正在启动安装程序，应用将自动关闭并在更新完成后重新打开。'**
  String get updateDesktopInstallingNote;

  /// **'手动打开安装程序'**
  String get updateDesktopOpenInstaller;

  /// **'复制安装包链接'**
  String get updateCopyDownloadLink;

  /// **'复制安装包核对信息'**
  String get updateCopyApkDetails;

  /// **'打开 Android Shell 配对引导'**
  String get selfUpdatePairing;

  /// **'发送匿名使用统计'**
  String get usageStatsTitle;

  /// **'改进 DSH Go'**
  String get usageStatsSection;

  /// **'仅统计功能次数、token 用量和设备/版本信息，不含对话、角色卡、文件和账号。不影响 Google ML Kit SDK 的统计。'**
  String get usageStatsFooter;

  /// **'不含对话和个人信息，可随时关闭'**
  String get usageNoticeBody;

  /// **'新增匿名使用统计，帮我们把 DSH Go 做得更好。\n不含对话和个人信息。'**
  String get usageUpgradeNotice;

  /// **'按日汇总功能与模型用量，不含对话，可随时关闭。'**
  String get usageV4Welcome;

  /// **'按日汇总功能使用、模型用量和崩溃情况，不含对话。'**
  String get usageV4Notice;

  /// **'了解'**
  String get usageUpgradeLearn;

  /// **'关闭'**
  String get usageUpgradeOff;

  /// **'上报匿名功能统计（不含对话、文件和账号）。关闭后 Android 仅统计基础日活。'**
  String get usageStatsAndroidFooter;

  /// **'已存到 {value}'**
  String viewArtifactSaved(String value);

  /// **'下载/'**
  String get viewDownloadFolder;

  /// **'无法预览'**
  String get viewArtifactNoPreview;

  /// **'不是文本文件'**
  String get viewArtifactNotText;

  /// **'文件较大'**
  String get viewArtifactLarge;

  /// **'文件已经不在了'**
  String get viewArtifactMissing;

  /// **'这不是文件'**
  String get viewArtifactNotFile;

  /// **'没能打开'**
  String get viewArtifactOpenFailed;

  /// **'更多操作'**
  String get viewArtifactMore;

  /// **'工作区'**
  String get viewWorkspace;

  /// **'空文件'**
  String get viewArtifactEmpty;

  /// **'文件较大，只显示前 {count} 行'**
  String viewArtifactLines(int count);

  /// **'只显示前 {count} 行'**
  String viewArtifactRows(int count);

  /// **'只显示前 200 列'**
  String get viewArtifactColumns;

  /// **'工作表 {value}'**
  String viewArtifactWorksheet(int value);

  /// **'空工作表'**
  String get viewArtifactEmptySheet;

  /// **'空表格'**
  String get viewArtifactEmptyTable;

  /// **'没能转换'**
  String get viewArtifactConvertFailed;

  /// **'正在转换为 PDF 预览…'**
  String get viewArtifactConverting;

  /// **'无法显示这张图片'**
  String get viewArtifactImageFailed;

  /// **'用手机上的应用打开'**
  String get viewArtifactPhoneOpen;

  /// **'打不开这个 PDF，换其他应用试试'**
  String get viewArtifactPdfFailed;

  /// **'共 {count} 页'**
  String viewArtifactPages(int count);

  /// **'第 {value} 页'**
  String viewArtifactPage(int value);

  /// **'Key 无效，查不到余额'**
  String get viewBalanceInvalidKey;

  /// **'余额 '**
  String get viewBalancePrefix;

  /// **' · 余额不足'**
  String get viewBalanceLowSuffix;

  /// **' · 已不能调用'**
  String get viewBalanceUnavailableSuffix;

  /// **'充值'**
  String get viewBalanceTopUp;

  /// **'DeepSeek 余额'**
  String get viewBalanceTitle;

  /// **'填写 API Key 后可查询余额'**
  String get viewBalanceKeyRequired;

  /// **'API Key 无效，无法查询余额'**
  String get viewBalanceKeyInvalid;

  /// **'充值 {value}'**
  String viewBalancePaid(String value);

  /// **'赠送 {value}'**
  String viewBalanceGranted(String value);

  /// **'余额不足'**
  String get viewBalanceLow;

  /// **'已无法调用'**
  String get viewBalanceUnavailable;

  /// **'正在查询余额…'**
  String get viewBalanceChecking;

  /// **'暂时无法查询余额'**
  String get viewBalanceCheckFailed;

  /// **'不提醒'**
  String get viewBalanceNoAlert;

  /// **'本次打开不再提醒余额'**
  String get viewBalanceBannerHidden;

  /// **'不再提醒'**
  String get viewBalanceTurnOff;

  /// **'低于 {value}'**
  String viewBalanceBelow(String value);

  /// **'低余额提醒'**
  String get viewBalanceAlert;

  /// **'提醒线'**
  String get viewBalanceThreshold;

  /// **'去充值'**
  String get viewBalanceGoTopUp;

  /// **'余额仅剩 {value}'**
  String viewBalanceRemaining(String value);

  /// **'余额不足，模型已停用'**
  String get viewBalanceModelDisabled;

  /// **'充值后恢复'**
  String get viewBalanceRestore;

  /// **'视图没有生成完'**
  String get viewUiIncomplete;

  /// **'这个视图格式有误'**
  String get viewUiInvalid;

  /// **'让它重发'**
  String get viewUiResend;

  /// **'单位：{value}'**
  String viewChartUnit(String value);

  /// **'第 {value} 组'**
  String viewChartSeries(int value);

  /// **'合计'**
  String get viewChartTotal;

  /// **'柱状图'**
  String get viewChartBar;

  /// **'横向柱状图'**
  String get viewChartHorizontalBar;

  /// **'折线图'**
  String get viewChartLine;

  /// **'环形图'**
  String get viewChartDonut;

  /// **'上一个 dsh-ui 视图无法显示：{value}。请修正后重发。'**
  String viewUiResendMessage(Object value);

  /// **'视图有 {first} 字节，超过上限 {second} 字节'**
  String viewUiBytesLimit(int first, int second);

  /// **'代码块是空的'**
  String get viewUiEmptyCode;

  /// **'不是合法的 JSON（{message}）'**
  String viewUiInvalidJson(String message);

  /// **'含注释或尾逗号，已忽略'**
  String get viewUiJsonRepaired;

  /// **'应该是一个组件对象'**
  String get viewUiExpectedObject;

  /// **'第 {first} 层，超过上限 {second} 层'**
  String viewUiDepthLimit(int first, int second);

  /// **'缺少 type'**
  String get viewUiMissingType;

  /// **'未知组件 {value}'**
  String viewUiUnknownComponent(String value);

  /// **'{first}；可用：{second}'**
  String viewUiAvailableTypes(String first, String second);

  /// **'应该是 1 到 {limit} 个组件的数组'**
  String viewUiExpectedChildren(int limit);

  /// **'已截断：还有 {count} 项没有显示'**
  String viewUiHiddenItems(int count);

  /// **'超过 {first} 个组件，后 {second} 项已截断'**
  String viewUiNodeLimit(int first, int second);

  /// **'超过 {first} 项，后 {second} 项已截断'**
  String viewUiChildLimit(int first, int second);

  /// **'应该是字符串'**
  String get viewUiExpectedString;

  /// **'{first} 个字符，超过上限 {second}'**
  String viewUiTextLimit(int first, int second);

  /// **'已截断：文字过长'**
  String get viewUiTextTruncated;

  /// **'应该是有限的数'**
  String get viewUiExpectedFinite;

  /// **'是'**
  String get viewUiYes;

  /// **'否'**
  String get viewUiNo;

  /// **'应该是字符串或数字'**
  String get viewUiExpectedStringNumber;

  /// **'未知 tone {value}，已忽略；可用：good, warn, bad'**
  String viewUiUnknownTone(String value);

  /// **'未知图表 {value}，按柱状图画；可用：bar, hbar, line, donut'**
  String viewUiUnknownChart(String value);

  /// **'应该是非空的标签数组'**
  String get viewUiExpectedCategories;

  /// **'{first} 个类别，超过上限 {second}'**
  String viewUiCategoryLimit(int first, int second);

  /// **'只显示前 {limit} 个点'**
  String viewUiFirstPoints(int limit);

  /// **'应该是非空的数组，每项是 {shape}'**
  String viewUiExpectedSeries(String shape);

  /// **'应该是数字数组，这组已跳过'**
  String get viewUiSkippedSeries;

  /// **'{first} 个值对 {second} 个类别，多的截掉、缺的留空'**
  String viewUiValuesCategories(int first, int second);

  /// **'{count} 个值不是有限的数，已留空'**
  String viewUiNonFiniteValues(int count);

  /// **'没有一组能画的数据'**
  String get viewUiNoSeries;

  /// **'环形图只画一组数据，其余 {count} 组已忽略'**
  String viewUiDonutSeries(int count);

  /// **'只画第一组数据'**
  String get viewUiFirstSeries;

  /// **'{first} 组数据，超过上限 {second}'**
  String viewUiSeriesLimit(int first, int second);

  /// **'只显示前 {limit} 组数据'**
  String viewUiFirstSeriesCount(int limit);

  /// **'没有一个有限的数值'**
  String get viewUiNoFiniteValues;

  /// **'已截断：{value}'**
  String viewUiTruncated(String value);

  /// **'应该是 2 到 {limit} 项的数组，每项是 {shape}'**
  String viewUiExpectedCompare(int limit, String shape);

  /// **'{first} 项，超过上限 {second}'**
  String viewUiItemLimit(int first, int second);

  /// **'只显示前 {limit} 项'**
  String viewUiFirstItems(int limit);

  /// **'应该是 {shape}，已跳过'**
  String viewUiSkippedCompare(String shape);

  /// **'应该是非空字符串，这项已跳过'**
  String get viewUiSkippedItemLabel;

  /// **'{first} 行，超过上限 {second}'**
  String viewUiRowLimit(int first, int second);

  /// **'应该是 [名称, 值]，已跳过'**
  String get viewUiSkippedRow;

  /// **'没有一项能画'**
  String get viewUiNoItems;

  /// **'每项只显示前 {limit} 行'**
  String viewUiFirstRows(int limit);

  /// **'应该是非空数组，每项是 {shape}'**
  String viewUiExpectedSteps(String shape);

  /// **'{first} 步，超过上限 {second}'**
  String viewUiStepLimit(int first, int second);

  /// **'已截断：只显示前 {limit} 步'**
  String viewUiFirstSteps(int limit);

  /// **'应该是 {shape}，已跳过'**
  String viewUiSkippedStep(String shape);

  /// **'未知状态 {value}，按 todo 画；可用：done, current, todo, failed'**
  String viewUiUnknownStatus(String value);

  /// **'没有一步能画'**
  String get viewUiNoSteps;

  /// **'未知 tone {value}，按 info 画；可用：info, good, warn, bad'**
  String viewUiUnknownCalloutTone(String value);

  /// **'应该是 1 到 {limit} 个选项的数组，每项是 {shape}'**
  String viewUiExpectedOptions(int limit, String shape);

  /// **'{first} 个选项，超过上限 {second}'**
  String viewUiOptionLimit(int first, int second);

  /// **'已截断：只显示前 {limit} 个选项'**
  String viewUiFirstOptions(int limit);

  /// **'重复的 label {value}，已跳过'**
  String viewUiDuplicateLabel(String value);

  /// **'没有一个能用的选项'**
  String get viewUiNoOptions;

  /// **'[视图] {value}'**
  String viewUiSummaryBody(String value);

  /// **'[视图] {first}：{second}'**
  String viewUiSummaryTitleBody(String first, String second);

  /// **'[视图]（格式有误，未能显示）'**
  String get viewUiSummaryInvalid;

  /// **'文字：{value}'**
  String viewUiSummaryText(String value);

  /// **'图表：{summary}'**
  String viewUiSummaryChart(String summary);

  /// **'对比：{value}'**
  String viewUiSummaryCompare(String value);

  /// **'步骤：{value}'**
  String viewUiSummarySteps(String value);

  /// **'提示：{value}'**
  String viewUiSummaryCallout(String value);

  /// **'选项：{value}'**
  String viewUiSummaryOptions(String value);

  /// **'确认：{first}/{second}'**
  String viewUiSummaryConfirm(String first, String second);

  /// **'选择：{value}'**
  String viewUiReplyChoice(String value);

  /// **'确认：{value}'**
  String viewUiReplyConfirm(String value);

  /// **'取消：{value}'**
  String viewUiReplyCancel(String value);

  /// **'其他：{value}'**
  String viewUiReplyOther(String value);

  /// **'其他（自己填）'**
  String get viewUiFreeTextHint;

  /// **'已填写：{value}'**
  String viewUiChosenOther(String value);

  /// **'已选择：{value}'**
  String viewUiChosen(String value);

  /// **'已确认'**
  String get viewUiConfirmed;

  /// **'已确认：{value}'**
  String viewUiConfirmedValue(String value);

  /// **'已取消：{value}'**
  String viewUiCancelledValue(String value);

  /// **'已回复'**
  String get viewUiReplied;

  /// **'正在生成视图'**
  String get viewUiGenerating;

  /// **'回复结束后可选'**
  String get viewUiReplyAfterEnd;

  /// **'已失效'**
  String get viewUiExpired;

  /// **'未开始'**
  String get viewUiNotStarted;

  /// **'可多选'**
  String get viewUiMultiple;

  /// **'看看工作区'**
  String get viewSuggestWorkspace;

  /// **'看看工作区里现在有哪些文件和项目，简单介绍一下。'**
  String get viewSuggestWorkspacePrompt;

  /// **'写个小脚本'**
  String get viewSuggestWordCount;

  /// **'写一个 Python 脚本：统计一个文本文件里出现最多的 20 个词，并运行一次给我看结果。'**
  String get viewSuggestWordCountPrompt;

  /// **'新建项目'**
  String get viewSuggestNode;

  /// **'在工作区新建一个 Node.js 项目，配好 TypeScript 和一个最小的单元测试。'**
  String get viewSuggestNodePrompt;

  /// **'讲讲 Git'**
  String get viewSuggestGit;

  /// **'用一个具体例子解释 git rebase 和 git merge 的区别，各自什么时候用。'**
  String get viewSuggestGitPrompt;

  /// **'列出文件和项目'**
  String get viewSuggestWorkspaceHint;

  /// **'统计词频并跑一次'**
  String get viewSuggestWordCountHint;

  /// **'Node.js 带测试'**
  String get viewSuggestNodeHint;

  /// **'rebase 和 merge'**
  String get viewSuggestGitHint;

  /// **'下一条小技巧'**
  String get viewTipNext;

  /// **'小技巧：{value}'**
  String viewTipLabel(String value);

  /// **'生成中长按发送键，可以插话、排队或打断'**
  String get viewTipSteer;

  /// **'AI 干活时也能发消息，它下一步就会看到'**
  String get viewTipMidRun;

  /// **'输入 / 唤出指令：压缩上下文、切换模型等'**
  String get viewTipSlash;

  /// **'输入 @ 可直接引用工作区文件或别的对话'**
  String get viewTipMention;

  /// **'长按 AI 的回复，可以复制、引用或重新生成'**
  String get viewTipReplyMenu;

  /// **'长按自己的消息，可以改写后重发，原对话不动'**
  String get viewTipEditResend;

  /// **'选中回复里的一段，点「引用」就只追问那一段'**
  String get viewTipQuote;

  /// **'点顶部的对话标题，能看改动、文件和终端'**
  String get viewTipTitleDetails;

  /// **'加号外面那圈是上下文用量，点开看详情'**
  String get viewTipContextRing;

  /// **'长按侧栏里的对话，可以置顶、改名或归档'**
  String get viewTipDrawerMenu;

  /// **'支持全文搜索的主机，连聊天内容也能一起搜'**
  String get viewTipSearch;

  /// **'长按侧栏的设置键，可以直接搜索设置项'**
  String get viewTipSettingsSearch;

  /// **'在对话页向左滑，打开快捷入口'**
  String get viewTipQuickPanel;

  /// **'长按侧栏的文件夹，可以直接在里面开新对话'**
  String get viewTipFolderNewChat;

  /// **'点侧栏底部的主机名，可以切到电脑上的 DSH'**
  String get viewTipSwitchHost;

  /// **'输入法里的截图和贴图，可以直接贴进输入框'**
  String get viewTipPasteImage;

  /// **'长按桌面图标，可以直接语音提问或开新对话'**
  String get viewTipLauncher;

  /// **'宠物冒泡时点一下，就跳到等你的那个对话'**
  String get viewTipPetBubble;

  /// **'连点宠物三下会挠痒痒，长按可以换宠物'**
  String get viewTipPetPlay;

  /// **'生成时点一下状态条，看这一轮的完整轨迹'**
  String get viewTipActivityStrip;

  /// **'看图时双击放大、双指缩放，长按可以保存'**
  String get viewTipImageZoom;

  /// **'排队中的消息可以撤回到输入框再改'**
  String get viewTipQueuedRecall;

  /// **'接了键盘：Ctrl+Enter 发送，连按两次 Esc 停止'**
  String get viewTipKeyboard;

  /// **'从别的 App 分享文字或图片给 DSH Go，直接开新对话'**
  String get viewTipShareIn;

  /// **'分享对话时长按再滑动，可以一次选中多条消息'**
  String get viewTipShareSelect;

  /// **'回复里的图表可以左右拖动，看每个点的数值'**
  String get viewTipChartDrag;

  /// **'改动卡里长按某个文件，可以复制它的路径'**
  String get viewTipCopyPath;

  /// **'「伙伴小屋」藏在切换主机的面板里'**
  String get viewTipCompanion;

  /// **'AI 向你提问时，直接在输入框里打字就是回答'**
  String get viewTipAnswerInline;

  /// **'壁纸可以拖动、缩放，还能调模糊和明暗'**
  String get viewTipWallpaper;

  /// **'这里就能换模型、预设和权限，只对这次对话生效'**
  String get viewTipModelHere;

  /// **'文件夹'**
  String get viewNewChatFolder;

  /// **'这次对话的预设'**
  String get viewNewChatPresetTitle;

  /// **'这次对话的权限'**
  String get viewNewChatPermissionTitle;

  /// **'默认'**
  String get viewNewChatDefault;

  /// **'不可用'**
  String get viewNewChatUnavailable;

  /// **'更改'**
  String get viewNewChatChange;

  /// **'原权限已不可用，请重新选择'**
  String get viewNewChatPermissionGone;

  /// **'没能设置预设或权限，消息还没发出'**
  String get viewNewChatModesFailed;

  /// **'早上好'**
  String get viewGreetingMorning;

  /// **'中午好'**
  String get viewGreetingNoon;

  /// **'下午好'**
  String get viewGreetingAfternoon;

  /// **'晚上好'**
  String get viewGreetingEvening;

  /// **'夜深了'**
  String get viewGreetingNight;

  /// **'今天想做点什么？'**
  String get viewEmptySubtitle;

  /// **'正在启动引擎…'**
  String get viewEmptyStarting;

  /// **'正在连接引擎…'**
  String get viewEmptyConnecting;

  /// **'引擎未连接'**
  String get viewEmptyDisconnected;

  /// **'重新连接'**
  String get viewEmptyReconnect;

  /// **'在「{value}」中'**
  String viewEmptyWorkspace(String value);

  /// **'切换工作区'**
  String get viewEmptySwitchWorkspace;

  /// **'主机默认目录'**
  String get viewEmptyHostDefaultDirectory;

  /// **'自动化任务'**
  String get viewScheduleTitle;

  /// **'没能刷新'**
  String get viewScheduleRefreshFailed;

  /// **'没有进行中的任务'**
  String get viewScheduleNone;

  /// **'下次 {value}'**
  String viewScheduleNext(String value);

  /// **'未命名任务'**
  String get viewScheduleUntitled;

  /// **'没能发送'**
  String get viewScheduleSendFailed;

  /// **'已结束'**
  String get viewScheduleEnded;

  /// **'接下来'**
  String get viewScheduleUpcoming;

  /// **'发送中…'**
  String get viewScheduleSending;

  /// **'立即运行'**
  String get viewScheduleRunNow;

  /// **'管理'**
  String get viewScheduleManage;

  /// **'今天 {value}'**
  String viewScheduleToday(String value);

  /// **'明天 {value}'**
  String viewScheduleTomorrow(String value);

  /// **'昨天 {value}'**
  String viewScheduleYesterday(String value);

  /// **'周{first} {second}'**
  String viewScheduleWeekday(String first, String second);

  /// **'即将运行'**
  String get viewScheduleDue;

  /// **'{count} 天后'**
  String viewScheduleDaysAhead(int count);

  /// **'已逾期 {count} 天'**
  String viewScheduleDaysOverdue(int count);

  /// **'自动化任务：{title}'**
  String viewScheduleSingleLabel(String title);

  /// **'{count} 个自动化任务'**
  String viewScheduleCountLabel(int count);

  /// **'选择模型'**
  String get viewModelSelect;

  /// **'不思考'**
  String get viewModelThinkingOff;

  /// **'极少'**
  String get viewModelThinkingMinimal;

  /// **'低'**
  String get viewModelThinkingLow;

  /// **'中'**
  String get viewModelThinkingMedium;

  /// **'高'**
  String get viewModelThinkingHigh;

  /// **'最高'**
  String get viewModelThinkingMax;

  /// **'模型：{value}'**
  String viewModelLabel(String value);

  /// **'思考深度{value}'**
  String viewModelEffortLabel(String value);

  /// **'模型列表加载失败'**
  String get viewModelLoadFailed;

  /// **'未连接引擎'**
  String get viewModelDisconnected;

  /// **'连接后即可选择模型'**
  String get viewModelConnectHint;

  /// **'思考深度'**
  String get viewModelEffort;

  /// **'需要 API Key'**
  String get viewModelKeyRequired;

  /// **'支持 DeepSeek 和其他模型渠道'**
  String get viewModelProvidersHint;

  /// **'填写 API Key'**
  String get viewModelEnterKey;

  /// **'添加其他渠道'**
  String get viewModelAddProvider;

  /// **'暂无可用模型'**
  String get viewModelNone;

  /// **'Key 可能还没生效或已过期'**
  String get viewModelKeyHint;

  /// **'管理渠道'**
  String get viewModelManageProviders;

  /// **'接着附件里这段对话聊：'**
  String get viewContinuePrompt;

  /// **'第 {first}–{second} 轮，共 {third} 轮'**
  String viewContinueRange(int first, int second, int third);

  /// **'> 分享的 DSH Go 对话 · {value}\n'**
  String viewContinueHeader(String value);

  /// **'\n## 用户\n\n'**
  String get viewContinueUser;

  /// **'{count} 张图片'**
  String viewImageCount(int count);

  /// **'\n（附件：{value}）\n'**
  String viewContinueAttachments(String value);

  /// **'\n## 助手\n\n'**
  String get viewContinueAssistant;

  /// **'\n（回复被中断）\n'**
  String get viewContinueInterrupted;

  /// **'（失败）'**
  String get viewContinueFailed;

  /// **'（被拒绝）'**
  String get viewContinueDeclined;

  /// **'（已取消）'**
  String get viewContinueCancelled;

  /// **'7 天'**
  String get viewLinkWeek;

  /// **'30 天'**
  String get viewLinkMonth;

  /// **'永久'**
  String get viewLinkForever;

  /// **'对话'**
  String get viewShareChat;

  /// **'没有存储权限，没能保存'**
  String get viewShareNoPermission;

  /// **'没能打开分享'**
  String get viewShareOpenFailed;

  /// **'没能生成链接，稍后再试'**
  String get viewShareLinkFailed;

  /// **'「{first}」· DSH Go 对话\n{second}'**
  String viewShareLinkText(String first, String second);

  /// **'这个对话还没有内容'**
  String get viewShareEmpty;

  /// **'{count} 条消息'**
  String viewShareMessageCount(int count);

  /// **'{count} 次工具调用'**
  String viewShareToolCount(int count);

  /// **'在 DSH Go 里回放、接着聊'**
  String get viewShareFileHint;

  /// **'任何浏览器都能打开，不用联网'**
  String get viewShareWebHint;

  /// **'纯文本，随处可读'**
  String get viewShareMarkdownHint;

  /// **'端到端加密，服务器看不到内容'**
  String get viewShareLinkHint;

  /// **'预览'**
  String get viewSharePreview;

  /// **'整段对话'**
  String get viewShareWhole;

  /// **'这条回复'**
  String get viewShareScopeReply;

  /// **'选中消息'**
  String get viewShareScopePicked;

  /// **'思考过程'**
  String get viewShareThinking;

  /// **'工具调用'**
  String get viewShareIncludeTools;

  /// **'对话文件'**
  String get viewShareChatFile;

  /// **'网页'**
  String get viewShareWebPage;

  /// **'链接'**
  String get viewShareLink;

  /// **'图片'**
  String get viewShareAsImage;

  /// **'文件'**
  String get viewShareAsFile;

  /// **'文字'**
  String get viewShareAsText;

  /// **'复盘'**
  String get viewShareRecap;

  /// **'仅基于当前已加载的消息。摘录可能含有私人信息，分享前请检查。'**
  String get viewShareRecapHint;

  /// **'消息时间跨度'**
  String get viewShareRecapSpan;

  /// **'命令工具调用'**
  String get viewShareRecapCommands;

  /// **'成功返回的写入和编辑调用'**
  String get viewShareRecapWrites;

  /// **'报错的工具调用'**
  String get viewShareRecapFailures;

  /// **'首条提问摘录'**
  String get viewShareRecapPrompt;

  /// **'最近回复摘录'**
  String get viewShareRecapReply;

  /// **'密钥已隐藏'**
  String get viewShareRedacted;

  /// **'调整'**
  String get viewShareAdjust;

  /// **'超过 {value} MB，请缩小范围'**
  String viewShareTooLarge(int value);

  /// **'生成链接'**
  String get viewShareCreateLink;

  /// **'停止分享'**
  String get viewShareStop;

  /// **'停止分享？'**
  String get viewShareStopTitle;

  /// **'已停止分享'**
  String get viewShareStopped;

  /// **'二维码'**
  String get viewQrCode;

  /// **'第 {value} 轮'**
  String viewShareTurn(int value);

  /// **'接着聊'**
  String get viewReplayContinue;

  /// **'第 {first}–{second} 轮'**
  String viewReplayTurns(int first, int second);

  /// **'{count} 秒'**
  String viewReplaySeconds(int count);

  /// **'{count} 分钟'**
  String viewReplayMinutes(int count);

  /// **'全文'**
  String get viewReplayFull;

  /// **'暂停'**
  String get viewReplayPause;

  /// **'重新播放'**
  String get viewReplayRestart;

  /// **'播放'**
  String get viewReplayPlay;

  /// **'倍速 {value}×'**
  String viewReplaySpeed(int value);

  /// **'纸张'**
  String get viewTemplatePaper;

  /// **'玻璃'**
  String get viewTemplateGlass;

  /// **'卡片'**
  String get viewTemplateCard;

  /// **'项目主页二维码'**
  String get viewShareProjectQr;

  /// **'手机上的 DSH · 扫码获取'**
  String get viewShareBrandLine;

  /// **'手机上的 DSH'**
  String get viewShareBrandLineNoQr;

  /// **'{count} 步'**
  String viewShareSteps(int count);

  /// **'联网搜索'**
  String get viewShareWebSearch;

  /// **'打开网页'**
  String get viewShareOpenPage;

  /// **'运行命令'**
  String get viewShareRunCommand;

  /// **'查看文件'**
  String get viewShareReadFile;

  /// **'修改文件'**
  String get viewShareEditFile;

  /// **'子代理'**
  String get viewShareSubagent;

  /// **'使用技能'**
  String get viewShareSkill;

  /// **'交付文件'**
  String get viewSharePresentFiles;

  /// **'工作流'**
  String get viewShareWorkflow;

  /// **'调用插件'**
  String get viewSharePlugin;

  /// **'星标'**
  String get viewShareStars;

  /// **'DSH 插件「{value}」'**
  String viewSharePluginTitle(String value);

  /// **'安装：dsh plugin add {value}'**
  String viewShareInstallCommand(String value);

  /// **'手机上一键安装：{value}'**
  String viewSharePhoneInstall(String value);

  /// **'图片'**
  String get viewShareImages;

  /// **'选择消息'**
  String get viewSharePickMessages;

  /// **'完成（{count}）'**
  String viewShareDoneCount(int count);

  /// **'〔图片〕'**
  String get viewShareImageMarker;

  /// **'〔{count} 张图片〕'**
  String viewShareImagesMarker(int count);

  /// **'你'**
  String get viewShareYou;

  /// **'没能生成图片，请重试'**
  String get viewShareImageFailed;

  /// **'提问'**
  String get viewShareQuestion;

  /// **'模型与过程'**
  String get viewShareModelSteps;

  /// **'分享图片预览'**
  String get viewShareImagePreview;

  /// **'保存图片'**
  String get viewShareSaveImage;

  /// **'{count} 小时后'**
  String viewScheduleHoursAhead(int count);

  /// **'已逾期 {count} 小时'**
  String viewScheduleHoursOverdue(int count);

  /// **'{count} 分钟后'**
  String viewScheduleMinutesAhead(int count);

  /// **'已逾期 {count} 分钟'**
  String viewScheduleMinutesOverdue(int count);

  /// **'{count} 秒后'**
  String viewScheduleSecondsAhead(int count);

  /// **'已逾期 {count} 秒'**
  String viewScheduleSecondsOverdue(int count);

  /// **'{date} {clock}'**
  String viewScheduleDate(String date, String clock);

  /// **'{year}年{date} {clock}'**
  String viewScheduleYearDate(String year, String date, String clock);

  /// **'{day, select, 1{一} 2{二} 3{三} 4{四} 5{五} 6{六} other{日}}'**
  String viewScheduleWeekdayName(String day);

  /// **'{month} 月 {day} 日'**
  String viewReplayDate(String month, int day);

  /// **'{count} 小时'**
  String viewReplayHours(int count);

  /// **'{hours} 小时 {minutes} 分钟'**
  String viewReplayHoursMinutes(int hours, int minutes);

  /// **'{value}亿'**
  String viewUiHundredMillion(String value);

  /// **'{value}万'**
  String viewUiTenThousand(String value);

  /// **'{value}M'**
  String viewUiMillion(String value);

  /// **'，'**
  String get viewListSeparator;

  /// **'、'**
  String get viewAttachmentSeparator;

  /// **'不是合法的 JSON（{message}，第 {offset} 个字符附近）'**
  String viewUiInvalidJsonOffset(String message, int offset);

  /// **'图表无法显示'**
  String get viewUiUnavailableChart;

  /// **'指标无法显示'**
  String get viewUiUnavailableMetric;

  /// **'对比无法显示'**
  String get viewUiUnavailableCompare;

  /// **'步骤无法显示'**
  String get viewUiUnavailableSteps;

  /// **'提示无法显示'**
  String get viewUiUnavailableCallout;

  /// **'选项无法显示'**
  String get viewUiUnavailableOptions;

  /// **'确认无法显示'**
  String get viewUiUnavailableConfirm;

  /// **'文字无法显示'**
  String get viewUiUnavailableText;

  /// **'这一组无法显示'**
  String get viewUiUnavailableGroup;

  /// **'这部分无法显示'**
  String get viewUiUnavailablePart;

  /// **'自动化任务：{title}，下次{when}'**
  String viewScheduleSingleNextLabel(String title, String when);

  /// **'{count} 个自动化任务，下次{when}'**
  String viewScheduleCountNextLabel(int count, String when);

  /// **'应该是字符串，这步已跳过'**
  String get viewUiSkippedStepLabel;

  /// **'{label}：{value}'**
  String viewLabeledValue(String label, String value);

  /// **'{label}，{description}'**
  String viewDescribedValue(String label, String description);

  /// **'；'**
  String get viewSemicolonSeparator;

  /// **'{kind}。{data}'**
  String viewChartSemantics(String kind, String data);

  /// **'{label} {value}'**
  String viewMetricSemantics(String label, String value);

  /// **'{label} {value}，{caption}'**
  String viewMetricCaptionSemantics(String label, String value, String caption);

  /// **'{rule}（{city} · {offset}）'**
  String viewScheduleZone(String rule, String city, String offset);

  /// **'\n（{text}）\n'**
  String viewContinueNotice(String text);

  /// **'〔{alt}〕'**
  String viewShareAltMarker(String alt);

  /// **'超高'**
  String get viewModelThinkingXhigh;

  /// **'{kind} · 在网页版查看'**
  String viewUiDialectWebOnly(String kind);

  /// **'可交互内容'**
  String get viewUiDialectKindInteractive;

  /// **'图表'**
  String get viewUiDialectKindChart;

  /// **'示意图'**
  String get viewUiDialectKindDiagram;

  /// **'图片'**
  String get viewUiDialectKindImage;

  /// **'音频'**
  String get viewUiDialectKindAudio;

  /// **'视频'**
  String get viewUiDialectKindVideo;

  /// **'3D 场景'**
  String get viewUiDialectKindScene;

  /// **'文件树'**
  String get viewUiDialectKindFiles;

  /// **'地图'**
  String get viewUiDialectKindMap;

  /// **'这部分'**
  String get viewUiDialectKindOther;

  /// **'这块内容在网页版查看'**
  String get viewUiDialectInvalid;

  /// **'在网页版查看'**
  String get viewUiDialectNote;

  /// **'看源码'**
  String get viewShowSource;

  /// **'看效果'**
  String get viewShowRendered;

  /// **'网页已关闭'**
  String get viewPageClosed;

  /// **'换背景'**
  String get viewPreviewBackdrop;

  /// **'当前设备无法直接播放这段音频'**
  String get viewAudioUnsupported;

  /// **'{count} 个文件 · 解压后 {size}'**
  String viewZipSummary(int count, String size);

  /// **'筛选文件'**
  String get viewZipFilter;

  /// **'没有匹配的文件'**
  String get viewZipNoMatch;

  /// **'压缩包是空的'**
  String get viewZipEmpty;

  /// **'读不出压缩包里的目录'**
  String get viewZipUnreadable;

  /// **'已加密'**
  String get viewZipEncrypted;

  /// **'后退 15 秒'**
  String get viewAudioBack;

  /// **'前进 15 秒'**
  String get viewAudioForward;

  /// **'播放速度'**
  String get viewPlaybackSpeed;

  /// **'范围要写成 [最小, 最大]'**
  String get viewUiPlotRange;

  /// **'没有能画的函数、点或标记'**
  String get viewUiPlotEmpty;

  /// **'answer 要指向一个选项：从 0 数的序号，或选项原文'**
  String get viewUiQuizAnswer;

  /// **'函数图：{value}'**
  String viewUiSummaryPlot(String value);

  /// **'测验：{value}'**
  String viewUiSummaryQuiz(String value);

  /// **'提交：{value}'**
  String viewUiReplyForm(String value);

  /// **'已提交'**
  String get viewUiSubmitted;

  /// **'已提交：{value}'**
  String viewUiSubmittedValue(String value);

  /// **'回复结束后可以提交'**
  String get viewUiSubmitAfterEnd;

  /// **'答对了'**
  String get viewUiQuizCorrect;

  /// **'再想想'**
  String get viewUiQuizWrong;

  /// **'正确答案：{value}'**
  String viewUiQuizAnswerIs(String value);

  /// **'核对答案'**
  String get viewUiQuizCheck;

  /// **'再试一次'**
  String get viewUiQuizRetry;

  /// **'选出所有正确的'**
  String get viewUiQuizPickAll;

  /// **'面积图'**
  String get viewChartArea;

  /// **'扫码打开'**
  String get viewShareScanToOpen;

  /// **'请先选择'**
  String get viewUiSelectFirst;

  /// **'请先选择或填写'**
  String get viewUiSelectOrType;

  /// **'选择预设，开始新对话'**
  String get viewStartChatFromPreset;

  /// **'极高'**
  String get viewModelThinkingUltra;

  /// **'持续'**
  String get viewModelThinkingPersistent;

  /// **'小应用'**
  String get viewAppUntitled;

  /// **'正在编写小应用'**
  String get viewAppStreaming;

  /// **'正在编写'**
  String get viewAppWriting;

  /// **'{count} 行'**
  String viewAppLines(int count);

  /// **'小应用没有写完'**
  String get viewAppIncomplete;

  /// **'小应用有 {size} KB，超过上限 {limit} KB，没有运行'**
  String viewAppTooLarge(int size, int limit);

  /// **'这台设备不能运行小应用，下面是它的源码'**
  String get viewAppUnsupported;

  /// **'正在启动小应用'**
  String get viewAppStarting;

  /// **'点按运行'**
  String get viewAppTapToRun;

  /// **'正在全屏运行'**
  String get viewAppInFullscreen;

  /// **'全屏'**
  String get viewAppFullscreen;

  /// **'重新运行'**
  String get viewAppReload;

  /// **'源码'**
  String get viewAppSource;

  /// **'小应用已停止'**
  String get viewAppClosed;

  /// **'{count} 个错误'**
  String viewAppErrors(int count);

  /// **'让 AI 修复'**
  String get viewAppFix;

  /// **'小应用「{title}」运行出错：\n{errors}\n请修复后重新给出完整的 dsh-app。'**
  String viewAppFixMessage(String title, String errors);

  /// **'在浏览器打开 {host}？'**
  String viewAppOpenLink(String host);

  /// **'好'**
  String get viewAppOk;

  /// **'小应用试图离开自己的页面，已重新载入'**
  String get viewAppLeft;

  /// **'散点图'**
  String get viewChartScatter;

  /// **'气泡图'**
  String get viewChartBubble;

  /// **'雷达图'**
  String get viewChartRadar;

  /// **'仪表盘'**
  String get viewChartGauge;

  /// **'热力图'**
  String get viewChartHeatmap;

  /// **'堆叠柱状图'**
  String get viewChartStackedBar;

  /// **'堆叠横向柱状图'**
  String get viewChartStackedHorizontalBar;

  /// **'堆叠面积图'**
  String get viewChartStackedArea;

  /// **'柱线组合图'**
  String get viewChartCombo;

  /// **'右轴：{value}'**
  String viewChartUnitRight(String value);

  /// **'{label}（{unit}）'**
  String viewChartAxisTitle(String label, String unit);

  /// **'x'**
  String get viewChartX;

  /// **'y'**
  String get viewChartY;

  /// **'大小'**
  String get viewChartSize;

  /// **'目标 {value}'**
  String viewChartTarget(String value);

  /// **'无数据'**
  String get viewChartNoData;

  /// **'{count} 个点，x 从 {xLow} 到 {xHigh}，y 从 {yLow} 到 {yHigh}'**
  String viewChartPointsSemantics(int count, String xLow, String xHigh, String yLow, String yHigh);

  /// **'趋势斜率 {value}'**
  String viewChartTrendSemantics(String value);

  /// **'{value}，范围 {low} 到 {high}'**
  String viewChartGaugeSemantics(String value, String low, String high);

  /// **'{rows} 行 × {columns} 列，最高 {high}，最低 {low}'**
  String viewChartHeatSemantics(int rows, int columns, String high, String low);

  /// **'{kind}，{count} 个点'**
  String viewChartSummaryPoints(String kind, int count);

  /// **'热力图 {rows}×{columns}，最高 {where}={value}'**
  String viewChartSummaryHeat(int rows, int columns, String where, String value);

  /// **'未知图表 {value}，按柱状图画；可用：bar, hbar, line, area, donut, scatter, radar, gauge, heatmap, gantt, funnel, waterfall, boxplot, candlestick'**
  String viewChartUnknownKind(String value);

  /// **'雷达图要 3–12 个轴（categories），这里有 {count} 个，按柱状图画'**
  String viewChartRadarAxes(int count);

  /// **'只有 bar、hbar、area 能堆叠，stacked 已忽略'**
  String get viewChartStackedKinds;

  /// **'应该是点的数组，每个点有 x 和 y，这组已跳过'**
  String get viewChartSkippedPoints;

  /// **'{count} 个点缺少有效的 x 或 y（都要是有限数），已跳过'**
  String viewChartBadPoints(int count);

  /// **'{first} 个点，超过上限 {second}'**
  String viewChartPointLimit(int first, int second);

  /// **'max 要大于 min，已改成 {low} 到 {high}'**
  String viewChartGaugeRange(String low, String high);

  /// **'bands 里 {count} 项缺 to 或 tone，已忽略'**
  String viewChartBadBands(int count);

  /// **'应该是二维数组：每行一组数'**
  String get viewChartExpectedMatrix;

  /// **'热力图最多 {maxRows} 行、{maxColumns} 列、共 {max} 格，只画前 {rows} 行、{columns} 列'**
  String viewChartHeatLimit(int max, int maxRows, int maxColumns, int rows, int columns);

  /// **'只画前 {rows} 行 × {columns} 列'**
  String viewChartFirstCells(int rows, int columns);

  /// **'甘特图'**
  String get viewChartGantt;

  /// **'漏斗图'**
  String get viewChartFunnel;

  /// **'瀑布图'**
  String get viewChartWaterfall;

  /// **'箱线图'**
  String get viewChartBoxplot;

  /// **'K 线图'**
  String get viewChartCandlestick;

  /// **'今天'**
  String get viewChartToday;

  /// **'里程碑'**
  String get viewChartMilestone;

  /// **'进度'**
  String get viewChartProgress;

  /// **'{count} 天'**
  String viewChartDayCount(int count);

  /// **'{value} 小时'**
  String viewChartHoursText(String value);

  /// **'{from} – {to}'**
  String viewChartDateRange(String from, String to);

  /// **'{name}：{from} 到 {to}'**
  String viewChartTaskSemantics(String name, String from, String to);

  /// **'进度 {value}'**
  String viewChartProgressSemantics(String value);

  /// **'{name}：{at}，里程碑'**
  String viewChartMilestoneSemantics(String name, String at);

  /// **'甘特图，{count} 项，{from} 到 {to}'**
  String viewChartSummaryGantt(int count, String from, String to);

  /// **'占首层'**
  String get viewChartShareOfFirst;

  /// **'转化率'**
  String get viewChartConversion;

  /// **'{label} {value}，转化 {rate}'**
  String viewChartStageSemantics(String label, String value, String rate);

  /// **'累计'**
  String get viewChartRunningTotal;

  /// **'{label} {change}，累计 {total}'**
  String viewChartStepSemantics(String label, String change, String total);

  /// **'{label}：合计 {total}'**
  String viewChartTotalSemantics(String label, String total);

  /// **'最小'**
  String get viewChartMin;

  /// **'下四分位'**
  String get viewChartQ1;

  /// **'中位数'**
  String get viewChartMedian;

  /// **'上四分位'**
  String get viewChartQ3;

  /// **'最大'**
  String get viewChartMax;

  /// **'{count} 个异常值'**
  String viewChartOutliers(int count);

  /// **'共 {count} 个数'**
  String viewChartSampleCount(int count);

  /// **'{label}：最小 {min}，下四分位 {q1}，中位数 {median}，上四分位 {q3}，最大 {max}'**
  String viewChartBoxSemantics(String label, String min, String q1, String median, String q3, String max);

  /// **'{label} 中位数 {value}'**
  String viewChartMedianOf(String label, String value);

  /// **'开盘'**
  String get viewChartOpen;

  /// **'最高'**
  String get viewChartHigh;

  /// **'最低'**
  String get viewChartLow;

  /// **'收盘'**
  String get viewChartClose;

  /// **'成交量'**
  String get viewChartVolume;

  /// **'涨跌'**
  String get viewChartChange;

  /// **'{count} 根，{from} 到 {to}：最高 {high}，最低 {low}，最后收盘 {close}，涨跌 {change}'**
  String viewChartCandleSemantics(
    int count,
    String from,
    String to,
    String high,
    String low,
    String close,
    String change,
  );

  /// **'K 线 {count} 根，最后收盘 {close}（{change}）'**
  String viewChartSummaryCandles(int count, String close, String change);

  /// **'应该是任务数组，每项有 name、start，以及 end 或 days'**
  String get viewChartExpectedTasks;

  /// **'{count} 项没有能读的 start 日期（如 2026-12-01），已跳过'**
  String viewChartBadTasks(int count);

  /// **'{count} 项的 end 早于 start，已对调'**
  String viewChartTaskSwapped(int count);

  /// **'应该是日期，如 2026-12-01'**
  String get viewChartBadDate;

  /// **'{count} 项，超过上限 {limit}'**
  String viewChartItemLimit(int count, int limit);

  /// **'只画前 {limit} 项'**
  String viewChartFirstItems(int limit);

  /// **'应该是阶段数组，每项有 label 和 value'**
  String get viewChartExpectedStages;

  /// **'{count} 个阶段小于 0，按 0 画'**
  String viewChartNegativeStages(int count);

  /// **'应该是步骤数组，每项有 label 和 value，合计项写 total: true'**
  String get viewChartExpectedSteps;

  /// **'应该是一组箱子，每个有 values，或 min、q1、median、q3、max'**
  String get viewChartExpectedBoxes;

  /// **'{count} 个箱子读不出数，已跳过'**
  String viewChartBadBoxes(int count);

  /// **'{count} 个箱子的五个数不是从小到大，已排序'**
  String viewChartBoxOrder(int count);

  /// **'每个箱子最多读 {limit} 个数'**
  String viewChartBoxValueLimit(int limit);

  /// **'应该是 K 线数组，每根有 t、o、h、l、c'**
  String get viewChartExpectedCandles;

  /// **'{count} 根缺少有效的开高低收，已跳过'**
  String viewChartBadCandles(int count);

  /// **'{count} 根的最高 / 最低没包住开收盘，已放宽'**
  String viewChartCandleRange(int count);

  /// **'只画最近 {limit} 根'**
  String viewChartLastCandles(int limit);

  /// **'异常值'**
  String get viewChartOutliersName;

  /// **'个数'**
  String get viewChartCountName;

  /// **'四分位'**
  String get viewChartQuartiles;

  /// **'须线范围'**
  String get viewChartWhiskers;

  /// **'{count} 项任务长过 {years} 年，按 {years} 年画'**
  String viewChartLongTasks(int count, int years);

  /// **'全屏查看'**
  String get viewFullOpen;

  /// **'复原'**
  String get viewFullReset;

  /// **'双指缩放 · 拖动平移 · 双击复原'**
  String get viewFullPlotHint;

  /// **'双指缩放 · 左右滑动'**
  String get viewFullChartHint;

  /// **'图表'**
  String get viewFullChart;

  /// **'函数图'**
  String get viewFullPlot;

  /// **'表格'**
  String get viewFullTable;

  /// **'分享图片'**
  String get viewCardShareImage;

  /// **'复制文字'**
  String get viewCardCopyText;

  /// **'复制数据'**
  String get viewCardCopyData;

  /// **'{length}到了'**
  String viewTimerAlarmText(String length);

  /// **'{count} 小时'**
  String viewTimerAlarmHours(int count);

  /// **'{count} 分钟'**
  String viewTimerAlarmMinutes(int count);

  /// **'{count} 秒'**
  String viewTimerAlarmSeconds(int count);

  /// **'计时器'**
  String get viewTimerAlarmChannel;

  /// **'通知没开，App 在后台时计时到点不会提醒你'**
  String get viewTimerAlarmOff;

  /// **'去打开'**
  String get viewTimerAlarmSettings;

  /// **'开始'**
  String get viewUiTimerStart;

  /// **'暂停'**
  String get viewUiTimerPause;

  /// **'继续'**
  String get viewUiTimerResume;

  /// **'重来'**
  String get viewUiTimerReset;

  /// **'已暂停'**
  String get viewUiTimerPaused;

  /// **'时间到'**
  String get viewUiTimerDone;

  /// **'{count, plural, other{天}}'**
  String viewUiTimerDays(int count);

  /// **'倒计时'**
  String get viewUiTimerLeftTitle;

  /// **'已经过去'**
  String get viewUiTimerSinceTitle;

  /// **'还有 {days} 天 {rest}'**
  String viewUiTimerLeft(int days, String rest);

  /// **'已过 {days} 天 {rest}'**
  String viewUiTimerSince(int days, String rest);

  /// **'倒计时需要一个能识别的时间（如 2026-12-31T00:00:00+08:00）'**
  String get viewUiTimerUntil;

  /// **'计时器的时长要在 1 秒到 1 天之间'**
  String get viewUiTimerSeconds;

  /// **'计时：{value}'**
  String viewUiSummaryTimer(String value);

  /// **'只显示前 {limit} 项'**
  String viewUiChecklistFirst(int limit);

  /// **'{done}/{total}'**
  String viewUiChecklistProgress(int done, int total);

  /// **'全部完成'**
  String get viewUiChecklistAllDone;

  /// **'清空勾选'**
  String get viewUiChecklistClear;

  /// **'清单：{value}'**
  String viewUiSummaryChecklist(String value);

  /// **'[小应用] {value}'**
  String viewUiSummaryApp(String value);

  /// **'来过的日子'**
  String get visitCalendarTitle;

  /// **'连续来了'**
  String get visitStreakLabel;

  /// **'{count, plural, other{天}}'**
  String visitDaysUnit(int count);

  /// **'本月'**
  String get visitThisMonth;

  /// **'一共'**
  String get visitInAll;

  /// **'上个月'**
  String get visitMonthPrevious;

  /// **'下个月'**
  String get visitMonthNext;

  /// **'{date}，来过'**
  String visitDayCame(String date);

  /// **'第一个泡泡，欢迎来海边'**
  String get visitMilestoneFirst;

  /// **'连续 3 天，鲸鱼记住你了'**
  String get visitMilestone3;

  /// **'整整一周，海边多了张熟面孔'**
  String get visitMilestone7;

  /// **'两周没断，浪都认得你了'**
  String get visitMilestone14;

  /// **'连续 30 天，攒满一个月的泡泡'**
  String get visitMilestone30;

  /// **'100 天了，这片海有你一份'**
  String get visitMilestone100;

  /// **'一整年，谢谢你每天都来'**
  String get visitMilestone365;

  /// **'来过 {count} 天'**
  String visitTopLine(int count);

  /// **'{stars} 人在 GitHub 点了 Star'**
  String visitStarsLine(int stars);

  /// **'过去一年的对话'**
  String get talkHeatPastYear;

  /// **'{count, plural, other{轮}}'**
  String talkHeatTurnsUnit(int count);

  /// **'少'**
  String get talkHeatLess;

  /// **'多'**
  String get talkHeatMore;

  /// **'最多的一天聊了 {count} 轮'**
  String talkHeatBest(int count);

  /// **'聊一轮，今天这格就会亮起来'**
  String get talkHeatEmpty;

  /// **'正在翻出以前的对话…'**
  String get talkHeatFilling;

  /// **'语音'**
  String get voiceSettingsTitle;

  /// **'自动'**
  String get voiceModeAuto;

  /// **'系统'**
  String get voiceModeSystem;

  /// **'语音模型'**
  String get voiceModeEngine;

  /// **'有 DeepSeek 账号或 API Key 时用 DeepSeek，否则用语音模型或系统识别'**
  String get voiceModeAutoHint;

  /// **'使用手机设置中的识别服务'**
  String get voiceModeSystemHint;

  /// **'用引擎里的语音模型识别'**
  String get voiceModeEngineHint;

  /// **'已改用语音模型，请再说一次'**
  String get voiceFallbackStarted;

  /// **'请在系统设置中选择语音识别服务'**
  String get voiceChooseSystem;

  /// **'请先在语音设置里下载语音模型'**
  String get voiceConfigureEngine;

  /// **'系统识别用不了，可以在语音设置里下载语音模型'**
  String get voiceConfigureEither;

  /// **'语音识别连接超时，请检查网络'**
  String get voiceErrorNetworkTimeout;

  /// **'语音识别网络连接失败'**
  String get voiceErrorNetwork;

  /// **'语音录音失败，请检查麦克风'**
  String get voiceErrorAudio;

  /// **'系统识别服务出错，请稍后再试'**
  String get voiceErrorServer;

  /// **'无法启动系统识别，请检查语音服务'**
  String get voiceErrorClient;

  /// **'没有听到声音，请再说一次'**
  String get voiceErrorSpeechTimeout;

  /// **'没有听清，再说一次'**
  String get voiceErrorNoMatch;

  /// **'系统识别正忙，请稍后再试'**
  String get voiceErrorBusy;

  /// **'需要麦克风权限才能语音输入'**
  String get voiceErrorPermission;

  /// **'语音识别请求太频繁，请稍后再试'**
  String get voiceErrorTooManyRequests;

  /// **'系统识别服务已断开'**
  String get voiceErrorDisconnected;

  /// **'系统识别不支持这种语言'**
  String get voiceErrorLanguageUnsupported;

  /// **'请先在语音服务中下载这种语言'**
  String get voiceErrorLanguageUnavailable;

  /// **'语音服务不支持检查识别能力'**
  String get voiceErrorSupportCheck;

  /// **'语音服务不支持查询模型下载进度'**
  String get voiceErrorDownloadEvents;

  /// **'语音服务返回错误 {code}，请更换识别服务'**
  String voiceErrorUnknown(int code);

  /// **'没能读取语音设置，请重试'**
  String get voiceSettingsFailed;

  /// **'长按空输入框说话'**
  String get voiceHoldEmptyField;

  /// **'关闭后，长按空输入框可粘贴文字，仍可按住麦克风说话。'**
  String get voiceHoldEmptyFieldHint;

  /// **'识别方式'**
  String get voiceModeSection;

  /// **'语音模型'**
  String get voiceModelSection;

  /// **'下载后在手机上识别中文、英文、粤语、日语和韩语，录音不出手机。'**
  String get voiceModelFooter;

  /// **'引擎启动后可以下载'**
  String get voiceModelWaiting;

  /// **'当前引擎不支持语音模型'**
  String get voiceModelUnsupported;

  /// **'未下载'**
  String get voiceModelAbsent;

  /// **'下载中'**
  String get voiceModelDownloading;

  /// **'正在校验和加载'**
  String get voiceModelPreparing;

  /// **'已就绪'**
  String get voiceModelReady;

  /// **'下载失败'**
  String get voiceModelFailed;

  /// **'{done} / {total}'**
  String voiceModelBytes(String done, String total);

  /// **'已占用 {size}，可以离线使用'**
  String voiceModelReadyNote(String size);

  /// **'下载约 {size}'**
  String voiceModelAbsentNote(String size);

  /// **'下载会在引擎启动后开始'**
  String get voiceModelWaitingNote;

  /// **'网络连接失败'**
  String get voiceModelFailNetwork;

  /// **'下载长时间没有进展'**
  String get voiceModelFailTimeout;

  /// **'安全连接失败，请检查手机时间'**
  String get voiceModelFailCertificate;

  /// **'下载源暂时不可用'**
  String get voiceModelFailServer;

  /// **'文件校验没有通过'**
  String get voiceModelFailIntegrity;

  /// **'存储空间不足，还需要约 {size}'**
  String voiceModelFailStorage(String size);

  /// **'引擎没有响应'**
  String get voiceModelFailEngine;

  /// **'下载没有完成'**
  String get voiceModelFailUnknown;

  /// **'下载'**
  String get voiceModelDownload;

  /// **'继续下载'**
  String get voiceModelResume;

  /// **'重新下载'**
  String get voiceModelRedownload;

  /// **'用移动数据下载？'**
  String get voiceModelMeteredTitle;

  /// **'语音模型约 {size}，会使用移动数据流量。'**
  String voiceModelMeteredBody(String size);

  /// **'删除语音模型？'**
  String get voiceModelDeleteTitle;

  /// **'删除模型也会停用本机的语音输入插件包，依赖它的其他识别插件将暂停工作。重新下载模型会再次启用该插件包。'**
  String get voiceModelDeleteBody;

  /// **'没能删除语音模型，请重试'**
  String get voiceModelDeleteFailed;

  /// **'下载还在停止，请稍后再删'**
  String get voiceModelDeleteStopping;

  /// **'语音模型开始下载 · 约 {size}'**
  String voiceModelStartedToast(String size);

  /// **'继续下载语音模型 · 还剩约 {size}'**
  String voiceModelResumedToast(String size);

  /// **'语音输入已就绪'**
  String get voiceModelReadyToast;

  /// **'语音模型下载失败：{reason}'**
  String voiceModelFailedToast(String reason);

  /// **'正在下载语音模型 {percent}%'**
  String voiceModelNoticeDownloading(int percent);

  /// **'正在校验语音模型'**
  String get voiceModelNoticePreparing;

  /// **'语音模型下载失败，打开 App 重试'**
  String get voiceModelNoticeFailed;

  /// **'DeepSeek'**
  String get voiceModeDeepseek;

  /// **'用 DeepSeek 的语音识别，登录的账号或 API Key 付费'**
  String get voiceModeDeepseekHint;

  /// **'其他云端服务'**
  String get voiceModeCloud;

  /// **'OpenAI 兼容的语音转写接口，例如 Whisper、硅基流动'**
  String get voiceModeCloudHint;

  /// **'云端识别服务'**
  String get voiceCloudSection;

  /// **'录音会发给这个服务识别。Key 只存在这台手机上。'**
  String get voiceCloudFooter;

  /// **'填到 /v1 为止，App 会请求 …/audio/transcriptions'**
  String get voiceCloudBaseHelper;

  /// **'例如 whisper-1、FunAudioLLM/SenseVoiceSmall'**
  String get voiceCloudModelHelper;

  /// **'上滑取消'**
  String get voiceSlideCancel;

  /// **'松手发送语音转写'**
  String get voiceSendOnRelease;

  /// **'空白草稿按住说话，松手后自动发送识别结果。上滑取消。'**
  String get voiceSendOnReleaseHint;

  /// **'系统语音识别没有响应，请重试或更换识别方式'**
  String get voiceErrorRecognizerUnresponsive;

  /// **'麦克风自检'**
  String get voiceMicCheck;

  /// **'请说话 2 秒。只在本机检测信号，不识别、保存或上传录音。'**
  String get voiceMicCheckHint;

  /// **'正在检测，请说话'**
  String get voiceMicCheckSpeak;

  /// **'麦克风正在使用，请空闲后再试'**
  String get voiceMicCheckBusy;

  /// **'录音已开启，但没有收到音频数据'**
  String get voiceMicCheckEmpty;

  /// **'采样值全为零，请检查系统麦克风开关后重试'**
  String get voiceMicCheckSilent;

  /// **'检测到音频信号'**
  String get voiceMicCheckSignal;

  /// **'输入框离线听写'**
  String get voiceOfflineDictation;

  /// **'使用下方的流式识别模型，录音留在手机上。文字只填入草稿，通话仍用所选识别方式。'**
  String get voiceOfflineDictationHint;

  /// **'离线听写不可用。请在语音设置的实时字幕里检查流式识别模型。'**
  String get voiceOfflineUnavailable;

  /// **'没能读取语音设置，请重试。'**
  String get voiceScribeReadFailed;

  /// **'已保存，刷新后可查看最新设置。'**
  String get voiceScribeSavedReadFailed;

  /// **'没能确认保存，请刷新或重试。'**
  String get voiceScribeSaveUnconfirmed;

  /// **'语音设置'**
  String get voiceScribeTitle;

  /// **'润色提示词'**
  String get voiceScribePolishPrompt;

  /// **'识别语言'**
  String get voiceScribeLanguage;

  /// **'刷新'**
  String get voiceScribeRefresh;

  /// **'连接已变化，请重新打开。'**
  String get voiceScribeHostChanged;

  /// **'当前连接暂不支持语音设置。'**
  String get voiceScribeUnsupported;

  /// **'默认'**
  String get voiceScribePluginDefault;

  /// **'内置提示词'**
  String get voiceScribeBuiltInPrompt;

  /// **'识别服务'**
  String get voiceScribeProviders;

  /// **'已设置密钥'**
  String get voiceScribeKeySet;

  /// **'未设置密钥'**
  String get voiceScribeNoKey;

  /// **'热词'**
  String get voiceScribeHotwords;

  /// **'{count} 条规则'**
  String voiceScribeHotwordRules(int count);

  /// **'壁纸'**
  String get wallpaperTitle;

  /// **'默认'**
  String get wallpaperDefault;

  /// **'自定义'**
  String get wallpaperCustom;

  /// **'调整位置'**
  String get wallpaperFrame;

  /// **'模糊'**
  String get wallpaperBlur;

  /// **'提亮'**
  String get wallpaperLighten;

  /// **'压暗'**
  String get wallpaperDim;

  /// **'自动保证文字清晰'**
  String get wallpaperGuard;

  /// **'关闭后完全按上面的滑块，调到 0 就是原图'**
  String get wallpaperGuardHint;

  /// **'播放动图时只调文字颜色，画面不加遮罩'**
  String get wallpaperGuardMotionHint;

  /// **'播放动图'**
  String get wallpaperPlay;

  /// **'减少动效时只显示第一帧'**
  String get wallpaperPlayHint;

  /// **'播放视频'**
  String get wallpaperPlayVideo;

  /// **'减少动效或轻量模式时只显示第一帧'**
  String get wallpaperPlayVideoHint;

  /// **'视频声音'**
  String get wallpaperVolume;

  /// **'更换图片或视频'**
  String get wallpaperReplaceMedia;

  /// **'更换图片'**
  String get wallpaperReplace;

  /// **'预览'**
  String get wallpaperPreview;

  /// **'预览 · 已暂停动态播放'**
  String get wallpaperPreviewPaused;

  /// **'预览 · 减少动效仅显示首帧'**
  String get wallpaperPreviewReducedMotion;

  /// **'预览 · 轻量模式仅显示首帧'**
  String get wallpaperPreviewLightweight;

  /// **'用于首页、对话和抽屉。提亮在浅色模式、压暗在深色模式下各自生效。PNG、JPEG、WebP、GIF，25 MB 以内'**
  String get wallpaperFooter;

  /// **'用于首页、对话和抽屉。提亮在浅色模式、压暗在深色模式下各自生效。图片（PNG、JPEG、WebP、GIF）25 MB 以内，MP4 视频 30 MB 以内，循环播放，声音默认关闭'**
  String get wallpaperFooterMedia;

  /// **'壁纸已更换'**
  String get wallpaperChanged;

  /// **'图片超过 25 MB'**
  String get wallpaperTooLarge;

  /// **'文件超过 30 MB'**
  String get wallpaperOverLimit;

  /// **'支持 PNG、JPEG、WebP 和 GIF'**
  String get wallpaperUnsupported;

  /// **'支持 PNG、JPEG、WebP、GIF 和 MP4'**
  String get wallpaperUnsupportedMedia;

  /// **'无法读取这张图片'**
  String get wallpaperUnreadable;

  /// **'无法打开相册'**
  String get wallpaperUnavailable;

  /// **'无法读取'**
  String get wallpaperBroken;

  /// **'拖动、双指缩放'**
  String get wallpaperEditorHint;

  /// **'复原'**
  String get wallpaperEditorReset;

  /// **'周末去海边'**
  String get wallpaperSampleTitle;

  /// **'刚刚'**
  String get wallpaperSampleStatus;

  /// **'这周六适合去海边吗？'**
  String get wallpaperSampleQuestion;

  /// **'适合。周六午后晴，风力 2 级，浪高不到半米，是这周最好的一天。'**
  String get wallpaperSampleAnswer;

  /// **'傍晚降温明显，带一件薄外套。'**
  String get wallpaperSampleNote;

  /// **'查了 3 个天气来源'**
  String get wallpaperSampleTool;

  /// **'背景,背景图,聊天背景,自定义背景,换背景,模糊,壁纸图片,动图,动态壁纸,GIF,视频壁纸,MP4,壁纸声音,背景亮度,壁纸亮度,蒙版透明度,遮罩透明度,压暗,提亮,自动保证文字清晰'**
  String get searchKwWallpaper;

  /// **'这个网页内核可能无法加载 DSH 网页版。请更新 Android 系统 WebView，或切回原生界面。'**
  String get webLegacyEngine;

  /// **'网页兼容显示'**
  String get webCompatibility;

  /// **'本机或 SSH 网页、伙伴小屋显示异常时可试用。切换会重载网页，请先保存草稿。重新进入小屋后生效。'**
  String get webCompatibilityHint;

  /// **'当前网页内核缺少 structuredClone，插件加载失败。请更新 Android 系统 WebView 后重新打开。'**
  String get webMissingStructuredClone;

  /// **'无法打开本机网页版，请确认已安装 Microsoft Edge WebView2 运行时'**
  String get webWindowsUnavailable;

  /// **'网页已关闭'**
  String get webPageClosed;

  /// **'重新打开'**
  String get webReopen;

  /// **'SSH 已连接，但网页版未能登录。请核对同一实例的 DSH Web 登录令牌。桌面端的 SSH 令牌可能只适用于原生界面。'**
  String get webSshUnauthorized;

  /// **'网页仍未显示内容。可以重试，或切回原生界面。'**
  String get webPageBlank;

  /// **'当前页面暂不支持直接使用麦克风。请在原生聊天界面使用语音输入。'**
  String get webMicrophoneUnsupported;

  /// **'本机引擎拒绝了网页登录。请重启本机引擎后重试。若仍无法登录，请检查是否有插件修改了登录流程。'**
  String get webLocalAuthRejected;

  /// **'网页插件加载失败。请重试，或在原生界面检查插件是否有更新。'**
  String get webPluginImportFailed;

  /// **'重新打开网页'**
  String get webReopenPage;

  /// **'未发送的文字和附件可能会丢失。确定要重新打开当前网页吗？'**
  String get webReopenConfirm;

  /// **'网页插件加载进度长时间没有变化。可以继续等待或重试。'**
  String get webPluginBootSlow;

  /// **'使用内置浏览器'**
  String get webSidebarBrowser;

  /// **'在应用内打开对话侧栏输入的网址。账号授权仍使用系统浏览器。'**
  String get webSidebarBrowserHint;

  /// **'创意工坊'**
  String get workshopTitle;

  /// **'大家做的主题、宠物和伙伴，挑喜欢的装上'**
  String get workshopSubtitle;

  /// **'找别人做的宠物和伙伴'**
  String get workshopEntrySubtitle;

  /// **'发现'**
  String get workshopTabBrowse;

  /// **'我的投稿'**
  String get workshopTabMine;

  /// **'全部'**
  String get workshopKindAll;

  /// **'像素宠物'**
  String get workshopKindPet;

  /// **'伙伴'**
  String get workshopKindCompanion;

  /// **'主题包'**
  String get workshopKindTheme;

  /// **'搜索作品、作者或标签'**
  String get workshopSearchHint;

  /// **'全部分类'**
  String get workshopCategoryAll;

  /// **'AI'**
  String get workshopCategoryAi;

  /// **'游戏'**
  String get workshopCategoryGame;

  /// **'动物'**
  String get workshopCategoryAnimal;

  /// **'动漫'**
  String get workshopCategoryAnime;

  /// **'DSH'**
  String get workshopCategoryDsh;

  /// **'同人'**
  String get workshopCategoryFandom;

  /// **'极简'**
  String get workshopCategoryMinimal;

  /// **'玻璃'**
  String get workshopCategoryGlass;

  /// **'复古'**
  String get workshopCategoryRetro;

  /// **'原创'**
  String get workshopCategoryOriginal;

  /// **'其他'**
  String get workshopCategoryOther;

  /// **'重置筛选'**
  String get workshopResetFilters;

  /// **'获取'**
  String get workshopGet;

  /// **'刷新'**
  String get workshopRefresh;

  /// **'{author} 制作'**
  String workshopByAuthor(String author);

  /// **'这里还空着'**
  String get workshopEmptyTitle;

  /// **'暂时还没人投稿，来做第一个分享作品的人吧。'**
  String get workshopEmptyMessage;

  /// **'没有找到'**
  String get workshopNoMatchTitle;

  /// **'换个关键词或调整筛选再试试。'**
  String get workshopNoMatchMessage;

  /// **'暂时打不开工坊'**
  String get workshopUnavailableTitle;

  /// **'工坊还没有开放'**
  String get workshopNotOpenTitle;

  /// **'这个版本还没有接入工坊服务。'**
  String get workshopNotOpenMessage;

  /// **'没能刷新，先显示 {when} 缓存的内容。'**
  String workshopShowingOlder(String when);

  /// **'读不出本机已装了哪些，「已安装」状态可能不准。'**
  String get workshopLocalUnknown;

  /// **'版本'**
  String get workshopStatVersion;

  /// **'大小'**
  String get workshopStatSize;

  /// **'许可'**
  String get workshopStatLicense;

  /// **'更新'**
  String get workshopStatUpdated;

  /// **'简介'**
  String get workshopAbout;

  /// **'作者没有写简介。'**
  String get workshopNoDescription;

  /// **'来源'**
  String get workshopSource;

  /// **'需要 DSH Go {version} 或更新的版本。'**
  String workshopMinApp(String version);

  /// **'已安装 {version}'**
  String workshopInstalledVersion(String version);

  /// **'更新到 {version}'**
  String workshopUpdateTo(String version);

  /// **'你装的这个版本已经被撤回。它还能用；有新版本就更新，没有的话建议卸载。'**
  String get workshopInstalledWithdrawn;

  /// **'正在准备…'**
  String get workshopPhasePreparing;

  /// **'正在下载'**
  String get workshopPhaseDownloading;

  /// **'正在校验…'**
  String get workshopPhaseVerifying;

  /// **'正在取消…'**
  String get workshopPhaseCancelling;

  /// **'{received} / {total}'**
  String workshopProgressBytes(String received, String total);

  /// **'装好了'**
  String get workshopInstallDone;

  /// **'装好了！去「宠物」页就能换上。'**
  String get workshopInstallDonePet;

  /// **'装好了！去「伙伴小屋」就能见到她。'**
  String get workshopInstallDoneCompanion;

  /// **'装好了！去「外观」页就能换上。'**
  String get workshopInstallDoneTheme;

  /// **'临时预览'**
  String get workshopThemePreviewAction;

  /// **'主题临时预览'**
  String get workshopThemePreviewTitle;

  /// **'正在准备预览…'**
  String get workshopThemePreviewLoading;

  /// **'对话'**
  String get workshopThemePreviewTabChat;

  /// **'新对话'**
  String get workshopThemePreviewTabNew;

  /// **'浅色'**
  String get workshopThemePreviewLight;

  /// **'深色'**
  String get workshopThemePreviewDark;

  /// **'应用到全 App 试看'**
  String get workshopThemePreviewApplyApp;

  /// **'仅内存试看，不写入主题库；关闭预览自动还原。'**
  String get workshopThemePreviewApplyHint;

  /// **'结束预览'**
  String get workshopThemePreviewStop;

  /// **'直接安装'**
  String get workshopThemePreviewInstall;

  /// **'正在全 App 试看，关闭后自动还原'**
  String get workshopThemePreviewActiveBanner;

  /// **'装好了，但列表没能刷新，重新进来就能看到。'**
  String get workshopInstallDoneRefreshIssue;

  /// **'已取消，没有改动本机的内容。'**
  String get workshopInstallCancelled;

  /// **'上一个安装或卸载还没结束，等它完成再试。'**
  String get workshopInstallBusy;

  /// **'覆盖本机已有的？'**
  String get workshopReplaceTitle;

  /// **'本机已有非本工坊条目安装的同名资源。\n\n继续将用「{title}」覆盖它，且无法恢复。'**
  String workshopReplaceMessage(String title);

  /// **'覆盖'**
  String get workshopReplaceConfirm;

  /// **'举报'**
  String get workshopReport;

  /// **'网络不通，稍后再试。'**
  String get workshopErrorNetwork;

  /// **'请求超时，稍后再试。'**
  String get workshopErrorTimeout;

  /// **'工坊服务暂时异常，稍后再试。'**
  String get workshopErrorServer;

  /// **'工坊服务器容量已满，需要维护者处理。请等容量恢复后再试。'**
  String get workshopErrorCapacity;

  /// **'操作太频繁了，过一会儿再试。'**
  String get workshopErrorRateLimited;

  /// **'工坊目录格式有误，暂时无法更新。'**
  String get workshopErrorBadCatalog;

  /// **'新目录比本机缓存更旧，或缺少下架记录，已保留原目录。'**
  String get workshopErrorCatalogRollback;

  /// **'工坊返回数据异常，已忽略，请稍后再试。'**
  String get workshopErrorBadData;

  /// **'这个作品刚刚有变化，请刷新后再看。'**
  String get workshopErrorCatalogChanged;

  /// **'找不到这个作品了，可能已经下架。'**
  String get workshopErrorNotFound;

  /// **'这个版本已经被撤回，不能安装。'**
  String get workshopErrorWithdrawn;

  /// **'请先更新 App 后再安装。'**
  String get workshopErrorMinApp;

  /// **'当前 App 版本暂不支持此类作品。'**
  String get workshopErrorUnsupported;

  /// **'伙伴类作品暂时关闭了。'**
  String get workshopErrorCompanionOff;

  /// **'工坊暂时不接收投稿。'**
  String get workshopErrorUploadOff;

  /// **'手机空间不够，腾出一些再试。'**
  String get workshopErrorNoSpace;

  /// **'没能读写手机上的文件。'**
  String get workshopErrorStorage;

  /// **'文件校验不通过，已丢弃，请重试。'**
  String get workshopErrorIntegrity;

  /// **'本机已是更新版本，不支持降级。'**
  String get workshopErrorDowngrade;

  /// **'请先在「伙伴小屋」邀请一位角色，再安装其他伙伴。'**
  String get workshopErrorRuntimeMissing;

  /// **'她正在使用中，先退出「伙伴小屋」或关闭悬浮窗再试。'**
  String get workshopErrorReadersBusy;

  /// **'本机安装记录不匹配，未做更改。'**
  String get workshopErrorInstallRecord;

  /// **'这是从别的工坊装的。'**
  String get workshopErrorOtherOrigin;

  /// **'需要先登录 GitHub 账号。'**
  String get workshopErrorSignIn;

  /// **'请先同意让工坊核对你的登录身份。'**
  String get workshopErrorConsent;

  /// **'当前登录的账号类型与该工坊不匹配，请重新登录。'**
  String get workshopErrorAccountMismatch;

  /// **'暂时无法通过 GitHub 核对身份，稍后再试。'**
  String get workshopErrorAccountDown;

  /// **'没能保存本机的记录，这一步没有继续。'**
  String get workshopErrorPreferences;

  /// **'上一步还没结束，稍等。'**
  String get workshopErrorBusy;

  /// **'已取消。'**
  String get workshopErrorCancelled;

  /// **'不确定有没有成功。先刷新看看，别急着重试。'**
  String get workshopErrorUnknownResult;

  /// **'没有成功，稍后再试。'**
  String get workshopErrorGeneric;

  /// **'没有成功，稍后再试。（{code}）'**
  String workshopErrorWithCode(String code);

  /// **'包内有文件不符合规范，无法上传（{code}）。'**
  String workshopErrorPackage(String code);

  /// **'让工坊核对你的 GitHub 身份'**
  String get workshopDisclosureTitle;

  /// **'投稿、管理投稿或举报需确认身份。你的 GitHub 登录凭据会发给下方工坊服务，由它向 GitHub 核对账号。'**
  String get workshopDisclosureLead;

  /// **'收到凭据的工坊'**
  String get workshopDisclosureWorker;

  /// **'核对身份的账号服务'**
  String get workshopDisclosureAccount;

  /// **'仅在投稿、管理投稿和举报时附带，工坊只用来向 GitHub 核验身份，不会保存。'**
  String get workshopDisclosureUse;

  /// **'凭据仅存于本机，同时记录你已同意上述两个地址；若任一地址变动会重新确认。'**
  String get workshopDisclosureKept;

  /// **'地址刚刚有变化，请按现在显示的重新确认。'**
  String get workshopDisclosureStale;

  /// **'同意并继续'**
  String get workshopDisclosureAccept;

  /// **'暂不'**
  String get workshopDisclosureDecline;

  /// **'这次同意已经生效，但没能记在本机，下次可能再问一遍。'**
  String get workshopDisclosureUnsaved;

  /// **'用 GitHub 登录'**
  String get workshopSignInTitle;

  /// **'工坊用 GitHub 识别作者。本次授权仅读取公开资料（用户名和账号 ID），不会访问你的仓库。'**
  String get workshopSignInLead;

  /// **'正在向 GitHub 要验证码…'**
  String get workshopSignInPreparing;

  /// **'在 GitHub 验证页输入验证码并授权，再回到这里。'**
  String get workshopSignInSteps;

  /// **'复制并打开 GitHub'**
  String get workshopSignInOpen;

  /// **'验证码已复制'**
  String get workshopSignInCopied;

  /// **'等你在 GitHub 上授权…'**
  String get workshopSignInWaiting;

  /// **'验证码过期了。'**
  String get workshopSignInExpired;

  /// **'你在 GitHub 上取消了授权。'**
  String get workshopSignInDenied;

  /// **'连不上 GitHub，检查网络后再试。'**
  String get workshopSignInNetwork;

  /// **'这个工坊还没开通 GitHub 登录。'**
  String get workshopSignInUnconfigured;

  /// **'重新获取验证码'**
  String get workshopSignInAgain;

  /// **'GitHub 账号 {login}'**
  String workshopAccountLine(String login);

  /// **'退出登录'**
  String get workshopAccountSignOut;

  /// **'已退出。如需彻底撤销授权，请前往 GitHub 设置中的「Applications」移除。'**
  String get workshopAccountSignedOut;

  /// **'没能退出，稍后再试。'**
  String get workshopAccountSignOutFailed;

  /// **'无法与工坊建立安全连接，请稍后重试或切换网络。'**
  String get workshopErrorTls;

  /// **'还没有从工坊装过东西'**
  String get workshopInstalledEmptyTitle;

  /// **'在「发现」里装上的宠物和伙伴会列在这里。'**
  String get workshopInstalledEmptyMessage;

  /// **'去发现'**
  String get workshopInstalledEmptyAction;

  /// **'读不出已安装的内容'**
  String get workshopInstalledLoadFailedTitle;

  /// **'没能重新读取，显示的是上一次的。'**
  String get workshopInstalledLoadStale;

  /// **'更新和撤回的信息可能不是最新的。'**
  String get workshopInstalledCatalogStale;

  /// **'暂时查不到更新和撤回的信息。'**
  String get workshopInstalledCatalogUnknown;

  /// **'有更新'**
  String get workshopInstalledStatusUpdate;

  /// **'这个版本已被撤回'**
  String get workshopInstalledStatusWithdrawn;

  /// **'来自别的工坊'**
  String get workshopInstalledStatusOtherOrigin;

  /// **'工坊里现在找不到它'**
  String get workshopInstalledStatusNotListed;

  /// **'伙伴类作品暂时关闭'**
  String get workshopInstalledStatusCompanionOff;

  /// **'和工坊里的同一版本不一致'**
  String get workshopInstalledStatusRewritten;

  /// **'正在卸载…'**
  String get workshopInstalledStatusRemoving;

  /// **'没能卸载'**
  String get workshopInstalledStatusRemoveFailed;

  /// **'已卸载'**
  String get workshopInstalledStatusRemoved;

  /// **'这个包损坏了'**
  String get workshopInstalledIssueBroken;

  /// **'读不出这个包'**
  String get workshopInstalledIssueUnreadable;

  /// **'安装记录对不上'**
  String get workshopInstalledIssueRecord;

  /// **'这一项有问题'**
  String get workshopInstalledIssueOther;

  /// **'这个包损坏了，可能用不了。'**
  String get workshopInstalledNoteBroken;

  /// **'没能读出这个包的文件。'**
  String get workshopInstalledNoteUnreadable;

  /// **'它的安装记录对不上。'**
  String get workshopInstalledNoteRecord;

  /// **'这一项有问题，读不出更多信息。'**
  String get workshopInstalledNoteOther;

  /// **'安装记录不可信，没法从这里卸载它。'**
  String get workshopInstalledNoteUntrusted;

  /// **'这是从别的工坊装的，这里查不到它的更新。'**
  String get workshopInstalledNoteOtherOrigin;

  /// **'工坊里现在找不到它，本机的这一份不受影响。'**
  String get workshopInstalledNoteNotListed;

  /// **'工坊里同一版本的内容和本机的不一样，本机的这一份没有改动。'**
  String get workshopInstalledNoteRewritten;

  /// **'工坊里现在的版本需要更新 App 才能安装。'**
  String get workshopInstalledNoteMinApp;

  /// **'工坊里现在的版本暂时不能安装。'**
  String get workshopInstalledNoteUnavailable;

  /// **'这一项已经不在本机了。'**
  String get workshopInstalledNoteGone;

  /// **'暂时读不到本机的安装记录，下面是刚才看到的状态。'**
  String get workshopInstalledNoteUnread;

  /// **'没能卸载。{reason}'**
  String workshopInstalledRemoveFailed(String reason);

  /// **'类型'**
  String get workshopInstalledFactKind;

  /// **'作品 ID'**
  String get workshopInstalledFactId;

  /// **'来自'**
  String get workshopInstalledFactOrigin;

  /// **'本机标识'**
  String get workshopInstalledFactLocalId;

  /// **'卸载「{title}」？'**
  String workshopInstalledRemoveTitle(String title);

  /// **'会删掉这台手机上的这一份。想再用，要回工坊重新获取。'**
  String get workshopInstalledRemoveMessage;

  /// **'工坊里现在找不到它，卸载后可能装不回来。'**
  String get workshopInstalledRemoveNoReinstall;

  /// **'已卸载，但列表没能刷新，下拉刷新一下。'**
  String get workshopInstalledRemovedRefreshIssue;

  /// **'已卸载，但有些地方没能跟着更新，重新打开 App 就好。'**
  String get workshopInstalledRemovedLocalIssue;

  /// **'知道了'**
  String get workshopInstalledDismissFailure;

  /// **'分享我的桌搭'**
  String get workshopInstalledShareSetup;

  /// **'把已装工坊作品与插件打包成分享码'**
  String get workshopInstalledShareSetupHint;

  /// **'投稿'**
  String get workshopMinePublish;

  /// **'审核通过后出现在「发现」里'**
  String get workshopMinePublishHint;

  /// **'作品数据'**
  String get workshopMineCreatorStats;

  /// **'已通过作品'**
  String get workshopMineCreatorWorks;

  /// **'总安装'**
  String get workshopMineCreatorDownloads;

  /// **'总获赞'**
  String get workshopMineCreatorLikes;

  /// **'投稿记在 GitHub 账号上'**
  String get workshopMineSignInTitle;

  /// **'登录后就能看到自己发过的作品。'**
  String get workshopMineSignInMessage;

  /// **'还差一步确认'**
  String get workshopMineConsentTitle;

  /// **'工坊要用你的 GitHub 登录凭据核对身份，同意后才能看到自己的投稿。'**
  String get workshopMineConsentMessage;

  /// **'查看说明'**
  String get workshopMineConsentAction;

  /// **'还没有投稿'**
  String get workshopMineEmptyTitle;

  /// **'做了宠物或伙伴的话，可以发上来给大家用。'**
  String get workshopMineEmptyMessage;

  /// **'没有这类投稿'**
  String get workshopMineEmptyFiltered;

  /// **'没能读到投稿'**
  String get workshopMineLoadFailed;

  /// **'没读到最新内容，下面是之前读到的。'**
  String get workshopMineStale;

  /// **'加载更多'**
  String get workshopMineLoadMore;

  /// **'待审核'**
  String get workshopMineStatusPending;

  /// **'已通过'**
  String get workshopMineStatusApproved;

  /// **'已拒绝'**
  String get workshopMineStatusRejected;

  /// **'已撤回'**
  String get workshopMineStatusWithdrawn;

  /// **'草稿'**
  String get workshopMineStatusDraft;

  /// **'投稿详情'**
  String get workshopMineDetailTitle;

  /// **'刷新这一条'**
  String get workshopMineRefreshOne;

  /// **'已经提交，正在等审核。通过后会出现在「发现」里。'**
  String get workshopMineAboutPending;

  /// **'审核通过了。现在是否公开，以「发现」里看到的为准。'**
  String get workshopMineAboutApproved;

  /// **'没有通过审核。'**
  String get workshopMineAboutRejected;

  /// **'撤回后无法恢复。工坊服务端保留这条记录用于审计，不能删除。你可以在「全部」列表中隐藏已撤回的投稿。'**
  String get workshopMineAboutWithdrawn;

  /// **'在本机隐藏已撤回的投稿'**
  String get workshopMineHideWithdrawn;

  /// **'已加载的投稿都已隐藏。关闭开关可重新显示。'**
  String get workshopMineAllHidden;

  /// **'文件还没有传完，不会进入审核。'**
  String get workshopMineAboutDraft;

  /// **'审核意见'**
  String get workshopMineReviewReason;

  /// **'撤回原因'**
  String get workshopMineWithdrawReason;

  /// **'比如传错了文件、想改了再发'**
  String get workshopMineWithdrawReasonHint;

  /// **'提交时间'**
  String get workshopMineCreatedAt;

  /// **'最近更新'**
  String get workshopMineUpdatedAt;

  /// **'这一条没能刷新，显示的是之前读到的状态。'**
  String get workshopMineDetailStale;

  /// **'账号已经换了'**
  String get workshopMineAccountChanged;

  /// **'这条投稿属于之前的账号，不再显示。'**
  String get workshopMineAccountChangedMessage;

  /// **'撤回投稿'**
  String get workshopMineWithdraw;

  /// **'撤回这条投稿？'**
  String get workshopMineWithdrawConfirmTitle;

  /// **'撤回后不能恢复。如果「{title}」已经公开，所有人都不能再下载这个版本，同一个版本号也不能重新发布。'**
  String workshopMineWithdrawConfirmMessage(String title);

  /// **'撤回'**
  String get workshopMineWithdrawConfirm;

  /// **'正在撤回…'**
  String get workshopMineWithdrawing;

  /// **'这条投稿已撤回'**
  String get workshopMineWithdrawDone;

  /// **'不确定有没有撤回成功。先查询结果，不要重复撤回。'**
  String get workshopMineWithdrawUnknown;

  /// **'查询结果'**
  String get workshopMineWithdrawQuery;

  /// **'查到它还没有撤回。需要的话可以再撤回一次。'**
  String get workshopMineWithdrawStill;

  /// **'查到它现在已经是撤回状态。'**
  String get workshopMineWithdrawReconciled;

  /// **'先写下原因。'**
  String get workshopMineReasonEmpty;

  /// **'最多 {max} 字，现在超了。'**
  String workshopMineReasonTooLong(String max);

  /// **'里面有不能用的字符，删掉后再试。'**
  String get workshopMineReasonBadChars;

  /// **'这段原因没有被接受，改一下再试。'**
  String get workshopMineReasonRejected;

  /// **'{title} · {version}'**
  String workshopReportTarget(String title, String version);

  /// **'举报原因'**
  String get workshopReportReason;

  /// **'它有什么问题，比如侵权、内容不合适'**
  String get workshopReportReasonHint;

  /// **'审核员会查看这条举报。作品不会因为举报自动下架。'**
  String get workshopReportNote;

  /// **'提交举报'**
  String get workshopReportSubmit;

  /// **'正在提交…'**
  String get workshopReportSending;

  /// **'举报已送达，审核员会查看。'**
  String get workshopReportDone;

  /// **'举报需要 GitHub 账号'**
  String get workshopReportSignInTitle;

  /// **'登录后才能提交举报。'**
  String get workshopReportSignInMessage;

  /// **'工坊要用你的 GitHub 登录凭据核对身份，同意后才能举报。'**
  String get workshopReportConsentMessage;

  /// **'不确定有没有送达'**
  String get workshopReportUnknownTitle;

  /// **'上一次举报可能已经收到，也可能没有，现在查不到结果。再发一次可能变成重复举报。'**
  String get workshopReportUnknownMessage;

  /// **'那一次举报的是 {id} {version}。'**
  String workshopReportUnknownOther(String id, String version);

  /// **'知道可能重复，重新填写'**
  String get workshopReportUnknownAgain;

  /// **'投稿'**
  String get workshopPublishTitle;

  /// **'工坊暂时不接收投稿'**
  String get workshopPublishClosedTitle;

  /// **'已提交的作品仍可在「我的投稿」中查看。'**
  String get workshopPublishClosedMessage;

  /// **'先登录 GitHub 账号'**
  String get workshopPublishSignInTitle;

  /// **'工坊靠 GitHub 账号确认投稿的人是谁。'**
  String get workshopPublishSignInMessage;

  /// **'还没读到 GitHub 账号资料'**
  String get workshopPublishProfileTitle;

  /// **'需先获取账号信息才能投稿。'**
  String get workshopPublishProfileMessage;

  /// **'没能读出上一次投稿的记录'**
  String get workshopPublishCheckFailedTitle;

  /// **'为防止重复投稿，需先读出上次记录才能继续。'**
  String get workshopPublishCheckLocked;

  /// **'上一个操作还没结束，稍等。'**
  String get workshopPublishWaitingPrevious;

  /// **'选一个要投稿的'**
  String get workshopPublishChooseTitle;

  /// **'现在的伙伴'**
  String get workshopPublishCompanionCurrent;

  /// **'本机没有可投稿的内容'**
  String get workshopPublishSourcesEmptyTitle;

  /// **'可以投稿本机的主题、像素宠物或伙伴，也可以直接选择 ZIP。'**
  String get workshopPublishSourcesEmptyMessage;

  /// **'从文件选择'**
  String get workshopPublishFromFile;

  /// **'主题、宠物或伙伴的 ZIP，不用先导入'**
  String get workshopPublishFromFileHint;

  /// **'选填，留空就用中文名称'**
  String get workshopPublishTitleEnHelper;

  /// **'选填，留空就用你的 GitHub 用户名'**
  String get workshopPublishAuthorHelper;

  /// **'选填，默认「作者授权」'**
  String get workshopPublishLicenseHelper;

  /// **'没能读出本机可以投稿的内容。'**
  String get workshopPublishSourcesIssue;

  /// **'没能读出本机的主题包。'**
  String get workshopPublishThemesIssue;

  /// **'没能读出本机的像素宠物。'**
  String get workshopPublishPetsIssue;

  /// **'没能读出本机的伙伴。'**
  String get workshopPublishCompanionIssue;

  /// **'本机还没有伙伴，先到伙伴小屋请一位。'**
  String get workshopPublishNoCompanion;

  /// **'投稿内容'**
  String get workshopPublishSectionSource;

  /// **'更换'**
  String get workshopPublishChange;

  /// **'名称'**
  String get workshopPublishSectionNames;

  /// **'中文名称'**
  String get workshopPublishTitleZh;

  /// **'英文名称'**
  String get workshopPublishTitleEn;

  /// **'作品信息'**
  String get workshopPublishSectionInfo;

  /// **'作品 ID'**
  String get workshopPublishId;

  /// **'选填，留空自动生成；仅限小写字母、数字和 -'**
  String get workshopPublishIdHelper;

  /// **'作者'**
  String get workshopPublishAuthor;

  /// **'作者授权'**
  String get workshopPublishLicenseAuthor;

  /// **'来源链接'**
  String get workshopPublishSourceLink;

  /// **'选填，留空就用你的 GitHub 主页；以 https:// 开头'**
  String get workshopPublishSourceHelper;

  /// **'介绍（选填）'**
  String get workshopPublishSectionAbout;

  /// **'分类'**
  String get workshopPublishCategory;

  /// **'选填，方便大家按分类找到你的作品'**
  String get workshopPublishCategoryHelper;

  /// **'标签'**
  String get workshopPublishTags;

  /// **'用逗号分开，最多 8 个'**
  String get workshopPublishTagsHelper;

  /// **'推荐标签'**
  String get workshopPublishRecommendedTags;

  /// **'下一步'**
  String get workshopPublishNext;

  /// **'正在打包…'**
  String get workshopPublishPreparing;

  /// **'名称不能为空，最多 120 个字'**
  String get workshopPublishBadTitle;

  /// **'只能用小写字母、数字和短横线，最多 40 个字符'**
  String get workshopPublishBadId;

  /// **'写成 1.0.0 这样的版本号'**
  String get workshopPublishBadVersion;

  /// **'作者不能为空，最多 256 个字'**
  String get workshopPublishBadAuthor;

  /// **'选一个许可'**
  String get workshopPublishBadLicense;

  /// **'填一个以 https:// 开头的链接'**
  String get workshopPublishBadSource;

  /// **'简介最多 512 个字'**
  String get workshopPublishBadDescription;

  /// **'选一个有效分类'**
  String get workshopPublishBadCategory;

  /// **'最多 8 个标签，每个不超过 32 个字，不能重复'**
  String get workshopPublishBadTags;

  /// **'先确认你有权分享这份内容'**
  String get workshopPublishBadRights;

  /// **'包里的文件'**
  String get workshopPublishFiles;

  /// **'修改资料'**
  String get workshopPublishEdit;

  /// **'我确认自己有权分享这份内容'**
  String get workshopPublishRights;

  /// **'提交后需经工坊审核，通过即公开展示。'**
  String get workshopPublishReviewNote;

  /// **'投稿'**
  String get workshopPublishSubmit;

  /// **'正在处理…'**
  String get workshopPublishPhaseWorking;

  /// **'正在上传'**
  String get workshopPublishPhaseUploading;

  /// **'已经传完，等工坊确认…'**
  String get workshopPublishPhaseWaiting;

  /// **'离开这一页不会中断。'**
  String get workshopPublishStay;

  /// **'已交给工坊，等待审核'**
  String get workshopPublishDoneTitle;

  /// **'进度可以在「我的投稿」里看。'**
  String get workshopPublishDoneMessage;

  /// **'回到我的投稿'**
  String get workshopPublishBackToMine;

  /// **'这份投稿已经通过审核'**
  String get workshopPublishApprovedTitle;

  /// **'是否已上架，请以「发现」页为准。'**
  String get workshopPublishApprovedMessage;

  /// **'这份投稿没有通过审核'**
  String get workshopPublishRejectedTitle;

  /// **'这份投稿已经撤回'**
  String get workshopPublishWithdrawnTitle;

  /// **'原因：{reason}'**
  String workshopPublishReason(String reason);

  /// **'重新投稿'**
  String get workshopPublishAgain;

  /// **'修改后可重新投稿。'**
  String get workshopPublishAgainMessage;

  /// **'结果已经确认，但本机的投稿记录没能清掉。'**
  String get workshopPublishRecordKept;

  /// **'本机临时文件未能清理。'**
  String get workshopPublishLeftovers;

  /// **'有一份投稿还没结束'**
  String get workshopPublishPendingTitle;

  /// **'本机没有保存到确认结果，暂时无法判断工坊是否已收到。继续投稿会核对原来的投稿，未完成时接着提交。'**
  String get workshopPublishPendingMessage;

  /// **'本机开始时间'**
  String get workshopPublishLocalStart;

  /// **'工坊服务器容量已满，需要维护者处理。请保留这条记录，等容量恢复后在这里查询结果，沿用原投稿，避免重复提交。'**
  String get workshopPublishCapacityUnknown;

  /// **'本次内容已锁定，暂时不能修改或更换；问题解决后可继续提交。'**
  String get workshopPublishPendingLocked;

  /// **'这次还没有发出去。问题解决后可继续提交，也可返回修改资料或重选。'**
  String get workshopPublishPendingUnsent;

  /// **'回去修改'**
  String get workshopPublishEditUnsent;

  /// **'不确定有没有交上去'**
  String get workshopPublishUnknownTitle;

  /// **'工坊暂未响应，结果未知。\n\n点「查看结果」会查询同一份投稿：已收到不会重复，未完成则继续提交。'**
  String get workshopPublishUnknownMessage;

  /// **'继续投稿'**
  String get workshopPublishContinue;

  /// **'查看结果'**
  String get workshopPublishCheckResult;

  /// **'重新查询'**
  String get workshopPublishCheckAgain;

  /// **'有几项资料要改一下。'**
  String get workshopPublishErrorInvalid;

  /// **'打包结果与填写的资料不一致，请重试。'**
  String get workshopPublishErrorMismatch;

  /// **'还有未完成的投稿，请先处理完。'**
  String get workshopPublishErrorPending;

  /// **'作品包超出工坊大小上限。'**
  String get workshopPublishErrorTooLarge;

  /// **'资料未通过工坊校验，修改后再试。'**
  String get workshopPublishErrorMetadata;

  /// **'还没准备好，稍等再试。'**
  String get workshopPublishErrorNotReady;

  /// **'现在还不能重新投稿。'**
  String get workshopPublishErrorAgain;

  /// **'预览图'**
  String get workshopPublishSectionPreview;

  /// **'在工坊里显示预览图'**
  String get workshopPublishPreviewSwitch;

  /// **'用待机动画的第一帧'**
  String get workshopPublishPreviewIdle;

  /// **'封面（选填）'**
  String get workshopPublishSectionCover;

  /// **'选一张封面'**
  String get workshopPublishCoverPick;

  /// **'支持 JPEG、PNG、WebP 等，上传前自动缩小。不选就显示名字的第一个字。'**
  String get workshopPublishCoverHelper;

  /// **'正在生成封面，也可以自己选。'**
  String get workshopPublishCoverGenerating;

  /// **'投稿封面'**
  String get workshopPublishCoverChosen;

  /// **'换一张'**
  String get workshopPublishCoverReplace;

  /// **'移除'**
  String get workshopPublishCoverRemove;

  /// **'图片为空或超过 32 MB，换一张试试。'**
  String get workshopPublishCoverBadSize;

  /// **'图片损坏或格式不支持，换一张试试。'**
  String get workshopPublishCoverBadPng;

  /// **'图片分辨率过高，缩小后再选。'**
  String get workshopPublishCoverBadDimensions;

  /// **'没能读出这张图，换一张试试。'**
  String get workshopPublishCoverUnreadable;

  /// **'待机动画第一帧'**
  String get workshopPublishReviewPreviewIdle;

  /// **'不带预览图'**
  String get workshopPublishReviewPreviewNone;

  /// **'这只宠物的画面超过 512 像素，做不了预览图。关掉预览图可以照常投稿。'**
  String get workshopPublishErrorPreviewPet;

  /// **'伙伴包里已有 preview.png，无法再添加封面。移除封面即可正常投稿。'**
  String get workshopPublishErrorPreviewConflict;

  /// **'找不到所选预览图，请重选或去掉预览图再投。'**
  String get workshopPublishErrorPreviewMissing;

  /// **'这个工坊现在不收预览图。去掉预览图可以照常投稿。'**
  String get workshopPublishErrorPreviewUnsupported;

  /// **'放下这条记录'**
  String get workshopPublishLetGo;

  /// **'放下本机的这条记录？'**
  String get workshopPublishLetGoTitle;

  /// **'只删除这台手机上这个 GitHub 账号在 {worker} 的未完成记录。'**
  String workshopPublishLetGoAccount(String worker);

  /// **'本机投稿记录整体读不出来了。继续将清空本机所有账号的未完成记录，不仅限这个 GitHub 账号在 {worker} 的这一条。'**
  String workshopPublishLetGoAll(String worker);

  /// **'工坊不会收到取消：若已收到，作品仍在「我的投稿」；若没收到需重投（万一其实收到了，重投会多出一份）。'**
  String get workshopPublishLetGoFacts;

  /// **'工坊不会收到取消，结果不变，该投稿仍留在「我的投稿」。'**
  String get workshopPublishLetGoFactsKnown;

  /// **'放下记录'**
  String get workshopPublishLetGoConfirm;

  /// **'已放下本机的记录'**
  String get workshopPublishLetGoDone;

  /// **'记录刚刚有变化，再点一次重新确认。'**
  String get workshopPublishLetGoStale;

  /// **'这个版本没法在这里放下记录。'**
  String get workshopPublishLetGoUnsupported;

  /// **'选择文件夹'**
  String get directoryPickerTitle;

  /// **'选择'**
  String get directoryChoose;

  /// **'默认工作目录'**
  String get directoryDefault;

  /// **'主目录'**
  String get directoryHome;

  /// **'手机存储'**
  String get directoryPhoneStorage;

  /// **'下载'**
  String get directoryDownloads;

  /// **'手机存储/Download'**
  String get directoryDownloadsPath;

  /// **'文档'**
  String get directoryDocuments;

  /// **'手机存储/Documents'**
  String get directoryDocumentsPath;

  /// **'位置'**
  String get directoryLocations;

  /// **'最近'**
  String get directoryRecent;

  /// **'输入路径'**
  String get directoryEnterPath;

  /// **'前往'**
  String get directoryGo;

  /// **'写完整路径，如 /root/workspace 或 C:/Users/me'**
  String get directoryAbsolutePath;

  /// **'新建文件夹'**
  String get directoryNewFolder;

  /// **'在「{name}」里'**
  String directoryParentCaption(String name);

  /// **'文件夹名称'**
  String get directoryFolderName;

  /// **'根目录'**
  String get directoryRoot;

  /// **'没能新建文件夹'**
  String get directoryErrCreate;

  /// **'这里没有子文件夹'**
  String get directoryNoSubfolders;

  /// **'收起隐藏文件夹'**
  String get directoryHideHidden;

  /// **'显示 {count} 个隐藏文件夹'**
  String directoryShowHidden(int count);

  /// **'文件夹太多，只列出了前面一部分'**
  String get directoryTruncated;

  /// **'添加工作区'**
  String get workspaceAdd;

  /// **'已添加「{name}」'**
  String workspaceAdded(String name);

  /// **'没能添加工作区'**
  String get workspaceErrAdd;

  /// **'没有对话'**
  String get workspaceNoChats;

  /// **'{count} 个对话'**
  String workspaceChatCount(int count);

  /// **'没能重命名'**
  String get workspaceErrRename;

  /// **'已移除「{name}」'**
  String workspaceRemoved(String name);

  /// **'没能移除工作区'**
  String get workspaceErrRemove;

  /// **'重命名工作区'**
  String get workspaceRename;

  /// **'工作区名称'**
  String get workspaceName;

  /// **'起个名字'**
  String get workspaceNameRequired;

  /// **'移除「{name}」？'**
  String workspaceRemoveTitle(String name);

  /// **'文件夹和对话都会保留'**
  String get workspaceRemoveBody;

  /// **'移除'**
  String get workspaceRemove;

  /// **'工作区'**
  String get workspace;

  /// **'在这里新建对话'**
  String get workspaceNewChatHere;

  /// **'取消置顶'**
  String get workspaceUnpin;

  /// **'分组'**
  String get workspaceGroup;

  /// **'未分组'**
  String get workspaceUngrouped;

  /// **'移除工作区'**
  String get workspaceRemoveAction;

  /// **'新建分组'**
  String get workspaceNewGroup;

  /// **'分组名称'**
  String get workspaceGroupName;

  /// **'手机存储/{path}'**
  String directoryPhonePath(String path);

  /// **'名字里不能有「/」'**
  String get directoryInvalidName;

  /// **'已有同名的工作区'**
  String get workspaceErrNameConflict;

  /// **'这个文件夹不能用作工作区'**
  String get workspaceErrInvalidPath;

  /// **'这个工作区已经不在了'**
  String get workspaceErrNotFound;

  /// **'打不开这个文件夹'**
  String get directoryErrUnreadable;

  /// **'已经有同名的文件夹'**
  String get directoryErrExists;

  /// **'这台主机不能在这里浏览文件夹'**
  String get directoryErrUnavailable;

  /// **'用系统窗口选择'**
  String get directorySystemPicker;

  /// **'这台主机不支持这个操作'**
  String get workspaceErrUnsupported;

  /// **'全部对话'**
  String get workspaceAllChats;

  /// **'工作区：{name}。切换工作区'**
  String workspaceSwitcherSemantics(String name);

  /// **'管理工作区'**
  String get workspaceManage;

  /// **'没能读取工作区'**
  String get workspaceErrLoad;

  /// **'还没有工作区'**
  String get workspaceEmpty;

  /// **'把常用的文件夹加进来'**
  String get workspaceEmptyHint;

  /// **'{count} 个工作区'**
  String workspaceCount(int count);

  /// **'{action}「{name}」'**
  String directoryConfirmFolder(String action, String name);

  /// **'从 DeepSeek 导入对话'**
  String get dsImportTitle;

  /// **'DeepSeek 里的历史对话会导进这个工作区，每段成为一个会话，一次最多 {max} 段。'**
  String dsImportHint(int max);

  /// **'这台主机不支持导入 DeepSeek 对话'**
  String get dsImportUnavailable;

  /// **'从主机登录的 DeepSeek 账号导入'**
  String get dsImportFromAccount;

  /// **'主机会请 DeepSeek 打包导出，再下载导入，可能要等几分钟'**
  String get dsImportFromAccountHint;

  /// **'选择导出的 ZIP'**
  String get dsImportFromArchive;

  /// **'在 DeepSeek 设置里「导出所有历史对话」得到的文件'**
  String get dsImportFromArchiveHint;

  /// **'正在开始…'**
  String get dsImportStarting;

  /// **'DeepSeek 正在准备导出…'**
  String get dsImportExporting;

  /// **'正在下载导出 {received} / {total} MB'**
  String dsImportDownloading(String received, String total);

  /// **'正在导入 {done} / {total}'**
  String dsImportProgress(int done, int total);

  /// **'中途取消或断开，已导入的对话会保留'**
  String get dsImportKeepsWritten;

  /// **'导入了 {count} 段对话'**
  String dsImportDone(int count);

  /// **'{count} 段没能导入'**
  String dsImportSkipped(int count);

  /// **'超过一次的上限，还有 {count} 段没导入'**
  String dsImportOmitted(int count);

  /// **'打开第一段'**
  String get dsImportOpen;

  /// **'已取消，已导入的对话会保留'**
  String get dsImportCancelled;

  /// **'连接断了，已导入的对话会保留，可以再导一次'**
  String get dsImportInterrupted;

  /// **'导入失败，请重试'**
  String get dsImportFailed;

  /// **'主机上已经有一个导入在进行，稍后再试'**
  String get dsImportBusy;

  /// **'主机上没有登录 DeepSeek 账号，或这个账号没有对话'**
  String get dsImportSignedOut;

  /// **'DeepSeek 导出太久没完成，请稍后再试'**
  String get dsImportExportTimeout;

  /// **'没能从 DeepSeek 拿到导出，请稍后再试'**
  String get dsImportExportFailed;

  /// **'文件太大，超过了主机允许的上限'**
  String get dsImportTooLarge;

  /// **'这不是 DeepSeek 导出的 ZIP，或者文件损坏了'**
  String get dsImportNotExport;

  /// **'导出里没有对话'**
  String get dsImportEmpty;

  /// **'这个工作区已经不在了'**
  String get dsImportNoWorkspace;

  /// **'导出'**
  String get dsImportPhaseExport;

  /// **'下载'**
  String get dsImportPhaseDownload;

  /// **'写入'**
  String get dsImportPhaseWrite;

  /// **'正在写入会话'**
  String get dsImportWriting;

  /// **'D:/work 或 /home/me'**
  String get remoteDirectoryPathHint;

  /// **'可从任意文件夹开始浏览。在 Windows 上，输入 D:/ 后点「前往」即可从 D 盘根目录开始。'**
  String get remoteDirectoryDriveHelp;

  /// **'按目录查看'**
  String get remoteWorkspacePathTree;

  /// **'按分组查看'**
  String get remoteWorkspaceManualGroups;

  /// **'项目树'**
  String get remoteWorkspaceTree;

  /// **'新建子组'**
  String get remoteWorkspaceNewSubgroup;

  /// **'工作区索引救援'**
  String get workspaceRecoveryTitle;

  /// **'启用工作区索引救援'**
  String get workspaceRecoveryEnable;

  /// **'恢复使用原索引'**
  String get workspaceRecoveryDisable;

  /// **'仅本机：原工作区索引坏了时，切到独立救援索引抢救对话。'**
  String get workspaceRecoveryHint;

  /// **'已切至救援索引（原索引和救援索引都会保留）。'**
  String get workspaceRecoveryActive;

  /// **'处理中…'**
  String get workspaceRecoveryWorking;

  /// **'将重启本机引擎并切到独立救援索引。原索引、对话文件、插件和凭据都不会删。\n\n首次启用会按现存目录重建列表：旧工作区名称、顺序、归档不会继承，空工作区或失效目录可能不显示；本机分组与置顶偏好保留。\n\n注意：这只是绕过故障，并未修复原索引。'**
  String get workspaceRecoveryEnableBody;

  /// **'将重启本机引擎并切回原工作区索引，原故障可能复现。\n\n救援索引和期间新建的对话都会保留，但两边排序与归属不同步；原索引可能看不到新增会话，随时可再切回。'**
  String get workspaceRecoveryDisableBody;

  /// **'启用并重启'**
  String get workspaceRecoveryEnableStart;

  /// **'使用原索引并重启'**
  String get workspaceRecoveryDisableStart;

  /// **'当前版本不支持索引救援，请检查引擎状态或更新 App。'**
  String get workspaceRecoveryUnavailable;

  /// **'模式已切，但还没确认旧引擎停稳，暂未重启。请等它停完再手动启动。'**
  String get workspaceRecoveryRestartIncomplete;

  /// **'保存索引模式失败，未重启引擎。请看引擎状态和日志。'**
  String get workspaceRecoverySaveFailed;

  /// **'操作未完成，请查看引擎状态和日志；当前模式以本页为准。'**
  String get workspaceRecoveryFailed;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es', 'ja', 'ko', 'ru', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return L10nEn();
    case 'es':
      return L10nEs();
    case 'ja':
      return L10nJa();
    case 'ko':
      return L10nKo();
    case 'ru':
      return L10nRu();
    case 'zh':
      return L10nZh();
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
