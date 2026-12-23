// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a kk locale. All the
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
  String get localeName => 'kk';

  static String m0(tip) => "Осы кеңеспен көмектес: ${tip}";

  static String m1(name, country) =>
      "Жаңа кіру: ${name}, ${country}. Бұл сіз бе?";

  static String m2(name) => "Жаңа кіру: ${name}. Бұл сіз бе?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Plus жазылымы ${days} күннен кейін аяқталады', other: 'Plus жазылымы ${days} күннен кейін аяқталады')}";

  static String m4(count) => "${count} ай";

  static String m5(price) => "${price} ⭐️/ай";

  static String m6(count) => "${count} Stars";

  static String m7(pct) => "${pct}% қалды. Бүгін 1–2 тапсырманы жабыңыз.";

  static String m8(avg, count) =>
      "Орташа салым ≈ ${avg}. Мұндай тағы шамамен ${count} рет.";

  static String m9(days) =>
      "Мерзімге ${days} күн қалды. Күн сайын аз-аздан істеген оңай.";

  static String m10(left) =>
      "${left} қалды. Күнді жаңартыңыз немесе тұрақты салымды арттырыңыз.";

  static String m11(days, pct) =>
      "${days} күн қалды, ілгерілеу ${pct}%. Бүгінге бір маңызды тапсырма таңдаңыз.";

  static String m12(left) =>
      "Қалғаны ${left}. Бүгінгі кез келген салым прогресті жылжытады.";

  static String m13(pct) =>
      "Ілгерілеу ${pct}%. Бүгінгі шағын қадам тамаша жоспардан маңызды.";

  static String m14(pct) =>
      "Тапсырмалар жабылды, бірақ ілгерілеу ${pct}%. Жылдамдықты сақтау үшін жаңа қадам қосыңыз.";

  static String m15(current, total) => "Кеңес ${current} / ${total}";

  static String m16(pct, peak) =>
      "Өнімділік ${pct}%. Әдетте «${peak}» уақытында белсендісіз — маңызды істі соған жоспарлаңыз.";

  static String m17(days, perDay, pct) =>
      "${days} күн қалды. ≈ ${perDay}/күн (ілгерілеу ${pct}%).";

  static String m18(pct) =>
      "Ілгерілеу ${pct}%. Тұрақтылық сирек ірі салымдардан жақсы.";

  static String m19(days) =>
      "${days} күн қатарынан. Үзбеңіз: бүгін бір шағын тапсырма жеткілікті.";

  static String m20(pct, peak, day) =>
      "Өнімділік ${pct}%. Шың: ${peak}, ең жақсы күн: ${day}. Осы қарқынды сақтаңыз.";

  static String m21(done, total) =>
      "Жабылды ${done} / ${total}. Тізімді қысқартыңыз — аз тапсырма, жоғары орындау.";

  static String m22(version) => "Нұсқа ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Тапсырма қосылды"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Мақсат қосу"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Оқып жатыр…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI setup көшірілді",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Ойлануда…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Белсенді"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Бұл API wave-ға қосылатын үшінші тарап Ai клиенттері мен сыртқы сервистер үшін арналған.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "API кілтін жасау сәтсіз аяқталды",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "API кілтін құпия сақтаңыз. Оған қол жеткізген кез келген адам wave тіркелгіңізге кіруі мүмкін.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API кілті дайын"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Осы құрылғыда қауіпсіз сақталды және алмасу буферіне көшірілді.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API рұқсаттары"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Ai көмекшісі WAVE тіркелгіңізбен не істей алатынын таңдаңыз.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Белсенді"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Өш."),
    "apr": MessageLookupByLibrary.simpleMessage("сәу"),
    "apr1": MessageLookupByLibrary.simpleMessage("сәуір"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("там"),
    "aug1": MessageLookupByLibrary.simpleMessage("тамыз"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Автоматты құлыптау"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage(
      "5 сағаттан кейін",
    ),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "5 минуттан кейін",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Дереу"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("1 сағаттан кейін"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage(
      "1 минуттан кейін",
    ),
    "avtprod": MessageLookupByLibrary.simpleMessage("Автожаңарту"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " — Шектеусіз тапсырмалар мен мақсаттар",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Қауіпсіздік"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Жоқ, сеансты аяқтау"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Өту"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Жаңарту"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Plus жазылымы аяқталды",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Plus жазылымы бүгін аяқталады",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Еске салғыш жоқ"),
    "canSkip": MessageLookupByLibrary.simpleMessage("өткізуге болады"),
    "changePasscode": MessageLookupByLibrary.simpleMessage(
      "Құлып кодын өзгерту",
    ),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup көшірілді",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Қалай көмектесе аламын?"),
    "cht": MessageLookupByLibrary.simpleMessage("бейсенбі"),
    "cht2": MessageLookupByLibrary.simpleMessage("бс"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("Жазылымға не кіреді:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage("Қанша жинақтадыңыз?"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "CLI setup көшірілді",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("Қанша жинақтағыңыз келеді?"),
    "copy": MessageLookupByLibrary.simpleMessage("Көшіру"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Ai чатына қойыңыз"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Ai setup көшіру"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Браузердегі Custom GPT",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup көшіру",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("CLI setup көшіру"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("MCP config көшіру"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Тіркелгі құру"),
    "d": MessageLookupByLibrary.simpleMessage("Қараңғы"),
    "danzah": MessageLookupByLibrary.simpleMessage("Деректер қорғалған"),
    "dat": MessageLookupByLibrary.simpleMessage("Күн: "),
    "day": MessageLookupByLibrary.simpleMessage("күн"),
    "days": MessageLookupByLibrary.simpleMessage("күн\nқатарынан"),
    "db": MessageLookupByLibrary.simpleMessage("Қосу"),
    "dd": MessageLookupByLibrary.simpleMessage(" Дейін "),
    "dec": MessageLookupByLibrary.simpleMessage("жел"),
    "dec1": MessageLookupByLibrary.simpleMessage("желтоқсан"),
    "delete": MessageLookupByLibrary.simpleMessage("Тапсырма жойылды"),
    "den": MessageLookupByLibrary.simpleMessage("Ақшалай мақсат"),
    "devActive": MessageLookupByLibrary.simpleMessage("Белсенді сеанстар"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Белсенді емес сеанстарды автоматты түрде аяқтау",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Ел"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Алғашқы кіру"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Сеансты аяқтау"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Бұл сеансты аяқтау керек пе? Сол құрылғыда қайта кіру қажет болады.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Басқа барлық сеанстарды аяқтау",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Басқа барлық сеанстарды аяқтау керек пе? Сол құрылғыларда қайта кіру қажет болады.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Соңғы белсенділік"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 ай"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 ай"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 ай"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Басқа белсенді сеанс жоқ",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Өшірулі"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Қосулы"),
    "devOnline": MessageLookupByLibrary.simpleMessage("желіде"),
    "devThis": MessageLookupByLibrary.simpleMessage("Бұл құрылғы"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Құрылғылар"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Сеанстарды жүктеу мүмкін болмады",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Белгісіз"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 апта"),
    "dkhk": MessageLookupByLibrary.simpleMessage("қай күнге дейін жинақтайсыз"),
    "dlt": MessageLookupByLibrary.simpleMessage("Тіркелгіні жою"),
    "dob": MessageLookupByLibrary.simpleMessage("Тапсырма қосу"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Мақсатыңызға\nалғашқы тапсырманы қосыңыз",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Дайын"),
    "dup": MessageLookupByLibrary.simpleMessage("Көшіру"),
    "duptond": MessageLookupByLibrary.simpleMessage("Келесі күнге көшіру"),
    "em": MessageLookupByLibrary.simpleMessage("Эмодзи таңдаңыз"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Сәлеметсіз бе,"),
    "eml": MessageLookupByLibrary.simpleMessage("Пайдаланушы атыңыз"),
    "en": MessageLookupByLibrary.simpleMessage("Ағылшынша"),
    "enable": MessageLookupByLibrary.simpleMessage("Қосу"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Құлып кодын енгізудің орнына Touch ID немесе Face ID пайдалануға болады.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Биометрияны қосу керек пе?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("PIN енгізіңіз"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Қате орын алды. Кейінірек қайталап көріңіз",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("кеш"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Талқылау"),
    "feb": MessageLookupByLibrary.simpleMessage("ақп"),
    "feb1": MessageLookupByLibrary.simpleMessage("ақпан"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("API кілті жасау"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Басты экранда мақсат картасын табу мүмкін болмады.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "қай күнге дейін жеткізесіз",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Мақсат"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Мақсат дайын"),
    "goals": MessageLookupByLibrary.simpleMessage("Менің мақсаттарым"),
    "hello": MessageLookupByLibrary.simpleMessage("Сәлем!"),
    "high": MessageLookupByLibrary.simpleMessage("Жоғары"),
    "history": MessageLookupByLibrary.simpleMessage("Тарих"),
    "hlp": MessageLookupByLibrary.simpleMessage("Көмек"),
    "hr": MessageLookupByLibrary.simpleMessage(
      "Мақсаттарыңыз осы жерде болады",
    ),
    "ikn": MessageLookupByLibrary.simpleMessage("Қолданба белгішесі"),
    "importance": MessageLookupByLibrary.simpleMessage("Басымдық"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Интернет немесе өтінімдердегі ақауларда,\nне өте көп сұраулар кезінде\nжауап 5-тен 30 күнге дейін\nнемесе одан да ұзаққа созылуы мүмкін.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Чат тарихы"),
    "istorp": MessageLookupByLibrary.simpleMessage("Тарих бос"),
    "istr": MessageLookupByLibrary.simpleMessage("Толықтыру тарихы"),
    "izmen": MessageLookupByLibrary.simpleMessage("Өңдеу"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Тапсырманы өңдеу"),
    "izuch": MessageLookupByLibrary.simpleMessage("w+ туралы толығырақ"),
    "jan": MessageLookupByLibrary.simpleMessage("қаң"),
    "jan1": MessageLookupByLibrary.simpleMessage("қаңтар"),
    "jir": MessageLookupByLibrary.simpleMessage("Қалың мәтін"),
    "jul": MessageLookupByLibrary.simpleMessage("шіл"),
    "jul1": MessageLookupByLibrary.simpleMessage("шілде"),
    "jun": MessageLookupByLibrary.simpleMessage("мау"),
    "jun1": MessageLookupByLibrary.simpleMessage("маусым"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("атаудың жанында көрінеді"),
    "key": MessageLookupByLibrary.simpleMessage("Кіру кілттері"),
    "kod": MessageLookupByLibrary.simpleMessage("Құлып коды"),
    "lngv": MessageLookupByLibrary.simpleMessage("Тіл"),
    "low": MessageLookupByLibrary.simpleMessage("Төмен"),
    "mar": MessageLookupByLibrary.simpleMessage("нау"),
    "mar1": MessageLookupByLibrary.simpleMessage("наурыз"),
    "may": MessageLookupByLibrary.simpleMessage("мам"),
    "may1": MessageLookupByLibrary.simpleMessage("мамыр"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP config көшірілді",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Мақсат құрылды!"),
    "medium": MessageLookupByLibrary.simpleMessage("Орта"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "қай күнге дейін жинақтайсыз",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Жинақ дайын"),
    "morn": MessageLookupByLibrary.simpleMessage("таң"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Бізбен байланысатын\nтәсілді\nтаңдаңыз",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Жинақтау"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Керегінен артық жинақталды",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Аты"),
    "nap": MessageLookupByLibrary.simpleMessage("Еске салғыштар"),
    "napozad": MessageLookupByLibrary.simpleMessage("Тапсырма еске салғышы"),
    "naz": MessageLookupByLibrary.simpleMessage("Мақсат атауын енгізіңіз"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Жаңа құпия сөз ескісімен бірдей болмауы керек",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Толықтыру жоқ"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Тіркелгіңіз жоқ па?\nҚұру үшін басыңыз",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Құпия сөз дұрыс емес"),
    "newchat": MessageLookupByLibrary.simpleMessage("Жаңа чат"),
    "newdial": MessageLookupByLibrary.simpleMessage("Жаңа диалог"),
    "ng": MessageLookupByLibrary.simpleMessage("қажет нұсқаны басыңыз"),
    "nhv": MessageLookupByLibrary.simpleMessage("Таңдау үшін басыңыз"),
    "night": MessageLookupByLibrary.simpleMessage("түн"),
    "nml": MessageLookupByLibrary.simpleMessage("Пайдаланушы аты жоқ"),
    "nnm": MessageLookupByLibrary.simpleMessage("Аты жоқ"),
    "no": MessageLookupByLibrary.simpleMessage("Жоқ"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("API кілті әлі жоқ"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Басымдық болмаса, бос қалдырыңыз",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("Осы аптада тапсырма жоқ"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Аяқталмаған тапсырма жоқ",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Қазір емес"),
    "nov": MessageLookupByLibrary.simpleMessage("қар"),
    "nov1": MessageLookupByLibrary.simpleMessage("қараша"),
    "novprl": MessageLookupByLibrary.simpleMessage("Жаңа құпия сөз"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Қолданбаны бейімдеңіз"),
    "ntreb": MessageLookupByLibrary.simpleMessage("@ таңбасы қажет емес"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Жаңа тапсырма"),
    "nz": MessageLookupByLibrary.simpleMessage("Тапсырма жоқ"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Тапсырма атауы"),
    "ob": MessageLookupByLibrary.simpleMessage("Кәдімгі мақсат"),
    "obzorak": MessageLookupByLibrary.simpleMessage("белсенділік шолуы"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Барлығын тазалау"),
    "oct": MessageLookupByLibrary.simpleMessage("қаз"),
    "oct1": MessageLookupByLibrary.simpleMessage("қазан"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Дизайн"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Аяқталуы — "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Барлық деректеріңіз ws1.1 ұштан-ұшқа шифрлаумен қорғалған.\n\nШифрлау бұлтқа жіберілмес бұрын құрылғыңызда жергілікті түрде орындалады. wave сервері тек кездейсоқ таңбалар тізбегін көреді.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Төлеу"),
    "ot": MessageLookupByLibrary.simpleMessage("Бас тарту"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Бекітуден алу"),
    "otnt": MessageLookupByLibrary.simpleMessage("Шығару"),
    "pcht": MessageLookupByLibrary.simpleMessage("Электрондық пошта"),
    "pdcb": MessageLookupByLibrary.simpleMessage("өзіңізге"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Толығырақ ақпарат үшін осыны басыңыз",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Жеке басты растаңыз"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Нақты еске салғыш рұқсаты — хабарландырулар көрсеткен уақытта келуі үшін.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Фонда жұмыс рұқсаты — кейбір құрылғыларда осысыз еске салғыштар жұмыс істемеуі мүмкін.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Жүйе үш рұқсат сұрайды. Олар тапсырма еске салғыштары уақытында және дұрыс жұмыс істеуі үшін қажет.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Бұл рұқсаттарды зиянды мақсатта пайдаланбаймыз — тек еске салғыштардың дұрыс жұмысы үшін.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Хабарландыру рұқсаты — еске салғыштар алу үшін.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Түсінікті"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Назар аударыңыз!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Оқу"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Мақсаттарды оқу"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Кәдімгі және ақшалай мақсаттарды көру",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Статистиканы оқу"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Ілгерілеуді көру",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Тапсырмаларды оқу"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Тапсырмалар мен жоспарлаушыны көру",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Жазу"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage(
      "Мақсаттарды басқару",
    ),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Мақсаттарды құру, өңдеу, жою және бекіту",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage(
      "Тапсырмаларды басқару",
    ),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Тапсырмаларды құру, өңдеу, жою және орындау",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("Жеке API кілті"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN сәйкес келмеді, қайталап көріңіз",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("белсенділік\nшіңдері"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 жыл"),
    "planner": MessageLookupByLibrary.simpleMessage("Жоспарлаушы"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Құпиялылық саясаты"),
    "pn": MessageLookupByLibrary.simpleMessage("дүйсенбі"),
    "pn1": MessageLookupByLibrary.simpleMessage("Мақсаттар"),
    "pn2": MessageLookupByLibrary.simpleMessage("дс"),
    "pod": MessageLookupByLibrary.simpleMessage("Бөлісу"),
    "polnn": MessageLookupByLibrary.simpleMessage("Пайдаланушы табылмады"),
    "pop": MessageLookupByLibrary.simpleMessage("Толықтыру"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Бұл әрекетті растасаңыз, барлық деректеріңіз жойылады.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Бұл әрекетті растасаңыз, осы тіркелгіден шығасыз. Тіркелгі жойылмайды, деректер жоғалмайды.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Пайдаланушы атыңыз бен құпия сөзді жазыңыз;\nоларды жоғалтсаңыз, тіркелгіге\nқайта кіре алмайсыз.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Пайдаланушы атыңыз бен\nқұпия сөзді жаздыңыз ба?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Пайдаланушы атын, құпия сөзді немесе екеуін де жоғалтсаңыз, қайта кіру және деректерді қалпына келтіру мүмкін емес. Сондықтан қатынас үшін оларды жазып алғаныңыз жөн. Түймені басу арқылы деректеріңіздің сақталуына және оларға кез келген уақытта қол жеткізуге жауапкершілікті өз мойныңызға алатыныңызды растайсыз.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Қолданба туралы"),
    "prl": MessageLookupByLibrary.simpleMessage("Құпия сөз"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Құпия сөз кем дегенде 6 таңбадан тұруы керек",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Жалғастыру"),
    "prochl": MessageLookupByLibrary.simpleMessage("Өткен күндер"),
    "produc": MessageLookupByLibrary.simpleMessage("өнімділік"),
    "producday": MessageLookupByLibrary.simpleMessage("өнімді\nкүн"),
    "producmonth": MessageLookupByLibrary.simpleMessage("өнімді\nай"),
    "profile": MessageLookupByLibrary.simpleMessage("Бейін"),
    "pt": MessageLookupByLibrary.simpleMessage("жұма"),
    "pt2": MessageLookupByLibrary.simpleMessage("жм"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Бейін суреті"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Сізде жоспарланған тапсырма бар",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("wave еске салғышы"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Жүйе параметрлерінде хабарландыруларға рұқсат беріңіз",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Өңдеу"),
    "reg": MessageLookupByLibrary.simpleMessage("Тіркелу"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "API кілтін қайта жасау",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("PIN қайталаңыз"),
    "rus": MessageLookupByLibrary.simpleMessage("Орысша"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Мәтін өлшемі"),
    "s": MessageLookupByLibrary.simpleMessage("Жүйелік"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Мақсатты сақтау мүмкін болмады. Қайталап көріңіз.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("сенбі"),
    "sb2": MessageLookupByLibrary.simpleMessage("сб"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Мерзім:"),
    "seg": MessageLookupByLibrary.simpleMessage("Бүгін"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Күнді таңдау"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Басымдықты таңдаңыз",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Төлем әдісін таңдау",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage(
      "Күн мен уақытты таңдаңыз",
    ),
    "sep": MessageLookupByLibrary.simpleMessage("қыр"),
    "sep1": MessageLookupByLibrary.simpleMessage("қыркүйек"),
    "setPin": MessageLookupByLibrary.simpleMessage("PIN орнатыңыз"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Мақсат:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Ai-мен бөлісу"),
    "skip": MessageLookupByLibrary.simpleMessage("Өткізу"),
    "skop": MessageLookupByLibrary.simpleMessage("Алмасу буферіне көшірілді"),
    "smen": MessageLookupByLibrary.simpleMessage("Ауыстыру"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Жинақтау мақсаты"),
    "sox": MessageLookupByLibrary.simpleMessage("Сақтау"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Ілгерілеу:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Төлем әдісі"),
    "sr": MessageLookupByLibrary.simpleMessage("сәрсенбі"),
    "sr2": MessageLookupByLibrary.simpleMessage("ср"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Еске салғыш"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Статистика"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " — Серия режимі бар статистика",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Қолданба параметрлері"),
    "sub": MessageLookupByLibrary.simpleMessage("Жазылым"),
    "sumg": MessageLookupByLibrary.simpleMessage(
      "💵 Қазірдің өзінде жинақталған",
    ),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("қосу үшін сырғытыңыз"),
    "tdy": MessageLookupByLibrary.simpleMessage("Бүгін, "),
    "tekprl": MessageLookupByLibrary.simpleMessage("Ағымдағы құпия сөз"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("wave Telegram арнасы"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Дерлік дайын"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("Өз қарқыныңызда"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Жоспардан кеш"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Бөлшіктеп қараңыз"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Осы аптаға 3 шағын тапсырма қосыңыз — мақсат нақтырақ болады.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("Мерзім өтті"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Күнді жаңартыңыз немесе қарқыңызды арттырыңыз. Қысқа нақты мерзім шексіз мерзімнен жақсы.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Мерзім жақын"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Бүгін мерзім"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Алғашқы салым"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Бүгін шағын сомадан бастаңыз — дәстүр өлшемнен маңызды.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Мақсат орындалды"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Керемет жұмыс. Дәстүрді бекітіңіз: сол қарқынмен ұқсас мақсат бастаңыз.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Қарқыны сақтаңыз"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Кеңес"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Келесі қадам керек",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Кезең кеңесі"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage(
      "Мерзімге дейінгі жоспар",
    ),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Әлі тыныш"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Осы кезеңде тапсырма жоқ. Жоспарлаушыға 2–3 қосыңыз — статистика оживет.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Тұрақты салымдар",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Серия режимі"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Күшті кезең"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage(
      "Мақсат сомасы жиналды",
    ),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Мақсатқа жеттіңіз. Тойлап, келесі ақшалай белгіні қойыңыз.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Тым көп ашық"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Ертең, "),
    "tmv": MessageLookupByLibrary.simpleMessage("Қолданба тақырыбы"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Ертең"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Мақсат түрін таңдаңыз"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Өшіру"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Құлып кодын өшіру",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Құлып кодын өшіргіңіз келетініне сенімдісіз бе? Бұл қолданба қауіпсіздігін төмендетеді.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Құлып кодын өшіру керек пе?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Құлып кодын қосу"),
    "tx": MessageLookupByLibrary.simpleMessage("Мәтінді көрсету"),
    "udalit": MessageLookupByLibrary.simpleMessage("Жою"),
    "udlz": MessageLookupByLibrary.simpleMessage("Тапсырманы жою керек пе?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Тіркелгіңіз бар ма?\nКіру үшін басыңыз",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Аяқталмаған тапсырмалар",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Қызмет көрсету шарттары"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("Тіркелу сәтті өтті!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Пайдаланушы аты — электрондық поштаның орнына пайдаланылатын бірегей, есте сақтауға оңай атау.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Пайдаланушы аты"),
    "uvedozad": MessageLookupByLibrary.simpleMessage(
      "Тапсырма хабарландырулары",
    ),
    "uvedv": MessageLookupByLibrary.simpleMessage("Хабарландырулар"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Күнді таңдаңыз"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Тарифті таңдаңыз:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Атауын енгізіңіз"),
    "vdteml": MessageLookupByLibrary.simpleMessage(
      "Пайдаланушы атын енгізіңіз",
    ),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Атыңызды енгізіңіз"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Кеше"),
    "vib": MessageLookupByLibrary.simpleMessage("Діріл"),
    "viti": MessageLookupByLibrary.simpleMessage("Шығу"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Тіркелгіңізге кіріңіз"),
    "vps": MessageLookupByLibrary.simpleMessage("соманы енгізіңіз"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Соманы енгізіп, валютаны таңдау үшін\n«\$» белгісін басыңыз",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Уақыт: "),
    "vs": MessageLookupByLibrary.simpleMessage("жексенбі"),
    "vs2": MessageLookupByLibrary.simpleMessage("жс"),
    "vt": MessageLookupByLibrary.simpleMessage("сейсенбі"),
    "vt2": MessageLookupByLibrary.simpleMessage("сс"),
    "vti": MessageLookupByLibrary.simpleMessage("Кіру"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Соманы енгізіңіз"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Сұрау енгізіңіз"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Мәнді енгізіңіз"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Уақытты таңдаңыз"),
    "vvpv": MessageLookupByLibrary.simpleMessage("төменгі өріске енгізіңіз"),
    "w": MessageLookupByLibrary.simpleMessage("Ақ"),
    "w1": MessageLookupByLibrary.simpleMessage("Көбірек мүмкіндіктер"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Шектеусіз. Статистика. wave Ai.\nБарлығы w+ жазылымында.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("w+ жазылымына өту"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Сыртқы Ai-ды wave-ға қосыңыз",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Тағы бірін құрғыңыз келе ме?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PIN дұрыс емес"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Бұл не? Бұл ws1.1 деп аталатын өздігімізден шыққан шифрлау жүйесі — жеке деректеріңізді бөтендерден қорғайды.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Иә"),
    "yesido": MessageLookupByLibrary.simpleMessage("Иә, жазып алдым"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Сізді кім деп атаймыз?"),
    "zad": MessageLookupByLibrary.simpleMessage("Тапсырмалар"),
    "zadach": MessageLookupByLibrary.simpleMessage("Тапсырма: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Сұрақ қойыңыз\nжәне біз мүмкіндігінше\nжақын арада жауап береміз",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Бекіту"),
    "zakzad": MessageLookupByLibrary.simpleMessage("жабылған\nтапсырмалар"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Бұл пайдаланушы аты бос емес, басқасын таңдаңыз!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Сіздің эмодзиңіз осы жерде"),
    "zgd": MessageLookupByLibrary.simpleMessage("Жыл бойынша"),
    "zmc": MessageLookupByLibrary.simpleMessage("Ай бойынша"),
    "znd": MessageLookupByLibrary.simpleMessage("Апта бойынша"),
    "zv": MessageLookupByLibrary.simpleMessage("Дыбыс"),
  };
}
