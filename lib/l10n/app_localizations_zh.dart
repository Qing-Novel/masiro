// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get home => '首页';

  @override
  String get otherImageCache => '其他图片缓存';

  @override
  String get avatarCache => '头像缓存';

  @override
  String get keepAvatarCache => '头像缓存不受自动清理影响';

  @override
  String get discover => '发现';

  @override
  String get quickMenu => '快捷菜单';

  @override
  String get customize => '自定义';

  @override
  String get quickMenuCustomize => '自定义快捷菜单';

  @override
  String get quickMenuEmpty => '还没有选择快捷入口';

  @override
  String get quickMenuPickerHint => '选择要显示在「发现」页的入口';

  @override
  String get restoreDefault => '恢复默认';

  @override
  String get favorites => '收藏';

  @override
  String get settings => '设置';

  @override
  String get more => '更多';

  @override
  String get showWindow => '显示窗口';

  @override
  String get hideWindow => '隐藏窗口';

  @override
  String get exit => '退出';

  @override
  String get login => '登录';

  @override
  String get mobilePhoneLoginTip => '请在网页中登录，登录成功后点击右上角按钮关闭当前页面';

  @override
  String get desktopLoginTip =>
      '点击下面按钮将打开本地安装的 Chrome 或 Chromium 浏览器，请手动输入帐号密码进行登录，本软件在检测到登录成功后会自动关闭浏览器';

  @override
  String get chromePath => 'Chrome 或 Chromium 安装位置:';

  @override
  String get chromeNotFound => '未检测到 Chrome 或 Chromium 浏览器';

  @override
  String get author => '作者';

  @override
  String get translator => '翻译';

  @override
  String get status => '状态';

  @override
  String get originalBook => '原创';

  @override
  String get lastUpdated => '最近更新';

  @override
  String get brief => '简介';

  @override
  String get errorTip => '出错啦~';

  @override
  String get errorNetwork => '网络连接失败，请检查网络后重试';

  @override
  String get errorTimeout => '请求超时，请稍后重试';

  @override
  String get errorUnauthorized => '登录状态已失效，请重新登录';

  @override
  String get errorForbidden => '没有访问权限';

  @override
  String get errorCloudflareChallenge => '站点要求安全验证，请完成验证后重试';

  @override
  String get cloudflareVerifyTitle => '安全验证';

  @override
  String get cloudflareVerifyHint => '请完成下方的 Cloudflare 验证，通过后会自动返回';

  @override
  String get cloudflareNoticeBody => '站点要求安全验证，消息检查已暂停。请打开应用并完成验证';

  @override
  String get errorNotFound => '内容不存在或已被删除';

  @override
  String get errorServer => '服务器出错了，请稍后重试';

  @override
  String errorMaintenance(int minutes) {
    return '真白白舔毛中，还剩 $minutes 分钟就好啦';
  }

  @override
  String errorWithStatus(int code, String message) {
    return '$message（HTTP $code）';
  }

  @override
  String get errorParse => '页面解析失败，站点可能已改版';

  @override
  String get errorUnknown => '发生未知错误，请稍后重试';

  @override
  String get previousPage => '上一页';

  @override
  String get nextPage => '下一页';

  @override
  String get menu => '菜单';

  @override
  String get detail => '详情';

  @override
  String get noContentMessage => '- 空空如也 -';

  @override
  String get noMoreContentTip => '没有更多啦~';

  @override
  String levelLimitMessage(Object level) {
    return '等级 $level 以上用户才能访问';
  }

  @override
  String levelLimitAndCostMessage(Object cost, Object level) {
    return '等级 $level 以上用户才能访问，将消耗 ${cost}G';
  }

  @override
  String get easyRefreshDragText => '下拉刷新';

  @override
  String get easyRefreshArmedText => '松开刷新';

  @override
  String get easyRefreshReadyText => '刷新中...';

  @override
  String get easyRefreshProcessingText => '刷新中...';

  @override
  String get easyRefreshProcessedText => '刷新成功';

  @override
  String get easyRefreshNoMoreText => '没有更多了';

  @override
  String get easyRefreshFailedText => '刷新失败';

  @override
  String get easyRefreshMessageText => '上次刷新时间: %T';

  @override
  String get easyRefreshFooterDragText => '上拉加载更多';

  @override
  String get easyRefreshFooterArmedText => '松开加载更多';

  @override
  String get easyRefreshFooterReadyText => '加载中...';

  @override
  String get easyRefreshFooterProcessingText => '加载中...';

  @override
  String get easyRefreshFooterProcessedText => '加载成功';

  @override
  String get easyRefreshFooterNoMoreText => '没有更多了';

  @override
  String get easyRefreshFooterFailedText => '加载失败';

  @override
  String get easyRefreshFooterMessageText => '上次加载时间: %T';

  @override
  String get startReading => '开始阅读';

  @override
  String costMessage(Object cost) {
    return '购买当前章节将消耗 ${cost}G';
  }

  @override
  String get pay => '支付';

  @override
  String get isPaying => '支付中...';

  @override
  String get coin => '金币';

  @override
  String get fan => '粉丝';

  @override
  String get id => 'ID';

  @override
  String get signIn => '签到';

  @override
  String get hasSignedIn => '今日已打卡';

  @override
  String get license => '开源协议';

  @override
  String get close => '关闭';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确认';

  @override
  String get themeMode => '主题模式';

  @override
  String get lightMode => '日间模式';

  @override
  String get dartMode => '夜间模式';

  @override
  String get systemMode => '跟随系统';

  @override
  String get themeColor => '主题颜色';

  @override
  String get primaryColor => '主色调';

  @override
  String get wheelColor => '自定义';

  @override
  String get reset => '重置';

  @override
  String get collapse => '折叠';

  @override
  String get expand => '展开';

  @override
  String get logout => '登出';

  @override
  String get logoutPrompt => '将清除本地存储的数据，包括但不限于登录信息和历史记录，确定要退出登录吗?';

  @override
  String get about => '关于';

  @override
  String get currentVersion => '当前版本';

  @override
  String get projectHomepage => '项目主页';

  @override
  String get websiteHomepage => '网站主页';

  @override
  String get copied => '已复制';

  @override
  String get fontSize => '文字大小';

  @override
  String get switchAccounts => '切换账号';

  @override
  String get deleteAccount => '删除账号';

  @override
  String get readerPaper => '背景';

  @override
  String get readerPaperTheme => '跟随主题';

  @override
  String get readerPaperColor => '纯色';

  @override
  String get readerPaperBuiltin => '内置背景';

  @override
  String get readerPaperImage => '自定义图片';

  @override
  String get readerPaperPickImage => '选择图片';

  @override
  String get readerPaperFitCrop => '裁切铺满';

  @override
  String get readerPaperFitContain => '完整显示';

  @override
  String get readerPaperFitStretch => '拉伸铺满';

  @override
  String get readerPaperLetterbox => '留白颜色';

  @override
  String get readerPaperBlur => '图片模糊';

  @override
  String get readerPaperGrayscale => '黑白程度';

  @override
  String get readerPaperDark => '深色背景';

  @override
  String get readerPaperVineYellow => '米黄羊皮纸';

  @override
  String get readerTextColorAuto => '文字颜色跟随背景';

  @override
  String get readerDirection => '阅读方向';

  @override
  String get readerDirectionVertical => '上下滚动';

  @override
  String get readerDirectionLtr => '左右翻页（从左往右）';

  @override
  String get readerDirectionRtl => '左右翻页（从右往左）';

  @override
  String get readerDirectionPerNovel => '仅对本作品生效';

  @override
  String get readerDirectionPerNovelHint => '其它作品仍使用全局设置';

  @override
  String get autoNextChapter => '连续翻章';

  @override
  String get autoNextChapterHint => '读到章节末尾继续翻页时自动进入下一章';

  @override
  String get noPreviousChapter => '已经是第一章了';

  @override
  String get noNextChapter => '已经是最后一章了';

  @override
  String get readerMarginHorizontal => '左右留白';

  @override
  String get volumeKeysPageTurn => '音量键翻页';

  @override
  String get volumeKeysPageTurnHint => '阅读时按音量键翻上一页/下一页';

  @override
  String get readerShowOriginalBlank => '显示原文空白';

  @override
  String get readerShowOriginalBlankHint => '按原文显示段落之间的空行（默认隐藏）';

  @override
  String get readerFirstLineIndent => '首行缩进';

  @override
  String get readerFirstLineIndentHint => '段落首行缩进两字；原文已有空格的段落保持原样';

  @override
  String get readerSettings => '阅读设置';

  @override
  String get zhVariant => '简繁转换';

  @override
  String get zhVariantHint => '只转换可阅读的内容（标题、正文、简介等），不影响界面文字';

  @override
  String get zhVariantNone => '不转换';

  @override
  String get zhVariantSimplified => '一律转换成简体';

  @override
  String get zhVariantTraditional => '一律转换成繁体';

  @override
  String get novelBriefLinkInApp => '链接用应用内打开';

  @override
  String get novelBriefLinkInAppHint => '关闭时简介和正文里的链接用系统浏览器打开';

  @override
  String get settingsHideR17 => '屏蔽 R17 作品';

  @override
  String get settingsHideR17Hint => '列表里不显示带 R17 标签的作品';

  @override
  String get readerShowChapterActions => '阅读页悬浮按钮';

  @override
  String get readerShowChapterActionsHint => '呼出底栏时在底栏上方显示点赞 / 分享 / 打赏按钮';

  @override
  String get readerAllowTextSelection => '长按复制文字';

  @override
  String get readerAllowTextSelectionHint => '长按正文可选择并复制';

  @override
  String get readerLongPressImage => '长按图片全屏查看';

  @override
  String get readerLongPressImageHint => '关闭后单击图片即可全屏查看';

  @override
  String get readerMarginVertical => '上下留白';

  @override
  String get addAnAccount => '添加账号';

  @override
  String get novelComments => '小说评论';

  @override
  String get chapterComments => '章节评论';

  @override
  String get reply => '回复';

  @override
  String viewMoreReplies(Object count) {
    return '查看更多回复 ($count)';
  }

  @override
  String get jumpTo => '跳转到';

  @override
  String get theme => '主题';

  @override
  String get logs => '日志';

  @override
  String get copyLogs => '复制日志';

  @override
  String get clearLogs => '清空日志';

  @override
  String get logsCleared => '日志已清空';

  @override
  String get noLogs => '暂无日志';

  @override
  String get logsCurrentRun => '本次运行';

  @override
  String get logsHistory => '历史日志';

  @override
  String logsSelectedCount(Object count) {
    return '已选 $count 项';
  }

  @override
  String get selectAllLogs => '全选';

  @override
  String get deleteLogs => '删除';

  @override
  String deleteLogsConfirm(Object count) {
    return '将删除选中的 $count 天日志，确定吗？';
  }

  @override
  String get shareLogs => '分享';

  @override
  String get exportLogs => '导出';

  @override
  String get clearAllLogs => '清空所有日志';

  @override
  String get clearAllLogsConfirm => '将删除历史日志和本次运行的日志，此操作不可恢复，确定吗？';

  @override
  String get noHistoryLogs => '暂无历史日志';

  @override
  String get logsDeleted => '已删除选中的日志';

  @override
  String get logFileSubject => '真白萌日志';

  @override
  String get logSaved => '日志已保存';

  @override
  String get searchHint => '搜索小说';

  @override
  String get initialPage => '初始页面';

  @override
  String get initialPageHint => '已保存，下次启动生效';

  @override
  String get hexColor => '颜色代码';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageZhHant => '繁體中文';

  @override
  String get languageEn => 'English';

  @override
  String get filterOptions => '筛选';

  @override
  String get filterAll => '全部';

  @override
  String get translatedWork => '翻译';

  @override
  String get sortBy => '排序';

  @override
  String get tagFilter => '标签';

  @override
  String get dumpFilterForm => '抓取筛选表单（调试）';

  @override
  String get dumpRecentUpdates => '抓取最近更新（调试）';

  @override
  String dumpFilterFormDone(Object count) {
    return '已抓取 $count 项，见日志';
  }

  @override
  String get dumpHomeSections => '抓取首页板块（调试）';

  @override
  String get announcement => '公告';

  @override
  String get novelRecommendation => '小说推荐';

  @override
  String get searchHistory => '搜索历史';

  @override
  String get clearAll => '全部清空';

  @override
  String get seeMore => '查看更多';

  @override
  String get forumRecommendation => '论坛推荐';

  @override
  String get dumpCollectProbe => '抓取收藏/随机接口（调试）';

  @override
  String get dumpProbe => '安全探测接口（调试）';

  @override
  String get randomRecommendation => '随机推荐';

  @override
  String get refresh => '刷新';

  @override
  String get dumpCollectForm => '抓取收藏按钮结构（调试）';

  @override
  String get operationFailed => '操作失败，请重试';

  @override
  String get homeRefreshInterval => '首页刷新频率';

  @override
  String get never => '不刷新';

  @override
  String get immediately => '立刻刷新';

  @override
  String everyMinutes(Object minutes) {
    return '隔$minutes分钟';
  }

  @override
  String get saved => '已保存';

  @override
  String get refreshed => '已刷新';

  @override
  String get rememberHomeTab => '记住首页子页面';

  @override
  String get rememberHomeTabHint => '切回首页时停留在上次的分页';

  @override
  String get continueReading => '上次读到';

  @override
  String autoSignInDone(Object count) {
    return '已自动签到 $count 个账号';
  }

  @override
  String get alreadySignedIn => '今日已打卡';

  @override
  String get signInNothingToDo => '没有可签到的账号';

  @override
  String get history => '历史记录';

  @override
  String get clearHistory => '清空历史';

  @override
  String get autoSignIn => '自动签到';

  @override
  String get autoSignInDescription => '每天首次打开时替所有已登录账号签到';

  @override
  String get checkUpdate => '检查版本更新';

  @override
  String get autoCheckUpdate => '自动检查更新';

  @override
  String get updateAvailable => '发现新版本';

  @override
  String get newVersion => '新版本';

  @override
  String get download => '下载';

  @override
  String get chapterDownloaded => '已下载';

  @override
  String get latestVersion => '已是最新版本';

  @override
  String get noReleaseYet => '暂未发布版本';

  @override
  String get reduceMotion => '无动画模式';

  @override
  String get einkNoticeTitle => '已开启无动画模式';

  @override
  String get einkNoticeBody => '检测到当前设备是电子书阅读器，已自动开启「无动画模式」。';

  @override
  String get reduceMotionDescription => '关闭页面转场、翻页与工具栏等动画，并把阅读方向改为左右翻页（从左往右）';

  @override
  String get doubleBackToExit => '连按两次返回退出';

  @override
  String get doubleBackToExitDescription => '开启后需连续按两次返回键才退出 App';

  @override
  String get pressAgainToExit => '再按一次返回退出';

  @override
  String get restoreHomeTabOnLaunch => '启动时恢复上次分页';

  @override
  String get restoreHomeTabOnLaunchHint => '关闭时每次打开 App 都从「翻译」开始';

  @override
  String get backupTitle => '备份与恢复';

  @override
  String get backupExport => '导出备份';

  @override
  String get backupExportHint => '把所有账号、设置、阅读进度和自定义背景图导出成备份文件（.zip）';

  @override
  String get backupImport => '导入备份';

  @override
  String get backupImportHint => '选择备份文件（.zip）并输入密码恢复';

  @override
  String get backupShareAccount => '分享当前账号';

  @override
  String get backupShareAccountHint => '只导出当前登录的账号（口令加密）';

  @override
  String get backupPassword => '设置密码';

  @override
  String get backupPasswordHint => '备份密码（至少 4 位）';

  @override
  String get backupContentHint => '粘贴备份内容';

  @override
  String get backupActivated => '备份已恢复，账号已就绪';

  @override
  String backupImported(Object count) {
    return '已恢复 $count 个账号';
  }

  @override
  String get backupNoAccount => '当前没有登录的账号';

  @override
  String get backupFailed => '备份操作失败';

  @override
  String get backupSaveFile => '保存为文件';

  @override
  String get backupPickFile => '选择备份文件';

  @override
  String get backupSaved => '备份已保存';

  @override
  String get backupNotice =>
      '备份文件是压缩包，内含账号 cookie、阅读进度、自定义背景图和 WebDAV 配置，请妥善保管；导入后建议重启 App 让账号生效。';

  @override
  String get probeCommentEditor => '抓取评论编辑器（表情/@/图片）（调试）';

  @override
  String get comment => '评论';

  @override
  String get commentBold => '加粗';

  @override
  String get commentStrike => '删除线';

  @override
  String get commentQuote => '引用';

  @override
  String get commentLink => '链接';

  @override
  String get commentLinkText => '链接文字';

  @override
  String get commentLinkInsert => '插入';

  @override
  String get commentEmoji => '表情';

  @override
  String get commentMention => '@用户';

  @override
  String get commentPreview => '预览';

  @override
  String get commentImage => '图片';

  @override
  String get commentImageHint => '图片链接';

  @override
  String get commentImageByUrl => '网络图片（填链接）';

  @override
  String get commentImageUpload => '上传图片';

  @override
  String get commentImageUploadHint => '每张图手续费 5G';

  @override
  String get commentImageUploadFailed => '图片上传失败';

  @override
  String get commentMentionHint => '搜索用户名';

  @override
  String get commentMentionEmpty => '没有找到用户';

  @override
  String get commentDelete => '删除评论';

  @override
  String get commentDeleted => '已删除';

  @override
  String get commentDeleteFailed => '删除失败，请稍后重试';

  @override
  String get commentReport => '举报';

  @override
  String get commentReportReason => '举报理由';

  @override
  String get commentReportEmpty => '举报理由不能为空';

  @override
  String get commentReported => '举报成功';

  @override
  String get commentReportFailed => '举报失败，请稍后重试';

  @override
  String get send => '发送';

  @override
  String get commentInputHint => '说点什么…';

  @override
  String get commentEmpty => '评论内容不能为空';

  @override
  String get commentFailed => '评论失败，请稍后重试';

  @override
  String get commentPosted => '评论成功';

  @override
  String get reward => '打赏';

  @override
  String get rewardTaxTitle => '税率：';

  @override
  String get rewardTaxPrincipal => '本金 (G)';

  @override
  String get rewardTaxAmount => '税金 (G)';

  @override
  String get rewardAmountHint => '金额';

  @override
  String get rewardFailed => '打赏失败，请检查登录状态或网络';

  @override
  String get authExpiredTitle => '登录已过期';

  @override
  String get authExpiredHint => '登录状态已失效，请重新登录后再继续使用。';

  @override
  String get authExpiredRelogin => '去登录';

  @override
  String get cacheClean => '缓存清理';

  @override
  String get cacheCleared => '缓存已清理';

  @override
  String get clear => '清理';

  @override
  String get readerPageTurn => '翻页动画';

  @override
  String get readerPageTurnNone => '默认';

  @override
  String get readerPageTurnCover => '覆盖';

  @override
  String get readerPageTurnCurl => '景深';

  @override
  String get readerPageTurnPeel => '仿真';

  @override
  String get readerPageTurnTranslate => '平移';

  @override
  String get readerPageTurnCoverFade => '覆盖（透明）';

  @override
  String get webDavSyncTitle => 'WebDAV 同步';

  @override
  String get webDavSyncSubtitle => '通过 WebDAV 同步设置、阅读进度和账号数据';

  @override
  String get webDavConfigTitle => 'WebDAV 配置';

  @override
  String get webDavAddress => 'WebDAV 地址';

  @override
  String get webDavAddressHint => 'https://example.com/dav/';

  @override
  String get webDavUsername => '用户名';

  @override
  String get webDavUsernameHint => 'WebDAV 用户名';

  @override
  String get webDavPassword => '密码';

  @override
  String get webDavPasswordHint => 'WebDAV 密码';

  @override
  String get webDavSyncPassword => '同步密码';

  @override
  String get webDavSyncPasswordHint => '首次设置后一直用于加密云端快照';

  @override
  String get webDavSyncPasswordWarning => '同步密码不会上传到云端；修改后旧快照将无法解密。';

  @override
  String get webDavTestConnection => '测试连接';

  @override
  String get webDavTestSuccess => '连接成功';

  @override
  String get webDavTestFailed => '连接失败';

  @override
  String get webDavSave => '保存';

  @override
  String get webDavMoreSettings => '更多同步设置';

  @override
  String get webDavConfigSaved => 'WebDAV 配置已保存';

  @override
  String get webDavInvalidConfig => '请填写 WebDAV 地址和同步密码';

  @override
  String get webDavConnection => '连接';

  @override
  String get webDavMode => '同步模式';

  @override
  String get webDavModeRealtime => '实时';

  @override
  String get webDavModeDataSaver => '省流';

  @override
  String get webDavModeManual => '仅手动';

  @override
  String get webDavModeRealtimeHint => '修改后约 15 秒上传，最长 30 秒结算';

  @override
  String get webDavModeDataSaverHint => '修改后最多合并 30 分钟再上传';

  @override
  String get webDavModeManualHint => '只有点击同步才会执行';

  @override
  String get webDavRetention => '备份保留';

  @override
  String get webDavRetentionAll => '所有平台';

  @override
  String get webDavRetentionPerPlatform => '每个平台';

  @override
  String get webDavRetentionHint => '每个平台各自保留的数量';

  @override
  String get webDavScope => '同步范围';

  @override
  String get webDavScopeHint => '取消勾选的数据不会上传，也不会被云端覆盖';

  @override
  String get webDavScopeAppSettings => '应用设置';

  @override
  String get webDavScopeReaderSettings => '阅读设置';

  @override
  String get webDavScopeProgress => '阅读进度';

  @override
  String get webDavScopeReadingHistory => '阅读历史';

  @override
  String get webDavScopeSearchHistory => '搜索历史';

  @override
  String get webDavScopeAccounts => '账号与 Cookie';

  @override
  String get webDavScopeFonts => '自定义字体';

  @override
  String get webDavScopePaper => '自定义背景图片';

  @override
  String get webDavLogs => '同步日志';

  @override
  String get webDavTasks => '同步任务';

  @override
  String get webDavForceUpload => '强制上传本机';

  @override
  String get webDavForceUploadTitle => '强制上传本机？';

  @override
  String get webDavForceUploadConfirm => '将把本机数据作为最新备份上传，并覆盖云端较新的版本。';

  @override
  String get webDavRestore => '从云端恢复';

  @override
  String get webDavRestoreTitle => '选择云端备份';

  @override
  String get webDavRestoreConfirmTitle => '恢复云端备份？';

  @override
  String webDavRestoreConfirm(Object platform, Object version) {
    return '将使用 $platform 平台版本 $version 的快照覆盖本机数据。';
  }

  @override
  String get webDavRestoreEmpty => '云端没有可用备份';

  @override
  String get webDavSyncNow => '立即同步';

  @override
  String get webDavPending => '待同步';

  @override
  String get webDavSynced => '已同步';

  @override
  String get webDavSyncing => '同步中';

  @override
  String get webDavSyncFailedShort => '同步失败';

  @override
  String get webDavNotConfigured => '未配置';

  @override
  String get webDavSyncErrorTitle => 'WebDAV 同步失败';

  @override
  String get webDavRetry => '重试';

  @override
  String get webDavViewTasks => '查看任务';

  @override
  String get webDavLastSync => '上次同步';

  @override
  String get webDavNeverSynced => '尚未同步';

  @override
  String get webDavAdvancedSection => '同步设置';

  @override
  String get syncTaskTitle => '同步任务';

  @override
  String get syncTaskCurrent => '当前任务';

  @override
  String get syncTaskHistory => '最近任务';

  @override
  String get syncTaskEmpty => '暂无同步任务';

  @override
  String get syncLogTitle => '同步日志';

  @override
  String get syncLogEmpty => '暂无同步日志';

  @override
  String get syncLogClear => '清空日志';

  @override
  String get syncLogClearConfirmTitle => '清空同步日志？';

  @override
  String get syncLogClearConfirm => '将清空本机保存的全部同步日志。';

  @override
  String get syncLogSuccess => '成功';

  @override
  String get syncLogFailed => '失败';

  @override
  String get syncLogFile => '文件';

  @override
  String get syncLogVersion => '版本';

  @override
  String get syncLogPlatform => '平台';

  @override
  String get syncLogDuration => '耗时';

  @override
  String get syncLogError => '错误';

  @override
  String get syncTaskStatusRunning => '进行中';

  @override
  String get syncTaskStatusCompleted => '已完成';

  @override
  String get syncTaskStatusFailed => '失败';

  @override
  String get syncTaskStatusCanceled => '已取消';

  @override
  String get syncTaskActionSync => '同步';

  @override
  String get syncTaskActionUpload => '上传';

  @override
  String get syncTaskActionDownload => '下载';

  @override
  String get syncTaskActionForceUpload => '强制上传';

  @override
  String get syncTaskActionRestore => '恢复备份';

  @override
  String get syncTaskTriggerManual => '手动';

  @override
  String get syncTaskTriggerStartup => '启动';

  @override
  String get syncTaskTriggerResume => '回到前台';

  @override
  String get syncTaskTriggerPause => '切到后台';

  @override
  String get syncTaskTriggerChange => '数据变更';

  @override
  String get syncTaskTriggerImport => '导入备份';

  @override
  String get syncTaskTriggerForce => '强制上传';

  @override
  String get syncTaskTriggerRestore => '恢复备份';

  @override
  String get syncTaskTriggerRecovery => '恢复上传状态';

  @override
  String get syncLogDirectionUpload => '上传';

  @override
  String get syncLogDirectionDownload => '下载';

  @override
  String get syncLogDirectionCheck => '检查';

  @override
  String get syncLogDirectionDelete => '清理';

  @override
  String get syncPlatformUnknown => '未知平台';

  @override
  String get syncErrorNotConfigured => 'WebDAV 尚未配置完成';

  @override
  String get syncErrorAuth => '认证失败，请检查 WebDAV 用户名或密码';

  @override
  String get syncErrorForbidden => '服务器拒绝访问，请检查 WebDAV 权限';

  @override
  String get syncErrorNotFound => 'WebDAV 地址或目录不存在';

  @override
  String get syncErrorConflict => '远端文件状态冲突';

  @override
  String get syncErrorMethodNotAllowed => '这个 WebDAV 服务不支持同步所需的方法';

  @override
  String get syncErrorInsufficientStorage => 'WebDAV 空间不足';

  @override
  String get syncErrorTimeout => '连接超时，请稍后重试';

  @override
  String get syncErrorNetwork => '网络连接失败';

  @override
  String get syncErrorProtocol => 'WebDAV 返回了无法识别的响应';

  @override
  String get syncErrorServer => 'WebDAV 服务器错误';

  @override
  String get syncErrorPassword => '同步密码错误或云端快照无法解密';

  @override
  String get syncErrorFormat => '云端快照格式不受支持或已损坏';

  @override
  String get syncErrorUnknown => '发生未知错误';

  @override
  String get syncLogActionPrune => '清理旧备份';

  @override
  String get syncPhasePreparing => '准备中';

  @override
  String get syncPhaseChecking => '检查远端';

  @override
  String get syncPhaseBuilding => '生成快照';

  @override
  String get syncPhaseUploading => '上传快照';

  @override
  String get syncPhasePruning => '清理旧备份';

  @override
  String get syncPhaseCompleted => '已完成';

  @override
  String get syncPhaseUpToDate => '已是最新';

  @override
  String get syncPhaseDownloading => '下载快照';

  @override
  String get syncPhaseApplying => '应用快照';

  @override
  String get syncPhaseFailed => '失败';

  @override
  String get syncLogPrivacyNote =>
      '日志不记录 WebDAV 地址、账号、密码、同步密码、Cookie 或账号列表；失败只记录错误类别。';

  @override
  String get syncLogActionConfig => '连接配置';

  @override
  String get syncTaskTriggerConfig => '配置';

  @override
  String syncLogRemoteCount(Object count) {
    return '远端快照 $count 个';
  }

  @override
  String syncLogCount(Object count) {
    return '数量 $count 项';
  }

  @override
  String syncLogVersionPair(Object local, Object remote) {
    return '本机 v$local · 远端 v$remote';
  }

  @override
  String get syncLogBytes => '大小（字节）';

  @override
  String get syncLogStateStarted => '开始同步';

  @override
  String get syncLogStateScheduled => '已安排自动同步';

  @override
  String get syncLogStateRecovered => '已确认上次上传';

  @override
  String get syncLogStateRemoteListed => '已读取远端快照';

  @override
  String get syncLogStateRemoteEmpty => '云端没有快照';

  @override
  String get syncLogStateDownloaded => '快照下载完成';

  @override
  String get syncLogStateApplied => '快照应用完成';

  @override
  String get syncLogStateSnapshotBuilt => '快照生成完成';

  @override
  String get syncLogStateUploaded => '快照上传完成';

  @override
  String get syncLogStateLatestUploading => '开始更新 latest';

  @override
  String get syncLogStateLatestUploaded => 'latest 更新完成';

  @override
  String get syncLogStateLatestUploadFailed => 'latest 更新失败';

  @override
  String get syncLogStatePruned => '旧备份清理完成';

  @override
  String get syncLogStatePruneFailed => '清理旧备份失败';

  @override
  String get syncLogStateTested => '连接测试';

  @override
  String get syncLogStateResult => '同步记录';

  @override
  String get historyOpenRecords => '打开记录';

  @override
  String get historyReadingRecords => '阅读记录';

  @override
  String get historyKindNovel => '小说';

  @override
  String get historyKindPost => '帖子';

  @override
  String get historyKindWeb => '网页';

  @override
  String get historyNoOpenRecords => '还没有打开记录';

  @override
  String get historyNoReadingRecords => '还没有阅读记录';

  @override
  String historyPageOf(Object page, Object total) {
    return '第 $page/$total 页';
  }

  @override
  String historyScrollProgress(Object percent) {
    return '滚动 $percent%';
  }

  @override
  String historyUntitledNovel(Object id) {
    return '小说 $id';
  }

  @override
  String get noticePushSettings => '消息推送';

  @override
  String get noticePushEnable => '启用消息推送';

  @override
  String get noticePushEnableHint => '后台检查小说更新、系统消息和回复';

  @override
  String get noticePushAllAccounts => '推送所有账号';

  @override
  String get noticePushAllAccountsHint => '每个账号单独检查；通知标题会显示账号名';

  @override
  String get noticePushTypes => '推送类型';

  @override
  String get noticePushNovelUpdate => '小说更新';

  @override
  String get noticePushSystem => '系统消息';

  @override
  String get noticePushReply => '回复';

  @override
  String get noticePushInterval => '检查间隔';

  @override
  String get noticePushHideContent => '隐藏通知正文';

  @override
  String get noticePushHideContentHint => '只显示消息类型和数量';

  @override
  String get noticePushBackground => '后台保活';

  @override
  String get noticePushBackgroundHint => '保持后台检查；系统允许时重启后自动恢复。';

  @override
  String get noticePushBackgroundUnsupported => '当前平台不支持后台保活';

  @override
  String get noticePushBatteryOptimization => '忽略电池优化';

  @override
  String get noticePushBatteryOptimizationOn => '已允许后台运行';

  @override
  String get noticePushBatteryOptimizationOff => '未允许；切到其它 App 可能被系统暂停';

  @override
  String get noticePushAllow => '允许';

  @override
  String get noticePushNotificationPermission => '通知权限';

  @override
  String get noticePushNotificationPermissionOn => '已授权';

  @override
  String get noticePushNotificationPermissionOff => '未授权';

  @override
  String get noticePushNotificationGrant => '授权';

  @override
  String get noticePushBackgroundTitle => '真白萌消息';

  @override
  String get noticePushBackgroundText => '正在检查小说更新、系统消息和回复';

  @override
  String get noticePushChannelNovel => '小说更新';

  @override
  String get noticePushChannelSystem => '系统消息';

  @override
  String get noticePushChannelReply => '回复';

  @override
  String get noticePushChannelDesc => '消息推送通知';

  @override
  String get noticePushChannelBackground => '消息推送后台服务';

  @override
  String get noticePushChannelBackgroundDesc => '保持消息检查';

  @override
  String noticePushNewMessages(Object count) {
    return '$count 条新消息';
  }

  @override
  String noticePushBatchTitle(Object count, Object type) {
    return '$type（$count 条）';
  }

  @override
  String noticePushReplyBody(Object content, Object name) {
    return '$name 回复了你：$content';
  }

  @override
  String get noticePushOpenNotificationSettings => '打开系统通知设置';

  @override
  String get noticePushTest => '发送测试通知';

  @override
  String get noticePushTestTitle => '测试通知';

  @override
  String get noticePushTestBody => '消息推送已启用';

  @override
  String get noticePushTestSent => '测试通知已发送';

  @override
  String get noticePushNoAccount => '当前没有登录账号';

  @override
  String get noticePushPermissionDenied => '通知权限未授予，请在系统设置中允许';

  @override
  String get noticePushBackgroundRunning => '后台保活运行中';

  @override
  String get homeWidgetRecentReading => '最近阅读';

  @override
  String get homeWidgetEmptyFavorites => '还没有收藏小说';

  @override
  String get homeWidgetEmptyUpdates => '还没有最近更新';

  @override
  String get homeWidgetEmptyReading => '还没有阅读记录';

  @override
  String get homeWidgetOpen => '打开真白萌查看';

  @override
  String get webDavRestoreLoginCookies => '还原登录 Cookie';

  @override
  String get webDavRestoreLoginCookiesHint =>
      '备份始终包含登录 Cookie；还原时本机已有可用登录的账号不会被覆盖。关闭后还原时完全不动本机登录 Cookie。';

  @override
  String get webDavRestoreLoginProtected => '本机已有可用登录的账号会保留，不会被快照里的 Cookie 覆盖。';

  @override
  String get webDavRestoreLoginDisabled => '本次还原不会恢复登录 Cookie。';

  @override
  String get readerPaperFixedTurnBackground => '翻页时固定背景图案';

  @override
  String get readerPaperFixedTurnBackgroundHint =>
      '仅覆盖、景深、平移生效。关闭：新页背景图案随翻页覆盖旧页；开启：背景图案固定不动（原样式）。';

  @override
  String get syncErrorCanceled => '同步已取消';

  @override
  String get syncLogStateCanceled => '已取消';

  @override
  String get ohosBackgroundProtection => '后台保护（鸿蒙实验性）';

  @override
  String get ohosBackgroundHint =>
      '数据长时任务与画中画会增加耗电；常驻通知不能保证进程存活。下载与定位互斥，其他方式可叠加。';

  @override
  String get ohosBackgroundDownload => '模拟下载';

  @override
  String get ohosBackgroundDownloadHint =>
      '复用系统数据传输长时任务，与真实下载/同步共用任务；会显示后台运行卡。';

  @override
  String get ohosBackgroundLocation => '模拟定位';

  @override
  String get ohosBackgroundLocationHint => '需要定位权限；不采集、不上传位置，仅用于系统后台保活。';

  @override
  String get ohosBackgroundPip => '模拟画中画';

  @override
  String get ohosBackgroundPipHint => '设备支持时在后台显示小窗，用于保持进程存活。';

  @override
  String get ohosBackgroundNotification => '常驻通知';

  @override
  String get ohosBackgroundNotificationHint => '只显示一条持续通知；不等同于长时任务，系统仍可能回收进程。';

  @override
  String get ohosBackgroundLocationDenied => '未获得定位权限，未开启模拟定位';

  @override
  String get syncLogStateCanceling => '正在取消';

  @override
  String get announcementEmpty => '还没有公告';

  @override
  String get announcementContentEmpty => '公告内容为空';

  @override
  String get retry => '重试';

  @override
  String get historyKindAnnouncement => '公告';

  @override
  String get forum => '论坛';

  @override
  String get forumSearchHint => '搜索论坛';

  @override
  String get forumPostSearchHint => '搜索帖子标题';

  @override
  String get forumPinned => '置顶';

  @override
  String get forumFollow => '关注';

  @override
  String get forumFollowed => '已关注';

  @override
  String get forumOnlyAuthor => '只看楼主';

  @override
  String get forumPost => '帖子';

  @override
  String get forumSortReplies => '按回复';

  @override
  String get forumSortPublished => '按发布';

  @override
  String get forumNoForums => '还没有论坛';

  @override
  String get forumNoPosts => '还没有帖子';

  @override
  String get forumNoComments => '还没有评论';

  @override
  String get forumTypeChat => '杂谈';

  @override
  String get forumTypeWater => '水贴';

  @override
  String get forumTypeTranslation => '翻译';

  @override
  String get forumTypeCoin => '撒币';

  @override
  String get forumRefinement => '精华';

  @override
  String get loadMore => '加载更多';

  @override
  String get historyKindForum => '论坛';

  @override
  String get forumStatFollow => '关注';

  @override
  String get forumStatPosts => '帖子';

  @override
  String get forumStatViews => '阅读';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get like => '点赞';

  @override
  String get unlike => '取消点赞';

  @override
  String get rating => '评分';

  @override
  String get collect => '收藏';

  @override
  String get uncollect => '取消收藏';

  @override
  String get share => '分享';

  @override
  String get rewardSuccess => '打赏成功';

  @override
  String get ratingHint => '对 #顶楼 评分，会消耗自身积分';

  @override
  String get ratingScore => '金币评分';

  @override
  String get ratingRange => '评分范围 10~30';

  @override
  String get ratingReason => '理由';

  @override
  String get ratingReasonHint => '评分理由';

  @override
  String get ratingSendNotice => '发送评分提醒';

  @override
  String get ratingSuccess => '评分成功';

  @override
  String get ratingFailed => '评分失败';

  @override
  String get ratingReasonEmpty => '请填写评分理由';

  @override
  String get novelFavorites => '小说收藏';

  @override
  String get forumFavorites => '论坛收藏';

  @override
  String get uncollectConfirm => '确定取消这个收藏吗？';

  @override
  String get syncPhasePublishing => '发布最新备份';

  @override
  String get syncCancelUnavailable => '当前阶段不可取消';

  @override
  String get paywallTitle => '付费章节';

  @override
  String get paywallBookLabel => '书名：';

  @override
  String get paywallChapterLabel => '章节：';

  @override
  String get payNow => '立即打钱';

  @override
  String get payConfirmTitle => '金币支付';

  @override
  String payConfirmMessage(Object cost) {
    return '确定要支付 $cost 金币吗？';
  }

  @override
  String readerLevelRequired(int level) {
    return '当前账号等级不足，需要等级 $level 以上才能阅读';
  }

  @override
  String get readerLevelRequiredUnknown => '当前账号等级不足，暂时无法阅读本章';

  @override
  String get forumNewPost => '发帖';

  @override
  String get forumPostSettings => '帖子设置';

  @override
  String get forumPostEdit => '编辑帖子';

  @override
  String get forumPostTitleHint => '请输入标题';

  @override
  String get forumPostBodyHint => '请输入正文';

  @override
  String get forumPostType => '分类';

  @override
  String get forumPostTypeChat => '杂谈';

  @override
  String get forumPostTypeWater => '水贴';

  @override
  String get forumPostTypeTranslation => '翻译';

  @override
  String get forumPostTypeGiveaway => '撒币';

  @override
  String get forumPostHb => '撒币总额';

  @override
  String get forumPostSplit => '分发人数';

  @override
  String get forumPostRate => '获得率';

  @override
  String get forumPostCost => '门票';

  @override
  String get forumPostPublish => '发布';

  @override
  String get forumPostSave => '保存';

  @override
  String get forumPostPublished => '发帖成功';

  @override
  String get forumPostTitleEmpty => '标题不能为空';

  @override
  String get forumPostBodyEmpty => '正文不能为空';

  @override
  String get forumPostCloseNotice => '关闭消息';

  @override
  String get forumPostOpenNotice => '打开消息';

  @override
  String get forumPostSetLevel => '设置等级限制';

  @override
  String get forumPostEditLevel => '修改等级限制';

  @override
  String get forumPostUnlimitLevel => '解除等级限制';

  @override
  String get forumPostSetCost => '设置付费限制';

  @override
  String get forumPostEditCost => '修改付费限制';

  @override
  String get forumPostUnlimitCost => '解除付费限制';

  @override
  String get forumPostDelete => '删除帖子';

  @override
  String get forumPostDeleteConfirm => '确定删除这个帖子吗？';

  @override
  String get forumPostDeleteSuccess => '帖子已删除';

  @override
  String get forumPostLevelPrompt => '限制等级（1~9）';

  @override
  String get forumPostCostPrompt => '付费积分';

  @override
  String get draftRestore => '缓存救我';

  @override
  String get draftRestoreConfirm => '确定要用缓存内容覆盖当前内容？';

  @override
  String get draftNoCache => '没有缓存';

  @override
  String get readerSettingsLocal => '本地设置';

  @override
  String get readerSettingsOnline => '在线设置';

  @override
  String get readerSettingsOnlineHint => '在线设置保存到站点账号，不影响本地阅读设置。';

  @override
  String get save => '保存';

  @override
  String get submit => '提交';

  @override
  String get siteFormNoOptions => '暂无可选项';

  @override
  String get siteFormRequired => '请填写';

  @override
  String get add => '新增';

  @override
  String get search => '搜索';

  @override
  String get myItems => '我的物品';

  @override
  String get myItemsSort => '排序';

  @override
  String get myItemsQuantity => '数量';

  @override
  String get useAll => '全部使用';

  @override
  String get noItems => '暂无物品';

  @override
  String get myStyles => '我的样式';

  @override
  String get noStyles => '暂无样式';

  @override
  String get noRecords => '暂无记录';

  @override
  String get editPrice => '修改价格';

  @override
  String get price => '价格';

  @override
  String get itemAuction => '道具拍卖';

  @override
  String get styleAuction => '样式拍卖';

  @override
  String get authApply => '权限申请';

  @override
  String get novelApply => '小说申请';

  @override
  String get forumApply => '论坛申请';

  @override
  String get unsealApply => '解封申请';

  @override
  String get myReports => '我的举报';

  @override
  String get myApplications => '我的申请';

  @override
  String get forumPaywallTitle => '付费帖子';

  @override
  String get forumPaywallPostLabel => '帖子：';

  @override
  String get forumPaywallCostPrefix => '购买本帖将消耗';

  @override
  String get autoCleanImage => '自动清理图片';

  @override
  String get autoCleanImageHint => '超过设定时间未查看的图片缓存会自动删除';

  @override
  String get autoCleanImageInterval => '自动清理间隔';

  @override
  String get sixHours => '6 小时';

  @override
  String get twelveHours => '12 小时';

  @override
  String get oneDay => '1 天';

  @override
  String get threeDays => '3 天';

  @override
  String get sevenDays => '7 天';

  @override
  String get fifteenDays => '15 天';

  @override
  String get thirtyDays => '30 天';

  @override
  String get webDavQrImport => '扫码导入';

  @override
  String get webDavQrExport => '导出二维码';

  @override
  String get webDavQrTitle => 'WebDAV 配置二维码';

  @override
  String get webDavQrPin => '验证码';

  @override
  String get webDavQrWarning =>
      '包含 WebDAV 地址、用户名、密码和同步密码，请勿截图或分享；另一台设备扫描后需要输入上方验证码。';

  @override
  String get webDavQrScanTitle => '扫描 WebDAV 二维码';

  @override
  String get webDavQrScanHint => '将摄像头对准另一台设备上的 WebDAV 配置二维码';

  @override
  String get webDavQrPinPrompt => '输入 6 位验证码';

  @override
  String get webDavQrPinHint => '请输入另一台设备显示的验证码';

  @override
  String get webDavQrInvalid => '不是有效的 WebDAV 配置二维码';

  @override
  String get webDavQrWrongPin => '验证码错误，或二维码已损坏';

  @override
  String get webDavQrUnsupported => '二维码版本过新，请更新应用';

  @override
  String get webDavQrMalformed => '二维码内容损坏';

  @override
  String get webDavQrCameraUnavailable => '摄像头不可用';

  @override
  String get webDavQrImportConfirm => '导入 WebDAV 配置？';

  @override
  String get webDavQrImportConfirmHint => '将使用二维码中的地址、用户名、密码和同步密码；其他同步设置保持不变。';

  @override
  String get webDavQrImported => '已导入 WebDAV 配置';

  @override
  String get webDavQrCopyPin => '复制验证码';

  @override
  String get webDavQrCopied => '已复制验证码';

  @override
  String get importAction => '导入';

  @override
  String get pinShortcutAction => '添加到桌面';

  @override
  String get pinShortcutSent => '已请求添加到桌面';

  @override
  String get pinShortcutFailed => '无法添加桌面快捷方式';

  @override
  String get homeWidgetForumFavorites => '论坛收藏 · 论坛';

  @override
  String get homeWidgetPostFavorites => '论坛收藏 · 帖子';

  @override
  String get homeWidgetEmptyForumFavorites => '还没有收藏论坛';

  @override
  String get homeWidgetEmptyPostFavorites => '还没有收藏帖子';

  @override
  String get readerSpacing => '间距';

  @override
  String get readerPageTurnReduceMotionOpen => '前往无动画设置';

  @override
  String get readerPageTurnReduceMotionHint =>
      '已开启「无动画模式」，请在「更多 → 设置 → 无动画模式」中关闭';

  @override
  String get readerLineHeight => '行高';

  @override
  String get readerFont => '字体';

  @override
  String get readerFontSystem => '系统默认';

  @override
  String get readerFontCustom => '导入的字体';

  @override
  String get readerFontImport => '导入字体文件（.ttf / .otf）';

  @override
  String get readerFontRemove => '删除已导入的字体';

  @override
  String get readerAutoDownload => '自动下载读过的章节';

  @override
  String get readerAutoDownloadHint => '打开章节时保存到「下载」，没有网络也能重看';

  @override
  String get appLinks => '用本应用打开真白萌链接';

  @override
  String get appLinksEnabledHint => '已开启：在其他应用点击 masiro.me、masi.ro 链接会直接进入本应用';

  @override
  String get appLinksDisabledHint => '未开启：点击进入系统设置，打开「打开支持的链接」，再在「添加链接」里勾选全部网址';

  @override
  String get appLinksUnknownHint =>
      '在其他应用点击 masiro.me、masi.ro 链接时可选择本应用；点击进入系统设置';

  @override
  String get appLinksOpenFailed => '无法打开系统设置';

  @override
  String get settingsGroupAppearance => '外观与语言';

  @override
  String get settingsGroupReading => '阅读';

  @override
  String get settingsGroupNavigation => '首页与导航';

  @override
  String get settingsGroupLinks => '链接';

  @override
  String get settingsGroupAccount => '账号与通知';

  @override
  String get settingsGroupData => '数据与维护';

  @override
  String get readerOther => '其他';

  @override
  String get readerPageTurnInstant => '无动画';

  @override
  String get readerPageTurnInstantHint =>
      '点击和滑动都直接换页。要关闭全部动画，请到「更多 → 设置 → 无动画模式」';

  @override
  String get favoritesSortRecentRead => '按阅读记录';

  @override
  String get favoritesSortUpdated => '按更新时间';

  @override
  String get favoritesSortTitle => '按书名';

  @override
  String get favoritesSortSite => '站点顺序';

  @override
  String get favoritesFilterAll => '全部';

  @override
  String get favoritesFilterRead => '读过';

  @override
  String get favoritesFilterUnread => '没读过';

  @override
  String favoritesCount(int count) {
    return '共 $count';
  }

  @override
  String get settingsNovelDetailBackground => '小说详情页封面背景';

  @override
  String get settingsNovelDetailBackgroundHint => '开启后详情页顶部显示封面背景；关闭后恢复普通页面';

  @override
  String get settingsNovelDetailBackgroundTop => '详情页背景延伸到顶栏';

  @override
  String get settingsNovelDetailBackgroundTopHint =>
      '开启后状态栏和顶栏显示封面背景，顶栏文字和状态图标变白';

  @override
  String get settingsEinkPageFlash => '电子书翻页闪烁';

  @override
  String get settingsEinkPageFlashHint => '每次翻页后全屏闪白一次，适合墨水屏';

  @override
  String get chapterExpandAll => '全部展开';

  @override
  String get chapterCollapseAll => '全部收起';

  @override
  String get chapterReverseOrder => '倒序排列';

  @override
  String get chapterRestoreOrder => '正序排列';

  @override
  String get backToTop => '返回顶部';

  @override
  String get updatePopupTitle => '更新内容';

  @override
  String get updatePopupDontRemind => '之后不再提醒';

  @override
  String get settingsUpdatePopupTitle => '更新内容弹窗';

  @override
  String get settingsUpdatePopupStatusOn => '当前：新版本首次打开时提醒';

  @override
  String get settingsUpdatePopupStatusOff => '当前：已开启之后不再提醒';

  @override
  String get settingsUpdatePopupResetAction => '重置';

  @override
  String get settingsUpdatePopupResetConfirmTitle => '重置更新内容提醒';

  @override
  String get settingsUpdatePopupResetConfirmMessage =>
      '重置后当前版本不会补弹；下个新版本首次打开时会重新显示更新内容。';

  @override
  String get settingsUpdatePopupResetDone => '已重置更新内容提醒';

  @override
  String get updateGithubDownload => 'GitHub 下载';

  @override
  String get updateInAppDownload => '软件内下载';

  @override
  String get updateNoMatchingAsset => '当前平台未找到对应安装包，请使用 GitHub 下载';

  @override
  String get updateDownloading => '正在下载更新';

  @override
  String get updateVerifying => '正在校验安装包';

  @override
  String get updateDownloadComplete => '下载完成，正在打开安装包';

  @override
  String get updateVerifyFailed => '安装包校验失败，请重新下载';

  @override
  String get updateOpenFailed => '无法打开下载的文件，请手动选择打开方式';

  @override
  String get copyText => '复制';

  @override
  String get selectAll => '全选';

  @override
  String get searchInChapter => '文内搜索';

  @override
  String get searchWeb => '网络搜索';

  @override
  String get searchInChapterHint => '输入关键词搜索本章';

  @override
  String get searchInChapterEmpty => '没有找到匹配内容';

  @override
  String get boundaryNextChapter => '下一章';

  @override
  String get boundaryPreviousChapter => '上一章';

  @override
  String get boundaryEnter => '进入';

  @override
  String get boundaryReleaseEnter => '松开进入';

  @override
  String get boundaryPullLeftEnter => '左拉进入';

  @override
  String get boundaryPullRightEnter => '右拉进入';

  @override
  String get boundaryPullUpEnter => '上拉进入';

  @override
  String get boundaryPullDownEnter => '下拉进入';

  @override
  String get boundaryPullLeftStay => '左拉维持';

  @override
  String get boundaryPullRightStay => '右拉维持';

  @override
  String get boundaryPullUpStay => '上拉维持';

  @override
  String get boundaryPullDownStay => '下拉维持';

  @override
  String get boundaryInThisChapter => '在本章';

  @override
  String get boundaryAboutToSwitch => '即将切换';

  @override
  String get boundarySwitching => '正在切换';

  @override
  String get favoritesView => '显示方式';

  @override
  String get favoritesViewCard => '卡片';

  @override
  String get favoritesViewList => '列表';

  @override
  String get favoritesViewGrid => '封面网格';

  @override
  String selectionCount(String count) {
    return '已选 $count';
  }

  @override
  String get clearSelection => '取消全选';

  @override
  String uncollectSelectedConfirm(String count) {
    return '将 $count 项移出收藏？';
  }

  @override
  String uncollectSelectedPartial(String failed) {
    return '$failed 项取消收藏失败，已保留选中';
  }

  @override
  String get novelTypeOriginal => '原创';

  @override
  String get novelTypeTranslated => '翻译';

  @override
  String get novelUpdated => '更新';

  @override
  String get novelStatComments => '评论';

  @override
  String get novelStatLikes => '点赞';

  @override
  String get novelStatCollections => '收藏';

  @override
  String get novelStatViews => '阅读';

  @override
  String get novelSource => '原作';

  @override
  String get novelStatusOngoing => '连载中';

  @override
  String get novelStatusCompleted => '已完结';

  @override
  String get novelOrderCollections => '按收藏数';

  @override
  String get novelOrderWords => '按字数';

  @override
  String get novelLength => '字数';

  @override
  String novelLengthValue(String words, String chapters) {
    return '$words 字 · 共 $chapters 话';
  }

  @override
  String get readerWritingMode => '文字方向';

  @override
  String get readerWritingModeHorizontal => '横排';

  @override
  String get readerWritingModeVertical => '竖排';

  @override
  String get readerDirectionVerticalWritingHint => '竖排时只能左右翻页，列的顺序与翻页方向一致';

  @override
  String get systemLibraryMissingTitle => '缺少系统组件';

  @override
  String get systemLibraryMpv => '• libmpv：朗读（TTS）无法播放声音。';

  @override
  String get systemLibraryEspeak => '• espeak-ng：朗读的「系统引擎」不可用，在线语音不受影响。';

  @override
  String get systemLibraryXdgOpen => '• xdg-open：无法自动打开下载好的更新文件。';

  @override
  String get systemLibraryOthersFine => '其它功能不受影响。';

  @override
  String get systemLibraryInstallHint => '在终端执行以下命令，然后重新启动应用：';

  @override
  String get systemLibraryInstallGeneric => '请用系统的软件包管理器安装以上组件，然后重新启动应用。';

  @override
  String get systemLibraryShowInstall => '查看安装方法';

  @override
  String novelDetailCachedAt(String time) {
    return '显示的是 $time 保存的内容';
  }

  @override
  String get readerExitTitle => '退出阅读';

  @override
  String get readerExitMessage => '要退出阅读模式吗？阅读进度会自动保存。';

  @override
  String get readerOpenNovelDetail => '小说详情';

  @override
  String get readerLiked => '已点赞';

  @override
  String get readerUnliked => '已取消点赞';

  @override
  String get readerReward => '打赏';

  @override
  String get siteRanking => '排行榜';

  @override
  String get siteGacha => '扭蛋';

  @override
  String get giveawayTotal => '总金币';

  @override
  String get giveawayCount => '发放数量';

  @override
  String get giveawayEach => '每份';

  @override
  String get giveawayRate => '获得率';

  @override
  String get giveawayRemaining => '剩余数量';

  @override
  String giveawayWon(String amount) {
    return '获得 $amount';
  }

  @override
  String get readerMoreComments => '加载更多评论';

  @override
  String get readerShowEndComments => '章末评论区';

  @override
  String get readerShowEndCommentsHint => '在每章最后显示评论';

  @override
  String get readerEndCommentsClosed => '已关闭，可在阅读设置中重新打开';

  @override
  String get desktopAutostart => '开机自动启动';

  @override
  String get desktopAutostartHint => '登录系统后自动打开真白萌。';

  @override
  String userPageNotFound(String name) {
    return '没有找到「$name」的用户主页';
  }

  @override
  String get novelReadCache => '读过自动保存的章节';

  @override
  String get downloadedNovels => '已下载的小说';

  @override
  String get downloadedNovelsHint => '手动下载的不算缓存，只能在下载管理里删除';

  @override
  String get manage => '管理';

  @override
  String get trayStartTts => '开始朗读';

  @override
  String get trayResumeTts => '继续播放';

  @override
  String get trayPauseTts => '暂停播放';

  @override
  String get ttsNothingToResume => '暂无可继续播放的听书';

  @override
  String get ttsTitle => '听书与 TTS';

  @override
  String get ttsCardSubtitle => '语音来源、语速、音色与自定义语音';

  @override
  String get ttsSource => '语音来源';

  @override
  String get ttsSourceOnline => '在线自然音';

  @override
  String get ttsSourceSystem => '系统引擎';

  @override
  String get ttsSourceCustom => '自定义';

  @override
  String get ttsSourceOnlineHint => '免密钥在线自然音，中日韩自动切换音色。正文会发送到在线语音服务；没有网络时会失败。';

  @override
  String get ttsSourceSystemHint => '使用本机系统 TTS，正文不发送到在线语音服务；需要设备安装对应语音包。';

  @override
  String get ttsSourceCustomHint =>
      '使用你填写的 SSML 语音服务。服务地址、音色、密钥等信息会随 WebDAV 和完整备份同步。';

  @override
  String get ttsKeepPlaying => '退出阅读页后继续播放';

  @override
  String get ttsKeepPlayingOn => '退出阅读页后继续听书，悬浮条隐藏，可用系统媒体通知控制。';

  @override
  String get ttsKeepPlayingOff => '退出阅读页时停止听书。';

  @override
  String get ttsRate => '朗读语速';

  @override
  String get ttsOnlineVoices => '在线音色';

  @override
  String get ttsOnlineVoicesHint => '每行对应正文语言；默认会按语言自动选择。';

  @override
  String get ttsEngine => '语音引擎';

  @override
  String get ttsNoVoiceList => '没有读取到系统语音列表，将使用系统默认语音。';

  @override
  String get ttsVoiceAuto => '自动';

  @override
  String get ttsVoiceFemale => '女声';

  @override
  String get ttsVoiceMale => '男声';

  @override
  String get ttsLangChinese => '中文';

  @override
  String get ttsLangJapanese => '日文';

  @override
  String get ttsLangKorean => '韩文';

  @override
  String get ttsLangOther => '英文 / 其他';

  @override
  String get ttsCustomTitle => '自定义 SSML 语音';

  @override
  String get ttsCustomHint =>
      '以下所有字段（包括服务地址、密钥、音色）都会保存在本机设置中，并进入 WebDAV 同步和完整备份。';

  @override
  String get ttsCustomEndpoint => '服务地址（HTTPS）';

  @override
  String get ttsCustomVoiceId => '音色 ID';

  @override
  String get ttsCustomLocale => '语言 / Locale';

  @override
  String get ttsCustomName => '显示名称';

  @override
  String get ttsCustomAuth => '认证方式';

  @override
  String get ttsCustomAuthNone => '无认证';

  @override
  String get ttsCustomAuthAzure => 'Azure 语音密钥（Ocp-Apim-Subscription-Key）';

  @override
  String get ttsCustomKey => '访问密钥';

  @override
  String get ttsCustomFormat => '音频格式';

  @override
  String get ttsCustomReady => '当前状态：已配置，可从当前章节开始朗读';

  @override
  String get ttsCustomIncomplete => '当前状态：未配置完成';

  @override
  String get ttsLoadingVoice => '正在加载语音…';

  @override
  String get ttsOverlayTitle => '系统悬浮控制条';

  @override
  String get ttsOverlayHint => '在系统桌面显示听书控制条；默认关闭。开启时需要授予悬浮窗权限。';

  @override
  String get ttsPlay => '播放';

  @override
  String get ttsPause => '暂停';

  @override
  String get ttsStop => '停止';

  @override
  String get ttsStart => '开始听书';

  @override
  String get ttsStopReading => '停止听书';

  @override
  String get ttsLongPressHint => '长按进入听书设置';

  @override
  String get ttsSlower => '减速';

  @override
  String get ttsFaster => '加速';

  @override
  String get ttsPreviousSegment => '上一段';

  @override
  String get ttsNextSegment => '下一段';

  @override
  String get ttsPlaying => '播放中';

  @override
  String get ttsPaused => '已暂停';

  @override
  String get ttsDefaultTitle => '真白萌听书';

  @override
  String get ttsChannelHint => '听书语音播放控制';

  @override
  String get ttsChapterUnavailable => '当前章节暂不可朗读';

  @override
  String get ttsNoText => '当前章节没有可朗读内容';

  @override
  String get ttsUnsupported => '当前平台暂不支持听书';

  @override
  String get ttsVoiceMissingTitle => '缺少语音包';

  @override
  String ttsVoiceMissingBody(Object languages) {
    return '系统没有安装「$languages」语音包，朗读可能没有声音或念错。';
  }

  @override
  String get ttsVoiceMissingHint => '请在系统的文字转语音设置里安装语音包，或在听书设置里改用在线自然音。';

  @override
  String get ttsVoiceMissingContinue => '仍然朗读';

  @override
  String get ttsVoiceMissingOpenSystem => '系统语音设置';

  @override
  String get ttsVoiceMissingOpenApp => '听书设置';

  @override
  String get ttsErrorNoText => '这一段没有可朗读的文本';

  @override
  String get ttsErrorOnlineData => '在线语音返回了无效的数据';

  @override
  String get ttsErrorOnlineLoad => '在线语音加载失败';

  @override
  String get ttsErrorTooLong => '单段语音超过缓存上限';

  @override
  String get ttsErrorOnlineCut => '在线音源没有读完这一段，请检查网络后重试';

  @override
  String get ttsErrorOnlineConnect => '在线音源连接失败，请检查网络后重试';

  @override
  String get ttsErrorSystemNoAudio => '系统语音合成没有生成有效的音频文件';

  @override
  String ttsErrorSystem(Object detail) {
    return '系统语音合成失败：$detail';
  }

  @override
  String get ttsErrorNeedEspeak => 'Linux 系统语音合成需要安装 espeak-ng 或 espeak';

  @override
  String get ttsErrorCustomHttps => '自定义 TTS 地址必须是 HTTPS 地址';

  @override
  String get ttsErrorCustomVoice => '自定义 TTS 需要填写音色和语言';

  @override
  String get ttsErrorCustomKey => '自定义 TTS 需要填写访问密钥';

  @override
  String ttsErrorCustomHttp(Object code) {
    return '自定义语音服务返回 HTTP $code';
  }

  @override
  String get ttsErrorCustomNoAudio => '自定义语音服务没有返回音频';

  @override
  String get ttsErrorCustomTimeout => '自定义语音服务请求超时';

  @override
  String ttsErrorCustomFailed(Object detail) {
    return '自定义语音服务请求失败：$detail';
  }

  @override
  String get ttsErrorCustomSetup => '请先配置自定义 TTS 的服务地址、音色和语言';

  @override
  String get closeWindowTitle => '关闭真白萌';

  @override
  String get closeWindowMessage => '请选择关闭窗口时的操作。';

  @override
  String get closeWindowRemember => '记住我的选择';

  @override
  String get closeWindowMinimize => '最小化到托盘';

  @override
  String get closeWindowExit => '退出程序';

  @override
  String get closeBehaviorTitle => '关闭窗口行为';

  @override
  String get closeBehaviorAsk => '每次关闭窗口时询问';

  @override
  String get closeBehaviorMinimize => '已记住：最小化到托盘';

  @override
  String get closeBehaviorExit => '已记住：退出程序';

  @override
  String get closeBehaviorResetDone => '已恢复为每次关闭都询问';

  @override
  String get desktopSyncTitle => 'WebDAV 同步';

  @override
  String get desktopSyncing => 'WebDAV 同步中';

  @override
  String get desktopSyncUploading => 'WebDAV 同步中：上传';

  @override
  String get desktopSyncDownloading => 'WebDAV 同步中：下载';

  @override
  String get desktopDownloadTitle => '离线下载';

  @override
  String get undo => '撤销';

  @override
  String get readerChapterList => '章节列表';

  @override
  String get readerSearchInChapter => '文内搜索';

  @override
  String readerCreatedAt(Object time) {
    return '创建 $time';
  }

  @override
  String readerUpdatedAt(Object time) {
    return '更新 $time';
  }

  @override
  String get readerLikeFailed => '点赞失败，请检查登录状态或网络';

  @override
  String readerLinkCopied(Object link) {
    return '已复制链接：$link';
  }

  @override
  String get rewardAmountInvalid => '请输入大于 0 的整数金额';

  @override
  String get usageGuide => '使用说明';

  @override
  String get changelog => '更新日志';

  @override
  String get downloadsActive => '正在下载';

  @override
  String get downloadsNoActive => '暂无正在下载的小说';

  @override
  String get downloadsNoFinished => '还没有已下载的小说';

  @override
  String get downloadStatusRunning => '下载中';

  @override
  String get downloadStatusFailed => '下载失败';

  @override
  String get downloadFailedHint => '下载失败，可点「继续」重试';

  @override
  String get resume => '继续';

  @override
  String get view => '查看';

  @override
  String get downloadDelete => '删除下载';

  @override
  String get downloadNotFound => '没有找到下载记录';

  @override
  String get downloadNoChapters => '还没有下载章节';

  @override
  String get downloadTextAndImages => '文字+图';

  @override
  String get downloadTextOnly => '仅文字';

  @override
  String get downloadNotDownloaded => '未下载';

  @override
  String get placeholderText => '文字';

  @override
  String get emojiTabTieba => '贴吧';

  @override
  String get emojiTabSina => '新浪';

  @override
  String get ok => '确定';

  @override
  String get gachaFailed => '扭蛋失败';

  @override
  String get gachaFailedRetry => '扭蛋失败，请稍后重试';

  @override
  String get gachaResult => '扭蛋结果';

  @override
  String get gachaDone => '抽取完成';

  @override
  String get back => '返回';

  @override
  String get notice => '提示';

  @override
  String get gotIt => '知道了';

  @override
  String get gachaPool => '蛋池';

  @override
  String get gachaNoPool => '暂无蛋池';

  @override
  String get gachaDrawTen => '十连';

  @override
  String get gachaDrawHundred => '百连';

  @override
  String get gachaDrawOne => '单抽';

  @override
  String get gachaRecentRecords => '近期扭蛋记录';

  @override
  String get wishingRecentRecords => '近期祈愿记录';

  @override
  String get wishingRecords => '祈愿记录';

  @override
  String get gachaRecords => '扭蛋记录';

  @override
  String get wishingOffer => '投钱参拜';

  @override
  String get wishingCoinCount => '投币数量（0-10）';

  @override
  String get wishingCoinHint => '默认不投，最多 10 枚';

  @override
  String get wishingCoinInvalid => '投币金额必须在 0-10 之间';

  @override
  String get wishingFailed => '祈愿失败';

  @override
  String get wishingFailedRetry => '祈愿失败，请稍后重试';

  @override
  String get wishingResult => '祈愿结果';

  @override
  String get wishingPool => '祈愿池';

  @override
  String get wishing => '祈愿';

  @override
  String get fortuneGreatBlessing => '大吉';

  @override
  String get fortuneBlessing => '吉';

  @override
  String get fortuneFutureBlessing => '末吉';

  @override
  String get fortuneSmallBlessing => '小吉';

  @override
  String get fortuneFutureSmallBlessing => '末小吉';

  @override
  String get fortuneCurse => '凶';

  @override
  String get buy => '购买';

  @override
  String get buyFailed => '购买失败';

  @override
  String get buySuccess => '购买成功';

  @override
  String get buyFailedRetry => '购买失败，请稍后重试';

  @override
  String get shopEmpty => '没有找到商品';

  @override
  String get shopItemName => '道具名';

  @override
  String get historyPlayRecords => '播放记录';

  @override
  String get historyNoPlayRecords => '暂无播放记录';

  @override
  String get profileSettings => '个人设置';

  @override
  String get siteFeatures => '站点功能';

  @override
  String get downloadChapters => '下载章节';

  @override
  String get downloadContent => '下载内容：';

  @override
  String get downloadNoneAvailable => '没有可下载的章节';

  @override
  String get downloadStart => '开始下载';

  @override
  String get blocked => '已屏蔽';

  @override
  String get blockedThisNovel => '这本小说已被屏蔽';

  @override
  String get blockedHint => '取消屏蔽后可重新查看。';

  @override
  String get unblock => '取消屏蔽';

  @override
  String get downloadAdded => '已加入下载';

  @override
  String get downloadAlreadyDone => '这些章节已经下载';

  @override
  String get downloadAddFailed => '加入下载失败';

  @override
  String get rankingEmpty => '暂无排行数据';

  @override
  String get rewardTaxFormula => '1 + 1% × 本金';

  @override
  String get blockList => '屏蔽列表';

  @override
  String get done => '完成';

  @override
  String get blockListEmpty => '还没有屏蔽任何小说';

  @override
  String get unknownAuthor => '未知作者';

  @override
  String get cacheCardHint => '查看各类缓存占用，按需清理';

  @override
  String get cacheDatabase => '数据库（书架/进度）';

  @override
  String get cacheNotClearable => '不可清理';

  @override
  String get uiFont => '界面字体';

  @override
  String get uiFontUseReader => '使用阅读自定义字体';

  @override
  String get uiFontImported => '导入的界面字体';

  @override
  String get uiFontNoReaderFont => '（还没有导入阅读字体）';

  @override
  String get uiFontImport => '导入界面字体文件（.ttf / .otf）';

  @override
  String get uiFontRemove => '删除已导入的界面字体';

  @override
  String get itemMegaphone => '小喇叭';

  @override
  String get userId => '用户 ID';

  @override
  String get messageContent => '消息内容';

  @override
  String get itemRename => '改名';

  @override
  String get itemNewName => '新名称';

  @override
  String get itemCurseTarget => '诅咒对象用户ID';

  @override
  String get itemBuyNovelId => '购买小说ID';

  @override
  String get novelIdLabel => '小说 ID';

  @override
  String get itemMysteryBox => '神秘的礼物箱';

  @override
  String get webBack => '后退';

  @override
  String get webForward => '前进';

  @override
  String get webOpenInBrowser => '浏览器打开';

  @override
  String get forumStatusLoading => '读取论坛状态…';

  @override
  String get forumInfoFailed => '加载论坛信息失败';

  @override
  String get actionFailed => '操作失败';

  @override
  String get collected => '已收藏';

  @override
  String get uncollected => '已取消收藏';

  @override
  String get collectStatusLoading => '读取收藏状态…';

  @override
  String get collectStatusFailed => '读取收藏状态失败';

  @override
  String get blockThisNovel => '屏蔽这本小说';

  @override
  String get blockFailed => '屏蔽失败';

  @override
  String get noUpdates => '暂无更新';

  @override
  String get allNovels => '全部小说';

  @override
  String get lightNovels => '日轻';

  @override
  String get rankingNovel => '小说排行';

  @override
  String get rankingForum => '论坛排行';

  @override
  String get rankingTranslator => '翻译排行';

  @override
  String get rankingAuthor => '作者排行';

  @override
  String get rankingIdol => '爱抖露榜';

  @override
  String get rankingTycoon => '土豪榜';

  @override
  String get rankingNegative => '负豪榜';

  @override
  String get rankingBattle => '战斗榜';

  @override
  String get shopItems => '道具商城';

  @override
  String get shopStyles => '样式商城';

  @override
  String get timeJustNow => '刚刚';

  @override
  String get timeYesterday => '昨天';

  @override
  String get uploadFailed => '上传失败';

  @override
  String get notLoggedIn => '未登录或登录已失效';

  @override
  String get ratingTooLong => '字数太多';

  @override
  String get ratingNoPermission => '权限不足';

  @override
  String get ratingNoBalance => '余额不足';

  @override
  String get ratingTooLarge => '数额太大';

  @override
  String get ratingDailyLimit => '超过每日上限';

  @override
  String get ratingUnknown => '未知错误';

  @override
  String get filterOrderCollections => '按收藏数排序';

  @override
  String get filterOrderWords => '按字数排序';

  @override
  String get filterOrderUpdated => '按更新时间排序';

  @override
  String get tokenLikeFailed => '无法获取点赞 token，请重新打开页面';

  @override
  String get tokenCommentFailed => '无法获取评论 token，请重新打开页面';

  @override
  String get tokenUploadFailed => '无法获取上传 token';

  @override
  String get avatarNotSaved => '头像未保存，请重试';

  @override
  String get avatarSaveUnconfirmed => '头像保存结果确认失败，请重试';

  @override
  String get backupInvalidFormat => '备份格式不正确';

  @override
  String get backupWrongPassword => '口令错误或数据损坏';

  @override
  String get novelIndex => '作品索引';

  @override
  String get updateInstallRejected => '系统没有接受安装请求';

  @override
  String get updateNoApp => '系统没有可打开该文件的应用';

  @override
  String get updateOpenUnsupported => '当前平台不支持打开文件';

  @override
  String get loginDiagnostics => '登录诊断日志';

  @override
  String get copyAndClose => '复制并关闭';

  @override
  String get cacheBackgroundImages => '背景图片';

  @override
  String get cacheFonts => '字体缓存';

  @override
  String downloadProgress(Object done, Object total) {
    return '已下载 $done/$total 章';
  }

  @override
  String downloadCurrent(Object title) {
    return '当前：$title';
  }

  @override
  String downloadDeleteConfirm(Object title) {
    return '确定删除《$title》及其已下载的章节和图片吗？';
  }

  @override
  String chapterFallback(Object id) {
    return '章节 $id';
  }

  @override
  String gachaConfirm(Object coins, Object draw) {
    return '确定要花费$coins金币$draw抽吗？';
  }

  @override
  String buyConfirm(Object name, Object price, Object quantity) {
    return '确定购买“$name”吗？\n数量:$quantity  价格:$price';
  }

  @override
  String shopBalance(Object balance) {
    return '余额:$balance';
  }

  @override
  String shopMemo(Object memo) {
    return '卖方留言:$memo';
  }

  @override
  String shopItemInfo(Object price, Object quantity) {
    return '数量:$quantity  价格:$price';
  }

  @override
  String downloadSelected(Object selected, Object total) {
    return '已选 $selected/$total 章';
  }

  @override
  String blockedNovelTitle(Object title) {
    return '《$title》已被屏蔽';
  }

  @override
  String blockListCount(Object count) {
    return '已屏蔽 $count 本小说';
  }

  @override
  String unblockedCount(Object count) {
    return '已取消屏蔽 $count 本小说';
  }

  @override
  String unblockCount(Object count) {
    return '取消屏蔽（$count）';
  }

  @override
  String blockedNovelDone(Object title) {
    return '已屏蔽《$title》';
  }

  @override
  String timeMinutesAgo(Object count) {
    return '$count分钟前';
  }

  @override
  String timeHoursAgo(Object count) {
    return '$count小时前';
  }

  @override
  String timeDaysAgo(Object count) {
    return '$count天前';
  }

  @override
  String timeMonthsAgo(Object count) {
    return '$count个月前';
  }

  @override
  String timeYearsAgo(Object count) {
    return '$count年前';
  }

  @override
  String downloadNotificationOne(Object title) {
    return '正在下载《$title》';
  }

  @override
  String downloadNotificationMany(Object count) {
    return '正在下载 $count 本小说';
  }

  @override
  String historyUntitledAnnouncement(Object id) {
    return '公告 $id';
  }

  @override
  String historyUntitledForum(Object id) {
    return '论坛 $id';
  }

  @override
  String historyUntitledPost(Object id) {
    return '帖子 $id';
  }

  @override
  String autostartWriteFailed(Object detail) {
    return '无法写入 Windows 启动项：$detail';
  }

  @override
  String waitSeconds(Object seconds) {
    return '$seconds 秒';
  }

  @override
  String paidCost(Object cost) {
    return '付费 $cost';
  }

  @override
  String daysCount(Object days) {
    return '$days天';
  }

  @override
  String get profile => '个人主页';

  @override
  String get postsLoadFailed => '加载失败';

  @override
  String get followed => '关注成功！';

  @override
  String get unfollowed => '取消关注成功!';

  @override
  String get userActionFailed => '操作失败，请重试';

  @override
  String get tipSent => '打赏成功！';

  @override
  String get tipFailed => '打赏失败，请重试';

  @override
  String get badges => '徽章';

  @override
  String get posts => '帖子';

  @override
  String get profileFollowing => '关注';

  @override
  String get profileBooks => '资历';

  @override
  String get noBadges => '无';

  @override
  String get exp => '经验值';

  @override
  String get profileDays => '资历';

  @override
  String get tip => '打钱';

  @override
  String get unfollow => '取消关注';

  @override
  String get followUser => '+关注';

  @override
  String get noPosts => '无';

  @override
  String get noMorePosts => '已经没有更多了';

  @override
  String get tapToLoadMore => '点击加载更多';

  @override
  String get noUsers => '无';

  @override
  String get noBooks => '无';

  @override
  String get translatedNovels => '翻译小说';

  @override
  String get originalNovels => '原创小说';

  @override
  String get imageUnreadable => '无法读取这张图片';

  @override
  String get cropFailed => '裁剪失败，请重试';

  @override
  String get cropAvatar => '裁剪头像';

  @override
  String get cropDone => '确定';

  @override
  String get cropHint => '拖动图片调整位置，双指或滚轮缩放，圆内为头像范围';

  @override
  String get avatarUploadFailed => '头像上传失败，请重试';

  @override
  String get avatarSaveFailed => '头像保存失败，请重试';

  @override
  String get profileNameHint => '用户名和名称由站点控制，App 目前只能修改头像。';

  @override
  String get changeAvatar => '更换头像';

  @override
  String get name => '名称';

  @override
  String get saving => '保存中…';

  @override
  String get avatarPickFirst => '先选择并裁剪新头像，再点击提交。';

  @override
  String get messageField => '消息';

  @override
  String get systemNotices => '系统消息';

  @override
  String get noUnreadMessages => '没有未读消息';

  @override
  String get noMessages => '暂无消息';

  @override
  String get noMoreMessages => '没有更多了';

  @override
  String get markedAllAsRead => '已全部标为已读';

  @override
  String get messages => '消息';

  @override
  String get markAllRead => '全部已读';

  @override
  String get showAll => '显示全部';

  @override
  String get unreadOnly => '只看未读';

  @override
  String get briefLinkNoWebView =>
      '当前版本未内置 WebView，无法使用应用内打开链接，请下载内置 WebView 的版本。';

  @override
  String get includeFontsInBackup => '备份包含字体（阅读字体 / 界面字体）';

  @override
  String get backupFontsOmitted => '关闭后备份里不含字体文件';

  @override
  String get accent => '强调色';

  @override
  String get customColor => '自定义颜色';

  @override
  String get restartToApply => '修改后重启应用生效';

  @override
  String get hdsNavTitle => '鸿蒙沉浸光感导航栏';

  @override
  String get hdsNavHint => '使用鸿蒙原生悬浮页签栏与沉浸光感\n需鸿蒙 6.1.0 以上（API 23+），修改后重启应用生效';

  @override
  String get loginPageFailed => '登录页加载失败，请重试';

  @override
  String get loginNoCookies => '没有读取到登录 Cookie，请先完成登录';

  @override
  String get loginSaveFailed => '保存登录状态失败，请重试';

  @override
  String get backToLogin => '返回登录';

  @override
  String get saveLogin => '保存登录状态';

  @override
  String get loginFieldsEmpty => '请输入账号和密码';

  @override
  String get loginFormMissing => '未找到登录表单，请重试';

  @override
  String get loginInitFailed => '登录环境初始化失败，请重试';

  @override
  String get register => '注册';

  @override
  String get resetPassword => '重置密码';

  @override
  String get networkErrorPleaseTryAgain => '网络错误，稍后重试!';

  @override
  String get enterYourEmail => '请填写邮箱！';

  @override
  String get invalidEmailAddress => '邮箱格式不正确！';

  @override
  String get verificationTimeout => '网络验证超时，请重试';

  @override
  String get codeSent => '邮件发送成功!';

  @override
  String get couldNotSendTheCode => '邮件发送失败!';

  @override
  String get enterYourAccount => '账号不能为空!';

  @override
  String get fillInAllFields => '请填写完整注册信息';

  @override
  String get passwordMismatch => '两次输入的密码不一致';

  @override
  String get registered => '注册成功!';

  @override
  String get registrationFailed => '系统错误,注册失败!';

  @override
  String get fillInAllResetFields => '请填写完整重置信息';

  @override
  String get passwordReset => '密码重置成功!';

  @override
  String get passwordResetFailed => '系统错误,密码重置失败!';

  @override
  String get loginTimeout => '登录超时，请重试';

  @override
  String get loginCookiesMissing => '登录成功但未读取到登录 Cookie，请重试';

  @override
  String get activationCodeOptional => '激活码（可选）';

  @override
  String get rememberMe => '记住登录';

  @override
  String get showPassword => '显示密码';

  @override
  String get hidePassword => '隐藏密码';

  @override
  String get nickname => '昵称';

  @override
  String get email => '邮箱';

  @override
  String get activationCode => '激活码';

  @override
  String get getActivationCode => '获取激活码';

  @override
  String get repeatPassword => '请重复输入密码';

  @override
  String get account => '账号';

  @override
  String get verificationCode => '验证码';

  @override
  String get getVerificationCode => '获取验证码';

  @override
  String get newPassword => '新密码';

  @override
  String get signUp => '注册';

  @override
  String get forgotPassword => '忘记密码 ?';

  @override
  String get goToSignUp => '去注册';

  @override
  String get goToLogin => '去登录';

  @override
  String get verificationReloadFailed => '刷新验证页失败，请重试';

  @override
  String get cloudflareVerification => 'Cloudflare 安全验证';

  @override
  String get reloadVerification => '刷新验证';

  @override
  String get webviewLogin => '纯 WebView 登录';

  @override
  String get noNotes => '（无说明）';

  @override
  String get failedToLoadChangelog => '获取更新日志失败，请检查网络';

  @override
  String get noChangelogYet => '暂无更新日志';
}

