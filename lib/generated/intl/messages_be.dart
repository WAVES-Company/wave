// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a be locale. All the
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
  String get localeName => 'be';

  static String m0(tip) => "Дапамажы мне з гэтай парадай: ${tip}";

  static String m1(name, country) =>
      "Новы ўваход: ${name}, ${country}. Гэта вы?";

  static String m2(name) => "Новы ўваход: ${name}. Гэта вы?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Падпіска Plus скончыцца праз ${days} дзень', few: 'Падпіска Plus скончыцца праз ${days} дні', many: 'Падпіска Plus скончыцца праз ${days} дзён', other: 'Падпіска Plus скончыцца праз ${days} дні')}";

  static String m4(count) => "${count} мес.";

  static String m5(price) => "${price} ⭐️/мес";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Засталося ${pct}%. Закройце 1–2 задачы сёння — так прасцей дагнаць.";

  static String m8(avg, count) =>
      "Сярэдні ўнос ≈ ${avg}. Яшчэ прыблізна ${count} такіх папаўненняў.";

  static String m9(days) =>
      "Да даты яшчэ ${days} дн. Трохі штодня — так лягчэй дагнаць.";

  static String m10(left) =>
      "Засталося ${left}. Абнавіце дату або павялічце рэгулярныя ўносы.";

  static String m11(days, pct) =>
      "Засталося ${days} дн., прагрэс ${pct}%. Выберыце адну ключавую задачу на сёння.";

  static String m12(left) =>
      "Да мэты ${left}. Любы ўнос сёння ўсё роўна рухае прагрэс.";

  static String m13(pct) =>
      "Прагрэс ${pct}%. Адзін невялікі крок сёння важнейшы за ідэальны план.";

  static String m14(pct) =>
      "Задачы закрытыя, а прагрэс ${pct}%. Дадайце новы крок, каб не страціць тэмп.";

  static String m15(current, total) => "Парада ${current} з ${total}";

  static String m16(pct, peak) =>
      "Прадуктыўнасць ${pct}%. Звычайна вы актыўнейшыя ў «${peak}» — плануйце важнае на гэты час.";

  static String m17(days, perDay, pct) =>
      "Да тэрміну ${days} дн. Трэба ≈ ${perDay}/дзень (прагрэс ${pct}%).";

  static String m18(pct) =>
      "Прагрэс ${pct}%. Рэгулярнасць важнейшая за рэдкія вялікія сумы.";

  static String m19(days) =>
      "Серыя ${days} дн. Не парывайце: адна маленькая задача сёння дастаткова.";

  static String m20(pct, peak, day) =>
      "Прадуктыўнасць ${pct}%. Пік — ${peak}, лепшы дзень — ${day}. Захавайце гэты рытм.";

  static String m21(done, total) =>
      "Закрыта ${done} з ${total}. Скараціце спіс або перанясіце лішняе — менш задач, вышэйшая доля выканання.";

  static String m22(version) => "Версія ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Задача дададзена"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Дадаць мэту"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Чытае…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI setup скапіравана",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Думае…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Актыўная"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Гэты API прызначаны для старонніх Ai-кліентаў і знешніх сэрвісаў, якія падключаюцца да wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Не ўдалося стварыць API-ключ",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Трымайце API-ключ у сакрэтце. Хто мае доступ — можа атрымаць доступ да вашага ўліковага запісу wave.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API-ключ гатовы"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Надзейна захаваны на гэтай прыладзе і скапіраваны ў буфер абмену.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Правы API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Выберыце, што ваш Ai-асістэнт можа рабіць з уліковым запісам WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Актыўны"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Выкл."),
    "apr": MessageLookupByLibrary.simpleMessage("кра"),
    "apr1": MessageLookupByLibrary.simpleMessage("красавік"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("жні"),
    "aug1": MessageLookupByLibrary.simpleMessage("жнівень"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Аўтаблакаванне"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Праз 5 гадзін"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Праз 5 хвілін",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Адразу"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Праз 1 гадзіну"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Праз 1 хвіліну"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Аўтапрацягненне"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " — Неабмежаваныя задачы і мэты",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Бяспека"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Не, завяршыць сесію"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Перайсці"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Працягнуць"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Падпіска Plus скончылася",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Падпіска Plus скончыцца сёння",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Без напаміну"),
    "canSkip": MessageLookupByLibrary.simpleMessage("можна прапусціць"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Змяніць код-замок"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup скапіравана",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Чым могу дапамагчы?"),
    "cht": MessageLookupByLibrary.simpleMessage("чацвер"),
    "cht2": MessageLookupByLibrary.simpleMessage("чц"),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "Што ўваходзіць у падпіску:",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage("Колькі ўжо назапасцілі?"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "CLI setup скапіравана",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("Колькі хочаце назапасці?"),
    "copy": MessageLookupByLibrary.simpleMessage("Капіяваць"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Устаўце ў чат з Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Капіяваць Ai setup"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT у браўзеры",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Капіяваць ChatGPT Actions setup",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Капіяваць CLI setup"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "Капіяваць MCP config",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Стварыць уліковы запіс"),
    "d": MessageLookupByLibrary.simpleMessage("Цёмная"),
    "danzah": MessageLookupByLibrary.simpleMessage("Даныя абаронены"),
    "dat": MessageLookupByLibrary.simpleMessage("Дата: "),
    "day": MessageLookupByLibrary.simpleMessage("дзень"),
    "days": MessageLookupByLibrary.simpleMessage("дзён\nпаспяд"),
    "db": MessageLookupByLibrary.simpleMessage("Дадаць"),
    "dd": MessageLookupByLibrary.simpleMessage(" Да "),
    "dec": MessageLookupByLibrary.simpleMessage("сне"),
    "dec1": MessageLookupByLibrary.simpleMessage("снежань"),
    "delete": MessageLookupByLibrary.simpleMessage("Задача выдалена"),
    "den": MessageLookupByLibrary.simpleMessage("Грашовая мэта"),
    "devActive": MessageLookupByLibrary.simpleMessage("Актыўныя сесіі"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Аўтаматычна завяршаць неактыўныя сесіі праз",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Краіна"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Першы ўваход"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Завяршыць сесію"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Завяршыць гэтую сесію? На той прыладзе трэба будзе ўвайсці зноў.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Завяршыць усе іншыя сесіі",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Завяршыць усе іншыя сесіі? На тых прыладах трэба будзе ўвайсці зноў.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Апошняя актыўнасць"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 месяц"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 месяцы"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 месяцаў"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Іншых актыўных сесій няма",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Выключана"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Уключана"),
    "devOnline": MessageLookupByLibrary.simpleMessage("онлайн"),
    "devThis": MessageLookupByLibrary.simpleMessage("Гэта прылада"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Прылады"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Не ўдалося загрузіць сесіі",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Невядома"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 тыдзень"),
    "dkhk": MessageLookupByLibrary.simpleMessage("да якой хочаце капіць"),
    "dlt": MessageLookupByLibrary.simpleMessage("Выдаліць уліковы запіс"),
    "dob": MessageLookupByLibrary.simpleMessage("Дадаць задачу"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Дадайце першую задачу\nдля сваёй мэты",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Гатова"),
    "dup": MessageLookupByLibrary.simpleMessage("Дубляваць"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Дубляваць на наступны дзень",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Выберыце эмодзі"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Вітаю,"),
    "eml": MessageLookupByLibrary.simpleMessage("Ваш імя карыстальніка"),
    "en": MessageLookupByLibrary.simpleMessage("Англійская"),
    "enable": MessageLookupByLibrary.simpleMessage("Уключыць"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Можна выкарыстоўваць Touch ID або Face ID замест уводу кода-замка.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Уключыць біяметрыю?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Увядзіце PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Адбылася памылка. Паспрабуйце пазней",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("вечар"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Абмеркаваць"),
    "feb": MessageLookupByLibrary.simpleMessage("лют"),
    "feb1": MessageLookupByLibrary.simpleMessage("люты"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Стварыць API-ключ"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Не ўдалося знайсці картку мэты на галоўным экране.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "да якой хочаце дасягнуць",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Мэта"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Мэта гатовая"),
    "goals": MessageLookupByLibrary.simpleMessage("Мае мэты"),
    "hello": MessageLookupByLibrary.simpleMessage("Вітаем!"),
    "high": MessageLookupByLibrary.simpleMessage("Высокі"),
    "history": MessageLookupByLibrary.simpleMessage("Гісторыя"),
    "hlp": MessageLookupByLibrary.simpleMessage("Дапамога"),
    "hr": MessageLookupByLibrary.simpleMessage("Тут будуць вашы мэты"),
    "ikn": MessageLookupByLibrary.simpleMessage("Значок праграмы"),
    "importance": MessageLookupByLibrary.simpleMessage("Прыярытэт"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Пры праблемах з інтэрнэтам і вялікай колькасці зваротаў\nадказ на ваша пытанне можа заняць\nад 5 да 30 дзён і больш.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Гісторыя чатаў"),
    "istorp": MessageLookupByLibrary.simpleMessage("Гісторыя пустая"),
    "istr": MessageLookupByLibrary.simpleMessage("Гісторыя папаўненняў"),
    "izmen": MessageLookupByLibrary.simpleMessage("Змяніць"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Рэдагаваць задачу"),
    "izuch": MessageLookupByLibrary.simpleMessage("Больш пра w+"),
    "jan": MessageLookupByLibrary.simpleMessage("сту"),
    "jan1": MessageLookupByLibrary.simpleMessage("студзень"),
    "jir": MessageLookupByLibrary.simpleMessage("Тоўсты тэкст"),
    "jul": MessageLookupByLibrary.simpleMessage("ліп"),
    "jul1": MessageLookupByLibrary.simpleMessage("ліпень"),
    "jun": MessageLookupByLibrary.simpleMessage("чэр"),
    "jun1": MessageLookupByLibrary.simpleMessage("чэрвень"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("якое будзе каля назвы"),
    "key": MessageLookupByLibrary.simpleMessage("Ключы доступу"),
    "kod": MessageLookupByLibrary.simpleMessage("Код-замок"),
    "lngv": MessageLookupByLibrary.simpleMessage("Мова"),
    "low": MessageLookupByLibrary.simpleMessage("Нізкі"),
    "mar": MessageLookupByLibrary.simpleMessage("сак"),
    "mar1": MessageLookupByLibrary.simpleMessage("сакавік"),
    "may": MessageLookupByLibrary.simpleMessage("май"),
    "may1": MessageLookupByLibrary.simpleMessage("май"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP config скапіравана",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Мэта створана!"),
    "medium": MessageLookupByLibrary.simpleMessage("Сярэдні"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "да якой хочаце назапасці",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Назапасенне гатовае"),
    "morn": MessageLookupByLibrary.simpleMessage("раніца"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Выберыце спосаб,\nякім вы\nзвяжыцеся з намі",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Назапасці"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Назапасці больш, чым трэба",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Імя"),
    "nap": MessageLookupByLibrary.simpleMessage("Напаміны"),
    "napozad": MessageLookupByLibrary.simpleMessage("Напамін пра задачу"),
    "naz": MessageLookupByLibrary.simpleMessage("Увядзіце назву мэты"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Новы пароль не павінен супадаць са старым",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Няма папаўненняў"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Няма ўліковага запісу?\nНацісніце, каб стварыць",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Няверны пароль"),
    "newchat": MessageLookupByLibrary.simpleMessage("Новы чат"),
    "newdial": MessageLookupByLibrary.simpleMessage("Новы дыялог"),
    "ng": MessageLookupByLibrary.simpleMessage("націсніце патрэбны варыянт"),
    "nhv": MessageLookupByLibrary.simpleMessage("Націсніце, каб выбраць"),
    "night": MessageLookupByLibrary.simpleMessage("ноч"),
    "nml": MessageLookupByLibrary.simpleMessage("Без імені карыстальніка"),
    "nnm": MessageLookupByLibrary.simpleMessage("Без імені"),
    "no": MessageLookupByLibrary.simpleMessage("Не"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("API-ключа яшчэ няма"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Пакіньце пустым, калі прыярытэту няма",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "На гэтым тыдні задач няма",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Незавершаных задач няма",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Не зараз"),
    "nov": MessageLookupByLibrary.simpleMessage("ліс"),
    "nov1": MessageLookupByLibrary.simpleMessage("лістапад"),
    "novprl": MessageLookupByLibrary.simpleMessage("Новы пароль"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Наладзьце праграму"),
    "ntreb": MessageLookupByLibrary.simpleMessage("Сімвал @ не патрэбны"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Новая задача"),
    "nz": MessageLookupByLibrary.simpleMessage("Няма задач"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Назва задачы"),
    "ob": MessageLookupByLibrary.simpleMessage("Звычайная мэта"),
    "obzorak": MessageLookupByLibrary.simpleMessage("агляд актыўнасці"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Ачысціць усё"),
    "oct": MessageLookupByLibrary.simpleMessage("кас"),
    "oct1": MessageLookupByLibrary.simpleMessage("кастрычнік"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Афармленне"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Заканчэнне — "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Усе вашы даныя абаронены скразным шыфраваннем ws1.1.\n\nШыфраванне адбываецца лакальна на прыладзе перад адпраўкай у воблака. Сервер wave бачыць толькі выпадковы набор сімвалаў.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Аплаціць"),
    "ot": MessageLookupByLibrary.simpleMessage("Скасаваць"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Адмацаваць"),
    "otnt": MessageLookupByLibrary.simpleMessage("Зняць"),
    "pcht": MessageLookupByLibrary.simpleMessage("Электронная пошта"),
    "pdcb": MessageLookupByLibrary.simpleMessage("пад сябе"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Падрабязней — націсніце тут",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Пацвердзіце асобу"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Дазвол на дакладныя напаміны — каб апавяшчэнні прыходзілі менавіта ў указаны час.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Дазвол на працу ў фоне — на некаторых прыладах без гэтага напаміны могуць не працаваць.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Зараз сістэма запытае тры дазволы. Яны патрэбныя, каб напаміны пра задачы прыходзілі ў час і карэктна працавалі.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Мы не выкарыстоўваем гэтыя дазволы для чаго дрэннага — толькі для карэктнай працы напамінаў.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Дазвол на апавяшчэнні — каб атрымліваць напаміны.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Зразумела"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Увага!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Чытанне"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Чытанне мэтаў"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Прагляд звычайных і грашовых мэтаў",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Чытанне статыстыкі"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Прагляд вашага прагрэсу",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Чытанне задач"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Прагляд задач і штодзённіка",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Запіс"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Кіраванне мэтамі"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Стварэнне, змена, выдаленне і замацаванне мэтаў",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage(
      "Кіраванне задачамі",
    ),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Стварэнне, змена, выдаленне і выкананне задач",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("Асабісты API-ключ"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN не супадаюць, паспрабуйце зноў",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("пікі\nактыўнасці"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 год"),
    "planner": MessageLookupByLibrary.simpleMessage("Штодзённік"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Палітыка прыватнасці"),
    "pn": MessageLookupByLibrary.simpleMessage("панядзелак"),
    "pn1": MessageLookupByLibrary.simpleMessage("Мэты"),
    "pn2": MessageLookupByLibrary.simpleMessage("пн"),
    "pod": MessageLookupByLibrary.simpleMessage("Падзяліцца"),
    "polnn": MessageLookupByLibrary.simpleMessage("Карыстальнік не знойдзены"),
    "pop": MessageLookupByLibrary.simpleMessage("Папоўніць"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Калі пацвердзіце гэта дзеянне, усе вашы даныя будуць выдалены.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Калі пацвердзіце гэта дзеянне, вы выйдзеце з гэтага ўліковага запісу. Уліковы запіс не выдаліцца, даныя не знікнуць.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Запішыце імя карыстальніка і пароль;\nкалі страціце гэтыя даныя, вы\nне зможаце атрымаць доступ да ўліковага запісу.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Вы запісалі\nімя карыстальніка і пароль?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Калі страціце імя карыстальніка, пароль або абодва, увайсці зноў і аднавіць даныя не выйдзе. Рэкамендуем запісаць пароль і імя карыстальніка, каб не страціць доступ. Націскаючы кнопку, вы пацвярджаеце, што бярэце адказнасць за захаванне даных і доступ да іх у любы час.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Пра праграму"),
    "prl": MessageLookupByLibrary.simpleMessage("Пароль"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Пароль павінен утрымліваць не менш за 6 сімвалаў",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Працягнуць"),
    "prochl": MessageLookupByLibrary.simpleMessage("Мінулыя дні"),
    "produc": MessageLookupByLibrary.simpleMessage("прадуктыўнасць"),
    "producday": MessageLookupByLibrary.simpleMessage("прадуктыўны\nдзень"),
    "producmonth": MessageLookupByLibrary.simpleMessage("прадуктыўны\nмесяц"),
    "profile": MessageLookupByLibrary.simpleMessage("Профіль"),
    "pt": MessageLookupByLibrary.simpleMessage("пятніца"),
    "pt2": MessageLookupByLibrary.simpleMessage("пт"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Фота профілю"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "У вас запланаваная задача",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("напамін wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Дазвольце апавяшчэнні ў наладках сістэмы",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Рэдагаваць"),
    "reg": MessageLookupByLibrary.simpleMessage("Рэгістрацыя"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Перастварыць API-ключ",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Паўтарыце PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Руская"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Памер тэксту"),
    "s": MessageLookupByLibrary.simpleMessage("Сістэмная"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Не ўдалося захаваць мэту. Паспрабуйце зноў.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("субота"),
    "sb2": MessageLookupByLibrary.simpleMessage("сб"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Тэрмін:"),
    "seg": MessageLookupByLibrary.simpleMessage("Сёння"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Выбраць дату"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Выберыце прыярытэт",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Выбраць спосаб аплаты",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Выберыце дату і час"),
    "sep": MessageLookupByLibrary.simpleMessage("вер"),
    "sep1": MessageLookupByLibrary.simpleMessage("верасень"),
    "setPin": MessageLookupByLibrary.simpleMessage("Усталюйце PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Мэта:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Падзяліцца з Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Прапусціць"),
    "skop": MessageLookupByLibrary.simpleMessage("Скапіравана ў буфер абмену"),
    "smen": MessageLookupByLibrary.simpleMessage("Змяніць"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Мэта назапасці"),
    "sox": MessageLookupByLibrary.simpleMessage("Захаваць"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Прагрэс:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Спосаб аплаты"),
    "sr": MessageLookupByLibrary.simpleMessage("серада"),
    "sr2": MessageLookupByLibrary.simpleMessage("ср"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Напамін"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Статыстыка"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " — Статыстыка з ударным рэжымам",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Налады праграмы"),
    "sub": MessageLookupByLibrary.simpleMessage("Падпіска"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Ужо назапасцілі"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage(
      "правядзіце, каб дадаць",
    ),
    "tdy": MessageLookupByLibrary.simpleMessage("Сёння ў"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Бягучы пароль"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram-канал wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Амаль фініш"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("У вашым тэмпе"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Тэмп ніжэй плану"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Разбейце на крокі"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Дадайце 3 маленькія задачы на гэты тыдзень — мэта стане адчувальней.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("Тэрмін мінуў"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Абнавіце дату або паскорыце крокі. Лепш кароткі рэалістычны тэрмін, чым бясконцы дэдлайн.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Дэдлайн блізка"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Дэдлайн сёння"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Першы ўнос"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Пачніце з невялікай сумы сёння — звычка важнейшая за памер.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Мэта выканана"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Выдатная работа. Закрэпіце звычку: пачніце падобную мэту ў тым жа рытме.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Трымайце рытм"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Парада"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Патрэбны наступны крок",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Парада перыяду"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("План да даты"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Пакуль ціха"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "У гэтым перыядзе яшчэ няма задач. Дадайце 2–3 у штодзённік — статыстыка ажыве.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Стабільныя ўносы",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Ударны рэжым"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Моцны перыяд"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Суму сабрана"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Мэта дасягнута. Святкуйце і паставце наступны фінансавы арыенцір.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage(
      "Занадта шмат адкрытага",
    ),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Заўтра ў"),
    "tmv": MessageLookupByLibrary.simpleMessage("Тэма праграмы"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Заўтра"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Выберыце тып мэты"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Выключыць"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Выключыць код-замок",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Вы ўпэўнены, што хочаце выключыць код-замок? Гэта знізіць бяспеку праграмы.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Выключыць код-замок?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage(
      "Уключыць код-замок",
    ),
    "tx": MessageLookupByLibrary.simpleMessage("Паказваць тэкст"),
    "udalit": MessageLookupByLibrary.simpleMessage("Выдаліць"),
    "udlz": MessageLookupByLibrary.simpleMessage("Выдаліць задачу?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Ужо ёсць уліковы запіс?\nНацісніце, каб увайсці",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Незавершаныя задачы",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Умовы абслугоўвання"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage(
      "Рэгістрацыя паспяховая!",
    ),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Імя карыстальніка — унікальнае, лёгкае для запамінання імя замест адраса электроннай пошты.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Імя карыстальніка"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Апавяшчэнні пра задачы"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Апавяшчэнні"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Выберыце дату"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Выберыце план:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Увядзіце назву"),
    "vdteml": MessageLookupByLibrary.simpleMessage(
      "Увядзіце імя карыстальніка",
    ),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Увядзіце імя"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Учора"),
    "vib": MessageLookupByLibrary.simpleMessage("Вібрацыя"),
    "viti": MessageLookupByLibrary.simpleMessage("Выйсці"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Увайдзіце ў уліковы запіс"),
    "vps": MessageLookupByLibrary.simpleMessage("увядзіце суму"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Увядзіце суму і націсніце «\$»,\nкаб выбраць валюту",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Час: "),
    "vs": MessageLookupByLibrary.simpleMessage("нядзеля"),
    "vs2": MessageLookupByLibrary.simpleMessage("нд"),
    "vt": MessageLookupByLibrary.simpleMessage("аўторак"),
    "vt2": MessageLookupByLibrary.simpleMessage("аў"),
    "vti": MessageLookupByLibrary.simpleMessage("Увайсці"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Увядзіце суму"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Увядзіце запыт"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Увядзіце значэнне"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Выберыце час"),
    "vvpv": MessageLookupByLibrary.simpleMessage("увядзіце ў поле ніжэй"),
    "w": MessageLookupByLibrary.simpleMessage("Светлая"),
    "w1": MessageLookupByLibrary.simpleMessage("Больш магчымасцей"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Без абмежаванняў. Статыстыка. wave Ai.\nІ ўсё гэта ў падпісцы w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Перайсці на w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Падключыце знешні Ai да wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Хочаце стварыць яшчэ адну?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Няверны PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Што гэта? Гэта наша ўласная сістэма шыфравання ws1.1, якая абараняе вашы асабістыя даныя ад старонніх.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Так"),
    "yesido": MessageLookupByLibrary.simpleMessage("Так, я запісаў(ла)"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Як вас завуць?"),
    "zad": MessageLookupByLibrary.simpleMessage("Задачы"),
    "zadach": MessageLookupByLibrary.simpleMessage("Задача: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Задайце пытанне\nі мы адкажам\nяк мага хутчэй",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Замацаваць"),
    "zakzad": MessageLookupByLibrary.simpleMessage("закрытыя\nзадачы"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Гэта імя карыстальніка ўжо занятае, выберыце іншае!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Тут будзе ваша эмодзі"),
    "zgd": MessageLookupByLibrary.simpleMessage("За год"),
    "zmc": MessageLookupByLibrary.simpleMessage("За месяц"),
    "znd": MessageLookupByLibrary.simpleMessage("За тыдзень"),
    "zv": MessageLookupByLibrary.simpleMessage("Гук"),
  };
}
