// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ar';

  static String m0(tip) => "ساعدني بهذه النصيحة: ${tip}";

  static String m1(name, country) =>
      "تسجيل دخول جديد: ${name}، ${country}. هل كنت أنت؟";

  static String m2(name) => "تسجيل دخول جديد: ${name}. هل كنت أنت؟";

  static String m3(days) =>
      "${Intl.plural(days, zero: 'ينتهي اشتراك Plus خلال ${days} يوم', one: 'ينتهي اشتراك Plus خلال ${days} يوم', two: 'ينتهي اشتراك Plus خلال يومين', few: 'ينتهي اشتراك Plus خلال ${days} أيام', many: 'ينتهي اشتراك Plus خلال ${days} يومًا', other: 'ينتهي اشتراك Plus خلال ${days} يوم')}";

  static String m4(count) => "${count} شهر";

  static String m5(price) => "${price} ⭐️/شهر";

  static String m6(count) => "${count} Stars";

  static String m7(pct) => "يتبقى ${pct}%. أنهِ مهمة أو مهمتين اليوم لإغلاقه.";

  static String m8(avg, count) =>
      "متوسط الإيداع ≈ ${avg}. حوالي ${count} أخرى مثلها.";

  static String m9(days) =>
      "يتبقى ${days} يومًا. الخطوات اليومية الصغيرة تلحق أسرع من القفزات الكبيرة.";

  static String m10(left) =>
      "يتبقى ${left}. حدّث التاريخ أو زد الإيداعات المنتظمة.";

  static String m11(days, pct) =>
      "يتبقى ${days} يومًا، التقدم ${pct}%. اختر مهمة أساسية لليوم.";

  static String m12(left) =>
      "يتبقى ${left}. أي إيداع اليوم ما زال يدفع التقدم.";

  static String m13(pct) =>
      "التقدم ${pct}%. خطوة صغيرة اليوم أفضل من خطة مثالية.";

  static String m14(pct) =>
      "المهام منتهية لكن التقدم ${pct}%. أضف خطوة جديدة للحفاظ على الزخم.";

  static String m15(current, total) => "نصيحة ${current} من ${total}";

  static String m16(pct, peak) =>
      "الإنتاجية ${pct}%. أنت عادة أقوى في «${peak}» — رتّب العمل المهم حينها.";

  static String m17(days, perDay, pct) =>
      "يتبقى ${days} يومًا. ≈ ${perDay}/يوم (التقدم ${pct}%).";

  static String m18(pct) =>
      "التقدم ${pct}%. الانتظام أفضل من إيداعات كبيرة نادرة.";

  static String m19(days) =>
      "سلسلة ${days} يوم. لا تقطعها: مهمة صغيرة واحدة اليوم تكفي.";

  static String m20(pct, peak, day) =>
      "الإنتاجية ${pct}%. الذروة: ${peak}، أفضل يوم: ${day}. حافظ على هذا الإيقاع.";

  static String m21(done, total) =>
      "أُغلق ${done} من ${total}. قلّل القائمة أو أعد جدولة الزائد — مهام أقل، إكمال أعلى.";

  static String m22(version) => "الإصدار ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("تمت إضافة المهمة"),
    "addGoal": MessageLookupByLibrary.simpleMessage("إضافة هدف"),
    "aiReading": MessageLookupByLibrary.simpleMessage("جارٍ القراءة…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "تم نسخ إعداد WAVE AI",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("جارٍ التفكير…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("نشط"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "هذه الواجهة مخصصة لعملاء Ai من جهات خارجية والخدمات الخارجية التي يمكنها الاتصال بـ wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage("فشل إنشاء مفتاح API"),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "حافظ على خصوصية مفتاح API. أي شخص يصل إليه قد يصل إلى حساب wave الخاص بك.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("مفتاح API جاهز"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "حُفظ بأمان على هذا الجهاز ونُسخ إلى الحافظة.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("أذونات API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "اختر ما يمكن لمساعد Ai القيام به بحساب WAVE الخاص بك.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("نشط"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("إيقاف"),
    "apr": MessageLookupByLibrary.simpleMessage("أبريل"),
    "apr1": MessageLookupByLibrary.simpleMessage("أبريل"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("أغسطس"),
    "aug1": MessageLookupByLibrary.simpleMessage("أغسطس"),
    "autoLock": MessageLookupByLibrary.simpleMessage("القفل التلقائي"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("بعد 5 ساعات"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage("بعد 5 دقائق"),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("فورًا"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("بعد ساعة واحدة"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage(
      "بعد دقيقة واحدة",
    ),
    "avtprod": MessageLookupByLibrary.simpleMessage("التجديد التلقائي"),
    "bez": MessageLookupByLibrary.simpleMessage(" - مهام وأهداف بلا حدود"),
    "bezv": MessageLookupByLibrary.simpleMessage("الأمان"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("لا، أنهِ الجلسة"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("انتقال"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("تجديد"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage("انتهى اشتراك Plus"),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "ينتهي اشتراك Plus اليوم",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("بدون تذكير"),
    "canSkip": MessageLookupByLibrary.simpleMessage("يمكنك التخطي"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("تغيير رمز المرور"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "تم نسخ إعداد ChatGPT Actions",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("كيف يمكنني مساعدتك؟"),
    "cht": MessageLookupByLibrary.simpleMessage("الخميس"),
    "cht2": MessageLookupByLibrary.simpleMessage("خمي"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("ما يشمله الاشتراك:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage("كم ادّخرت بالفعل؟"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("تم نسخ إعداد CLI"),
    "clol": MessageLookupByLibrary.simpleMessage("كم تريد أن تدّخر؟"),
    "copy": MessageLookupByLibrary.simpleMessage("نسخ"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("الصق في محادثة Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("نسخ إعداد Ai"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT في المتصفح",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "نسخ إعداد ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("نسخ إعداد CLI"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("نسخ إعدادات MCP"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "d": MessageLookupByLibrary.simpleMessage("داكن"),
    "danzah": MessageLookupByLibrary.simpleMessage("البيانات محمية"),
    "dat": MessageLookupByLibrary.simpleMessage("التاريخ: "),
    "day": MessageLookupByLibrary.simpleMessage("نهارًا"),
    "days": MessageLookupByLibrary.simpleMessage("يوم\nمتتالٍ"),
    "db": MessageLookupByLibrary.simpleMessage("إضافة"),
    "dd": MessageLookupByLibrary.simpleMessage(" حتى "),
    "dec": MessageLookupByLibrary.simpleMessage("ديسمبر"),
    "dec1": MessageLookupByLibrary.simpleMessage("ديسمبر"),
    "delete": MessageLookupByLibrary.simpleMessage("تم حذف المهمة"),
    "den": MessageLookupByLibrary.simpleMessage("هدف مالي"),
    "devActive": MessageLookupByLibrary.simpleMessage("الجلسات النشطة"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "إنهاء الجلسات غير النشطة تلقائيًا بعد",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("البلد"),
    "devCreated": MessageLookupByLibrary.simpleMessage("أول تسجيل دخول"),
    "devEnd": MessageLookupByLibrary.simpleMessage("إنهاء الجلسة"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "إنهاء هذه الجلسة؟ ستحتاج إلى تسجيل الدخول مجددًا على ذلك الجهاز.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "إنهاء جميع الجلسات الأخرى",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "إنهاء جميع الجلسات الأخرى؟ ستحتاج إلى تسجيل الدخول مجددًا على تلك الأجهزة.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("آخر نشاط"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("شهر واحد"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 أشهر"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 أشهر"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "لا توجد جلسات نشطة أخرى",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("إيقاف"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("تشغيل"),
    "devOnline": MessageLookupByLibrary.simpleMessage("متصل"),
    "devThis": MessageLookupByLibrary.simpleMessage("هذا الجهاز"),
    "devTitle": MessageLookupByLibrary.simpleMessage("الأجهزة"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "تعذّر تحميل الجلسات",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("غير معروف"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("أسبوع واحد"),
    "dkhk": MessageLookupByLibrary.simpleMessage("حتى متى تريد الادخار"),
    "dlt": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
    "dob": MessageLookupByLibrary.simpleMessage("إضافة مهمة"),
    "dobpz": MessageLookupByLibrary.simpleMessage("أضف المهمة الأولى\nلهدفك"),
    "done": MessageLookupByLibrary.simpleMessage("تم"),
    "dup": MessageLookupByLibrary.simpleMessage("تكرار"),
    "duptond": MessageLookupByLibrary.simpleMessage("تكرار لليوم التالي"),
    "em": MessageLookupByLibrary.simpleMessage("اختر رمزًا تعبيريًا"),
    "emailBody": MessageLookupByLibrary.simpleMessage("مرحبًا،"),
    "eml": MessageLookupByLibrary.simpleMessage("اسم المستخدم الخاص بك"),
    "en": MessageLookupByLibrary.simpleMessage("الإنجليزية"),
    "enable": MessageLookupByLibrary.simpleMessage("تفعيل"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "يمكنك استخدام Touch ID أو Face ID بدلًا من إدخال رمز المرور.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "تفعيل المقاييس الحيوية؟",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("أدخل PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ. يرجى المحاولة لاحقًا",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("مساءً"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("استكشف"),
    "feb": MessageLookupByLibrary.simpleMessage("فبراير"),
    "feb1": MessageLookupByLibrary.simpleMessage("فبراير"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("إنشاء مفتاح API"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "تعذّر العثور على بطاقة الهدف في الشاشة الرئيسية.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage("حتى متى تريد تحقيقه"),
    "goalLabel": MessageLookupByLibrary.simpleMessage("الهدف"),
    "goalReady": MessageLookupByLibrary.simpleMessage("الهدف جاهز"),
    "goals": MessageLookupByLibrary.simpleMessage("أهدافي"),
    "hello": MessageLookupByLibrary.simpleMessage("مرحبًا!"),
    "high": MessageLookupByLibrary.simpleMessage("عالية"),
    "history": MessageLookupByLibrary.simpleMessage("السجل"),
    "hlp": MessageLookupByLibrary.simpleMessage("المساعدة"),
    "hr": MessageLookupByLibrary.simpleMessage("ستكون أهدافك هنا"),
    "ikn": MessageLookupByLibrary.simpleMessage("أيقونة التطبيق"),
    "importance": MessageLookupByLibrary.simpleMessage("الأولوية"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "في حال وجود مشاكل في الإنترنت والطلبات،\nأو مع عدد كبير جدًا من الطلبات،\nقد يستغرق الرد على سؤالك\nمن 5 إلى 30 يومًا أو أكثر.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("سجل المحادثة"),
    "istorp": MessageLookupByLibrary.simpleMessage("السجل فارغ"),
    "istr": MessageLookupByLibrary.simpleMessage("سجل الإيداعات"),
    "izmen": MessageLookupByLibrary.simpleMessage("تعديل"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("تعديل المهمة"),
    "izuch": MessageLookupByLibrary.simpleMessage("تعرّف أكثر على w+"),
    "jan": MessageLookupByLibrary.simpleMessage("يناير"),
    "jan1": MessageLookupByLibrary.simpleMessage("يناير"),
    "jir": MessageLookupByLibrary.simpleMessage("نص عريض"),
    "jul": MessageLookupByLibrary.simpleMessage("يوليو"),
    "jul1": MessageLookupByLibrary.simpleMessage("يوليو"),
    "jun": MessageLookupByLibrary.simpleMessage("يونيو"),
    "jun1": MessageLookupByLibrary.simpleMessage("يونيو"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("سيظهر بجانب الاسم"),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("قفل رمز المرور"),
    "lngv": MessageLookupByLibrary.simpleMessage("اللغة"),
    "low": MessageLookupByLibrary.simpleMessage("منخفضة"),
    "mar": MessageLookupByLibrary.simpleMessage("مارس"),
    "mar1": MessageLookupByLibrary.simpleMessage("مارس"),
    "may": MessageLookupByLibrary.simpleMessage("مايو"),
    "may1": MessageLookupByLibrary.simpleMessage("مايو"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "تم نسخ إعداد WAVE MCP",
    ),
    "md": MessageLookupByLibrary.simpleMessage("تم إنشاء الهدف!"),
    "medium": MessageLookupByLibrary.simpleMessage("متوسطة"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "حتى متى تريد الادخار",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("الادخار جاهز"),
    "morn": MessageLookupByLibrary.simpleMessage("صباحًا"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "اختر الطريقة\nالتي\nستتواصل بها معنا",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("ادّخر"),
    "nakbols": MessageLookupByLibrary.simpleMessage("ادّخرت أكثر مما يلزم"),
    "name": MessageLookupByLibrary.simpleMessage("الاسم"),
    "nap": MessageLookupByLibrary.simpleMessage("التذكيرات"),
    "napozad": MessageLookupByLibrary.simpleMessage("تذكير بالمهمة"),
    "naz": MessageLookupByLibrary.simpleMessage("أدخل اسم هدفك"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "يجب ألا تطابق كلمة المرور الجديدة القديمة",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("لا توجد إيداعات"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "ليس لديك حساب؟\nانقر لإنشاء واحد",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("كلمة المرور غير صحيحة"),
    "newchat": MessageLookupByLibrary.simpleMessage("محادثة جديدة"),
    "newdial": MessageLookupByLibrary.simpleMessage("حوار جديد"),
    "ng": MessageLookupByLibrary.simpleMessage("انقر على الخيار المطلوب"),
    "nhv": MessageLookupByLibrary.simpleMessage("انقر للاختيار"),
    "night": MessageLookupByLibrary.simpleMessage("ليلًا"),
    "nml": MessageLookupByLibrary.simpleMessage("لا يوجد اسم مستخدم"),
    "nnm": MessageLookupByLibrary.simpleMessage("لا يوجد اسم"),
    "no": MessageLookupByLibrary.simpleMessage("لا"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage(
      "لا يوجد مفتاح API بعد",
    ),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "اتركه فارغًا إن لم تكن هناك أولوية",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("لا توجد مهام هذا الأسبوع"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "لا توجد مهام غير منتهية",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("ليس الآن"),
    "nov": MessageLookupByLibrary.simpleMessage("نوفمبر"),
    "nov1": MessageLookupByLibrary.simpleMessage("نوفمبر"),
    "novprl": MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
    "nstrt": MessageLookupByLibrary.simpleMessage("خصّص التطبيق"),
    "ntreb": MessageLookupByLibrary.simpleMessage("رمز @ غير مطلوب"),
    "nvzad": MessageLookupByLibrary.simpleMessage("مهمة جديدة"),
    "nz": MessageLookupByLibrary.simpleMessage("لا توجد مهام"),
    "nzzad": MessageLookupByLibrary.simpleMessage("اسم المهمة"),
    "ob": MessageLookupByLibrary.simpleMessage("هدف عادي"),
    "obzorak": MessageLookupByLibrary.simpleMessage("نظرة عامة على النشاط"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("مسح الكل"),
    "oct": MessageLookupByLibrary.simpleMessage("أكتوبر"),
    "oct1": MessageLookupByLibrary.simpleMessage("أكتوبر"),
    "ofrv": MessageLookupByLibrary.simpleMessage("التصميم"),
    "ok": MessageLookupByLibrary.simpleMessage("موافق"),
    "okonchn": MessageLookupByLibrary.simpleMessage("تاريخ الانتهاء - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "جميع بياناتك محمية بتشفير ws1.1 من طرف إلى طرف.\n\nيحدث التشفير محليًا على جهازك قبل الإرسال إلى السحابة. خادم wave يرى فقط سلسلة عشوائية من الأحرف.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("ادفع"),
    "ot": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "otkrp": MessageLookupByLibrary.simpleMessage("إلغاء التثبيت"),
    "otnt": MessageLookupByLibrary.simpleMessage("سحب"),
    "pcht": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "pdcb": MessageLookupByLibrary.simpleMessage("حسب رغبتك"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "لمزيد من المعلومات انقر هنا",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("التحقق من الهوية"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "إذن التذكيرات الدقيقة — حتى تصل الإشعارات في الوقت الذي حددته تمامًا.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "إذن النشاط في الخلفية — على بعض الأجهزة قد لا تعمل التذكيرات بدون هذا الإذن.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "سيطلب منك النظام ثلاث أذونات. وهي ضرورية حتى تصل تذكيرات المهام في الوقت المناسب وتعمل بشكل صحيح.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "لا نستخدم هذه الأذونات لأي غرض سيئ — فهي مطلوبة فقط لعمل التذكيرات بشكل صحيح.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "إذن الإشعارات — لتتلقى التذكيرات.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("حسنًا"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("انتبه!"),
    "permRead": MessageLookupByLibrary.simpleMessage("قراءة"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("قراءة الأهداف"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "عرض الأهداف العادية والمالية",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("قراءة الإحصاءات"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage("عرض تقدّمك"),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("قراءة المهام"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "عرض مهامك والمخطط",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("كتابة"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("إدارة الأهداف"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "إنشاء الأهداف وتعديلها وحذفها وتثبيتها",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("إدارة المهام"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "إنشاء المهام وتعديلها وحذفها وإكمالها",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("مفتاح API الشخصي"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "رمزا PIN غير متطابقين، حاول مرة أخرى",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("ذروات\nالنشاط"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("سنة واحدة"),
    "planner": MessageLookupByLibrary.simpleMessage("المخطط"),
    "pltknf": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
    "pn": MessageLookupByLibrary.simpleMessage("الاثنين"),
    "pn1": MessageLookupByLibrary.simpleMessage("الأهداف"),
    "pn2": MessageLookupByLibrary.simpleMessage("اثن"),
    "pod": MessageLookupByLibrary.simpleMessage("مشاركة"),
    "polnn": MessageLookupByLibrary.simpleMessage("المستخدم غير موجود"),
    "pop": MessageLookupByLibrary.simpleMessage("إضافة"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "إذا أكّدت هذا الإجراء، سيتم حذف جميع بياناتك.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "إذا أكّدت هذا الإجراء، ستسجّل الخروج من هذا الحساب. لن يُحذف الحساب ولن تُفقد أي بيانات.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "اكتب اسم المستخدم وكلمة المرور؛\nإذا فقدت هذه المعلومات، لن\nتتمكن من الوصول إلى حسابك.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "هل كتبت\nاسم المستخدم وكلمة المرور؟",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "إذا فقدت اسم المستخدم أو كلمة المرور أو كليهما، فلن تتمكن من تسجيل الدخول مجددًا أو استعادة بياناتك؛ لذلك نوصي بكتابتهما لتجنب فقدان الوصول. بالنقر على الزر، تؤكد أنك تتحمل مسؤولية حماية بياناتك وضمان الوصول إليها في أي وقت.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("حول التطبيق"),
    "prl": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "يجب أن تكون كلمة المرور 6 أحرف على الأقل",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("متابعة"),
    "prochl": MessageLookupByLibrary.simpleMessage("الأيام الماضية"),
    "produc": MessageLookupByLibrary.simpleMessage("الإنتاجية"),
    "producday": MessageLookupByLibrary.simpleMessage("يوم\nمنتج"),
    "producmonth": MessageLookupByLibrary.simpleMessage("شهر\nمنتج"),
    "profile": MessageLookupByLibrary.simpleMessage("الملف الشخصي"),
    "pt": MessageLookupByLibrary.simpleMessage("الجمعة"),
    "pt2": MessageLookupByLibrary.simpleMessage("جمع"),
    "ptpr": MessageLookupByLibrary.simpleMessage("صورة الملف الشخصي"),
    "pushBody": MessageLookupByLibrary.simpleMessage("لديك مهمة مجدولة"),
    "pushTitle": MessageLookupByLibrary.simpleMessage("تذكير wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "اسمح بالإشعارات في إعدادات النظام",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("تعديل"),
    "reg": MessageLookupByLibrary.simpleMessage("التسجيل"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "إعادة إنشاء مفتاح API",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("أعد إدخال PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("الروسية"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("حجم النص"),
    "s": MessageLookupByLibrary.simpleMessage("النظام"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "تعذّر حفظ الهدف. يرجى المحاولة مرة أخرى.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("السبت"),
    "sb2": MessageLookupByLibrary.simpleMessage("سبت"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 الموعد النهائي:"),
    "seg": MessageLookupByLibrary.simpleMessage("اليوم"),
    "selectDate": MessageLookupByLibrary.simpleMessage("اختر التاريخ"),
    "selectImportance": MessageLookupByLibrary.simpleMessage("اختر الأولوية"),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "اختر طريقة الدفع",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("اختر التاريخ والوقت"),
    "sep": MessageLookupByLibrary.simpleMessage("سبتمبر"),
    "sep1": MessageLookupByLibrary.simpleMessage("سبتمبر"),
    "setPin": MessageLookupByLibrary.simpleMessage("تعيين PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 الهدف:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("مشاركة مع Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("تخطي"),
    "skop": MessageLookupByLibrary.simpleMessage("تم النسخ إلى الحافظة"),
    "smen": MessageLookupByLibrary.simpleMessage("تغيير"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 هدف الادخار"),
    "sox": MessageLookupByLibrary.simpleMessage("حفظ"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 التقدم:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("طريقة الدفع"),
    "sr": MessageLookupByLibrary.simpleMessage("الأربعاء"),
    "sr2": MessageLookupByLibrary.simpleMessage("أرب"),
    "srttkst": MessageLookupByLibrary.simpleMessage("تذكير"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("الإحصاءات"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - إحصاءات مع Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("إعدادات التطبيق"),
    "sub": MessageLookupByLibrary.simpleMessage("الاشتراك"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 المدّخر حتى الآن"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("اسحب للإضافة"),
    "tdy": MessageLookupByLibrary.simpleMessage("اليوم في"),
    "tekprl": MessageLookupByLibrary.simpleMessage("كلمة المرور الحالية"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("قناة Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage(
      "أوشكت على الانتهاء",
    ),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("بوتيرتك"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("متأخر عن الوتيرة"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("قسّمه"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "أضف 3 مهام صغيرة لهذا الأسبوع — يصبح الهدف ملموسًا.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("انتهى الموعد"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "حدّث التاريخ أو سرّع. موعد قصير واقعي أفضل من موعد بلا نهاية.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("الموعد قريب"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("مستحق اليوم"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("أول إيداع"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "ابدأ بمبلغ صغير اليوم — العادة أهم من الحجم.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("اكتمل الهدف"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "عمل رائع. ثبّت العادة: ابدأ هدفًا مشابهًا بنفس الوتيرة.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("حافظ على الإيقاع"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("نصيحة"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage("تحتاج خطوة تالية"),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("نصيحة الفترة"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("خطة حتى التاريخ"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("هادئ حتى الآن"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "لا مهام في هذه الفترة بعد. أضف 2–3 في المخطط لإحياء الإحصاءات.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage("إيداعات ثابتة"),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("وضع السلسلة"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("فترة قوية"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("تم بلوغ الهدف"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "وصلت إلى الهدف. احتفل، ثم ضع معلمًا ماليًا تاليًا.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("كثير مفتوح"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("غدًا في"),
    "tmv": MessageLookupByLibrary.simpleMessage("سمة التطبيق"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("غدًا"),
    "tpcl": MessageLookupByLibrary.simpleMessage("اختر نوع الهدف"),
    "turnOff": MessageLookupByLibrary.simpleMessage("إيقاف"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("إيقاف رمز المرور"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد أنك تريد إيقاف رمز المرور؟ سيقلل ذلك من أمان التطبيق.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "إيقاف رمز المرور؟",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("تفعيل رمز المرور"),
    "tx": MessageLookupByLibrary.simpleMessage("إظهار النص"),
    "udalit": MessageLookupByLibrary.simpleMessage("حذف"),
    "udlz": MessageLookupByLibrary.simpleMessage("حذف المهمة؟"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "لديك حساب بالفعل؟\nانقر لتسجيل الدخول",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage("مهام غير منتهية"),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("شروط الخدمة"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("تم التسجيل بنجاح!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*اسم المستخدم اسم فريد وسهل التذكر يُستخدم بدلًا من عنوان البريد الإلكتروني.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("اسم المستخدم"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("إشعارات المهام"),
    "uvedv": MessageLookupByLibrary.simpleMessage("الإشعارات"),
    "vbdt": MessageLookupByLibrary.simpleMessage("اختر التاريخ"),
    "vbtar": MessageLookupByLibrary.simpleMessage("اختر خطة:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("أدخل الاسم"),
    "vdteml": MessageLookupByLibrary.simpleMessage("أدخل اسم المستخدم"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("أدخل الاسم"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("أمس"),
    "vib": MessageLookupByLibrary.simpleMessage("الاهتزاز"),
    "viti": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "voivsv": MessageLookupByLibrary.simpleMessage("سجّل الدخول إلى حسابك"),
    "vps": MessageLookupByLibrary.simpleMessage("أدخل المبلغ"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "أدخل المبلغ وانقر على \'\$\'\nلاختيار العملة",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("الوقت: "),
    "vs": MessageLookupByLibrary.simpleMessage("الأحد"),
    "vs2": MessageLookupByLibrary.simpleMessage("أحد"),
    "vt": MessageLookupByLibrary.simpleMessage("الثلاثاء"),
    "vt2": MessageLookupByLibrary.simpleMessage("ثلا"),
    "vti": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("أدخل المبلغ"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("أدخل الاستعلام"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("أدخل قيمة"),
    "vvnap": MessageLookupByLibrary.simpleMessage("اختر الوقت"),
    "vvpv": MessageLookupByLibrary.simpleMessage("أدخل في الحقل أدناه"),
    "w": MessageLookupByLibrary.simpleMessage("فاتح"),
    "w1": MessageLookupByLibrary.simpleMessage("المزيد من الإمكانيات"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "بلا حدود. إحصائيات. wave AI.\nوكل هذا مشمول في اشتراك w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("الانتقال إلى w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "اربط Ai خارجيًا بـ wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("هل تريد إنشاء هدف آخر؟"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("رمز PIN خاطئ"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "ما هذا؟ نظام التشفير الخاص بنا ws1.1، يحمي بياناتك الشخصية من الأنظار المتطفلة.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("نعم"),
    "yesido": MessageLookupByLibrary.simpleMessage("نعم، لقد كتبتها"),
    "yrnm": MessageLookupByLibrary.simpleMessage("ما اسمك؟"),
    "zad": MessageLookupByLibrary.simpleMessage("المهام"),
    "zadach": MessageLookupByLibrary.simpleMessage("المهمة: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "اطرح سؤالاً\nوسنرد عليك\nفي أقرب وقت ممكن",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("تثبيت"),
    "zakzad": MessageLookupByLibrary.simpleMessage("مهام\nمغلقة"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "اسم المستخدم هذا مستخدم بالفعل، يرجى اختيار آخر!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("رمزك التعبيري هنا"),
    "zgd": MessageLookupByLibrary.simpleMessage("سنويًا"),
    "zmc": MessageLookupByLibrary.simpleMessage("شهريًا"),
    "znd": MessageLookupByLibrary.simpleMessage("أسبوعيًا"),
    "zv": MessageLookupByLibrary.simpleMessage("الصوت"),
  };
}