/// The translations for Chinese, as used in Hong Kong, using the Han script (`zh_Hant_HK`).
class AppLocalizationsZhHantHk extends AppLocalizationsZh {
  AppLocalizationsZhHantHk() : super('zh_Hant_HK');

  @override
  String get home => '首頁';

  @override
  String get otherImageCache => '其他圖片快取';

  @override
  String get avatarCache => '頭像快取';

  @override
  String get keepAvatarCache => '頭像快取不受自動清理影響';

  @override
  String get discover => '發現';

  @override
  String get quickMenu => '快捷選單';

  @override
  String get customize => '自訂';

  @override
  String get quickMenuCustomize => '自訂快捷選單';

  @override
  String get quickMenuEmpty => '尚未選擇快捷入口';

  @override
  String get quickMenuPickerHint => '選擇要顯示在「發現」頁的入口';

  @override
  String get restoreDefault => '恢復預設';

  @override
  String get favorites => '收藏';

  @override
  String get settings => '設定';

  @override
  String get more => '更多';

  @override
  String get showWindow => '顯示視窗';

  @override
  String get hideWindow => '隱藏視窗';

  @override
  String get exit => '結束';

  @override
  String get login => '登入';

  @override
  String get mobilePhoneLoginTip => '請在網頁中登入，登入成功後點擊右上角按鈕關閉目前頁面';

  @override
  String get desktopLoginTip =>
      '點擊下方按鈕會開啟本機安裝的 Chrome 或 Chromium，請手動輸入帳號密碼登入，本軟體偵測到登入成功後會自動關閉瀏覽器';

  @override
  String get chromePath => 'Chrome 或 Chromium 安裝位置:';

  @override
  String get chromeNotFound => '未偵測到 Chrome 或 Chromium 瀏覽器';

  @override
  String get author => '作者';

  @override
  String get translator => '翻譯';

  @override
  String get status => '狀態';

  @override
  String get originalBook => '原創';

  @override
  String get lastUpdated => '最近更新';

  @override
  String get brief => '簡介';

  @override
  String get errorTip => '出錯啦~';

  @override
  String get errorNetwork => '網路連線失敗，請檢查網路後重試';

  @override
  String get errorTimeout => '請求逾時，請稍後重試';

  @override
  String get errorUnauthorized => '登入狀態已失效，請重新登入';

  @override
  String get errorForbidden => '沒有存取權限';

  @override
  String get errorCloudflareChallenge => '網站要求安全驗證，請完成驗證後重試';

  @override
  String get cloudflareVerifyTitle => '安全驗證';

  @override
  String get cloudflareVerifyHint => '請完成下方的 Cloudflare 驗證，通過後會自動返回';

  @override
  String get cloudflareNoticeBody => '網站要求安全驗證，訊息檢查已暫停。請開啟應用程式並完成驗證';

  @override
  String get errorNotFound => '內容不存在或已被刪除';

  @override
  String get errorServer => '伺服器出錯了，請稍後重試';

  @override
  String errorMaintenance(int minutes) {
    return '真白白舔毛中，還剩 $minutes 分鐘就好啦';
  }

  @override
  String errorWithStatus(int code, String message) {
    return '$message（HTTP $code）';
  }

  @override
  String get errorParse => '頁面解析失敗，站點可能已改版';

  @override
  String get errorUnknown => '發生未知錯誤，請稍後重試';

  @override
  String get previousPage => '上一頁';

  @override
  String get nextPage => '下一頁';

  @override
  String get menu => '選單';

  @override
  String get detail => '詳情';

  @override
  String get noContentMessage => '- 空空如也 -';

  @override
  String get noMoreContentTip => '沒有更多啦~';

  @override
  String levelLimitMessage(Object level) {
    return '等級 $level 以上使用者才能存取';
  }

  @override
  String levelLimitAndCostMessage(Object cost, Object level) {
    return '等級 $level 以上使用者才能存取，將消耗 ${cost}G';
  }

  @override
  String get easyRefreshDragText => '下拉重新整理';

  @override
  String get easyRefreshArmedText => '放開重新整理';

  @override
  String get easyRefreshReadyText => '重新整理中...';

  @override
  String get easyRefreshProcessingText => '重新整理中...';

  @override
  String get easyRefreshProcessedText => '重新整理成功';

  @override
  String get easyRefreshNoMoreText => '沒有更多了';

  @override
  String get easyRefreshFailedText => '重新整理失敗';

  @override
  String get easyRefreshMessageText => '上次重新整理時間: %T';

  @override
  String get easyRefreshFooterDragText => '上拉載入更多';

  @override
  String get easyRefreshFooterArmedText => '放開載入更多';

  @override
  String get easyRefreshFooterReadyText => '載入中...';

  @override
  String get easyRefreshFooterProcessingText => '載入中...';

  @override
  String get easyRefreshFooterProcessedText => '載入成功';

  @override
  String get easyRefreshFooterNoMoreText => '沒有更多了';

  @override
  String get easyRefreshFooterFailedText => '載入失敗';

  @override
  String get easyRefreshFooterMessageText => '上次載入時間: %T';

  @override
  String get startReading => '開始閱讀';

  @override
  String costMessage(Object cost) {
    return '購買目前章節將消耗 ${cost}G';
  }

  @override
  String get pay => '支付';

  @override
  String get isPaying => '支付中...';

  @override
  String get coin => '金幣';

  @override
  String get fan => '粉絲';

  @override
  String get id => 'ID';

  @override
  String get signIn => '簽到';

  @override
  String get hasSignedIn => '今日已打卡';

  @override
  String get license => '開源協議';

  @override
  String get close => '關閉';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '確認';

  @override
  String get themeMode => '主題模式';

  @override
  String get lightMode => '日間模式';

  @override
  String get dartMode => '夜間模式';

  @override
  String get systemMode => '跟隨系統';

  @override
  String get themeColor => '主題顏色';

  @override
  String get primaryColor => '主色調';

  @override
  String get wheelColor => '自訂';

  @override
  String get reset => '重設';

  @override
  String get collapse => '收合';

  @override
  String get expand => '展開';

  @override
  String get logout => '登出';

  @override
  String get logoutPrompt => '將清除本機儲存的資料，包括但不限於登入資訊和歷史記錄，確定要登出嗎?';

  @override
  String get about => '關於';

  @override
  String get currentVersion => '目前版本';

  @override
  String get projectHomepage => '專案主頁';

  @override
  String get websiteHomepage => '網站主頁';

  @override
  String get copied => '已複製';

  @override
  String get fontSize => '文字大小';

  @override
  String get switchAccounts => '切換帳號';

  @override
  String get deleteAccount => '刪除帳號';

  @override
  String get readerPaper => '背景';

  @override
  String get readerPaperTheme => '跟隨主題';

  @override
  String get readerPaperColor => '純色';

  @override
  String get readerPaperBuiltin => '內置背景';

  @override
  String get readerPaperImage => '自定義圖片';

  @override
  String get readerPaperPickImage => '選擇圖片';

  @override
  String get readerPaperFitCrop => '裁切鋪滿';

  @override
  String get readerPaperFitContain => '完整顯示';

  @override
  String get readerPaperFitStretch => '拉伸鋪滿';

  @override
  String get readerPaperLetterbox => '留白顏色';

  @override
  String get readerPaperBlur => '圖片模糊';

  @override
  String get readerPaperGrayscale => '黑白程度';

  @override
  String get readerPaperDark => '深色背景';

  @override
  String get readerPaperVineYellow => '米黃羊皮紙';

  @override
  String get readerTextColorAuto => '文字顏色跟隨背景';

  @override
  String get readerDirection => '閱讀方向';

  @override
  String get readerDirectionVertical => '上下捲動';

  @override
  String get readerDirectionLtr => '左右翻頁（從左往右）';

  @override
  String get readerDirectionRtl => '左右翻頁（從右往左）';

  @override
  String get readerDirectionPerNovel => '僅對本作品生效';

  @override
  String get readerDirectionPerNovelHint => '其它作品仍使用全域設定';

  @override
  String get autoNextChapter => '連續翻章';

  @override
  String get autoNextChapterHint => '讀到章節末尾繼續翻頁時自動進入下一章';

  @override
  String get noPreviousChapter => '已經是第一章了';

  @override
  String get noNextChapter => '已經是最後一章了';

  @override
  String get readerMarginHorizontal => '左右留白';

  @override
  String get volumeKeysPageTurn => '音量鍵翻頁';

  @override
  String get volumeKeysPageTurnHint => '閱讀時按音量鍵翻上一頁/下一頁';

  @override
  String get readerShowOriginalBlank => '顯示原文空白';

  @override
  String get readerShowOriginalBlankHint => '按原文顯示段落之間的空行（預設隱藏）';

  @override
  String get readerFirstLineIndent => '首行縮進';

  @override
  String get readerFirstLineIndentHint => '段落首行縮進兩字；原文已有空格的段落保持原樣';

  @override
  String get readerSettings => '閱讀設定';

  @override
  String get zhVariant => '簡繁轉換';

  @override
  String get zhVariantHint => '只轉換可閱讀的內容（標題、正文、簡介等），不影響界面文字';

  @override
  String get zhVariantNone => '不轉換';

  @override
  String get zhVariantSimplified => '一律轉換成簡體';

  @override
  String get zhVariantTraditional => '一律轉換成繁體';

  @override
  String get novelBriefLinkInApp => '鏈接用應用內打開';

  @override
  String get novelBriefLinkInAppHint => '關閉時簡介和正文裡的鏈接用系統瀏覽器打開';

  @override
  String get settingsHideR17 => '屏蔽 R17 作品';

  @override
  String get settingsHideR17Hint => '列表裡不顯示帶 R17 標籤的作品';

  @override
  String get readerShowChapterActions => '閱讀頁懸浮按鈕';

  @override
  String get readerShowChapterActionsHint => '呼出底欄時在底欄上方顯示點讚 / 分享 / 打賞按鈕';

  @override
  String get readerAllowTextSelection => '長按複製文字';

  @override
  String get readerAllowTextSelectionHint => '長按正文可選擇並複製';

  @override
  String get readerLongPressImage => '長按圖片全螢幕查看';

  @override
  String get readerLongPressImageHint => '關閉後點擊圖片即可全螢幕查看';

  @override
  String get readerMarginVertical => '上下留白';

  @override
  String get addAnAccount => '新增帳號';

  @override
  String get novelComments => '小說評論';

  @override
  String get chapterComments => '章節評論';

  @override
  String get reply => '回覆';

  @override
  String viewMoreReplies(Object count) {
    return '查看更多回覆 ($count)';
  }

  @override
  String get jumpTo => '跳轉到';

  @override
  String get theme => '主題';

  @override
  String get logs => '日誌';

  @override
  String get copyLogs => '複製日誌';

  @override
  String get clearLogs => '清空日誌';

  @override
  String get logsCleared => '日誌已清空';

  @override
  String get noLogs => '暫無日誌';

  @override
  String get logsCurrentRun => '本次執行';

  @override
  String get logsHistory => '歷史日誌';

  @override
  String logsSelectedCount(Object count) {
    return '已選 $count 項';
  }

  @override
  String get selectAllLogs => '全選';

  @override
  String get deleteLogs => '刪除';

  @override
  String deleteLogsConfirm(Object count) {
    return '將刪除選中的 $count 天日誌，確定嗎?';
  }

  @override
  String get shareLogs => '分享';

  @override
  String get exportLogs => '匯出';

  @override
  String get clearAllLogs => '清空所有日誌';

  @override
  String get clearAllLogsConfirm => '將刪除歷史日誌和本次執行的日誌，此操作不可復原，確定嗎?';

  @override
  String get noHistoryLogs => '暫無歷史日誌';

  @override
  String get logsDeleted => '已刪除選中的日誌';

  @override
  String get logFileSubject => '真白萌日誌';

  @override
  String get logSaved => '日誌已儲存';

  @override
  String get searchHint => '搜尋小說';

  @override
  String get initialPage => '初始頁面';

  @override
  String get initialPageHint => '已儲存，下次啟動生效';

  @override
  String get hexColor => '顏色代碼';

  @override
  String get language => '語言';

  @override
  String get languageSystem => '跟隨系統';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageZhHant => '繁體中文';

  @override
  String get languageEn => 'English';

  @override
  String get filterOptions => '篩選';

  @override
  String get filterAll => '全部';

  @override
  String get translatedWork => '翻譯';

  @override
  String get sortBy => '排序';

  @override
  String get tagFilter => '標籤';

  @override
  String get dumpFilterForm => '抓取篩選表單（除錯）';

  @override
  String get dumpRecentUpdates => '抓取最近更新（除錯）';

  @override
  String dumpFilterFormDone(Object count) {
    return '已抓取 $count 項，見日誌';
  }

  @override
  String get dumpHomeSections => '抓取首頁板塊（除錯）';

  @override
  String get announcement => '公告';

  @override
  String get novelRecommendation => '小說推薦';

  @override
  String get searchHistory => '搜尋歷史';

  @override
  String get clearAll => '全部清空';

  @override
  String get seeMore => '查看更多';

  @override
  String get forumRecommendation => '論壇推薦';

  @override
  String get dumpCollectProbe => '抓取收藏/隨機介面（除錯）';

  @override
  String get dumpProbe => '安全探測介面（除錯）';

  @override
  String get randomRecommendation => '隨機推薦';

  @override
  String get refresh => '刷新';

  @override
  String get dumpCollectForm => '抓取收藏按鈕結構（除錯）';

  @override
  String get operationFailed => '操作失敗，請重試';

  @override
  String get homeRefreshInterval => '首頁刷新頻率';

  @override
  String get never => '不重新整理';

  @override
  String get immediately => '立即重新整理';

  @override
  String everyMinutes(Object minutes) {
    return '隔$minutes分鐘';
  }

  @override
  String get saved => '已儲存';

  @override
  String get refreshed => '已重新整理';

  @override
  String get rememberHomeTab => '記住首頁子頁面';

  @override
  String get rememberHomeTabHint => '切回首頁時停留在上次的分頁';

  @override
  String get continueReading => '上次讀到';

  @override
  String autoSignInDone(Object count) {
    return '已自動簽到 $count 個帳號';
  }

  @override
  String get alreadySignedIn => '今日已打卡';

  @override
  String get signInNothingToDo => '沒有可簽到的帳號';

  @override
  String get history => '歷史記錄';

  @override
  String get clearHistory => '清空歷史';

  @override
  String get autoSignIn => '自動簽到';

  @override
  String get autoSignInDescription => '每天首次開啟時替所有已登入帳號簽到';

  @override
  String get checkUpdate => '檢查版本更新';

  @override
  String get autoCheckUpdate => '自動檢查更新';

  @override
  String get updateAvailable => '發現新版本';

  @override
  String get newVersion => '新版本';

  @override
  String get download => '下載';

  @override
  String get chapterDownloaded => '已下載';

  @override
  String get latestVersion => '已是最新版本';

  @override
  String get noReleaseYet => '暫未發布版本';

  @override
  String get reduceMotion => '無動畫模式';

  @override
  String get einkNoticeTitle => '已開啟無動畫模式';

  @override
  String get einkNoticeBody => '偵測到目前裝置是電子書閱讀器，已自動開啟「無動畫模式」。';

  @override
  String get reduceMotionDescription => '關閉頁面轉場、翻頁與工具列等動畫，並把閱讀方向改為左右翻頁（從左往右）';

  @override
  String get doubleBackToExit => '連按兩次返回退出';

  @override
  String get doubleBackToExitDescription => '開啟後需連續按兩次返回鍵才退出 App';

  @override
  String get pressAgainToExit => '再按一次返回退出';

  @override
  String get restoreHomeTabOnLaunch => '啟動時恢復上次分頁';

  @override
  String get restoreHomeTabOnLaunchHint => '關閉時每次開啟 App 都從「翻譯」開始';

  @override
  String get backupTitle => '備份與恢復';

  @override
  String get backupExport => '導出備份';

  @override
  String get backupExportHint => '把所有帳號、設定、閱讀進度和自訂背景圖匯出成備份檔案（.zip）';

  @override
  String get backupImport => '導入備份';

  @override
  String get backupImportHint => '選擇備份檔案（.zip）並輸入密碼恢復';

  @override
  String get backupShareAccount => '分享當前賬號';

  @override
  String get backupShareAccountHint => '只導出當前登錄的賬號（口令加密）';

  @override
  String get backupPassword => '設置密碼';

  @override
  String get backupPasswordHint => '備份密碼（至少 4 位）';

  @override
  String get backupContentHint => '粘貼備份內容';

  @override
  String get backupActivated => '備份已恢復，賬號已就緒';

  @override
  String backupImported(Object count) {
    return '已恢復 $count 個賬號';
  }

  @override
  String get backupNoAccount => '當前沒有登錄的賬號';

  @override
  String get backupFailed => '備份操作失敗';

  @override
  String get backupSaveFile => '保存為文件';

  @override
  String get backupPickFile => '選擇備份文件';

  @override
  String get backupSaved => '備份已保存';

  @override
  String get backupNotice =>
      '備份檔案是壓縮包，內含帳號 cookie、閱讀進度、自訂背景圖和 WebDAV 設定，請妥善保管；匯入後建議重啟 App 讓帳號生效。';

  @override
  String get probeCommentEditor => '抓取評論編輯器（表情/@/圖片）（除錯）';

  @override
  String get comment => '評論';

  @override
  String get commentBold => '加粗';

  @override
  String get commentStrike => '刪除線';

  @override
  String get commentQuote => '引用';

  @override
  String get commentLink => '鏈接';

  @override
  String get commentLinkText => '鏈接文字';

  @override
  String get commentLinkInsert => '插入';

  @override
  String get commentEmoji => '表情';

  @override
  String get commentMention => '@用戶';

  @override
  String get commentPreview => '預覽';

  @override
  String get commentImage => '圖片';

  @override
  String get commentImageHint => '圖片鏈接';

  @override
  String get commentImageByUrl => '網絡圖片（填鏈接）';

  @override
  String get commentImageUpload => '上傳圖片';

  @override
  String get commentImageUploadHint => '每張圖手續費 5G';

  @override
  String get commentImageUploadFailed => '圖片上傳失敗';

  @override
  String get commentMentionHint => '搜索用戶名';

  @override
  String get commentMentionEmpty => '沒有找到用戶';

  @override
  String get commentDelete => '刪除評論';

  @override
  String get commentDeleted => '已刪除';

  @override
  String get commentDeleteFailed => '刪除失敗，請稍後重試';

  @override
  String get commentReport => '舉報';

  @override
  String get commentReportReason => '舉報理由';

  @override
  String get commentReportEmpty => '舉報理由不能為空';

  @override
  String get commentReported => '舉報成功';

  @override
  String get commentReportFailed => '舉報失敗，請稍後重試';

  @override
  String get send => '發送';

  @override
  String get commentInputHint => '說點什麼…';

  @override
  String get commentEmpty => '評論內容不能為空';

  @override
  String get commentFailed => '評論失敗，請稍後重試';

  @override
  String get commentPosted => '評論成功';

  @override
  String get reward => '打賞';

  @override
  String get rewardTaxTitle => '稅率：';

  @override
  String get rewardTaxPrincipal => '本金 (G)';

  @override
  String get rewardTaxAmount => '稅金 (G)';

  @override
  String get rewardAmountHint => '金額';

  @override
  String get rewardFailed => '打賞失敗，請檢查登入狀態或網絡';

  @override
  String get authExpiredTitle => '登錄已過期';

  @override
  String get authExpiredHint => '登錄狀態已失效，請重新登錄後再繼續使用。';

  @override
  String get authExpiredRelogin => '去登錄';

  @override
  String get cacheClean => '緩存清理';

  @override
  String get cacheCleared => '緩存已清理';

  @override
  String get clear => '清理';

  @override
  String get readerPageTurn => '翻頁動畫';

  @override
  String get readerPageTurnNone => '默認';

  @override
  String get readerPageTurnCover => '覆蓋';

  @override
  String get readerPageTurnCurl => '景深';

  @override
  String get readerPageTurnPeel => '仿真';

  @override
  String get readerPageTurnTranslate => '平移';

  @override
  String get readerPageTurnCoverFade => '覆蓋（透明）';

  @override
  String get webDavSyncTitle => 'WebDAV 同步';

  @override
  String get webDavSyncSubtitle => '透過 WebDAV 同步設定、閱讀進度與帳號資料';

  @override
  String get webDavConfigTitle => 'WebDAV 設定';

  @override
  String get webDavAddress => 'WebDAV 位址';

  @override
  String get webDavAddressHint => 'https://example.com/dav/';

  @override
  String get webDavUsername => '使用者名稱';

  @override
  String get webDavUsernameHint => 'WebDAV 使用者名稱';

  @override
  String get webDavPassword => '密碼';

  @override
  String get webDavPasswordHint => 'WebDAV 密碼';

  @override
  String get webDavSyncPassword => '同步密碼';

  @override
  String get webDavSyncPasswordHint => '首次設定後一直用於加密雲端快照';

  @override
  String get webDavSyncPasswordWarning => '同步密碼不會上傳到雲端；修改後舊快照將無法解密。';

  @override
  String get webDavTestConnection => '測試連線';

  @override
  String get webDavTestSuccess => '連線成功';

  @override
  String get webDavTestFailed => '連線失敗';

  @override
  String get webDavSave => '儲存';

  @override
  String get webDavMoreSettings => '更多同步設定';

  @override
  String get webDavConfigSaved => 'WebDAV 設定已儲存';

  @override
  String get webDavInvalidConfig => '請填寫 WebDAV 位址與同步密碼';

  @override
  String get webDavConnection => '連線';

  @override
  String get webDavMode => '同步模式';

  @override
  String get webDavModeRealtime => '即時';

  @override
  String get webDavModeDataSaver => '節流';

  @override
  String get webDavModeManual => '僅手動';

  @override
  String get webDavModeRealtimeHint => '修改後約 15 秒上傳，最長 30 秒結算';

  @override
  String get webDavModeDataSaverHint => '修改後最多合併 30 分鐘再上傳';

  @override
  String get webDavModeManualHint => '只有點擊同步才會執行';

  @override
  String get webDavRetention => '備份保留';

  @override
  String get webDavRetentionAll => '所有平台';

  @override
  String get webDavRetentionPerPlatform => '每個平台';

  @override
  String get webDavRetentionHint => '每個平台各自保留的數量';

  @override
  String get webDavScope => '同步範圍';

  @override
  String get webDavScopeHint => '取消勾選的資料不會上傳，也不會被雲端覆蓋';

  @override
  String get webDavScopeAppSettings => '應用程式設定';

  @override
  String get webDavScopeReaderSettings => '閱讀設定';

  @override
  String get webDavScopeProgress => '閱讀進度';

  @override
  String get webDavScopeReadingHistory => '閱讀紀錄';

  @override
  String get webDavScopeSearchHistory => '搜尋紀錄';

  @override
  String get webDavScopeAccounts => '帳號與 Cookie';

  @override
  String get webDavScopeFonts => '自訂字體';

  @override
  String get webDavScopePaper => '自訂背景圖片';

  @override
  String get webDavLogs => '同步日誌';

  @override
  String get webDavTasks => '同步任務';

  @override
  String get webDavForceUpload => '強制上傳本機';

  @override
  String get webDavForceUploadTitle => '強制上傳本機？';

  @override
  String get webDavForceUploadConfirm => '將把本機資料作為最新備份上傳，並覆蓋雲端較新的版本。';

  @override
  String get webDavRestore => '從雲端還原';

  @override
  String get webDavRestoreTitle => '選擇雲端備份';

  @override
  String get webDavRestoreConfirmTitle => '還原雲端備份？';

  @override
  String webDavRestoreConfirm(Object platform, Object version) {
    return '將使用 $platform 平台版本 $version 的快照覆蓋本機資料。';
  }

  @override
  String get webDavRestoreEmpty => '雲端沒有可用備份';

  @override
  String get webDavSyncNow => '立即同步';

  @override
  String get webDavPending => '待同步';

  @override
  String get webDavSynced => '已同步';

  @override
  String get webDavSyncing => '同步中';

  @override
  String get webDavSyncFailedShort => '同步失敗';

  @override
  String get webDavNotConfigured => '未設定';

  @override
  String get webDavSyncErrorTitle => 'WebDAV 同步失敗';

  @override
  String get webDavRetry => '重試';

  @override
  String get webDavViewTasks => '查看任務';

  @override
  String get webDavLastSync => '上次同步';

  @override
  String get webDavNeverSynced => '尚未同步';

  @override
  String get webDavAdvancedSection => '同步設定';

  @override
  String get syncTaskTitle => '同步任務';

  @override
  String get syncTaskCurrent => '目前任務';

  @override
  String get syncTaskHistory => '最近任務';

  @override
  String get syncTaskEmpty => '暫無同步任務';

  @override
  String get syncLogTitle => '同步日誌';

  @override
  String get syncLogEmpty => '暫無同步日誌';

  @override
  String get syncLogClear => '清除日誌';

  @override
  String get syncLogClearConfirmTitle => '清除同步日誌？';

  @override
  String get syncLogClearConfirm => '將清除本機儲存的所有同步日誌。';

  @override
  String get syncLogSuccess => '成功';

  @override
  String get syncLogFailed => '失敗';

  @override
  String get syncLogFile => '檔案';

  @override
  String get syncLogVersion => '版本';

  @override
  String get syncLogPlatform => '平台';

  @override
  String get syncLogDuration => '耗時';

  @override
  String get syncLogError => '錯誤';

  @override
  String get syncTaskStatusRunning => '進行中';

  @override
  String get syncTaskStatusCompleted => '已完成';

  @override
  String get syncTaskStatusFailed => '失敗';

  @override
  String get syncTaskStatusCanceled => '已取消';

  @override
  String get syncTaskActionSync => '同步';

  @override
  String get syncTaskActionUpload => '上傳';

  @override
  String get syncTaskActionDownload => '下載';

  @override
  String get syncTaskActionForceUpload => '強制上傳';

  @override
  String get syncTaskActionRestore => '還原備份';

  @override
  String get syncTaskTriggerManual => '手動';

  @override
  String get syncTaskTriggerStartup => '啟動';

  @override
  String get syncTaskTriggerResume => '回到前景';

  @override
  String get syncTaskTriggerPause => '切到背景';

  @override
  String get syncTaskTriggerChange => '資料變更';

  @override
  String get syncTaskTriggerImport => '匯入備份';

  @override
  String get syncTaskTriggerForce => '強制上傳';

  @override
  String get syncTaskTriggerRestore => '還原備份';

  @override
  String get syncTaskTriggerRecovery => '恢復上傳狀態';

  @override
  String get syncLogDirectionUpload => '上傳';

  @override
  String get syncLogDirectionDownload => '下載';

  @override
  String get syncLogDirectionCheck => '檢查';

  @override
  String get syncLogDirectionDelete => '清理';

  @override
  String get syncPlatformUnknown => '未知平台';

  @override
  String get syncErrorNotConfigured => 'WebDAV 尚未設定完成';

  @override
  String get syncErrorAuth => '驗證失敗，請檢查 WebDAV 使用者名稱或密碼';

  @override
  String get syncErrorForbidden => '伺服器拒絕存取，請檢查 WebDAV 權限';

  @override
  String get syncErrorNotFound => 'WebDAV 位址或目錄不存在';

  @override
  String get syncErrorConflict => '遠端檔案狀態衝突';

  @override
  String get syncErrorMethodNotAllowed => '此 WebDAV 服務不支援同步所需的方法';

  @override
  String get syncErrorInsufficientStorage => 'WebDAV 空間不足';

  @override
  String get syncErrorTimeout => '連線逾時，請稍後重試';

  @override
  String get syncErrorNetwork => '網路連線失敗';

  @override
  String get syncErrorProtocol => 'WebDAV 回傳了無法識別的回應';

  @override
  String get syncErrorServer => 'WebDAV 伺服器錯誤';

  @override
  String get syncErrorPassword => '同步密碼錯誤或雲端快照無法解密';

  @override
  String get syncErrorFormat => '雲端快照格式不受支援或已損壞';

  @override
  String get syncErrorUnknown => '發生未知錯誤';

  @override
  String get syncLogActionPrune => '清理舊備份';

  @override
  String get syncPhasePreparing => '準備中';

  @override
  String get syncPhaseChecking => '檢查遠端';

  @override
  String get syncPhaseBuilding => '產生快照';

  @override
  String get syncPhaseUploading => '上傳快照';

  @override
  String get syncPhasePruning => '清理舊備份';

  @override
  String get syncPhaseCompleted => '已完成';

  @override
  String get syncPhaseUpToDate => '已是最新';

  @override
  String get syncPhaseDownloading => '下載快照';

  @override
  String get syncPhaseApplying => '套用快照';

  @override
  String get syncPhaseFailed => '失敗';

  @override
  String get syncLogPrivacyNote =>
      '日誌不會記錄 WebDAV 位址、帳號、密碼、同步密碼、Cookie 或帳號列表；失敗只記錄錯誤類別。';

  @override
  String get syncLogActionConfig => '連線設定';

  @override
  String get syncTaskTriggerConfig => '設定';

  @override
  String syncLogRemoteCount(Object count) {
    return '遠端快照 $count 個';
  }

  @override
  String syncLogCount(Object count) {
    return '數量 $count 項';
  }

  @override
  String syncLogVersionPair(Object local, Object remote) {
    return '本機 v$local · 遠端 v$remote';
  }

  @override
  String get syncLogBytes => '大小（位元組）';

  @override
  String get syncLogStateStarted => '開始同步';

  @override
  String get syncLogStateScheduled => '已安排自動同步';

  @override
  String get syncLogStateRecovered => '已確認上次上傳';

  @override
  String get syncLogStateRemoteListed => '已讀取遠端快照';

  @override
  String get syncLogStateRemoteEmpty => '雲端沒有快照';

  @override
  String get syncLogStateDownloaded => '快照下載完成';

  @override
  String get syncLogStateApplied => '快照套用完成';

  @override
  String get syncLogStateSnapshotBuilt => '快照產生完成';

  @override
  String get syncLogStateUploaded => '快照上傳完成';

  @override
  String get syncLogStateLatestUploading => '開始更新 latest';

  @override
  String get syncLogStateLatestUploaded => 'latest 更新完成';

  @override
  String get syncLogStateLatestUploadFailed => 'latest 更新失敗';

  @override
  String get syncLogStatePruned => '舊備份清理完成';

  @override
  String get syncLogStatePruneFailed => '清理舊備份失敗';

  @override
  String get syncLogStateTested => '連線測試';

  @override
  String get syncLogStateResult => '同步記錄';

  @override
  String get historyOpenRecords => '開啟記錄';

  @override
  String get historyReadingRecords => '閱讀記錄';

  @override
  String get historyKindNovel => '小說';

  @override
  String get historyKindPost => '帖子';

  @override
  String get historyKindWeb => '網頁';

  @override
  String get historyNoOpenRecords => '還沒有開啟記錄';

  @override
  String get historyNoReadingRecords => '還沒有閱讀記錄';

  @override
  String historyPageOf(Object page, Object total) {
    return '第 $page/$total 頁';
  }

  @override
  String historyScrollProgress(Object percent) {
    return '滾動 $percent%';
  }

  @override
  String historyUntitledNovel(Object id) {
    return '小說 $id';
  }

  @override
  String get noticePushSettings => '消息推送';

  @override
  String get noticePushEnable => '啓用消息推送';

  @override
  String get noticePushEnableHint => '後台檢查小説更新、系統消息和回覆';

  @override
  String get noticePushAllAccounts => '推送所有賬號';

  @override
  String get noticePushAllAccountsHint => '每個賬號單獨檢查；通知標題會顯示賬號名';

  @override
  String get noticePushTypes => '推送類型';

  @override
  String get noticePushNovelUpdate => '小説更新';

  @override
  String get noticePushSystem => '系統消息';

  @override
  String get noticePushReply => '回覆';

  @override
  String get noticePushInterval => '檢查間隔';

  @override
  String get noticePushHideContent => '隱藏通知正文';

  @override
  String get noticePushHideContentHint => '只顯示消息類型和數量';

  @override
  String get noticePushBackground => '後台保活';

  @override
  String get noticePushBackgroundHint => '保持後台檢查；系統允許時重新啟動後自動恢復。';

  @override
  String get noticePushBackgroundUnsupported => '當前平台不支持後台保活';

  @override
  String get noticePushBatteryOptimization => '忽略電池優化';

  @override
  String get noticePushBatteryOptimizationOn => '已允許後台運行';

  @override
  String get noticePushBatteryOptimizationOff => '未允許；切到其它 App 可能被系統暫停';

  @override
  String get noticePushAllow => '允許';

  @override
  String get noticePushNotificationPermission => '通知權限';

  @override
  String get noticePushNotificationPermissionOn => '已授權';

  @override
  String get noticePushNotificationPermissionOff => '未授權';

  @override
  String get noticePushNotificationGrant => '授權';

  @override
  String get noticePushBackgroundTitle => '真白萌消息';

  @override
  String get noticePushBackgroundText => '正在檢查小説更新、系統消息和回覆';

  @override
  String get noticePushChannelNovel => '小説更新';

  @override
  String get noticePushChannelSystem => '系統消息';

  @override
  String get noticePushChannelReply => '回覆';

  @override
  String get noticePushChannelDesc => '消息推送通知';

  @override
  String get noticePushChannelBackground => '消息推送後台服務';

  @override
  String get noticePushChannelBackgroundDesc => '保持消息檢查';

  @override
  String noticePushNewMessages(Object count) {
    return '$count 條新消息';
  }

  @override
  String noticePushBatchTitle(Object count, Object type) {
    return '$type（$count 條）';
  }

  @override
  String noticePushReplyBody(Object content, Object name) {
    return '$name 回覆了你：$content';
  }

  @override
  String get noticePushOpenNotificationSettings => '打開系統通知設置';

  @override
  String get noticePushTest => '發送測試通知';

  @override
  String get noticePushTestTitle => '測試通知';

  @override
  String get noticePushTestBody => '消息推送已啓用';

  @override
  String get noticePushTestSent => '測試通知已發送';

  @override
  String get noticePushNoAccount => '當前沒有登錄賬號';

  @override
  String get noticePushPermissionDenied => '通知權限未授予，請在系統設置中允許';

  @override
  String get noticePushBackgroundRunning => '後台保活運行中';

  @override
  String get homeWidgetRecentReading => '最近閲讀';

  @override
  String get homeWidgetEmptyFavorites => '還沒有收藏小説';

  @override
  String get homeWidgetEmptyUpdates => '還沒有最近更新';

  @override
  String get homeWidgetEmptyReading => '還沒有閲讀記錄';

  @override
  String get homeWidgetOpen => '打開真白萌查看';

  @override
  String get webDavRestoreLoginCookies => '還原登入 Cookie';

  @override
  String get webDavRestoreLoginCookiesHint =>
      '備份始終包含登入 Cookie；還原時本機已有可用登入的帳號不會被覆蓋。關閉後還原時完全不動本機登入 Cookie。';

  @override
  String get webDavRestoreLoginProtected => '本機已有可用登入的帳號會保留，不會被快照裏的 Cookie 覆蓋。';

  @override
  String get webDavRestoreLoginDisabled => '本次還原不會恢復登入 Cookie。';

  @override
  String get readerPaperFixedTurnBackground => '翻頁時固定背景圖案';

  @override
  String get readerPaperFixedTurnBackgroundHint =>
      '僅覆蓋、景深、平移生效。關閉：新頁背景圖案隨翻頁覆蓋舊頁；開啟：背景圖案固定不動（原樣式）。';

  @override
  String get syncErrorCanceled => '同步已取消';

  @override
  String get syncLogStateCanceled => '已取消';

  @override
  String get ohosBackgroundProtection => '後台保護（鴻蒙實驗性）';

  @override
  String get ohosBackgroundHint =>
      '資料長時任務與畫中畫會增加耗電；常駐通知不能保證進程存活。下載與定位互斥，其他方式可疊加。';

  @override
  String get ohosBackgroundDownload => '模擬下載';

  @override
  String get ohosBackgroundDownloadHint =>
      '重複使用系統資料傳輸長時任務，與真實下載/同步共用任務；會顯示後台運行卡。';

  @override
  String get ohosBackgroundLocation => '模擬定位';

  @override
  String get ohosBackgroundLocationHint => '需要定位權限；不收集、不上傳位置，僅用於系統後台保活。';

  @override
  String get ohosBackgroundPip => '模擬畫中畫';

  @override
  String get ohosBackgroundPipHint => '裝置支援時在後台顯示小視窗，用於保持進程存活。';

  @override
  String get ohosBackgroundNotification => '常駐通知';

  @override
  String get ohosBackgroundNotificationHint => '只顯示一條持續通知；不等同於長時任務，系統仍可能回收進程。';

  @override
  String get ohosBackgroundLocationDenied => '未獲得定位權限，未開啟模擬定位';

  @override
  String get syncLogStateCanceling => '正在取消';

  @override
  String get announcementEmpty => '還沒有公告';

  @override
  String get announcementContentEmpty => '公告內容為空';

  @override
  String get retry => '重試';

  @override
  String get historyKindAnnouncement => '公告';

  @override
  String get forum => '論壇';

  @override
  String get forumSearchHint => '搜尋論壇';

  @override
  String get forumPostSearchHint => '搜尋帖子標題';

  @override
  String get forumPinned => '置頂';

  @override
  String get forumFollow => '關注';

  @override
  String get forumFollowed => '已關注';

  @override
  String get forumOnlyAuthor => '只看樓主';

  @override
  String get forumPost => '帖子';

  @override
  String get forumSortReplies => '依回覆';

  @override
  String get forumSortPublished => '依發佈';

  @override
  String get forumNoForums => '還沒有論壇';

  @override
  String get forumNoPosts => '還沒有帖子';

  @override
  String get forumNoComments => '還沒有評論';

  @override
  String get forumTypeChat => '雜談';

  @override
  String get forumTypeWater => '水貼';

  @override
  String get forumTypeTranslation => '翻譯';

  @override
  String get forumTypeCoin => '撒幣';

  @override
  String get forumRefinement => '精華';

  @override
  String get loadMore => '載入更多';

  @override
  String get historyKindForum => '論壇';

  @override
  String get forumStatFollow => '關注';

  @override
  String get forumStatPosts => '帖子';

  @override
  String get forumStatViews => '閱讀';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get like => '點讚';

  @override
  String get unlike => '取消點讚';

  @override
  String get rating => '評分';

  @override
  String get collect => '收藏';

  @override
  String get uncollect => '取消收藏';

  @override
  String get share => '分享';

  @override
  String get rewardSuccess => '打賞成功';

  @override
  String get ratingHint => '對 #頂樓 評分，會消耗自身積分';

  @override
  String get ratingScore => '金幣評分';

  @override
  String get ratingRange => '評分範圍 10~30';

  @override
  String get ratingReason => '理由';

  @override
  String get ratingReasonHint => '評分理由';

  @override
  String get ratingSendNotice => '發送評分提醒';

  @override
  String get ratingSuccess => '評分成功';

  @override
  String get ratingFailed => '評分失敗';

  @override
  String get ratingReasonEmpty => '請填寫評分理由';

  @override
  String get novelFavorites => '小說收藏';

  @override
  String get forumFavorites => '論壇收藏';

  @override
  String get uncollectConfirm => '確定取消這個收藏嗎？';

  @override
  String get syncPhasePublishing => '發佈最新備份';

  @override
  String get syncCancelUnavailable => '目前階段不可取消';

  @override
  String get paywallTitle => '付費章節';

  @override
  String get paywallBookLabel => '書名：';

  @override
  String get paywallChapterLabel => '章節：';

  @override
  String get payNow => '立即打錢';

  @override
  String get payConfirmTitle => '金幣支付';

  @override
  String payConfirmMessage(Object cost) {
    return '確定要支付 $cost 金幣嗎？';
  }

  @override
  String readerLevelRequired(int level) {
    return '目前帳號等級不足，需要等級 $level 以上才能閱讀';
  }

  @override
  String get readerLevelRequiredUnknown => '目前帳號等級不足，暫時無法閱讀本章';

  @override
  String get forumNewPost => '發帖';

  @override
  String get forumPostSettings => '帖子設定';

  @override
  String get forumPostEdit => '編輯帖子';

  @override
  String get forumPostTitleHint => '請輸入標題';

  @override
  String get forumPostBodyHint => '請輸入正文';

  @override
  String get forumPostType => '分類';

  @override
  String get forumPostTypeChat => '雜談';

  @override
  String get forumPostTypeWater => '水帖';

  @override
  String get forumPostTypeTranslation => '翻譯';

  @override
  String get forumPostTypeGiveaway => '撒幣';

  @override
  String get forumPostHb => '撒幣總額';

  @override
  String get forumPostSplit => '分發人數';

  @override
  String get forumPostRate => '獲得率';

  @override
  String get forumPostCost => '門票';

  @override
  String get forumPostPublish => '發佈';

  @override
  String get forumPostSave => '儲存';

  @override
  String get forumPostPublished => '發帖成功';

  @override
  String get forumPostTitleEmpty => '標題不能為空';

  @override
  String get forumPostBodyEmpty => '正文不能為空';

  @override
  String get forumPostCloseNotice => '關閉訊息';

  @override
  String get forumPostOpenNotice => '開啟訊息';

  @override
  String get forumPostSetLevel => '設定等級限制';

  @override
  String get forumPostEditLevel => '修改等級限制';

  @override
  String get forumPostUnlimitLevel => '解除等級限制';

  @override
  String get forumPostSetCost => '設定付費限制';

  @override
  String get forumPostEditCost => '修改付費限制';

  @override
  String get forumPostUnlimitCost => '解除付費限制';

  @override
  String get forumPostDelete => '刪除帖子';

  @override
  String get forumPostDeleteConfirm => '確定刪除這個帖子嗎？';

  @override
  String get forumPostDeleteSuccess => '帖子已刪除';

  @override
  String get forumPostLevelPrompt => '限制等級（1~9）';

  @override
  String get forumPostCostPrompt => '付費積分';

  @override
  String get draftRestore => '快取救我';

  @override
  String get draftRestoreConfirm => '確定要用快取內容覆蓋目前內容？';

  @override
  String get draftNoCache => '沒有快取';

  @override
  String get readerSettingsLocal => '本地設定';

  @override
  String get readerSettingsOnline => '線上設定';

  @override
  String get readerSettingsOnlineHint => '線上設定會儲存到站點帳號，不影響本地閱讀設定。';

  @override
  String get save => '儲存';

  @override
  String get submit => '提交';

  @override
  String get siteFormNoOptions => '暫無可選項';

  @override
  String get siteFormRequired => '請填寫';

  @override
  String get add => '新增';

  @override
  String get search => '搜尋';

  @override
  String get myItems => '我的物品';

  @override
  String get myItemsSort => '排序';

  @override
  String get myItemsQuantity => '數量';

  @override
  String get useAll => '全部使用';

  @override
  String get noItems => '暫無物品';

  @override
  String get myStyles => '我的樣式';

  @override
  String get noStyles => '暫無樣式';

  @override
  String get noRecords => '暫無記錄';

  @override
  String get editPrice => '修改價格';

  @override
  String get price => '價格';

  @override
  String get itemAuction => '道具拍賣';

  @override
  String get styleAuction => '樣式拍賣';

  @override
  String get authApply => '權限申請';

  @override
  String get novelApply => '小說申請';

  @override
  String get forumApply => '論壇申請';

  @override
  String get unsealApply => '解封申請';

  @override
  String get myReports => '我的檢舉';

  @override
  String get myApplications => '我的申請';

  @override
  String get forumPaywallTitle => '付費貼文';

  @override
  String get forumPaywallPostLabel => '貼文：';

  @override
  String get forumPaywallCostPrefix => '購買本帖將消耗';

  @override
  String get autoCleanImage => '自動清理圖片';

  @override
  String get autoCleanImageHint => '超過設定時間未查看的圖片快取會自動刪除';

  @override
  String get autoCleanImageInterval => '自動清理間隔';

  @override
  String get sixHours => '6 小時';

  @override
  String get twelveHours => '12 小時';

  @override
  String get oneDay => '1 天';

  @override
  String get threeDays => '3 天';

  @override
  String get sevenDays => '7 天';

  @override
  String get fifteenDays => '15 天';

  @override
  String get thirtyDays => '30 天';

  @override
  String get webDavQrImport => '掃碼匯入';

  @override
  String get webDavQrExport => '匯出二維碼';

  @override
  String get webDavQrTitle => 'WebDAV 設定二維碼';

  @override
  String get webDavQrPin => '驗證碼';

  @override
  String get webDavQrWarning =>
      '包含 WebDAV 位址、使用者名稱、密碼和同步密碼，請勿截圖或分享；另一台裝置掃描後需要輸入上方驗證碼。';

  @override
  String get webDavQrScanTitle => '掃描 WebDAV 二維碼';

  @override
  String get webDavQrScanHint => '將相機對準另一台裝置上的 WebDAV 設定二維碼';

  @override
  String get webDavQrPinPrompt => '輸入 6 位驗證碼';

  @override
  String get webDavQrPinHint => '請輸入另一台裝置顯示的驗證碼';

  @override
  String get webDavQrInvalid => '不是有效的 WebDAV 設定二維碼';

  @override
  String get webDavQrWrongPin => '驗證碼錯誤，或二維碼已損壞';

  @override
  String get webDavQrUnsupported => '二維碼版本過新，請更新應用';

  @override
  String get webDavQrMalformed => '二維碼內容損壞';

  @override
  String get webDavQrCameraUnavailable => '相機不可用';

  @override
  String get webDavQrImportConfirm => '匯入 WebDAV 設定？';

  @override
  String get webDavQrImportConfirmHint =>
      '將使用二維碼中的位址、使用者名稱、密碼和同步密碼；其他同步設定保持不變。';

  @override
  String get webDavQrImported => '已匯入 WebDAV 設定';

  @override
  String get webDavQrCopyPin => '複製驗證碼';

  @override
  String get webDavQrCopied => '已複製驗證碼';

  @override
  String get importAction => '匯入';

  @override
  String get pinShortcutAction => '加到桌面';

  @override
  String get pinShortcutSent => '已請求加到桌面';

  @override
  String get pinShortcutFailed => '無法加入桌面捷徑';

  @override
  String get homeWidgetForumFavorites => '論壇收藏 · 論壇';

  @override
  String get homeWidgetPostFavorites => '論壇收藏 · 帖子';

  @override
  String get homeWidgetEmptyForumFavorites => '還沒有收藏論壇';

  @override
  String get homeWidgetEmptyPostFavorites => '還沒有收藏帖子';

  @override
  String get readerSpacing => '間距';

  @override
  String get readerPageTurnReduceMotionOpen => '前往無動畫設定';

  @override
  String get readerPageTurnReduceMotionHint =>
      '已開啟「無動畫模式」，請在「更多 → 設定 → 無動畫模式」中關閉';

  @override
  String get readerLineHeight => '行高';

  @override
  String get readerFont => '字體';

  @override
  String get readerFontSystem => '系統預設';

  @override
  String get readerFontCustom => '匯入的字體';

  @override
  String get readerFontImport => '匯入字體檔案（.ttf / .otf）';

  @override
  String get readerFontRemove => '刪除已匯入的字體';

  @override
  String get readerAutoDownload => '自動下載讀過的章節';

  @override
  String get readerAutoDownloadHint => '打開章節時儲存到「下載」，沒有網絡也能重看';

  @override
  String get appLinks => '用本應用程式開啟真白萌連結';

  @override
  String get appLinksEnabledHint =>
      '已開啟：在其他應用程式點按 masiro.me、masi.ro 連結會直接進入本應用程式';

  @override
  String get appLinksDisabledHint => '未開啟：點按進入系統設定，開啟「開啟支援的連結」，再於「新增連結」勾選全部網址';

  @override
  String get appLinksUnknownHint =>
      '在其他應用程式點按 masiro.me、masi.ro 連結時可選擇本應用程式；點按進入系統設定';

  @override
  String get appLinksOpenFailed => '無法開啟系統設定';

  @override
  String get settingsGroupAppearance => '外觀與語言';

  @override
  String get settingsGroupReading => '閱讀';

  @override
  String get settingsGroupNavigation => '首頁與導覽';

  @override
  String get settingsGroupLinks => '連結';

  @override
  String get settingsGroupAccount => '帳戶與通知';

  @override
  String get settingsGroupData => '資料與維護';

  @override
  String get readerOther => '其他';

  @override
  String get readerPageTurnInstant => '無動畫';

  @override
  String get readerPageTurnInstantHint =>
      '點擊和滑動都直接換頁。要關閉全部動畫，請到「更多 → 設定 → 無動畫模式」';

  @override
  String get favoritesSortRecentRead => '依閱讀紀錄';

  @override
  String get favoritesSortUpdated => '依更新時間';

  @override
  String get favoritesSortTitle => '依書名';

  @override
  String get favoritesSortSite => '網站順序';

  @override
  String get favoritesFilterAll => '全部';

  @override
  String get favoritesFilterRead => '讀過';

  @override
  String get favoritesFilterUnread => '沒讀過';

  @override
  String favoritesCount(int count) {
    return '共 $count';
  }

  @override
  String get settingsNovelDetailBackground => '小說詳情頁封面背景';

  @override
  String get settingsNovelDetailBackgroundHint => '開啟後詳情頁頂部顯示封面背景；關閉後恢復普通頁面';

  @override
  String get settingsNovelDetailBackgroundTop => '詳情頁背景延伸到頂欄';

  @override
  String get settingsNovelDetailBackgroundTopHint =>
      '開啟後狀態欄和頂欄顯示封面背景，頂欄文字和狀態圖示變白';

  @override
  String get settingsEinkPageFlash => '電子書翻頁閃爍';

  @override
  String get settingsEinkPageFlashHint => '每次翻頁後全螢幕閃白一次，適合墨水屏';

  @override
  String get chapterExpandAll => '全部展開';

  @override
  String get chapterCollapseAll => '全部收起';

  @override
  String get chapterReverseOrder => '倒序排列';

  @override
  String get chapterRestoreOrder => '正序排列';

  @override
  String get backToTop => '返回頂部';

  @override
  String get updatePopupTitle => '更新內容';

  @override
  String get updatePopupDontRemind => '之後不再提醒';

  @override
  String get settingsUpdatePopupTitle => '更新內容彈窗';

  @override
  String get settingsUpdatePopupStatusOn => '目前：新版本首次開啟時提醒';

  @override
  String get settingsUpdatePopupStatusOff => '目前：已開啟之後不再提醒';

  @override
  String get settingsUpdatePopupResetAction => '重設';

  @override
  String get settingsUpdatePopupResetConfirmTitle => '重設更新內容提醒';

  @override
  String get settingsUpdatePopupResetConfirmMessage =>
      '重設後目前版本不會補彈；下個新版本首次開啟時會重新顯示更新內容。';

  @override
  String get settingsUpdatePopupResetDone => '已重設更新內容提醒';

  @override
  String get updateGithubDownload => 'GitHub 下載';

  @override
  String get updateInAppDownload => '軟體內下載';

  @override
  String get updateNoMatchingAsset => '目前平台找不到對應安裝包，請使用 GitHub 下載';

  @override
  String get updateDownloading => '正在下載更新';

  @override
  String get updateVerifying => '正在驗證安裝包';

  @override
  String get updateDownloadComplete => '下載完成，正在開啟安裝包';

  @override
  String get updateVerifyFailed => '安裝包驗證失敗，請重新下載';

  @override
  String get updateOpenFailed => '無法開啟下載的檔案，請手動選擇開啟方式';

  @override
  String get copyText => '複製';

  @override
  String get selectAll => '全選';

  @override
  String get searchInChapter => '文內搜尋';

  @override
  String get searchWeb => '網絡搜尋';

  @override
  String get searchInChapterHint => '輸入關鍵字搜尋本章';

  @override
  String get searchInChapterEmpty => '沒有找到符合的內容';

  @override
  String get boundaryNextChapter => '下一章';

  @override
  String get boundaryPreviousChapter => '上一章';

  @override
  String get boundaryEnter => '進入';

  @override
  String get boundaryReleaseEnter => '放開進入';

  @override
  String get boundaryPullLeftEnter => '左拉進入';

  @override
  String get boundaryPullRightEnter => '右拉進入';

  @override
  String get boundaryPullUpEnter => '上拉進入';

  @override
  String get boundaryPullDownEnter => '下拉進入';

  @override
  String get boundaryPullLeftStay => '左拉維持';

  @override
  String get boundaryPullRightStay => '右拉維持';

  @override
  String get boundaryPullUpStay => '上拉維持';

  @override
  String get boundaryPullDownStay => '下拉維持';

  @override
  String get boundaryInThisChapter => '在本章';

  @override
  String get boundaryAboutToSwitch => '即將切換';

  @override
  String get boundarySwitching => '正在切換';

  @override
  String get favoritesView => '顯示方式';

  @override
  String get favoritesViewCard => '卡片';

  @override
  String get favoritesViewList => '清單';

  @override
  String get favoritesViewGrid => '封面格狀';

  @override
  String selectionCount(String count) {
    return '已選 $count';
  }

  @override
  String get clearSelection => '取消全選';

  @override
  String uncollectSelectedConfirm(String count) {
    return '將 $count 項移出收藏？';
  }

  @override
  String uncollectSelectedPartial(String failed) {
    return '$failed 項取消收藏失敗，已保留選取';
  }

  @override
  String get novelTypeOriginal => '原創';

  @override
  String get novelTypeTranslated => '翻譯';

  @override
  String get novelUpdated => '更新';

  @override
  String get novelStatComments => '評論';

  @override
  String get novelStatLikes => '讚好';

  @override
  String get novelStatCollections => '收藏';

  @override
  String get novelStatViews => '閱讀';

  @override
  String get novelSource => '原作';

  @override
  String get novelStatusOngoing => '連載中';

  @override
  String get novelStatusCompleted => '已完結';

  @override
  String get novelOrderCollections => '按收藏數';

  @override
  String get novelOrderWords => '按字數';

  @override
  String get novelLength => '字數';

  @override
  String novelLengthValue(String words, String chapters) {
    return '$words 字 · 共 $chapters 話';
  }

  @override
  String get readerWritingMode => '文字方向';

  @override
  String get readerWritingModeHorizontal => '橫排';

  @override
  String get readerWritingModeVertical => '直排';

  @override
  String get readerDirectionVerticalWritingHint => '直排時只能左右翻頁，直行的順序與翻頁方向一致';

  @override
  String get systemLibraryMissingTitle => '缺少系統元件';

  @override
  String get systemLibraryMpv => '• libmpv：朗讀（TTS）無法播放聲音。';

  @override
  String get systemLibraryEspeak => '• espeak-ng：朗讀的「系統引擎」無法使用，線上語音不受影響。';

  @override
  String get systemLibraryXdgOpen => '• xdg-open：無法自動開啟下載好的更新檔。';

  @override
  String get systemLibraryOthersFine => '其他功能不受影響。';

  @override
  String get systemLibraryInstallHint => '請在終端機執行以下指令，然後重新啟動應用程式：';

  @override
  String get systemLibraryInstallGeneric => '請用系統的套件管理工具安裝以上元件，然後重新啟動應用程式。';

  @override
  String get systemLibraryShowInstall => '查看安裝方法';

  @override
  String novelDetailCachedAt(String time) {
    return '顯示的是 $time 儲存的內容';
  }

  @override
  String get readerExitTitle => '離開閱讀';

  @override
  String get readerExitMessage => '要離開閱讀模式嗎？閱讀進度會自動儲存。';

  @override
  String get readerOpenNovelDetail => '小說詳情';

  @override
  String get readerLiked => '已點讚';

  @override
  String get readerUnliked => '已取消點讚';

  @override
  String get readerReward => '打賞';

  @override
  String get siteRanking => '排行榜';

  @override
  String get siteGacha => '扭蛋';

  @override
  String get giveawayTotal => '總金幣';

  @override
  String get giveawayCount => '發放數量';

  @override
  String get giveawayEach => '每份';

  @override
  String get giveawayRate => '獲得率';

  @override
  String get giveawayRemaining => '剩餘數量';

  @override
  String giveawayWon(String amount) {
    return '獲得 $amount';
  }

  @override
  String get readerMoreComments => '載入更多評論';

  @override
  String get readerShowEndComments => '章末評論區';

  @override
  String get readerShowEndCommentsHint => '在每章最後顯示評論';

  @override
  String get readerEndCommentsClosed => '已關閉，可在閱讀設定中重新開啟';

  @override
  String get desktopAutostart => '開機自動啟動';

  @override
  String get desktopAutostartHint => '登入系統後自動開啟真白萌。';

  @override
  String userPageNotFound(String name) {
    return '沒有找到「$name」的用戶主頁';
  }

  @override
  String get novelReadCache => '讀過自動儲存的章節';

  @override
  String get downloadedNovels => '已下載的小說';

  @override
  String get downloadedNovelsHint => '手動下載的不算快取，只能在下載管理裡刪除';

  @override
  String get manage => '管理';

  @override
  String get trayStartTts => '開始朗讀';

  @override
  String get trayResumeTts => '繼續播放';

  @override
  String get trayPauseTts => '暫停播放';

  @override
  String get ttsNothingToResume => '沒有可繼續播放的聽書';

  @override
  String get ttsTitle => '聽書與 TTS';

  @override
  String get ttsCardSubtitle => '語音來源、語速、音色與自訂語音';

  @override
  String get ttsSource => '語音來源';

  @override
  String get ttsSourceOnline => '線上自然音';

  @override
  String get ttsSourceSystem => '系統引擎';

  @override
  String get ttsSourceCustom => '自訂';

  @override
  String get ttsSourceOnlineHint => '免金鑰線上自然音，中日韓自動切換音色。正文會傳送到線上語音服務；沒有網路時會失敗。';

  @override
  String get ttsSourceSystemHint => '使用本機系統 TTS，正文不會傳送到線上語音服務；裝置需要安裝對應的語音包。';

  @override
  String get ttsSourceCustomHint =>
      '使用你填寫的 SSML 語音服務。服務網址、音色、金鑰等資訊會隨 WebDAV 和完整備份同步。';

  @override
  String get ttsKeepPlaying => '離開閱讀頁後繼續播放';

  @override
  String get ttsKeepPlayingOn => '離開閱讀頁後繼續聽書，懸浮條隱藏，可用系統媒體通知控制。';

  @override
  String get ttsKeepPlayingOff => '離開閱讀頁時停止聽書。';

  @override
  String get ttsRate => '朗讀語速';

  @override
  String get ttsOnlineVoices => '線上音色';

  @override
  String get ttsOnlineVoicesHint => '每列對應正文語言；預設會依語言自動選擇。';

  @override
  String get ttsEngine => '語音引擎';

  @override
  String get ttsNoVoiceList => '沒有讀取到系統語音清單，將使用系統預設語音。';

  @override
  String get ttsVoiceAuto => '自動';

  @override
  String get ttsVoiceFemale => '女聲';

  @override
  String get ttsVoiceMale => '男聲';

  @override
  String get ttsLangChinese => '中文';

  @override
  String get ttsLangJapanese => '日文';

  @override
  String get ttsLangKorean => '韓文';

  @override
  String get ttsLangOther => '英文 / 其他';

  @override
  String get ttsCustomTitle => '自訂 SSML 語音';

  @override
  String get ttsCustomHint =>
      '以下所有欄位（包括服務網址、金鑰、音色）都會儲存在本機設定中，並納入 WebDAV 同步和完整備份。';

  @override
  String get ttsCustomEndpoint => '服務網址（HTTPS）';

  @override
  String get ttsCustomVoiceId => '音色 ID';

  @override
  String get ttsCustomLocale => '語言 / Locale';

  @override
  String get ttsCustomName => '顯示名稱';

  @override
  String get ttsCustomAuth => '驗證方式';

  @override
  String get ttsCustomAuthNone => '不驗證';

  @override
  String get ttsCustomAuthAzure => 'Azure 語音金鑰（Ocp-Apim-Subscription-Key）';

  @override
  String get ttsCustomKey => '存取金鑰';

  @override
  String get ttsCustomFormat => '音訊格式';

  @override
  String get ttsCustomReady => '目前狀態：已設定，可從目前章節開始朗讀';

  @override
  String get ttsCustomIncomplete => '目前狀態：尚未設定完成';

  @override
  String get ttsLoadingVoice => '正在載入語音…';

  @override
  String get ttsOverlayTitle => '系統懸浮控制條';

  @override
  String get ttsOverlayHint => '在系統桌面顯示聽書控制條；預設關閉。開啟時需要授予懸浮視窗權限。';

  @override
  String get ttsPlay => '播放';

  @override
  String get ttsPause => '暫停';

  @override
  String get ttsStop => '停止';

  @override
  String get ttsStart => '開始聽書';

  @override
  String get ttsStopReading => '停止聽書';

  @override
  String get ttsLongPressHint => '長按進入聽書設定';

  @override
  String get ttsSlower => '減速';

  @override
  String get ttsFaster => '加速';

  @override
  String get ttsPreviousSegment => '上一段';

  @override
  String get ttsNextSegment => '下一段';

  @override
  String get ttsPlaying => '播放中';

  @override
  String get ttsPaused => '已暫停';

  @override
  String get ttsDefaultTitle => '真白萌聽書';

  @override
  String get ttsChannelHint => '聽書語音播放控制';

  @override
  String get ttsChapterUnavailable => '目前章節暫時無法朗讀';

  @override
  String get ttsNoText => '目前章節沒有可朗讀的內容';

  @override
  String get ttsUnsupported => '目前平台暫不支援聽書';

  @override
  String get ttsVoiceMissingTitle => '缺少語音包';

  @override
  String ttsVoiceMissingBody(Object languages) {
    return '系統沒有安裝「$languages」語音包，朗讀可能沒有聲音或唸錯。';
  }

  @override
  String get ttsVoiceMissingHint => '請在系統的文字轉語音設定中安裝語音包，或在聽書設定中改用線上自然音。';

  @override
  String get ttsVoiceMissingContinue => '仍要朗讀';

  @override
  String get ttsVoiceMissingOpenSystem => '系統語音設定';

  @override
  String get ttsVoiceMissingOpenApp => '聽書設定';

  @override
  String get ttsErrorNoText => '這一段沒有可朗讀的文字';

  @override
  String get ttsErrorOnlineData => '線上語音傳回了無效的資料';

  @override
  String get ttsErrorOnlineLoad => '線上語音載入失敗';

  @override
  String get ttsErrorTooLong => '單段語音超過快取上限';

  @override
  String get ttsErrorOnlineCut => '線上音源沒有讀完這一段，請檢查網路後重試';

  @override
  String get ttsErrorOnlineConnect => '線上音源連線失敗，請檢查網路後重試';

  @override
  String get ttsErrorSystemNoAudio => '系統語音合成沒有產生有效的音訊檔';

  @override
  String ttsErrorSystem(Object detail) {
    return '系統語音合成失敗：$detail';
  }

  @override
  String get ttsErrorNeedEspeak => 'Linux 系統語音合成需要安裝 espeak-ng 或 espeak';

  @override
  String get ttsErrorCustomHttps => '自訂 TTS 網址必須是 HTTPS';

  @override
  String get ttsErrorCustomVoice => '自訂 TTS 需要填寫音色和語言';

  @override
  String get ttsErrorCustomKey => '自訂 TTS 需要填寫存取金鑰';

  @override
  String ttsErrorCustomHttp(Object code) {
    return '自訂語音服務傳回 HTTP $code';
  }

  @override
  String get ttsErrorCustomNoAudio => '自訂語音服務沒有傳回音訊';

  @override
  String get ttsErrorCustomTimeout => '自訂語音服務要求逾時';

  @override
  String ttsErrorCustomFailed(Object detail) {
    return '自訂語音服務要求失敗：$detail';
  }

  @override
  String get ttsErrorCustomSetup => '請先設定自訂 TTS 的服務網址、音色和語言';

  @override
  String get closeWindowTitle => '關閉真白萌';

  @override
  String get closeWindowMessage => '請選擇關閉視窗時的動作。';

  @override
  String get closeWindowRemember => '記住我的選擇';

  @override
  String get closeWindowMinimize => '最小化到系統匣';

  @override
  String get closeWindowExit => '結束程式';

  @override
  String get closeBehaviorTitle => '關閉視窗行為';

  @override
  String get closeBehaviorAsk => '每次關閉視窗時詢問';

  @override
  String get closeBehaviorMinimize => '已記住：最小化到系統匣';

  @override
  String get closeBehaviorExit => '已記住：結束程式';

  @override
  String get closeBehaviorResetDone => '已恢復為每次關閉都詢問';

  @override
  String get desktopSyncTitle => 'WebDAV 同步';

  @override
  String get desktopSyncing => 'WebDAV 同步中';

  @override
  String get desktopSyncUploading => 'WebDAV 同步中：上傳';

  @override
  String get desktopSyncDownloading => 'WebDAV 同步中：下載';

  @override
  String get desktopDownloadTitle => '離線下載';

  @override
  String get undo => '復原';

  @override
  String get readerChapterList => '章節列表';

  @override
  String get readerSearchInChapter => '文內搜尋';

  @override
  String readerCreatedAt(Object time) {
    return '建立 $time';
  }

  @override
  String readerUpdatedAt(Object time) {
    return '更新 $time';
  }

  @override
  String get readerLikeFailed => '按讚失敗，請檢查登入狀態或網路';

  @override
  String readerLinkCopied(Object link) {
    return '已複製連結：$link';
  }

  @override
  String get rewardAmountInvalid => '請輸入大於 0 的整數金額';

  @override
  String get usageGuide => '使用說明';

  @override
  String get changelog => '更新日誌';

  @override
  String get downloadsActive => '正在下載';

  @override
  String get downloadsNoActive => '暫無正在下載的小說';

  @override
  String get downloadsNoFinished => '還沒有已下載的小說';

  @override
  String get downloadStatusRunning => '下載中';

  @override
  String get downloadStatusFailed => '下載失敗';

  @override
  String get downloadFailedHint => '下載失敗，可點「繼續」重試';

  @override
  String get resume => '繼續';

  @override
  String get view => '查看';

  @override
  String get downloadDelete => '刪除下載';

  @override
  String get downloadNotFound => '沒有找到下載記錄';

  @override
  String get downloadNoChapters => '還沒有下載章節';

  @override
  String get downloadTextAndImages => '文字+圖';

  @override
  String get downloadTextOnly => '僅文字';

  @override
  String get downloadNotDownloaded => '未下載';

  @override
  String get placeholderText => '文字';

  @override
  String get emojiTabTieba => '貼吧';

  @override
  String get emojiTabSina => '新浪';

  @override
  String get ok => '確定';

  @override
  String get gachaFailed => '扭蛋失敗';

  @override
  String get gachaFailedRetry => '扭蛋失敗，請稍後重試';

  @override
  String get gachaResult => '扭蛋結果';

  @override
  String get gachaDone => '抽取完成';

  @override
  String get back => '返回';

  @override
  String get notice => '提示';

  @override
  String get gotIt => '知道了';

  @override
  String get gachaPool => '蛋池';

  @override
  String get gachaNoPool => '暫無蛋池';

  @override
  String get gachaDrawTen => '十連';

  @override
  String get gachaDrawHundred => '百連';

  @override
  String get gachaDrawOne => '單抽';

  @override
  String get gachaRecentRecords => '近期扭蛋記錄';

  @override
  String get wishingRecentRecords => '近期祈願記錄';

  @override
  String get wishingRecords => '祈願記錄';

  @override
  String get gachaRecords => '扭蛋記錄';

  @override
  String get wishingOffer => '投錢參拜';

  @override
  String get wishingCoinCount => '投幣數量（0-10）';

  @override
  String get wishingCoinHint => '預設不投，最多 10 枚';

  @override
  String get wishingCoinInvalid => '投幣金額必須在 0-10 之間';

  @override
  String get wishingFailed => '祈願失敗';

  @override
  String get wishingFailedRetry => '祈願失敗，請稍後重試';

  @override
  String get wishingResult => '祈願結果';

  @override
  String get wishingPool => '祈願池';

  @override
  String get wishing => '祈願';

  @override
  String get fortuneGreatBlessing => '大吉';

  @override
  String get fortuneBlessing => '吉';

  @override
  String get fortuneFutureBlessing => '末吉';

  @override
  String get fortuneSmallBlessing => '小吉';

  @override
  String get fortuneFutureSmallBlessing => '末小吉';

  @override
  String get fortuneCurse => '凶';

  @override
  String get buy => '購買';

  @override
  String get buyFailed => '購買失敗';

  @override
  String get buySuccess => '購買成功';

  @override
  String get buyFailedRetry => '購買失敗，請稍後重試';

  @override
  String get shopEmpty => '沒有找到商品';

  @override
  String get shopItemName => '道具名';

  @override
  String get historyPlayRecords => '播放記錄';

  @override
  String get historyNoPlayRecords => '暫無播放記錄';

  @override
  String get profileSettings => '個人設定';

  @override
  String get siteFeatures => '站點功能';

  @override
  String get downloadChapters => '下載章節';

  @override
  String get downloadContent => '下載內容：';

  @override
  String get downloadNoneAvailable => '沒有可下載的章節';

  @override
  String get downloadStart => '開始下載';

  @override
  String get blocked => '已屏蔽';

  @override
  String get blockedThisNovel => '這本小說已被屏蔽';

  @override
  String get blockedHint => '取消屏蔽後可重新查看。';

  @override
  String get unblock => '取消屏蔽';

  @override
  String get downloadAdded => '已加入下載';

  @override
  String get downloadAlreadyDone => '這些章節已經下載';

  @override
  String get downloadAddFailed => '加入下載失敗';

  @override
  String get rankingEmpty => '暫無排行資料';

  @override
  String get rewardTaxFormula => '1 + 1% × 本金';

  @override
  String get blockList => '屏蔽列表';

  @override
  String get done => '完成';

  @override
  String get blockListEmpty => '還沒有屏蔽任何小說';

  @override
  String get unknownAuthor => '未知作者';

  @override
  String get cacheCardHint => '查看各類快取佔用，按需清理';

  @override
  String get cacheDatabase => '資料庫（書架/進度）';

  @override
  String get cacheNotClearable => '不可清理';

  @override
  String get uiFont => '介面字體';

  @override
  String get uiFontUseReader => '使用閱讀自訂字體';

  @override
  String get uiFontImported => '匯入的介面字體';

  @override
  String get uiFontNoReaderFont => '（還沒有匯入閱讀字體）';

  @override
  String get uiFontImport => '匯入介面字體檔案（.ttf / .otf）';

  @override
  String get uiFontRemove => '刪除已匯入的介面字體';

  @override
  String get itemMegaphone => '小喇叭';

  @override
  String get userId => '使用者 ID';

  @override
  String get messageContent => '消息內容';

  @override
  String get itemRename => '改名';

  @override
  String get itemNewName => '新名稱';

  @override
  String get itemCurseTarget => '詛咒對象使用者ID';

  @override
  String get itemBuyNovelId => '購買小說ID';

  @override
  String get novelIdLabel => '小說 ID';

  @override
  String get itemMysteryBox => '神祕的禮物箱';

  @override
  String get webBack => '後退';

  @override
  String get webForward => '前進';

  @override
  String get webOpenInBrowser => '瀏覽器打開';

  @override
  String get forumStatusLoading => '讀取論壇狀態…';

  @override
  String get forumInfoFailed => '載入論壇資訊失敗';

  @override
  String get actionFailed => '操作失敗';

  @override
  String get collected => '已收藏';

  @override
  String get uncollected => '已取消收藏';

  @override
  String get collectStatusLoading => '讀取收藏狀態…';

  @override
  String get collectStatusFailed => '讀取收藏狀態失敗';

  @override
  String get blockThisNovel => '屏蔽這本小說';

  @override
  String get blockFailed => '屏蔽失敗';

  @override
  String get noUpdates => '暫無更新';

  @override
  String get allNovels => '全部小說';

  @override
  String get lightNovels => '日輕';

  @override
  String get rankingNovel => '小說排行';

  @override
  String get rankingForum => '論壇排行';

  @override
  String get rankingTranslator => '翻譯排行';

  @override
  String get rankingAuthor => '作者排行';

  @override
  String get rankingIdol => '愛抖露榜';

  @override
  String get rankingTycoon => '土豪榜';

  @override
  String get rankingNegative => '負豪榜';

  @override
  String get rankingBattle => '戰鬥榜';

  @override
  String get shopItems => '道具商城';

  @override
  String get shopStyles => '樣式商城';

  @override
  String get timeJustNow => '剛剛';

  @override
  String get timeYesterday => '昨天';

  @override
  String get uploadFailed => '上傳失敗';

  @override
  String get notLoggedIn => '未登入或登入已失效';

  @override
  String get ratingTooLong => '字數太多';

  @override
  String get ratingNoPermission => '權限不足';

  @override
  String get ratingNoBalance => '餘額不足';

  @override
  String get ratingTooLarge => '數額太大';

  @override
  String get ratingDailyLimit => '超過每日上限';

  @override
  String get ratingUnknown => '未知錯誤';

  @override
  String get filterOrderCollections => '按收藏數排序';

  @override
  String get filterOrderWords => '按字數排序';

  @override
  String get filterOrderUpdated => '按更新時間排序';

  @override
  String get tokenLikeFailed => '無法獲取點讚 token，請重新打開頁面';

  @override
  String get tokenCommentFailed => '無法獲取評論 token，請重新打開頁面';

  @override
  String get tokenUploadFailed => '無法獲取上傳 token';

  @override
  String get avatarNotSaved => '頭像未儲存，請重試';

  @override
  String get avatarSaveUnconfirmed => '頭像儲存結果確認失敗，請重試';

  @override
  String get backupInvalidFormat => '備份格式不正確';

  @override
  String get backupWrongPassword => '口令錯誤或資料損壞';

  @override
  String get novelIndex => '作品索引';

  @override
  String get updateInstallRejected => '系統沒有接受安裝請求';

  @override
  String get updateNoApp => '系統沒有可打開該檔案的應用';

  @override
  String get updateOpenUnsupported => '當前平台不支援打開檔案';

  @override
  String get loginDiagnostics => '登入診斷日誌';

  @override
  String get copyAndClose => '複製並關閉';

  @override
  String get cacheBackgroundImages => '背景圖片';

  @override
  String get cacheFonts => '字體快取';

  @override
  String downloadProgress(Object done, Object total) {
    return '已下載 $done/$total 章';
  }

  @override
  String downloadCurrent(Object title) {
    return '當前：$title';
  }

  @override
  String downloadDeleteConfirm(Object title) {
    return '確定刪除《$title》及其已下載的章節和圖片嗎？';
  }

  @override
  String chapterFallback(Object id) {
    return '章節 $id';
  }

  @override
  String gachaConfirm(Object coins, Object draw) {
    return '確定要花費$coins金幣$draw抽嗎？';
  }

  @override
  String buyConfirm(Object name, Object price, Object quantity) {
    return '確定購買“$name”嗎？\n數量:$quantity  價格:$price';
  }

  @override
  String shopBalance(Object balance) {
    return '餘額:$balance';
  }

  @override
  String shopMemo(Object memo) {
    return '賣方留言:$memo';
  }

  @override
  String shopItemInfo(Object price, Object quantity) {
    return '數量:$quantity  價格:$price';
  }

  @override
  String downloadSelected(Object selected, Object total) {
    return '已選 $selected/$total 章';
  }

  @override
  String blockedNovelTitle(Object title) {
    return '《$title》已被屏蔽';
  }

  @override
  String blockListCount(Object count) {
    return '已屏蔽 $count 本小說';
  }

  @override
  String unblockedCount(Object count) {
    return '已取消屏蔽 $count 本小說';
  }

  @override
  String unblockCount(Object count) {
    return '取消屏蔽（$count）';
  }

  @override
  String blockedNovelDone(Object title) {
    return '已屏蔽《$title》';
  }

  @override
  String timeMinutesAgo(Object count) {
    return '$count分鐘前';
  }

  @override
  String timeHoursAgo(Object count) {
    return '$count小時前';
  }

  @override
  String timeDaysAgo(Object count) {
    return '$count天前';
  }

  @override
  String timeMonthsAgo(Object count) {
    return '$count個月前';
  }

  @override
  String timeYearsAgo(Object count) {
    return '$count年前';
  }

  @override
  String downloadNotificationOne(Object title) {
    return '正在下載《$title》';
  }

  @override
  String downloadNotificationMany(Object count) {
    return '正在下載 $count 本小說';
  }

  @override
  String historyUntitledAnnouncement(Object id) {
    return '公告 $id';
  }

  @override
  String historyUntitledForum(Object id) {
    return '論壇 $id';
  }

  @override
  String historyUntitledPost(Object id) {
    return '帖子 $id';
  }

  @override
  String autostartWriteFailed(Object detail) {
    return '無法寫入 Windows 啟動項：$detail';
  }

  @override
  String waitSeconds(Object seconds) {
    return '$seconds 秒';
  }

  @override
  String paidCost(Object cost) {
    return '付費 $cost';
  }

  @override
  String daysCount(Object days) {
    return '$days天';
  }

  @override
  String get profile => '個人主頁';

  @override
  String get postsLoadFailed => '載入失敗';

  @override
  String get followed => '關注成功！';

  @override
  String get unfollowed => '取消關注成功!';

  @override
  String get userActionFailed => '操作失敗，請重試';

  @override
  String get tipSent => '打賞成功！';

  @override
  String get tipFailed => '打賞失敗，請重試';

  @override
  String get badges => '徽章';

  @override
  String get posts => '帖子';

  @override
  String get profileFollowing => '關注';

  @override
  String get profileBooks => '資歷';

  @override
  String get noBadges => '無';

  @override
  String get exp => '經驗值';

  @override
  String get profileDays => '資歷';

  @override
  String get tip => '打錢';

  @override
  String get unfollow => '取消關注';

  @override
  String get followUser => '+關注';

  @override
  String get noPosts => '無';

  @override
  String get noMorePosts => '已經沒有更多了';

  @override
  String get tapToLoadMore => '點擊載入更多';

  @override
  String get noUsers => '無';

  @override
  String get noBooks => '無';

  @override
  String get translatedNovels => '翻譯小說';

  @override
  String get originalNovels => '原創小說';

  @override
  String get imageUnreadable => '無法讀取這張圖片';

  @override
  String get cropFailed => '裁剪失敗，請重試';

  @override
  String get cropAvatar => '裁剪頭像';

  @override
  String get cropDone => '確定';

  @override
  String get cropHint => '拖動圖片調整位置，雙指或滾輪縮放，圓內為頭像範圍';

  @override
  String get avatarUploadFailed => '頭像上傳失敗，請重試';

  @override
  String get avatarSaveFailed => '頭像儲存失敗，請重試';

  @override
  String get profileNameHint => '使用者名稱和名稱由站點控制，App 目前只能修改頭像。';

  @override
  String get changeAvatar => '更換頭像';

  @override
  String get name => '名稱';

  @override
  String get saving => '儲存中…';

  @override
  String get avatarPickFirst => '先選擇並裁剪新頭像，再點擊提交。';

  @override
  String get messageField => '消息';

  @override
  String get systemNotices => '系統消息';

  @override
  String get noUnreadMessages => '沒有未讀消息';

  @override
  String get noMessages => '暫無消息';

  @override
  String get noMoreMessages => '沒有更多了';

  @override
  String get markedAllAsRead => '已全部標為已讀';

  @override
  String get messages => '消息';

  @override
  String get markAllRead => '全部已讀';

  @override
  String get showAll => '顯示全部';

  @override
  String get unreadOnly => '只看未讀';

  @override
  String get briefLinkNoWebView =>
      '當前版本未內置 WebView，無法使用應用內打開連結，請下載內置 WebView 的版本。';

  @override
  String get includeFontsInBackup => '備份包含字體（閱讀字體 / 介面字體）';

  @override
  String get backupFontsOmitted => '關閉後備份裡不含字體檔案';

  @override
  String get accent => '強調色';

  @override
  String get customColor => '自訂顏色';

  @override
  String get restartToApply => '修改後重啟應用生效';

  @override
  String get hdsNavTitle => '鴻蒙沉浸光感導航欄';

  @override
  String get hdsNavHint => '使用鴻蒙原生懸浮頁籤欄與沉浸光感\n需鴻蒙 6.1.0 以上（API 23+），修改後重啟應用生效';

  @override
  String get loginPageFailed => '登入頁載入失敗，請重試';

  @override
  String get loginNoCookies => '沒有讀取到登入 Cookie，請先完成登入';

  @override
  String get loginSaveFailed => '儲存登入狀態失敗，請重試';

  @override
  String get backToLogin => '返回登入';

  @override
  String get saveLogin => '儲存登入狀態';

  @override
  String get loginFieldsEmpty => '請輸入帳號和密碼';

  @override
  String get loginFormMissing => '未找到登入表單，請重試';

  @override
  String get loginInitFailed => '登入環境初始化失敗，請重試';

  @override
  String get register => '註冊';

  @override
  String get resetPassword => '重置密碼';

  @override
  String get networkErrorPleaseTryAgain => '網絡錯誤，稍後重試!';

  @override
  String get enterYourEmail => '請填寫電子信箱！';

  @override
  String get invalidEmailAddress => '電子信箱格式不正確！';

  @override
  String get verificationTimeout => '網絡驗證逾時，請重試';

  @override
  String get codeSent => '郵件發送成功!';

  @override
  String get couldNotSendTheCode => '郵件發送失敗!';

  @override
  String get enterYourAccount => '帳號不能為空!';

  @override
  String get fillInAllFields => '請填寫完整註冊資訊';

  @override
  String get passwordMismatch => '兩次輸入的密碼不一致';

  @override
  String get registered => '註冊成功!';

  @override
  String get registrationFailed => '系統錯誤,註冊失敗!';

  @override
  String get fillInAllResetFields => '請填寫完整重置資訊';

  @override
  String get passwordReset => '密碼重置成功!';

  @override
  String get passwordResetFailed => '系統錯誤,密碼重置失敗!';

  @override
  String get loginTimeout => '登入逾時，請重試';

  @override
  String get loginCookiesMissing => '登入成功但未讀取到登入 Cookie，請重試';

  @override
  String get activationCodeOptional => '啟用碼（可選）';

  @override
  String get rememberMe => '記住登入';

  @override
  String get showPassword => '顯示密碼';

  @override
  String get hidePassword => '隱藏密碼';

  @override
  String get nickname => '暱稱';

  @override
  String get email => '電子信箱';

  @override
  String get activationCode => '啟用碼';

  @override
  String get getActivationCode => '獲取啟用碼';

  @override
  String get repeatPassword => '請重複輸入密碼';

  @override
  String get account => '帳號';

  @override
  String get verificationCode => '驗證碼';

  @override
  String get getVerificationCode => '獲取驗證碼';

  @override
  String get newPassword => '新密碼';

  @override
  String get signUp => '註冊';

  @override
  String get forgotPassword => '忘記密碼 ?';

  @override
  String get goToSignUp => '去註冊';

  @override
  String get goToLogin => '去登入';

  @override
  String get verificationReloadFailed => '重新整理驗證頁失敗，請重試';

  @override
  String get cloudflareVerification => 'Cloudflare 安全驗證';

  @override
  String get reloadVerification => '重新整理驗證';

  @override
  String get webviewLogin => '純 WebView 登入';

  @override
  String get noNotes => '（無說明）';

  @override
  String get failedToLoadChangelog => '獲取更新日誌失敗，請檢查網絡';

  @override
  String get noChangelogYet => '暫無更新日誌';
}

/// The translations for Chinese, as used in Taiwan, using the Han script (`zh_Hant_TW`).
class AppLocalizationsZhHantTw extends AppLocalizationsZh {
  AppLocalizationsZhHantTw() : super('zh_Hant_TW');

  @override
  String get home => '首頁';

  @override
  String get otherImageCache => '其他圖片快取';

  @override
  String get avatarCache => '頭像快取';

  @override
  String get keepAvatarCache => '頭像快取不受自動清理影響';

  @override
  String get discover => '發現';

  @override
  String get quickMenu => '快捷選單';

  @override
  String get customize => '自訂';

  @override
  String get quickMenuCustomize => '自訂快捷選單';

  @override
  String get quickMenuEmpty => '尚未選擇快捷入口';

  @override
  String get quickMenuPickerHint => '選擇要顯示在「發現」頁的入口';

  @override
  String get restoreDefault => '恢復預設';

  @override
  String get favorites => '收藏';

  @override
  String get settings => '設定';

  @override
  String get more => '更多';

  @override
  String get showWindow => '顯示視窗';

  @override
  String get hideWindow => '隱藏視窗';

  @override
  String get exit => '結束';

  @override
  String get login => '登入';

  @override
  String get mobilePhoneLoginTip => '請在網頁中登入，登入成功後點擊右上角按鈕關閉目前頁面';

  @override
  String get desktopLoginTip =>
      '點擊下方按鈕會開啟本機安裝的 Chrome 或 Chromium，請手動輸入帳號密碼登入，本軟體偵測到登入成功後會自動關閉瀏覽器';

  @override
  String get chromePath => 'Chrome 或 Chromium 安裝位置:';

  @override
  String get chromeNotFound => '未偵測到 Chrome 或 Chromium 瀏覽器';

  @override
  String get author => '作者';

  @override
  String get translator => '翻譯';

  @override
  String get status => '狀態';

  @override
  String get originalBook => '原創';

  @override
  String get lastUpdated => '最近更新';

  @override
  String get brief => '簡介';

  @override
  String get errorTip => '出錯啦~';

  @override
  String get errorNetwork => '網路連線失敗，請檢查網路後重試';

  @override
  String get errorTimeout => '請求逾時，請稍後重試';

  @override
  String get errorUnauthorized => '登入狀態已失效，請重新登入';

  @override
  String get errorForbidden => '沒有存取權限';

  @override
  String get errorCloudflareChallenge => '網站要求安全驗證，請完成驗證後重試';

  @override
  String get cloudflareVerifyTitle => '安全驗證';

  @override
  String get cloudflareVerifyHint => '請完成下方的 Cloudflare 驗證，通過後會自動返回';

  @override
  String get cloudflareNoticeBody => '網站要求安全驗證，訊息檢查已暫停。請開啟應用程式並完成驗證';

  @override
  String get errorNotFound => '內容不存在或已被刪除';

  @override
  String get errorServer => '伺服器出錯了，請稍後重試';

  @override
  String errorMaintenance(int minutes) {
    return '真白白舔毛中，還剩 $minutes 分鐘就好啦';
  }

  @override
  String errorWithStatus(int code, String message) {
    return '$message（HTTP $code）';
  }

  @override
  String get errorParse => '頁面解析失敗，站點可能已改版';

  @override
  String get errorUnknown => '發生未知錯誤，請稍後重試';

  @override
  String get previousPage => '上一頁';

  @override
  String get nextPage => '下一頁';

  @override
  String get menu => '選單';

  @override
  String get detail => '詳情';

  @override
  String get noContentMessage => '- 空空如也 -';

  @override
  String get noMoreContentTip => '沒有更多啦~';

  @override
  String levelLimitMessage(Object level) {
    return '等級 $level 以上使用者才能存取';
  }

  @override
  String levelLimitAndCostMessage(Object cost, Object level) {
    return '等級 $level 以上使用者才能存取，將消耗 ${cost}G';
  }

  @override
  String get easyRefreshDragText => '下拉重新整理';

  @override
  String get easyRefreshArmedText => '放開重新整理';

  @override
  String get easyRefreshReadyText => '重新整理中...';

  @override
  String get easyRefreshProcessingText => '重新整理中...';

  @override
  String get easyRefreshProcessedText => '重新整理成功';

  @override
  String get easyRefreshNoMoreText => '沒有更多了';

  @override
  String get easyRefreshFailedText => '重新整理失敗';

  @override
  String get easyRefreshMessageText => '上次重新整理時間: %T';

  @override
  String get easyRefreshFooterDragText => '上拉載入更多';

  @override
  String get easyRefreshFooterArmedText => '放開載入更多';

  @override
  String get easyRefreshFooterReadyText => '載入中...';

  @override
  String get easyRefreshFooterProcessingText => '載入中...';

  @override
  String get easyRefreshFooterProcessedText => '載入成功';

  @override
  String get easyRefreshFooterNoMoreText => '沒有更多了';

  @override
  String get easyRefreshFooterFailedText => '載入失敗';

  @override
  String get easyRefreshFooterMessageText => '上次載入時間: %T';

  @override
  String get startReading => '開始閱讀';

  @override
  String costMessage(Object cost) {
    return '購買目前章節將消耗 ${cost}G';
  }

  @override
  String get pay => '支付';

  @override
  String get isPaying => '支付中...';

  @override
  String get coin => '金幣';

  @override
  String get fan => '粉絲';

  @override
  String get id => 'ID';

  @override
  String get signIn => '簽到';

  @override
  String get hasSignedIn => '今日已打卡';

  @override
  String get license => '開源協議';

  @override
  String get close => '關閉';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '確認';

  @override
  String get themeMode => '主題模式';

  @override
  String get lightMode => '日間模式';

  @override
  String get dartMode => '夜間模式';

  @override
  String get systemMode => '跟隨系統';

  @override
  String get themeColor => '主題顏色';

  @override
  String get primaryColor => '主色調';

  @override
  String get wheelColor => '自訂';

  @override
  String get reset => '重設';

  @override
  String get collapse => '收合';

  @override
  String get expand => '展開';

  @override
  String get logout => '登出';

  @override
  String get logoutPrompt => '將清除本機儲存的資料，包括但不限於登入資訊和歷史記錄，確定要登出嗎?';

  @override
  String get about => '關於';

  @override
  String get currentVersion => '目前版本';

  @override
  String get projectHomepage => '專案主頁';

  @override
  String get websiteHomepage => '網站主頁';

  @override
  String get copied => '已複製';

  @override
  String get fontSize => '文字大小';

  @override
  String get switchAccounts => '切換帳號';

  @override
  String get deleteAccount => '刪除帳號';

  @override
  String get readerPaper => '背景';

  @override
  String get readerPaperTheme => '跟隨主題';

  @override
  String get readerPaperColor => '純色';

  @override
  String get readerPaperBuiltin => '內置背景';

  @override
  String get readerPaperImage => '自定義圖片';

  @override
  String get readerPaperPickImage => '選擇圖片';

  @override
  String get readerPaperFitCrop => '裁切鋪滿';

  @override
  String get readerPaperFitContain => '完整顯示';

  @override
  String get readerPaperFitStretch => '拉伸鋪滿';

  @override
  String get readerPaperLetterbox => '留白顏色';

  @override
  String get readerPaperBlur => '圖片模糊';

  @override
  String get readerPaperGrayscale => '黑白程度';

  @override
  String get readerPaperDark => '深色背景';

  @override
  String get readerPaperVineYellow => '米黃羊皮紙';

  @override
  String get readerTextColorAuto => '文字顏色跟隨背景';

  @override
  String get readerDirection => '閱讀方向';

  @override
  String get readerDirectionVertical => '上下捲動';

  @override
  String get readerDirectionLtr => '左右翻頁（從左往右）';

  @override
  String get readerDirectionRtl => '左右翻頁（從右往左）';

  @override
  String get readerDirectionPerNovel => '僅對本作品生效';

  @override
  String get readerDirectionPerNovelHint => '其它作品仍使用全域設定';

  @override
  String get autoNextChapter => '連續翻章';

  @override
  String get autoNextChapterHint => '讀到章節末尾繼續翻頁時自動進入下一章';

  @override
  String get noPreviousChapter => '已經是第一章了';

  @override
  String get noNextChapter => '已經是最後一章了';

  @override
  String get readerMarginHorizontal => '左右留白';

  @override
  String get volumeKeysPageTurn => '音量鍵翻頁';

  @override
  String get volumeKeysPageTurnHint => '閱讀時按音量鍵翻上一頁/下一頁';

  @override
  String get readerShowOriginalBlank => '顯示原文空白';

  @override
  String get readerShowOriginalBlankHint => '按原文顯示段落之間的空行（預設隱藏）';

  @override
  String get readerFirstLineIndent => '首行縮進';

  @override
  String get readerFirstLineIndentHint => '段落首行縮進兩字；原文已有空格的段落保持原樣';

  @override
  String get readerSettings => '閱讀設定';

  @override
  String get zhVariant => '簡繁轉換';

  @override
  String get zhVariantHint => '只轉換可閱讀的內容（標題、正文、簡介等），不影響界面文字';

  @override
  String get zhVariantNone => '不轉換';

  @override
  String get zhVariantSimplified => '一律轉換成簡體';

  @override
  String get zhVariantTraditional => '一律轉換成繁體';

  @override
  String get novelBriefLinkInApp => '鏈接用應用內打開';

  @override
  String get novelBriefLinkInAppHint => '關閉時簡介和正文裡的鏈接用系統瀏覽器打開';

  @override
  String get settingsHideR17 => '屏蔽 R17 作品';

  @override
  String get settingsHideR17Hint => '列表裡不顯示帶 R17 標籤的作品';

  @override
  String get readerShowChapterActions => '閱讀頁懸浮按鈕';

  @override
  String get readerShowChapterActionsHint => '呼出底欄時在底欄上方顯示點讚 / 分享 / 打賞按鈕';

  @override
  String get readerAllowTextSelection => '長按複製文字';

  @override
  String get readerAllowTextSelectionHint => '長按正文可選擇並複製';

  @override
  String get readerLongPressImage => '長按圖片全螢幕查看';

  @override
  String get readerLongPressImageHint => '關閉後點擊圖片即可全螢幕查看';

  @override
  String get readerMarginVertical => '上下留白';

  @override
  String get addAnAccount => '新增帳號';

  @override
  String get novelComments => '小說評論';

  @override
  String get chapterComments => '章節評論';

  @override
  String get reply => '回覆';

  @override
  String viewMoreReplies(Object count) {
    return '查看更多回覆 ($count)';
  }

  @override
  String get jumpTo => '跳轉到';

  @override
  String get theme => '主題';

  @override
  String get logs => '日誌';

  @override
  String get copyLogs => '複製日誌';

  @override
  String get clearLogs => '清空日誌';

  @override
  String get logsCleared => '日誌已清空';

  @override
  String get noLogs => '暫無日誌';

  @override
  String get logsCurrentRun => '本次執行';

  @override
  String get logsHistory => '歷史日誌';

  @override
  String logsSelectedCount(Object count) {
    return '已選 $count 項';
  }

  @override
  String get selectAllLogs => '全選';

  @override
  String get deleteLogs => '刪除';

  @override
  String deleteLogsConfirm(Object count) {
    return '將刪除選中的 $count 天日誌，確定嗎?';
  }

  @override
  String get shareLogs => '分享';

  @override
  String get exportLogs => '匯出';

  @override
  String get clearAllLogs => '清空所有日誌';

  @override
  String get clearAllLogsConfirm => '將刪除歷史日誌和本次執行的日誌，此操作不可復原，確定嗎?';

  @override
  String get noHistoryLogs => '暫無歷史日誌';

  @override
  String get logsDeleted => '已刪除選中的日誌';

  @override
  String get logFileSubject => '真白萌日誌';

  @override
  String get logSaved => '日誌已儲存';

  @override
  String get searchHint => '搜尋小說';

  @override
  String get initialPage => '初始頁面';

  @override
  String get initialPageHint => '已儲存，下次啟動生效';

  @override
  String get hexColor => '顏色代碼';

  @override
  String get language => '語言';

  @override
  String get languageSystem => '跟隨系統';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageZhHant => '繁體中文';

  @override
  String get languageEn => 'English';

  @override
  String get filterOptions => '篩選';

  @override
  String get filterAll => '全部';

  @override
  String get translatedWork => '翻譯';

  @override
  String get sortBy => '排序';

  @override
  String get tagFilter => '標籤';

  @override
  String get dumpFilterForm => '抓取篩選表單（除錯）';

  @override
  String get dumpRecentUpdates => '抓取最近更新（除錯）';

  @override
  String dumpFilterFormDone(Object count) {
    return '已抓取 $count 項，見日誌';
  }

  @override
  String get dumpHomeSections => '抓取首頁板塊（除錯）';

  @override
  String get announcement => '公告';

  @override
  String get novelRecommendation => '小說推薦';

  @override
  String get searchHistory => '搜尋歷史';

  @override
  String get clearAll => '全部清空';

  @override
  String get seeMore => '查看更多';

  @override
  String get forumRecommendation => '論壇推薦';

  @override
  String get dumpCollectProbe => '抓取收藏/隨機介面（除錯）';

  @override
  String get dumpProbe => '安全探測介面（除錯）';

  @override
  String get randomRecommendation => '隨機推薦';

  @override
  String get refresh => '刷新';

  @override
  String get dumpCollectForm => '抓取收藏按鈕結構（除錯）';

  @override
  String get operationFailed => '操作失敗，請重試';

  @override
  String get homeRefreshInterval => '首頁刷新頻率';

  @override
  String get never => '不重新整理';

  @override
  String get immediately => '立即重新整理';

  @override
  String everyMinutes(Object minutes) {
    return '隔$minutes分鐘';
  }

  @override
  String get saved => '已儲存';

  @override
  String get refreshed => '已重新整理';

  @override
  String get rememberHomeTab => '記住首頁子頁面';

  @override
  String get rememberHomeTabHint => '切回首頁時停留在上次的分頁';

  @override
  String get continueReading => '上次讀到';

  @override
  String autoSignInDone(Object count) {
    return '已自動簽到 $count 個帳號';
  }

  @override
  String get alreadySignedIn => '今日已打卡';

  @override
  String get signInNothingToDo => '沒有可簽到的帳號';

  @override
  String get history => '歷史記錄';

  @override
  String get clearHistory => '清空歷史';

  @override
  String get autoSignIn => '自動簽到';

  @override
  String get autoSignInDescription => '每天首次開啟時替所有已登入帳號簽到';

  @override
  String get checkUpdate => '檢查版本更新';

  @override
  String get autoCheckUpdate => '自動檢查更新';

  @override
  String get updateAvailable => '發現新版本';

  @override
  String get newVersion => '新版本';

  @override
  String get download => '下載';

  @override
  String get chapterDownloaded => '已下載';

  @override
  String get latestVersion => '已是最新版本';

  @override
  String get noReleaseYet => '暫未發布版本';

  @override
  String get reduceMotion => '無動畫模式';

  @override
  String get einkNoticeTitle => '已開啟無動畫模式';

  @override
  String get einkNoticeBody => '偵測到目前裝置是電子書閱讀器，已自動開啟「無動畫模式」。';

  @override
  String get reduceMotionDescription => '關閉頁面轉場、翻頁與工具列等動畫，並把閱讀方向改為左右翻頁（從左往右）';

  @override
  String get doubleBackToExit => '連按兩次返回退出';

  @override
  String get doubleBackToExitDescription => '開啟後需連續按兩次返回鍵才退出 App';

  @override
  String get pressAgainToExit => '再按一次返回退出';

  @override
  String get restoreHomeTabOnLaunch => '啟動時恢復上次分頁';

  @override
  String get restoreHomeTabOnLaunchHint => '關閉時每次開啟 App 都從「翻譯」開始';

  @override
  String get backupTitle => '備份與恢復';

  @override
  String get backupExport => '導出備份';

  @override
  String get backupExportHint => '把所有帳號、設定、閱讀進度和自訂背景圖匯出成備份檔案（.zip）';

  @override
  String get backupImport => '導入備份';

  @override
  String get backupImportHint => '選擇備份檔案（.zip）並輸入密碼恢復';

  @override
  String get backupShareAccount => '分享當前賬號';

  @override
  String get backupShareAccountHint => '只導出當前登錄的賬號（口令加密）';

  @override
  String get backupPassword => '設置密碼';

  @override
  String get backupPasswordHint => '備份密碼（至少 4 位）';

  @override
  String get backupContentHint => '粘貼備份內容';

  @override
  String get backupActivated => '備份已恢復，賬號已就緒';

  @override
  String backupImported(Object count) {
    return '已恢復 $count 個賬號';
  }

  @override
  String get backupNoAccount => '當前沒有登錄的賬號';

  @override
  String get backupFailed => '備份操作失敗';

  @override
  String get backupSaveFile => '保存為文件';

  @override
  String get backupPickFile => '選擇備份文件';

  @override
  String get backupSaved => '備份已保存';

  @override
  String get backupNotice =>
      '備份檔案是壓縮包，內含帳號 cookie、閱讀進度、自訂背景圖和 WebDAV 設定，請妥善保管；匯入後建議重啟 App 讓帳號生效。';

  @override
  String get probeCommentEditor => '抓取評論編輯器（表情/@/圖片）（除錯）';

  @override
  String get comment => '評論';

  @override
  String get commentBold => '加粗';

  @override
  String get commentStrike => '刪除線';

  @override
  String get commentQuote => '引用';

  @override
  String get commentLink => '鏈接';

  @override
  String get commentLinkText => '鏈接文字';

  @override
  String get commentLinkInsert => '插入';

  @override
  String get commentEmoji => '表情';

  @override
  String get commentMention => '@用戶';

  @override
  String get commentPreview => '預覽';

  @override
  String get commentImage => '圖片';

  @override
  String get commentImageHint => '圖片鏈接';

  @override
  String get commentImageByUrl => '網絡圖片（填鏈接）';

  @override
  String get commentImageUpload => '上傳圖片';

  @override
  String get commentImageUploadHint => '每張圖手續費 5G';

  @override
  String get commentImageUploadFailed => '圖片上傳失敗';

  @override
  String get commentMentionHint => '搜索用戶名';

  @override
  String get commentMentionEmpty => '沒有找到用戶';

  @override
  String get commentDelete => '刪除評論';

  @override
  String get commentDeleted => '已刪除';

  @override
  String get commentDeleteFailed => '刪除失敗，請稍後重試';

  @override
  String get commentReport => '舉報';

  @override
  String get commentReportReason => '舉報理由';

  @override
  String get commentReportEmpty => '舉報理由不能為空';

  @override
  String get commentReported => '舉報成功';

  @override
  String get commentReportFailed => '舉報失敗，請稍後重試';

  @override
  String get send => '發送';

  @override
  String get commentInputHint => '說點什麼…';

  @override
  String get commentEmpty => '評論內容不能為空';

  @override
  String get commentFailed => '評論失敗，請稍後重試';

  @override
  String get commentPosted => '評論成功';

  @override
  String get reward => '打賞';

  @override
  String get rewardTaxTitle => '稅率：';

  @override
  String get rewardTaxPrincipal => '本金 (G)';

  @override
  String get rewardTaxAmount => '稅金 (G)';

  @override
  String get rewardAmountHint => '金額';

  @override
  String get rewardFailed => '打賞失敗，請檢查登入狀態或網絡';

  @override
  String get authExpiredTitle => '登錄已過期';

  @override
  String get authExpiredHint => '登錄狀態已失效，請重新登錄後再繼續使用。';

  @override
  String get authExpiredRelogin => '去登錄';

  @override
  String get cacheClean => '緩存清理';

  @override
  String get cacheCleared => '緩存已清理';

  @override
  String get clear => '清理';

  @override
  String get readerPageTurn => '翻頁動畫';

  @override
  String get readerPageTurnNone => '默認';

  @override
  String get readerPageTurnCover => '覆蓋';

  @override
  String get readerPageTurnCurl => '景深';

  @override
  String get readerPageTurnPeel => '仿真';

  @override
  String get readerPageTurnTranslate => '平移';

  @override
  String get readerPageTurnCoverFade => '覆蓋（透明）';

  @override
  String get webDavSyncTitle => 'WebDAV 同步';

  @override
  String get webDavSyncSubtitle => '透過 WebDAV 同步設定、閱讀進度與帳號資料';

  @override
  String get webDavConfigTitle => 'WebDAV 設定';

  @override
  String get webDavAddress => 'WebDAV 位址';

  @override
  String get webDavAddressHint => 'https://example.com/dav/';

  @override
  String get webDavUsername => '使用者名稱';

  @override
  String get webDavUsernameHint => 'WebDAV 使用者名稱';

  @override
  String get webDavPassword => '密碼';

  @override
  String get webDavPasswordHint => 'WebDAV 密碼';

  @override
  String get webDavSyncPassword => '同步密碼';

  @override
  String get webDavSyncPasswordHint => '首次設定後一直用於加密雲端快照';

  @override
  String get webDavSyncPasswordWarning => '同步密碼不會上傳到雲端；修改後舊快照將無法解密。';

  @override
  String get webDavTestConnection => '測試連線';

  @override
  String get webDavTestSuccess => '連線成功';

  @override
  String get webDavTestFailed => '連線失敗';

  @override
  String get webDavSave => '儲存';

  @override
  String get webDavMoreSettings => '更多同步設定';

  @override
  String get webDavConfigSaved => 'WebDAV 設定已儲存';

  @override
  String get webDavInvalidConfig => '請填寫 WebDAV 位址與同步密碼';

  @override
  String get webDavConnection => '連線';

  @override
  String get webDavMode => '同步模式';

  @override
  String get webDavModeRealtime => '即時';

  @override
  String get webDavModeDataSaver => '節流';

  @override
  String get webDavModeManual => '僅手動';

  @override
  String get webDavModeRealtimeHint => '修改後約 15 秒上傳，最長 30 秒結算';

  @override
  String get webDavModeDataSaverHint => '修改後最多合併 30 分鐘再上傳';

  @override
  String get webDavModeManualHint => '只有點擊同步才會執行';

  @override
  String get webDavRetention => '備份保留';

  @override
  String get webDavRetentionAll => '所有平台';

  @override
  String get webDavRetentionPerPlatform => '每個平台';

  @override
  String get webDavRetentionHint => '每個平台各自保留的數量';

  @override
  String get webDavScope => '同步範圍';

  @override
  String get webDavScopeHint => '取消勾選的資料不會上傳，也不會被雲端覆蓋';

  @override
  String get webDavScopeAppSettings => '應用程式設定';

  @override
  String get webDavScopeReaderSettings => '閱讀設定';

  @override
  String get webDavScopeProgress => '閱讀進度';

  @override
  String get webDavScopeReadingHistory => '閱讀紀錄';

  @override
  String get webDavScopeSearchHistory => '搜尋紀錄';

  @override
  String get webDavScopeAccounts => '帳號與 Cookie';

  @override
  String get webDavScopeFonts => '自訂字體';

  @override
  String get webDavScopePaper => '自訂背景圖片';

  @override
  String get webDavLogs => '同步日誌';

  @override
  String get webDavTasks => '同步任務';

  @override
  String get webDavForceUpload => '強制上傳本機';

  @override
  String get webDavForceUploadTitle => '強制上傳本機？';

  @override
  String get webDavForceUploadConfirm => '將把本機資料作為最新備份上傳，並覆蓋雲端較新的版本。';

  @override
  String get webDavRestore => '從雲端還原';

  @override
  String get webDavRestoreTitle => '選擇雲端備份';

  @override
  String get webDavRestoreConfirmTitle => '還原雲端備份？';

  @override
  String webDavRestoreConfirm(Object platform, Object version) {
    return '將使用 $platform 平台版本 $version 的快照覆蓋本機資料。';
  }

  @override
  String get webDavRestoreEmpty => '雲端沒有可用備份';

  @override
  String get webDavSyncNow => '立即同步';

  @override
  String get webDavPending => '待同步';

  @override
  String get webDavSynced => '已同步';

  @override
  String get webDavSyncing => '同步中';

  @override
  String get webDavSyncFailedShort => '同步失敗';

  @override
  String get webDavNotConfigured => '未設定';

  @override
  String get webDavSyncErrorTitle => 'WebDAV 同步失敗';

  @override
  String get webDavRetry => '重試';

  @override
  String get webDavViewTasks => '查看任務';

  @override
  String get webDavLastSync => '上次同步';

  @override
  String get webDavNeverSynced => '尚未同步';

  @override
  String get webDavAdvancedSection => '同步設定';

  @override
  String get syncTaskTitle => '同步任務';

  @override
  String get syncTaskCurrent => '目前任務';

  @override
  String get syncTaskHistory => '最近任務';

  @override
  String get syncTaskEmpty => '暫無同步任務';

  @override
  String get syncLogTitle => '同步日誌';

  @override
  String get syncLogEmpty => '暫無同步日誌';

  @override
  String get syncLogClear => '清除日誌';

  @override
  String get syncLogClearConfirmTitle => '清除同步日誌？';

  @override
  String get syncLogClearConfirm => '將清除本機儲存的所有同步日誌。';

  @override
  String get syncLogSuccess => '成功';

  @override
  String get syncLogFailed => '失敗';

  @override
  String get syncLogFile => '檔案';

  @override
  String get syncLogVersion => '版本';

  @override
  String get syncLogPlatform => '平台';

  @override
  String get syncLogDuration => '耗時';

  @override
  String get syncLogError => '錯誤';

  @override
  String get syncTaskStatusRunning => '進行中';

  @override
  String get syncTaskStatusCompleted => '已完成';

  @override
  String get syncTaskStatusFailed => '失敗';

  @override
  String get syncTaskStatusCanceled => '已取消';

  @override
  String get syncTaskActionSync => '同步';

  @override
  String get syncTaskActionUpload => '上傳';

  @override
  String get syncTaskActionDownload => '下載';

  @override
  String get syncTaskActionForceUpload => '強制上傳';

  @override
  String get syncTaskActionRestore => '還原備份';

  @override
  String get syncTaskTriggerManual => '手動';

  @override
  String get syncTaskTriggerStartup => '啟動';

  @override
  String get syncTaskTriggerResume => '回到前景';

  @override
  String get syncTaskTriggerPause => '切到背景';

  @override
  String get syncTaskTriggerChange => '資料變更';

  @override
  String get syncTaskTriggerImport => '匯入備份';

  @override
  String get syncTaskTriggerForce => '強制上傳';

  @override
  String get syncTaskTriggerRestore => '還原備份';

  @override
  String get syncTaskTriggerRecovery => '恢復上傳狀態';

  @override
  String get syncLogDirectionUpload => '上傳';

  @override
  String get syncLogDirectionDownload => '下載';

  @override
  String get syncLogDirectionCheck => '檢查';

  @override
  String get syncLogDirectionDelete => '清理';

  @override
  String get syncPlatformUnknown => '未知平台';

  @override
  String get syncErrorNotConfigured => 'WebDAV 尚未設定完成';

  @override
  String get syncErrorAuth => '驗證失敗，請檢查 WebDAV 使用者名稱或密碼';

  @override
  String get syncErrorForbidden => '伺服器拒絕存取，請檢查 WebDAV 權限';

  @override
  String get syncErrorNotFound => 'WebDAV 位址或目錄不存在';

  @override
  String get syncErrorConflict => '遠端檔案狀態衝突';

  @override
  String get syncErrorMethodNotAllowed => '此 WebDAV 服務不支援同步所需的方法';

  @override
  String get syncErrorInsufficientStorage => 'WebDAV 空間不足';

  @override
  String get syncErrorTimeout => '連線逾時，請稍後重試';

  @override
  String get syncErrorNetwork => '網路連線失敗';

  @override
  String get syncErrorProtocol => 'WebDAV 回傳了無法識別的回應';

  @override
  String get syncErrorServer => 'WebDAV 伺服器錯誤';

  @override
  String get syncErrorPassword => '同步密碼錯誤或雲端快照無法解密';

  @override
  String get syncErrorFormat => '雲端快照格式不受支援或已損壞';

  @override
  String get syncErrorUnknown => '發生未知錯誤';

  @override
  String get syncLogActionPrune => '清理舊備份';

  @override
  String get syncPhasePreparing => '準備中';

  @override
  String get syncPhaseChecking => '檢查遠端';

  @override
  String get syncPhaseBuilding => '產生快照';

  @override
  String get syncPhaseUploading => '上傳快照';

  @override
  String get syncPhasePruning => '清理舊備份';

  @override
  String get syncPhaseCompleted => '已完成';

  @override
  String get syncPhaseUpToDate => '已是最新';

  @override
  String get syncPhaseDownloading => '下載快照';

  @override
  String get syncPhaseApplying => '套用快照';

  @override
  String get syncPhaseFailed => '失敗';

  @override
  String get syncLogPrivacyNote =>
      '日誌不會記錄 WebDAV 位址、帳號、密碼、同步密碼、Cookie 或帳號清單；失敗只記錄錯誤類別。';

  @override
  String get syncLogActionConfig => '連線設定';

  @override
  String get syncTaskTriggerConfig => '設定';

  @override
  String syncLogRemoteCount(Object count) {
    return '遠端快照 $count 個';
  }

  @override
  String syncLogCount(Object count) {
    return '數量 $count 項';
  }

  @override
  String syncLogVersionPair(Object local, Object remote) {
    return '本機 v$local · 遠端 v$remote';
  }

  @override
  String get syncLogBytes => '大小（位元組）';

  @override
  String get syncLogStateStarted => '開始同步';

  @override
  String get syncLogStateScheduled => '已安排自動同步';

  @override
  String get syncLogStateRecovered => '已確認上次上傳';

  @override
  String get syncLogStateRemoteListed => '已讀取遠端快照';

  @override
  String get syncLogStateRemoteEmpty => '雲端沒有快照';

  @override
  String get syncLogStateDownloaded => '快照下載完成';

  @override
  String get syncLogStateApplied => '快照套用完成';

  @override
  String get syncLogStateSnapshotBuilt => '快照產生完成';

  @override
  String get syncLogStateUploaded => '快照上傳完成';

  @override
  String get syncLogStateLatestUploading => '開始更新 latest';

  @override
  String get syncLogStateLatestUploaded => 'latest 更新完成';

  @override
  String get syncLogStateLatestUploadFailed => 'latest 更新失敗';

  @override
  String get syncLogStatePruned => '舊備份清理完成';

  @override
  String get syncLogStatePruneFailed => '清理舊備份失敗';

  @override
  String get syncLogStateTested => '連線測試';

  @override
  String get syncLogStateResult => '同步記錄';

  @override
  String get historyOpenRecords => '開啟記錄';

  @override
  String get historyReadingRecords => '閱讀記錄';

  @override
  String get historyKindNovel => '小說';

  @override
  String get historyKindPost => '帖子';

  @override
  String get historyKindWeb => '網頁';

  @override
  String get historyNoOpenRecords => '還沒有開啟記錄';

  @override
  String get historyNoReadingRecords => '還沒有閱讀記錄';

  @override
  String historyPageOf(Object page, Object total) {
    return '第 $page/$total 頁';
  }

  @override
  String historyScrollProgress(Object percent) {
    return '滾動 $percent%';
  }

  @override
  String historyUntitledNovel(Object id) {
    return '小說 $id';
  }

  @override
  String get noticePushSettings => '訊息推送';

  @override
  String get noticePushEnable => '啟用訊息推送';

  @override
  String get noticePushEnableHint => '後臺檢查小說更新、系統訊息和回覆';

  @override
  String get noticePushAllAccounts => '推送所有賬號';

  @override
  String get noticePushAllAccountsHint => '每個賬號單獨檢查；通知標題會顯示賬號名';

  @override
  String get noticePushTypes => '推送型別';

  @override
  String get noticePushNovelUpdate => '小說更新';

  @override
  String get noticePushSystem => '系統訊息';

  @override
  String get noticePushReply => '回覆';

  @override
  String get noticePushInterval => '檢查間隔';

  @override
  String get noticePushHideContent => '隱藏通知正文';

  @override
  String get noticePushHideContentHint => '只顯示訊息型別和數量';

  @override
  String get noticePushBackground => '後台保活';

  @override
  String get noticePushBackgroundHint => '保持後台檢查；系統允許時重新啟動後自動恢復。';

  @override
  String get noticePushBackgroundUnsupported => '當前平臺不支援後臺保活';

  @override
  String get noticePushBatteryOptimization => '忽略電池最佳化';

  @override
  String get noticePushBatteryOptimizationOn => '已允許後臺執行';

  @override
  String get noticePushBatteryOptimizationOff => '未允許；切到其它 App 可能被系統暫停';

  @override
  String get noticePushAllow => '允許';

  @override
  String get noticePushNotificationPermission => '通知許可權';

  @override
  String get noticePushNotificationPermissionOn => '已授權';

  @override
  String get noticePushNotificationPermissionOff => '未授權';

  @override
  String get noticePushNotificationGrant => '授權';

  @override
  String get noticePushBackgroundTitle => '真白萌訊息';

  @override
  String get noticePushBackgroundText => '正在檢查小說更新、系統訊息和回覆';

  @override
  String get noticePushChannelNovel => '小說更新';

  @override
  String get noticePushChannelSystem => '系統訊息';

  @override
  String get noticePushChannelReply => '回覆';

  @override
  String get noticePushChannelDesc => '訊息推送通知';

  @override
  String get noticePushChannelBackground => '訊息推送後臺服務';

  @override
  String get noticePushChannelBackgroundDesc => '保持訊息檢查';

  @override
  String noticePushNewMessages(Object count) {
    return '$count 條新訊息';
  }

  @override
  String noticePushBatchTitle(Object count, Object type) {
    return '$type（$count 條）';
  }

  @override
  String noticePushReplyBody(Object content, Object name) {
    return '$name 回覆了你：$content';
  }

  @override
  String get noticePushOpenNotificationSettings => '開啟系統通知設定';

  @override
  String get noticePushTest => '傳送測試通知';

  @override
  String get noticePushTestTitle => '測試通知';

  @override
  String get noticePushTestBody => '訊息推送已啟用';

  @override
  String get noticePushTestSent => '測試通知已傳送';

  @override
  String get noticePushNoAccount => '當前沒有登入賬號';

  @override
  String get noticePushPermissionDenied => '通知許可權未授予，請在系統設定中允許';

  @override
  String get noticePushBackgroundRunning => '後臺保活執行中';

  @override
  String get homeWidgetRecentReading => '最近閱讀';

  @override
  String get homeWidgetEmptyFavorites => '還沒有收藏小說';

  @override
  String get homeWidgetEmptyUpdates => '還沒有最近更新';

  @override
  String get homeWidgetEmptyReading => '還沒有閱讀記錄';

  @override
  String get homeWidgetOpen => '開啟真白萌檢視';

  @override
  String get webDavRestoreLoginCookies => '還原登入 Cookie';

  @override
  String get webDavRestoreLoginCookiesHint =>
      '備份始終包含登入 Cookie；還原時本機已有可用登入的帳號不會被覆蓋。關閉後還原時完全不動本機登入 Cookie。';

  @override
  String get webDavRestoreLoginProtected => '本機已有可用登入的帳號會保留，不會被快照裡的 Cookie 覆蓋。';

  @override
  String get webDavRestoreLoginDisabled => '本次還原不會恢復登入 Cookie。';

  @override
  String get readerPaperFixedTurnBackground => '翻頁時固定背景圖案';

  @override
  String get readerPaperFixedTurnBackgroundHint =>
      '僅覆蓋、景深、平移生效。關閉：新頁背景圖案隨翻頁覆蓋舊頁；開啟：背景圖案固定不動（原樣式）。';

  @override
  String get syncErrorCanceled => '同步已取消';

  @override
  String get syncLogStateCanceled => '已取消';

  @override
  String get ohosBackgroundProtection => '後台保護（鴻蒙實驗性）';

  @override
  String get ohosBackgroundHint =>
      '資料長時任務與畫中畫會增加耗電；常駐通知不能保證程序存活。下載與定位互斥，其他方式可疊加。';

  @override
  String get ohosBackgroundDownload => '模擬下載';

  @override
  String get ohosBackgroundDownloadHint =>
      '重複使用系統資料傳輸長時任務，與真實下載/同步共用任務；會顯示後台運行卡。';

  @override
  String get ohosBackgroundLocation => '模擬定位';

  @override
  String get ohosBackgroundLocationHint => '需要定位權限；不收集、不上傳位置，僅用於系統後台保活。';

  @override
  String get ohosBackgroundPip => '模擬畫中畫';

  @override
  String get ohosBackgroundPipHint => '裝置支援時在後台顯示小視窗，用於保持程序存活。';

  @override
  String get ohosBackgroundNotification => '常駐通知';

  @override
  String get ohosBackgroundNotificationHint => '只顯示一條持續通知；不等同於長時任務，系統仍可能回收程序。';

  @override
  String get ohosBackgroundLocationDenied => '未獲得定位權限，未開啟模擬定位';

  @override
  String get syncLogStateCanceling => '正在取消';

  @override
  String get announcementEmpty => '還沒有公告';

  @override
  String get announcementContentEmpty => '公告內容為空';

  @override
  String get retry => '重試';

  @override
  String get historyKindAnnouncement => '公告';

  @override
  String get forum => '論壇';

  @override
  String get forumSearchHint => '搜尋論壇';

  @override
  String get forumPostSearchHint => '搜尋帖子標題';

  @override
  String get forumPinned => '置頂';

  @override
  String get forumFollow => '追蹤';

  @override
  String get forumFollowed => '已追蹤';

  @override
  String get forumOnlyAuthor => '只看樓主';

  @override
  String get forumPost => '帖子';

  @override
  String get forumSortReplies => '依回覆';

  @override
  String get forumSortPublished => '依發佈';

  @override
  String get forumNoForums => '還沒有論壇';

  @override
  String get forumNoPosts => '還沒有帖子';

  @override
  String get forumNoComments => '還沒有評論';

  @override
  String get forumTypeChat => '雜談';

  @override
  String get forumTypeWater => '水貼';

  @override
  String get forumTypeTranslation => '翻譯';

  @override
  String get forumTypeCoin => '撒幣';

  @override
  String get forumRefinement => '精華';

  @override
  String get loadMore => '載入更多';

  @override
  String get historyKindForum => '論壇';

  @override
  String get forumStatFollow => '追蹤';

  @override
  String get forumStatPosts => '帖子';

  @override
  String get forumStatViews => '閱讀';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get like => '按讚';

  @override
  String get unlike => '取消按讚';

  @override
  String get rating => '評分';

  @override
  String get collect => '收藏';

  @override
  String get uncollect => '取消收藏';

  @override
  String get share => '分享';

  @override
  String get rewardSuccess => '打賞成功';

  @override
  String get ratingHint => '對 #頂樓 評分，會消耗自身積分';

  @override
  String get ratingScore => '金幣評分';

  @override
  String get ratingRange => '評分範圍 10~30';

  @override
  String get ratingReason => '理由';

  @override
  String get ratingReasonHint => '評分理由';

  @override
  String get ratingSendNotice => '發送評分提醒';

  @override
  String get ratingSuccess => '評分成功';

  @override
  String get ratingFailed => '評分失敗';

  @override
  String get ratingReasonEmpty => '請填寫評分理由';

  @override
  String get novelFavorites => '小說收藏';

  @override
  String get forumFavorites => '論壇收藏';

  @override
  String get uncollectConfirm => '確定取消這個收藏嗎？';

  @override
  String get syncPhasePublishing => '發佈最新備份';

  @override
  String get syncCancelUnavailable => '目前階段不可取消';

  @override
  String get paywallTitle => '付費章節';

  @override
  String get paywallBookLabel => '書名：';

  @override
  String get paywallChapterLabel => '章節：';

  @override
  String get payNow => '立即打錢';

  @override
  String get payConfirmTitle => '金幣支付';

  @override
  String payConfirmMessage(Object cost) {
    return '確定要支付 $cost 金幣嗎？';
  }

  @override
  String readerLevelRequired(int level) {
    return '目前帳號等級不足，需要等級 $level 以上才能閱讀';
  }

  @override
  String get readerLevelRequiredUnknown => '目前帳號等級不足，暫時無法閱讀本章';

  @override
  String get forumNewPost => '發帖';

  @override
  String get forumPostSettings => '帖子設定';

  @override
  String get forumPostEdit => '編輯帖子';

  @override
  String get forumPostTitleHint => '請輸入標題';

  @override
  String get forumPostBodyHint => '請輸入正文';

  @override
  String get forumPostType => '分類';

  @override
  String get forumPostTypeChat => '雜談';

  @override
  String get forumPostTypeWater => '水帖';

  @override
  String get forumPostTypeTranslation => '翻譯';

  @override
  String get forumPostTypeGiveaway => '撒幣';

  @override
  String get forumPostHb => '撒幣總額';

  @override
  String get forumPostSplit => '分發人數';

  @override
  String get forumPostRate => '獲得率';

  @override
  String get forumPostCost => '門票';

  @override
  String get forumPostPublish => '發佈';

  @override
  String get forumPostSave => '儲存';

  @override
  String get forumPostPublished => '發帖成功';

  @override
  String get forumPostTitleEmpty => '標題不能為空';

  @override
  String get forumPostBodyEmpty => '正文不能為空';

  @override
  String get forumPostCloseNotice => '關閉訊息';

  @override
  String get forumPostOpenNotice => '開啟訊息';

  @override
  String get forumPostSetLevel => '設定等級限制';

  @override
  String get forumPostEditLevel => '修改等級限制';

  @override
  String get forumPostUnlimitLevel => '解除等級限制';

  @override
  String get forumPostSetCost => '設定付費限制';

  @override
  String get forumPostEditCost => '修改付費限制';

  @override
  String get forumPostUnlimitCost => '解除付費限制';

  @override
  String get forumPostDelete => '刪除帖子';

  @override
  String get forumPostDeleteConfirm => '確定刪除這個帖子嗎？';

  @override
  String get forumPostDeleteSuccess => '帖子已刪除';

  @override
  String get forumPostLevelPrompt => '限制等級（1~9）';

  @override
  String get forumPostCostPrompt => '付費積分';

  @override
  String get draftRestore => '快取救我';

  @override
  String get draftRestoreConfirm => '確定要用快取內容覆蓋目前內容？';

  @override
  String get draftNoCache => '沒有快取';

  @override
  String get readerSettingsLocal => '本地設定';

  @override
  String get readerSettingsOnline => '線上設定';

  @override
  String get readerSettingsOnlineHint => '線上設定會儲存到站點帳號，不影響本地閱讀設定。';

  @override
  String get save => '儲存';

  @override
  String get submit => '提交';

  @override
  String get siteFormNoOptions => '暫無可選項';

  @override
  String get siteFormRequired => '請填寫';

  @override
  String get add => '新增';

  @override
  String get search => '搜尋';

  @override
  String get myItems => '我的物品';

  @override
  String get myItemsSort => '排序';

  @override
  String get myItemsQuantity => '數量';

  @override
  String get useAll => '全部使用';

  @override
  String get noItems => '暫無物品';

  @override
  String get myStyles => '我的樣式';

  @override
  String get noStyles => '暫無樣式';

  @override
  String get noRecords => '暫無記錄';

  @override
  String get editPrice => '修改價格';

  @override
  String get price => '價格';

  @override
  String get itemAuction => '道具拍賣';

  @override
  String get styleAuction => '樣式拍賣';

  @override
  String get authApply => '權限申請';

  @override
  String get novelApply => '小說申請';

  @override
  String get forumApply => '論壇申請';

  @override
  String get unsealApply => '解封申請';

  @override
  String get myReports => '我的檢舉';

  @override
  String get myApplications => '我的申請';

  @override
  String get forumPaywallTitle => '付費貼文';

  @override
  String get forumPaywallPostLabel => '貼文：';

  @override
  String get forumPaywallCostPrefix => '購買本帖將消耗';

  @override
  String get autoCleanImage => '自動清理圖片';

  @override
  String get autoCleanImageHint => '超過設定時間未查看的圖片快取會自動刪除';

  @override
  String get autoCleanImageInterval => '自動清理間隔';

  @override
  String get sixHours => '6 小時';

  @override
  String get twelveHours => '12 小時';

  @override
  String get oneDay => '1 天';

  @override
  String get threeDays => '3 天';

  @override
  String get sevenDays => '7 天';

  @override
  String get fifteenDays => '15 天';

  @override
  String get thirtyDays => '30 天';

  @override
  String get webDavQrImport => '掃碼匯入';

  @override
  String get webDavQrExport => '匯出二維碼';

  @override
  String get webDavQrTitle => 'WebDAV 設定二維碼';

  @override
  String get webDavQrPin => '驗證碼';

  @override
  String get webDavQrWarning =>
      '包含 WebDAV 位址、使用者名稱、密碼和同步密碼，請勿截圖或分享；另一台裝置掃描後需要輸入上方驗證碼。';

  @override
  String get webDavQrScanTitle => '掃描 WebDAV 二維碼';

  @override
  String get webDavQrScanHint => '將相機對準另一台裝置上的 WebDAV 設定二維碼';

  @override
  String get webDavQrPinPrompt => '輸入 6 位驗證碼';

  @override
  String get webDavQrPinHint => '請輸入另一台裝置顯示的驗證碼';

  @override
  String get webDavQrInvalid => '不是有效的 WebDAV 設定二維碼';

  @override
  String get webDavQrWrongPin => '驗證碼錯誤，或二維碼已損壞';

  @override
  String get webDavQrUnsupported => '二維碼版本過新，請更新應用';

  @override
  String get webDavQrMalformed => '二維碼內容損壞';

  @override
  String get webDavQrCameraUnavailable => '相機不可用';

  @override
  String get webDavQrImportConfirm => '匯入 WebDAV 設定？';

  @override
  String get webDavQrImportConfirmHint =>
      '將使用二維碼中的位址、使用者名稱、密碼和同步密碼；其他同步設定保持不變。';

  @override
  String get webDavQrImported => '已匯入 WebDAV 設定';

  @override
  String get webDavQrCopyPin => '複製驗證碼';

  @override
  String get webDavQrCopied => '已複製驗證碼';

  @override
  String get importAction => '匯入';

  @override
  String get pinShortcutAction => '加到桌面';

  @override
  String get pinShortcutSent => '已請求加到桌面';

  @override
  String get pinShortcutFailed => '無法加入桌面捷徑';

  @override
  String get homeWidgetForumFavorites => '論壇收藏 · 論壇';

  @override
  String get homeWidgetPostFavorites => '論壇收藏 · 帖子';

  @override
  String get homeWidgetEmptyForumFavorites => '還沒有收藏論壇';

  @override
  String get homeWidgetEmptyPostFavorites => '還沒有收藏帖子';

  @override
  String get readerSpacing => '間距';

  @override
  String get readerPageTurnReduceMotionOpen => '前往無動畫設定';

  @override
  String get readerPageTurnReduceMotionHint =>
      '已開啟「無動畫模式」，請在「更多 → 設定 → 無動畫模式」中關閉';

  @override
  String get readerLineHeight => '行高';

  @override
  String get readerFont => '字體';

  @override
  String get readerFontSystem => '系統預設';

  @override
  String get readerFontCustom => '匯入的字體';

  @override
  String get readerFontImport => '匯入字體檔案（.ttf / .otf）';

  @override
  String get readerFontRemove => '刪除已匯入的字體';

  @override
  String get readerAutoDownload => '自動下載讀過的章節';

  @override
  String get readerAutoDownloadHint => '開啟章節時儲存到「下載」，沒有網路也能重看';

  @override
  String get appLinks => '用本應用程式開啟真白萌連結';

  @override
  String get appLinksEnabledHint =>
      '已開啟：在其他應用程式點選 masiro.me、masi.ro 連結會直接進入本應用程式';

  @override
  String get appLinksDisabledHint => '未開啟：點選進入系統設定，開啟「開啟支援的連結」，再於「新增連結」勾選全部網址';

  @override
  String get appLinksUnknownHint =>
      '在其他應用程式點選 masiro.me、masi.ro 連結時可選擇本應用程式；點選進入系統設定';

  @override
  String get appLinksOpenFailed => '無法開啟系統設定';

  @override
  String get settingsGroupAppearance => '外觀與語言';

  @override
  String get settingsGroupReading => '閱讀';

  @override
  String get settingsGroupNavigation => '首頁與導覽';

  @override
  String get settingsGroupLinks => '連結';

  @override
  String get settingsGroupAccount => '帳號與通知';

  @override
  String get settingsGroupData => '資料與維護';

  @override
  String get readerOther => '其他';

  @override
  String get readerPageTurnInstant => '無動畫';

  @override
  String get readerPageTurnInstantHint =>
      '點擊和滑動都直接換頁。要關閉全部動畫，請到「更多 → 設定 → 無動畫模式」';

  @override
  String get favoritesSortRecentRead => '依閱讀紀錄';

  @override
  String get favoritesSortUpdated => '依更新時間';

  @override
  String get favoritesSortTitle => '依書名';

  @override
  String get favoritesSortSite => '網站順序';

  @override
  String get favoritesFilterAll => '全部';

  @override
  String get favoritesFilterRead => '讀過';

  @override
  String get favoritesFilterUnread => '沒讀過';

  @override
  String favoritesCount(int count) {
    return '共 $count';
  }

  @override
  String get settingsNovelDetailBackground => '小說詳情頁封面背景';

  @override
  String get settingsNovelDetailBackgroundHint => '開啟後詳情頁頂部顯示封面背景；關閉後恢復普通頁面';

  @override
  String get settingsNovelDetailBackgroundTop => '詳情頁背景延伸到頂欄';

  @override
  String get settingsNovelDetailBackgroundTopHint =>
      '開啟後狀態欄和頂欄顯示封面背景，頂欄文字和狀態圖示變白';

  @override
  String get settingsEinkPageFlash => '電子書翻頁閃爍';

  @override
  String get settingsEinkPageFlashHint => '每次翻頁後全螢幕閃白一次，適合墨水屏';

  @override
  String get chapterExpandAll => '全部展開';

  @override
  String get chapterCollapseAll => '全部收起';

  @override
  String get chapterReverseOrder => '倒序排列';

  @override
  String get chapterRestoreOrder => '正序排列';

  @override
  String get backToTop => '返回頂部';

  @override
  String get updatePopupTitle => '更新內容';

  @override
  String get updatePopupDontRemind => '之後不再提醒';

  @override
  String get settingsUpdatePopupTitle => '更新內容彈窗';

  @override
  String get settingsUpdatePopupStatusOn => '目前：新版本首次開啟時提醒';

  @override
  String get settingsUpdatePopupStatusOff => '目前：已開啟之後不再提醒';

  @override
  String get settingsUpdatePopupResetAction => '重設';

  @override
  String get settingsUpdatePopupResetConfirmTitle => '重設更新內容提醒';

  @override
  String get settingsUpdatePopupResetConfirmMessage =>
      '重設後目前版本不會補彈；下個新版本首次開啟時會重新顯示更新內容。';

  @override
  String get settingsUpdatePopupResetDone => '已重設更新內容提醒';

  @override
  String get updateGithubDownload => 'GitHub 下載';

  @override
  String get updateInAppDownload => '軟體內下載';

  @override
  String get updateNoMatchingAsset => '目前平台找不到對應安裝包，請使用 GitHub 下載';

  @override
  String get updateDownloading => '正在下載更新';

  @override
  String get updateVerifying => '正在驗證安裝包';

  @override
  String get updateDownloadComplete => '下載完成，正在開啟安裝包';

  @override
  String get updateVerifyFailed => '安裝包驗證失敗，請重新下載';

  @override
  String get updateOpenFailed => '無法開啟下載的檔案，請手動選擇開啟方式';

  @override
  String get copyText => '複製';

  @override
  String get selectAll => '全選';

  @override
  String get searchInChapter => '文內搜尋';

  @override
  String get searchWeb => '網路搜尋';

  @override
  String get searchInChapterHint => '輸入關鍵字搜尋本章';

  @override
  String get searchInChapterEmpty => '沒有找到符合的內容';

  @override
  String get boundaryNextChapter => '下一章';

  @override
  String get boundaryPreviousChapter => '上一章';

  @override
  String get boundaryEnter => '進入';

  @override
  String get boundaryReleaseEnter => '放開進入';

  @override
  String get boundaryPullLeftEnter => '左拉進入';

  @override
  String get boundaryPullRightEnter => '右拉進入';

  @override
  String get boundaryPullUpEnter => '上拉進入';

  @override
  String get boundaryPullDownEnter => '下拉進入';

  @override
  String get boundaryPullLeftStay => '左拉維持';

  @override
  String get boundaryPullRightStay => '右拉維持';

  @override
  String get boundaryPullUpStay => '上拉維持';

  @override
  String get boundaryPullDownStay => '下拉維持';

  @override
  String get boundaryInThisChapter => '在本章';

  @override
  String get boundaryAboutToSwitch => '即將切換';

  @override
  String get boundarySwitching => '正在切換';

  @override
  String get favoritesView => '顯示方式';

  @override
  String get favoritesViewCard => '卡片';

  @override
  String get favoritesViewList => '清單';

  @override
  String get favoritesViewGrid => '封面格狀';

  @override
  String selectionCount(String count) {
    return '已選 $count';
  }

  @override
  String get clearSelection => '取消全選';

  @override
  String uncollectSelectedConfirm(String count) {
    return '將 $count 項移出收藏？';
  }

  @override
  String uncollectSelectedPartial(String failed) {
    return '$failed 項取消收藏失敗，已保留選取';
  }

  @override
  String get novelTypeOriginal => '原創';

  @override
  String get novelTypeTranslated => '翻譯';

  @override
  String get novelUpdated => '更新';

  @override
  String get novelStatComments => '評論';

  @override
  String get novelStatLikes => '按讚';

  @override
  String get novelStatCollections => '收藏';

  @override
  String get novelStatViews => '閱讀';

  @override
  String get novelSource => '原作';

  @override
  String get novelStatusOngoing => '連載中';

  @override
  String get novelStatusCompleted => '已完結';

  @override
  String get novelOrderCollections => '按收藏數';

  @override
  String get novelOrderWords => '按字數';

  @override
  String get novelLength => '字數';

  @override
  String novelLengthValue(String words, String chapters) {
    return '$words 字 · 共 $chapters 話';
  }

  @override
  String get readerWritingMode => '文字方向';

  @override
  String get readerWritingModeHorizontal => '橫排';

  @override
  String get readerWritingModeVertical => '直排';

  @override
  String get readerDirectionVerticalWritingHint => '直排時只能左右翻頁，直行的順序與翻頁方向一致';

  @override
  String get systemLibraryMissingTitle => '缺少系統元件';

  @override
  String get systemLibraryMpv => '• libmpv：朗讀（TTS）無法播放聲音。';

  @override
  String get systemLibraryEspeak => '• espeak-ng：朗讀的「系統引擎」無法使用，線上語音不受影響。';

  @override
  String get systemLibraryXdgOpen => '• xdg-open：無法自動開啟下載好的更新檔。';

  @override
  String get systemLibraryOthersFine => '其他功能不受影響。';

  @override
  String get systemLibraryInstallHint => '請在終端機執行以下指令，然後重新啟動應用程式：';

  @override
  String get systemLibraryInstallGeneric => '請用系統的套件管理工具安裝以上元件，然後重新啟動應用程式。';

  @override
  String get systemLibraryShowInstall => '查看安裝方法';

  @override
  String novelDetailCachedAt(String time) {
    return '顯示的是 $time 儲存的內容';
  }

  @override
  String get readerExitTitle => '離開閱讀';

  @override
  String get readerExitMessage => '要離開閱讀模式嗎？閱讀進度會自動儲存。';

  @override
  String get readerOpenNovelDetail => '小說詳情';

  @override
  String get readerLiked => '已按讚';

  @override
  String get readerUnliked => '已取消按讚';

  @override
  String get readerReward => '打賞';

  @override
  String get siteRanking => '排行榜';

  @override
  String get siteGacha => '扭蛋';

  @override
  String get giveawayTotal => '總金幣';

  @override
  String get giveawayCount => '發放數量';

  @override
  String get giveawayEach => '每份';

  @override
  String get giveawayRate => '獲得率';

  @override
  String get giveawayRemaining => '剩餘數量';

  @override
  String giveawayWon(String amount) {
    return '獲得 $amount';
  }

  @override
  String get readerMoreComments => '載入更多評論';

  @override
  String get readerShowEndComments => '章末評論區';

  @override
  String get readerShowEndCommentsHint => '在每章最後顯示評論';

  @override
  String get readerEndCommentsClosed => '已關閉，可在閱讀設定中重新開啟';

  @override
  String get desktopAutostart => '開機自動啟動';

  @override
  String get desktopAutostartHint => '登入系統後自動開啟真白萌。';

  @override
  String userPageNotFound(String name) {
    return '沒有找到「$name」的使用者主頁';
  }

  @override
  String get novelReadCache => '讀過自動儲存的章節';

  @override
  String get downloadedNovels => '已下載的小說';

  @override
  String get downloadedNovelsHint => '手動下載的不算快取，只能在下載管理裡刪除';

  @override
  String get manage => '管理';

  @override
  String get trayStartTts => '開始朗讀';

  @override
  String get trayResumeTts => '繼續播放';

  @override
  String get trayPauseTts => '暫停播放';

  @override
  String get ttsNothingToResume => '沒有可繼續播放的聽書';

  @override
  String get ttsTitle => '聽書與 TTS';

  @override
  String get ttsCardSubtitle => '語音來源、語速、音色與自訂語音';

  @override
  String get ttsSource => '語音來源';

  @override
  String get ttsSourceOnline => '線上自然音';

  @override
  String get ttsSourceSystem => '系統引擎';

  @override
  String get ttsSourceCustom => '自訂';

  @override
  String get ttsSourceOnlineHint => '免金鑰線上自然音，中日韓自動切換音色。正文會傳送到線上語音服務；沒有網路時會失敗。';

  @override
  String get ttsSourceSystemHint => '使用本機系統 TTS，正文不會傳送到線上語音服務；裝置需要安裝對應的語音包。';

  @override
  String get ttsSourceCustomHint =>
      '使用你填寫的 SSML 語音服務。服務網址、音色、金鑰等資訊會隨 WebDAV 和完整備份同步。';

  @override
  String get ttsKeepPlaying => '離開閱讀頁後繼續播放';

  @override
  String get ttsKeepPlayingOn => '離開閱讀頁後繼續聽書，懸浮條隱藏，可用系統媒體通知控制。';

  @override
  String get ttsKeepPlayingOff => '離開閱讀頁時停止聽書。';

  @override
  String get ttsRate => '朗讀語速';

  @override
  String get ttsOnlineVoices => '線上音色';

  @override
  String get ttsOnlineVoicesHint => '每列對應正文語言；預設會依語言自動選擇。';

  @override
  String get ttsEngine => '語音引擎';

  @override
  String get ttsNoVoiceList => '沒有讀取到系統語音清單，將使用系統預設語音。';

  @override
  String get ttsVoiceAuto => '自動';

  @override
  String get ttsVoiceFemale => '女聲';

  @override
  String get ttsVoiceMale => '男聲';

  @override
  String get ttsLangChinese => '中文';

  @override
  String get ttsLangJapanese => '日文';

  @override
  String get ttsLangKorean => '韓文';

  @override
  String get ttsLangOther => '英文 / 其他';

  @override
  String get ttsCustomTitle => '自訂 SSML 語音';

  @override
  String get ttsCustomHint =>
      '以下所有欄位（包括服務網址、金鑰、音色）都會儲存在本機設定中，並納入 WebDAV 同步和完整備份。';

  @override
  String get ttsCustomEndpoint => '服務網址（HTTPS）';

  @override
  String get ttsCustomVoiceId => '音色 ID';

  @override
  String get ttsCustomLocale => '語言 / Locale';

  @override
  String get ttsCustomName => '顯示名稱';

  @override
  String get ttsCustomAuth => '驗證方式';

  @override
  String get ttsCustomAuthNone => '不驗證';

  @override
  String get ttsCustomAuthAzure => 'Azure 語音金鑰（Ocp-Apim-Subscription-Key）';

  @override
  String get ttsCustomKey => '存取金鑰';

  @override
  String get ttsCustomFormat => '音訊格式';

  @override
  String get ttsCustomReady => '目前狀態：已設定，可從目前章節開始朗讀';

  @override
  String get ttsCustomIncomplete => '目前狀態：尚未設定完成';

  @override
  String get ttsLoadingVoice => '正在載入語音…';

  @override
  String get ttsOverlayTitle => '系統懸浮控制條';

  @override
  String get ttsOverlayHint => '在系統桌面顯示聽書控制條；預設關閉。開啟時需要授予懸浮視窗權限。';

  @override
  String get ttsPlay => '播放';

  @override
  String get ttsPause => '暫停';

  @override
  String get ttsStop => '停止';

  @override
  String get ttsStart => '開始聽書';

  @override
  String get ttsStopReading => '停止聽書';

  @override
  String get ttsLongPressHint => '長按進入聽書設定';

  @override
  String get ttsSlower => '減速';

  @override
  String get ttsFaster => '加速';

  @override
  String get ttsPreviousSegment => '上一段';

  @override
  String get ttsNextSegment => '下一段';

  @override
  String get ttsPlaying => '播放中';

  @override
  String get ttsPaused => '已暫停';

  @override
  String get ttsDefaultTitle => '真白萌聽書';

  @override
  String get ttsChannelHint => '聽書語音播放控制';

  @override
  String get ttsChapterUnavailable => '目前章節暫時無法朗讀';

  @override
  String get ttsNoText => '目前章節沒有可朗讀的內容';

  @override
  String get ttsUnsupported => '目前平台暫不支援聽書';

  @override
  String get ttsVoiceMissingTitle => '缺少語音包';

  @override
  String ttsVoiceMissingBody(Object languages) {
    return '系統沒有安裝「$languages」語音包，朗讀可能沒有聲音或唸錯。';
  }

  @override
  String get ttsVoiceMissingHint => '請在系統的文字轉語音設定中安裝語音包，或在聽書設定中改用線上自然音。';

  @override
  String get ttsVoiceMissingContinue => '仍要朗讀';

  @override
  String get ttsVoiceMissingOpenSystem => '系統語音設定';

  @override
  String get ttsVoiceMissingOpenApp => '聽書設定';

  @override
  String get ttsErrorNoText => '這一段沒有可朗讀的文字';

  @override
  String get ttsErrorOnlineData => '線上語音傳回了無效的資料';

  @override
  String get ttsErrorOnlineLoad => '線上語音載入失敗';

  @override
  String get ttsErrorTooLong => '單段語音超過快取上限';

  @override
  String get ttsErrorOnlineCut => '線上音源沒有讀完這一段，請檢查網路後重試';

  @override
  String get ttsErrorOnlineConnect => '線上音源連線失敗，請檢查網路後重試';

  @override
  String get ttsErrorSystemNoAudio => '系統語音合成沒有產生有效的音訊檔';

  @override
  String ttsErrorSystem(Object detail) {
    return '系統語音合成失敗：$detail';
  }

  @override
  String get ttsErrorNeedEspeak => 'Linux 系統語音合成需要安裝 espeak-ng 或 espeak';

  @override
  String get ttsErrorCustomHttps => '自訂 TTS 網址必須是 HTTPS';

  @override
  String get ttsErrorCustomVoice => '自訂 TTS 需要填寫音色和語言';

  @override
  String get ttsErrorCustomKey => '自訂 TTS 需要填寫存取金鑰';

  @override
  String ttsErrorCustomHttp(Object code) {
    return '自訂語音服務傳回 HTTP $code';
  }

  @override
  String get ttsErrorCustomNoAudio => '自訂語音服務沒有傳回音訊';

  @override
  String get ttsErrorCustomTimeout => '自訂語音服務要求逾時';

  @override
  String ttsErrorCustomFailed(Object detail) {
    return '自訂語音服務要求失敗：$detail';
  }

  @override
  String get ttsErrorCustomSetup => '請先設定自訂 TTS 的服務網址、音色和語言';

  @override
  String get closeWindowTitle => '關閉真白萌';

  @override
  String get closeWindowMessage => '請選擇關閉視窗時的動作。';

  @override
  String get closeWindowRemember => '記住我的選擇';

  @override
  String get closeWindowMinimize => '最小化到系統匣';

  @override
  String get closeWindowExit => '結束程式';

  @override
  String get closeBehaviorTitle => '關閉視窗行為';

  @override
  String get closeBehaviorAsk => '每次關閉視窗時詢問';

  @override
  String get closeBehaviorMinimize => '已記住：最小化到系統匣';

  @override
  String get closeBehaviorExit => '已記住：結束程式';

  @override
  String get closeBehaviorResetDone => '已恢復為每次關閉都詢問';

  @override
  String get desktopSyncTitle => 'WebDAV 同步';

  @override
  String get desktopSyncing => 'WebDAV 同步中';

  @override
  String get desktopSyncUploading => 'WebDAV 同步中：上傳';

  @override
  String get desktopSyncDownloading => 'WebDAV 同步中：下載';

  @override
  String get desktopDownloadTitle => '離線下載';

  @override
  String get undo => '復原';

  @override
  String get readerChapterList => '章節列表';

  @override
  String get readerSearchInChapter => '文內搜尋';

  @override
  String readerCreatedAt(Object time) {
    return '建立 $time';
  }

  @override
  String readerUpdatedAt(Object time) {
    return '更新 $time';
  }

  @override
  String get readerLikeFailed => '按讚失敗，請檢查登入狀態或網路';

  @override
  String readerLinkCopied(Object link) {
    return '已複製連結：$link';
  }

  @override
  String get rewardAmountInvalid => '請輸入大於 0 的整數金額';

  @override
  String get usageGuide => '使用說明';

  @override
  String get changelog => '更新日誌';

  @override
  String get downloadsActive => '正在下載';

  @override
  String get downloadsNoActive => '暫無正在下載的小說';

  @override
  String get downloadsNoFinished => '還沒有已下載的小說';

  @override
  String get downloadStatusRunning => '下載中';

  @override
  String get downloadStatusFailed => '下載失敗';

  @override
  String get downloadFailedHint => '下載失敗，可點「繼續」重試';

  @override
  String get resume => '繼續';

  @override
  String get view => '查看';

  @override
  String get downloadDelete => '刪除下載';

  @override
  String get downloadNotFound => '沒有找到下載記錄';

  @override
  String get downloadNoChapters => '還沒有下載章節';

  @override
  String get downloadTextAndImages => '文字+圖';

  @override
  String get downloadTextOnly => '僅文字';

  @override
  String get downloadNotDownloaded => '未下載';

  @override
  String get placeholderText => '文字';

  @override
  String get emojiTabTieba => '貼吧';

  @override
  String get emojiTabSina => '新浪';

  @override
  String get ok => '確定';

  @override
  String get gachaFailed => '扭蛋失敗';

  @override
  String get gachaFailedRetry => '扭蛋失敗，請稍後重試';

  @override
  String get gachaResult => '扭蛋結果';

  @override
  String get gachaDone => '抽取完成';

  @override
  String get back => '返回';

  @override
  String get notice => '提示';

  @override
  String get gotIt => '知道了';

  @override
  String get gachaPool => '蛋池';

  @override
  String get gachaNoPool => '暫無蛋池';

  @override
  String get gachaDrawTen => '十連';

  @override
  String get gachaDrawHundred => '百連';

  @override
  String get gachaDrawOne => '單抽';

  @override
  String get gachaRecentRecords => '近期扭蛋記錄';

  @override
  String get wishingRecentRecords => '近期祈願記錄';

  @override
  String get wishingRecords => '祈願記錄';

  @override
  String get gachaRecords => '扭蛋記錄';

  @override
  String get wishingOffer => '投錢參拜';

  @override
  String get wishingCoinCount => '投幣數量（0-10）';

  @override
  String get wishingCoinHint => '預設不投，最多 10 枚';

  @override
  String get wishingCoinInvalid => '投幣金額必須在 0-10 之間';

  @override
  String get wishingFailed => '祈願失敗';

  @override
  String get wishingFailedRetry => '祈願失敗，請稍後重試';

  @override
  String get wishingResult => '祈願結果';

  @override
  String get wishingPool => '祈願池';

  @override
  String get wishing => '祈願';

  @override
  String get fortuneGreatBlessing => '大吉';

  @override
  String get fortuneBlessing => '吉';

  @override
  String get fortuneFutureBlessing => '末吉';

  @override
  String get fortuneSmallBlessing => '小吉';

  @override
  String get fortuneFutureSmallBlessing => '末小吉';

  @override
  String get fortuneCurse => '凶';

  @override
  String get buy => '購買';

  @override
  String get buyFailed => '購買失敗';

  @override
  String get buySuccess => '購買成功';

  @override
  String get buyFailedRetry => '購買失敗，請稍後重試';

  @override
  String get shopEmpty => '沒有找到商品';

  @override
  String get shopItemName => '道具名';

  @override
  String get historyPlayRecords => '播放記錄';

  @override
  String get historyNoPlayRecords => '暫無播放記錄';

  @override
  String get profileSettings => '個人設定';

  @override
  String get siteFeatures => '站點功能';

  @override
  String get downloadChapters => '下載章節';

  @override
  String get downloadContent => '下載內容：';

  @override
  String get downloadNoneAvailable => '沒有可下載的章節';

  @override
  String get downloadStart => '開始下載';

  @override
  String get blocked => '已屏蔽';

  @override
  String get blockedThisNovel => '這本小說已被屏蔽';

  @override
  String get blockedHint => '取消屏蔽後可重新查看。';

  @override
  String get unblock => '取消屏蔽';

  @override
  String get downloadAdded => '已加入下載';

  @override
  String get downloadAlreadyDone => '這些章節已經下載';

  @override
  String get downloadAddFailed => '加入下載失敗';

  @override
  String get rankingEmpty => '暫無排行資料';

  @override
  String get rewardTaxFormula => '1 + 1% × 本金';

  @override
  String get blockList => '屏蔽列表';

  @override
  String get done => '完成';

  @override
  String get blockListEmpty => '還沒有屏蔽任何小說';

  @override
  String get unknownAuthor => '未知作者';

  @override
  String get cacheCardHint => '查看各類快取佔用，按需清理';

  @override
  String get cacheDatabase => '資料庫（書架/進度）';

  @override
  String get cacheNotClearable => '不可清理';

  @override
  String get uiFont => '介面字體';

  @override
  String get uiFontUseReader => '使用閱讀自訂字體';

  @override
  String get uiFontImported => '匯入的介面字體';

  @override
  String get uiFontNoReaderFont => '（還沒有匯入閱讀字體）';

  @override
  String get uiFontImport => '匯入介面字體檔案（.ttf / .otf）';

  @override
  String get uiFontRemove => '刪除已匯入的介面字體';

  @override
  String get itemMegaphone => '小喇叭';

  @override
  String get userId => '使用者 ID';

  @override
  String get messageContent => '訊息內容';

  @override
  String get itemRename => '改名';

  @override
  String get itemNewName => '新名稱';

  @override
  String get itemCurseTarget => '詛咒對象使用者ID';

  @override
  String get itemBuyNovelId => '購買小說ID';

  @override
  String get novelIdLabel => '小說 ID';

  @override
  String get itemMysteryBox => '神祕的禮物箱';

  @override
  String get webBack => '後退';

  @override
  String get webForward => '前進';

  @override
  String get webOpenInBrowser => '瀏覽器打開';

  @override
  String get forumStatusLoading => '讀取論壇狀態…';

  @override
  String get forumInfoFailed => '載入論壇資訊失敗';

  @override
  String get actionFailed => '操作失敗';

  @override
  String get collected => '已收藏';

  @override
  String get uncollected => '已取消收藏';

  @override
  String get collectStatusLoading => '讀取收藏狀態…';

  @override
  String get collectStatusFailed => '讀取收藏狀態失敗';

  @override
  String get blockThisNovel => '屏蔽這本小說';

  @override
  String get blockFailed => '屏蔽失敗';

  @override
  String get noUpdates => '暫無更新';

  @override
  String get allNovels => '全部小說';

  @override
  String get lightNovels => '日輕';

  @override
  String get rankingNovel => '小說排行';

  @override
  String get rankingForum => '論壇排行';

  @override
  String get rankingTranslator => '翻譯排行';

  @override
  String get rankingAuthor => '作者排行';

  @override
  String get rankingIdol => '愛抖露榜';

  @override
  String get rankingTycoon => '土豪榜';

  @override
  String get rankingNegative => '負豪榜';

  @override
  String get rankingBattle => '戰鬥榜';

  @override
  String get shopItems => '道具商城';

  @override
  String get shopStyles => '樣式商城';

  @override
  String get timeJustNow => '剛剛';

  @override
  String get timeYesterday => '昨天';

  @override
  String get uploadFailed => '上傳失敗';

  @override
  String get notLoggedIn => '未登入或登入已失效';

  @override
  String get ratingTooLong => '字數太多';

  @override
  String get ratingNoPermission => '權限不足';

  @override
  String get ratingNoBalance => '餘額不足';

  @override
  String get ratingTooLarge => '數額太大';

  @override
  String get ratingDailyLimit => '超過每日上限';

  @override
  String get ratingUnknown => '未知錯誤';

  @override
  String get filterOrderCollections => '按收藏數排序';

  @override
  String get filterOrderWords => '按字數排序';

  @override
  String get filterOrderUpdated => '按更新時間排序';

  @override
  String get tokenLikeFailed => '無法獲取點讚 token，請重新打開頁面';

  @override
  String get tokenCommentFailed => '無法獲取評論 token，請重新打開頁面';

  @override
  String get tokenUploadFailed => '無法獲取上傳 token';

  @override
  String get avatarNotSaved => '頭像未儲存，請重試';

  @override
  String get avatarSaveUnconfirmed => '頭像儲存結果確認失敗，請重試';

  @override
  String get backupInvalidFormat => '備份格式不正確';

  @override
  String get backupWrongPassword => '口令錯誤或資料損壞';

  @override
  String get novelIndex => '作品索引';

  @override
  String get updateInstallRejected => '系統沒有接受安裝請求';

  @override
  String get updateNoApp => '系統沒有可打開該檔案的應用';

  @override
  String get updateOpenUnsupported => '當前平台不支援打開檔案';

  @override
  String get loginDiagnostics => '登入診斷日誌';

  @override
  String get copyAndClose => '複製並關閉';

  @override
  String get cacheBackgroundImages => '背景圖片';

  @override
  String get cacheFonts => '字體快取';

  @override
  String downloadProgress(Object done, Object total) {
    return '已下載 $done/$total 章';
  }

  @override
  String downloadCurrent(Object title) {
    return '當前：$title';
  }

  @override
  String downloadDeleteConfirm(Object title) {
    return '確定刪除《$title》及其已下載的章節和圖片嗎？';
  }

  @override
  String chapterFallback(Object id) {
    return '章節 $id';
  }

  @override
  String gachaConfirm(Object coins, Object draw) {
    return '確定要花費$coins金幣$draw抽嗎？';
  }

  @override
  String buyConfirm(Object name, Object price, Object quantity) {
    return '確定購買“$name”嗎？\n數量:$quantity  價格:$price';
  }

  @override
  String shopBalance(Object balance) {
    return '餘額:$balance';
  }

  @override
  String shopMemo(Object memo) {
    return '賣方留言:$memo';
  }

  @override
  String shopItemInfo(Object price, Object quantity) {
    return '數量:$quantity  價格:$price';
  }

  @override
  String downloadSelected(Object selected, Object total) {
    return '已選 $selected/$total 章';
  }

  @override
  String blockedNovelTitle(Object title) {
    return '《$title》已被屏蔽';
  }

  @override
  String blockListCount(Object count) {
    return '已屏蔽 $count 本小說';
  }

  @override
  String unblockedCount(Object count) {
    return '已取消屏蔽 $count 本小說';
  }

  @override
  String unblockCount(Object count) {
    return '取消屏蔽（$count）';
  }

  @override
  String blockedNovelDone(Object title) {
    return '已屏蔽《$title》';
  }

  @override
  String timeMinutesAgo(Object count) {
    return '$count分鐘前';
  }

  @override
  String timeHoursAgo(Object count) {
    return '$count小時前';
  }

  @override
  String timeDaysAgo(Object count) {
    return '$count天前';
  }

  @override
  String timeMonthsAgo(Object count) {
    return '$count個月前';
  }

  @override
  String timeYearsAgo(Object count) {
    return '$count年前';
  }

  @override
  String downloadNotificationOne(Object title) {
    return '正在下載《$title》';
  }

  @override
  String downloadNotificationMany(Object count) {
    return '正在下載 $count 本小說';
  }

  @override
  String historyUntitledAnnouncement(Object id) {
    return '公告 $id';
  }

  @override
  String historyUntitledForum(Object id) {
    return '論壇 $id';
  }

  @override
  String historyUntitledPost(Object id) {
    return '帖子 $id';
  }

  @override
  String autostartWriteFailed(Object detail) {
    return '無法寫入 Windows 啟動項：$detail';
  }

  @override
  String waitSeconds(Object seconds) {
    return '$seconds 秒';
  }

  @override
  String paidCost(Object cost) {
    return '付費 $cost';
  }

  @override
  String daysCount(Object days) {
    return '$days天';
  }

  @override
  String get profile => '個人主頁';

  @override
  String get postsLoadFailed => '載入失敗';

  @override
  String get followed => '追蹤成功！';

  @override
  String get unfollowed => '取消追蹤成功!';

  @override
  String get userActionFailed => '操作失敗，請重試';

  @override
  String get tipSent => '打賞成功！';

  @override
  String get tipFailed => '打賞失敗，請重試';

  @override
  String get badges => '徽章';

  @override
  String get posts => '帖子';

  @override
  String get profileFollowing => '追蹤';

  @override
  String get profileBooks => '資歷';

  @override
  String get noBadges => '無';

  @override
  String get exp => '經驗值';

  @override
  String get profileDays => '資歷';

  @override
  String get tip => '打錢';

  @override
  String get unfollow => '取消追蹤';

  @override
  String get followUser => '+追蹤';

  @override
  String get noPosts => '無';

  @override
  String get noMorePosts => '已經沒有更多了';

  @override
  String get tapToLoadMore => '點擊載入更多';

  @override
  String get noUsers => '無';

  @override
  String get noBooks => '無';

  @override
  String get translatedNovels => '翻譯小說';

  @override
  String get originalNovels => '原創小說';

  @override
  String get imageUnreadable => '無法讀取這張圖片';

  @override
  String get cropFailed => '裁剪失敗，請重試';

  @override
  String get cropAvatar => '裁剪頭像';

  @override
  String get cropDone => '確定';

  @override
  String get cropHint => '拖動圖片調整位置，雙指或滾輪縮放，圓內為頭像範圍';

  @override
  String get avatarUploadFailed => '頭像上傳失敗，請重試';

  @override
  String get avatarSaveFailed => '頭像儲存失敗，請重試';

  @override
  String get profileNameHint => '使用者名稱和名稱由站點控制，App 目前只能修改頭像。';

  @override
  String get changeAvatar => '更換頭像';

  @override
  String get name => '名稱';

  @override
  String get saving => '儲存中…';

  @override
  String get avatarPickFirst => '先選擇並裁剪新頭像，再點擊提交。';

  @override
  String get messageField => '訊息';

  @override
  String get systemNotices => '系統訊息';

  @override
  String get noUnreadMessages => '沒有未讀訊息';

  @override
  String get noMessages => '暫無訊息';

  @override
  String get noMoreMessages => '沒有更多了';

  @override
  String get markedAllAsRead => '已全部標為已讀';

  @override
  String get messages => '訊息';

  @override
  String get markAllRead => '全部已讀';

  @override
  String get showAll => '顯示全部';

  @override
  String get unreadOnly => '只看未讀';

  @override
  String get briefLinkNoWebView =>
      '當前版本未內置 WebView，無法使用應用內打開連結，請下載內置 WebView 的版本。';

  @override
  String get includeFontsInBackup => '備份包含字體（閱讀字體 / 介面字體）';

  @override
  String get backupFontsOmitted => '關閉後備份裡不含字體檔案';

  @override
  String get accent => '強調色';

  @override
  String get customColor => '自訂顏色';

  @override
  String get restartToApply => '修改後重啟應用生效';

  @override
  String get hdsNavTitle => '鴻蒙沉浸光感導航欄';

  @override
  String get hdsNavHint => '使用鴻蒙原生懸浮頁籤欄與沉浸光感\n需鴻蒙 6.1.0 以上（API 23+），修改後重啟應用生效';

  @override
  String get loginPageFailed => '登入頁載入失敗，請重試';

  @override
  String get loginNoCookies => '沒有讀取到登入 Cookie，請先完成登入';

  @override
  String get loginSaveFailed => '儲存登入狀態失敗，請重試';

  @override
  String get backToLogin => '返回登入';

  @override
  String get saveLogin => '儲存登入狀態';

  @override
  String get loginFieldsEmpty => '請輸入帳號和密碼';

  @override
  String get loginFormMissing => '未找到登入表單，請重試';

  @override
  String get loginInitFailed => '登入環境初始化失敗，請重試';

  @override
  String get register => '註冊';

  @override
  String get resetPassword => '重置密碼';

  @override
  String get networkErrorPleaseTryAgain => '網路錯誤，稍後重試!';

  @override
  String get enterYourEmail => '請填寫電子信箱！';

  @override
  String get invalidEmailAddress => '電子信箱格式不正確！';

  @override
  String get verificationTimeout => '網路驗證逾時，請重試';

  @override
  String get codeSent => '郵件發送成功!';

  @override
  String get couldNotSendTheCode => '郵件發送失敗!';

  @override
  String get enterYourAccount => '帳號不能為空!';

  @override
  String get fillInAllFields => '請填寫完整註冊資訊';

  @override
  String get passwordMismatch => '兩次輸入的密碼不一致';

  @override
  String get registered => '註冊成功!';

  @override
  String get registrationFailed => '系統錯誤,註冊失敗!';

  @override
  String get fillInAllResetFields => '請填寫完整重置資訊';

  @override
  String get passwordReset => '密碼重置成功!';

  @override
  String get passwordResetFailed => '系統錯誤,密碼重置失敗!';

  @override
  String get loginTimeout => '登入逾時，請重試';

  @override
  String get loginCookiesMissing => '登入成功但未讀取到登入 Cookie，請重試';

  @override
  String get activationCodeOptional => '啟用碼（可選）';

  @override
  String get rememberMe => '記住登入';

  @override
  String get showPassword => '顯示密碼';

  @override
  String get hidePassword => '隱藏密碼';

  @override
  String get nickname => '暱稱';

  @override
  String get email => '電子信箱';

  @override
  String get activationCode => '啟用碼';

  @override
  String get getActivationCode => '獲取啟用碼';

  @override
  String get repeatPassword => '請重複輸入密碼';

  @override
  String get account => '帳號';

  @override
  String get verificationCode => '驗證碼';

  @override
  String get getVerificationCode => '獲取驗證碼';

  @override
  String get newPassword => '新密碼';

  @override
  String get signUp => '註冊';

  @override
  String get forgotPassword => '忘記密碼 ?';

  @override
  String get goToSignUp => '去註冊';

  @override
  String get goToLogin => '去登入';

  @override
  String get verificationReloadFailed => '重新整理驗證頁失敗，請重試';

  @override
  String get cloudflareVerification => 'Cloudflare 安全驗證';

  @override
  String get reloadVerification => '重新整理驗證';

  @override
  String get webviewLogin => '純 WebView 登入';

  @override
  String get noNotes => '（無說明）';

  @override
  String get failedToLoadChangelog => '獲取更新日誌失敗，請檢查網路';

  @override
  String get noChangelogYet => '暫無更新日誌';
}
