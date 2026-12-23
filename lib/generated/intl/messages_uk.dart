// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a uk locale. All the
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
  String get localeName => 'uk';

  static String m0(tip) => "Допоможи мені з цією порадою: ${tip}";

  static String m1(name, country) => "Новий вхід: ${name}, ${country}. Це ви?";

  static String m2(name) => "Новий вхід: ${name}. Це ви?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Підписка Plus закінчиться через ${days} день', few: 'Підписка Plus закінчиться через ${days} дні', many: 'Підписка Plus закінчиться через ${days} днів', other: 'Підписка Plus закінчиться через ${days} дні')}";

  static String m4(count) => "${count} міс.";

  static String m5(price) => "${price} ⭐️/міс";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Залишилось ${pct}%. Закрийте 1–2 завдання сьогодні — так легше дожати.";

  static String m8(avg, count) =>
      "Середній внесок ≈ ${avg}. Ще приблизно ${count} таких поповнень.";

  static String m9(days) =>
      "До дати ще ${days} дн. Трохи щодня — так легше наздогнати.";

  static String m10(left) =>
      "Залишилось ${left}. Оновіть дату або збільште регулярні внески.";

  static String m11(days, pct) =>
      "Залишилось ${days} дн., прогрес ${pct}%. Оберіть одне ключове завдання на сьогодні.";

  static String m12(left) =>
      "До цілі ${left}. Будь-який внесок сьогодні все одно рухає прогрес.";

  static String m13(pct) =>
      "Прогрес ${pct}%. Один невеликий крок сьогодні важливіший за ідеальний план.";

  static String m14(pct) =>
      "Завдання закриті, а прогрес ${pct}%. Додайте новий крок, щоб не втратити темп.";

  static String m15(current, total) => "Порада ${current} з ${total}";

  static String m16(pct, peak) =>
      "Продуктивність ${pct}%. Зазвичай ви активніші в «${peak}» — плануйте важливе на цей час.";

  static String m17(days, perDay, pct) =>
      "До терміну ${days} дн. Потрібно ≈ ${perDay}/день (прогрес ${pct}%).";

  static String m18(pct) =>
      "Прогрес ${pct}%. Регулярність важливіша за рідкі великі суми.";

  static String m19(days) =>
      "Серія ${days} дн. Не переривайте: одне маленьке завдання сьогодні достатньо.";

  static String m20(pct, peak, day) =>
      "Продуктивність ${pct}%. Пік — ${peak}, найкращий день — ${day}. Збережіть цей ритм.";

  static String m21(done, total) =>
      "Закрито ${done} з ${total}. Скоротіть список або перенесіть зайве — менше завдань, вищий відсоток виконання.";

  static String m22(version) => "Версія ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Завдання додано"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Додати ціль"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Читає…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI setup скопійовано",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Думає…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Активна"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Це API призначене для сторонніх Ai-клієнтів і зовнішніх сервісів, які підключаються до wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Не вдалося створити API-ключ",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Тримайте API-ключ у таємниці. Хто має до нього доступ — може отримати доступ до вашого облікового запису wave.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API-ключ готовий"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Надійно збережено на цьому пристрої й скопійовано в буфер обміну.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Права API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Оберіть, що ваш Ai-асистент може робити з обліковим записом WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Активний"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Вимк."),
    "apr": MessageLookupByLibrary.simpleMessage("кві"),
    "apr1": MessageLookupByLibrary.simpleMessage("квітень"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("сер"),
    "aug1": MessageLookupByLibrary.simpleMessage("серпень"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Автоблокування"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Через 5 годин"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Через 5 хвилин",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Відразу"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Через 1 годину"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage(
      "Через 1 хвилину",
    ),
    "avtprod": MessageLookupByLibrary.simpleMessage("Автопродовження"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " — Необмежені завдання й цілі",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Безпека"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Ні, завершити сеанс"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Перейти"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Продовжити"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Підписка Plus закінчилася",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Підписка Plus закінчується сьогодні",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Без нагадування"),
    "canSkip": MessageLookupByLibrary.simpleMessage("можна пропустити"),
    "changePasscode": MessageLookupByLibrary.simpleMessage(
      "Змінити код-пароль",
    ),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup скопійовано",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Чим можу допомогти?"),
    "cht": MessageLookupByLibrary.simpleMessage("четвер"),
    "cht2": MessageLookupByLibrary.simpleMessage("чт"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("Що входить у підписку:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage("Скільки вже накопичено?"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "CLI setup скопійовано",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("Скільки хочете накопичити?"),
    "copy": MessageLookupByLibrary.simpleMessage("Копіювати"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Вставте в чат з Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Копіювати Ai setup"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT у браузері",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Копіювати ChatGPT Actions setup",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Копіювати CLI setup"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "Копіювати MCP config",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Створити обліковий запис"),
    "d": MessageLookupByLibrary.simpleMessage("Темна"),
    "danzah": MessageLookupByLibrary.simpleMessage("Дані захищено"),
    "dat": MessageLookupByLibrary.simpleMessage("Дата: "),
    "day": MessageLookupByLibrary.simpleMessage("день"),
    "days": MessageLookupByLibrary.simpleMessage("днів\nпоспіль"),
    "db": MessageLookupByLibrary.simpleMessage("Додати"),
    "dd": MessageLookupByLibrary.simpleMessage(" До "),
    "dec": MessageLookupByLibrary.simpleMessage("гру"),
    "dec1": MessageLookupByLibrary.simpleMessage("грудень"),
    "delete": MessageLookupByLibrary.simpleMessage("Завдання видалено"),
    "den": MessageLookupByLibrary.simpleMessage("Грошова ціль"),
    "devActive": MessageLookupByLibrary.simpleMessage("Активні сеанси"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Автоматично завершувати неактивні сеанси через",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Країна"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Перший вхід"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Завершити сеанс"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Завершити цей сеанс? На тому пристрої потрібно буде увійти знову.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Завершити всі інші сеанси",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Завершити всі інші сеанси? На тих пристроях потрібно буде увійти знову.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Остання активність"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 місяць"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 місяці"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 місяців"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Інших активних сеансів немає",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Вимкнено"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Увімкнено"),
    "devOnline": MessageLookupByLibrary.simpleMessage("онлайн"),
    "devThis": MessageLookupByLibrary.simpleMessage("Цей пристрій"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Пристрої"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Не вдалося завантажити сеанси",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Невідомо"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 тиждень"),
    "dkhk": MessageLookupByLibrary.simpleMessage("до якої хочете копити"),
    "dlt": MessageLookupByLibrary.simpleMessage("Видалити обліковий запис"),
    "dob": MessageLookupByLibrary.simpleMessage("Додати завдання"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Додайте перше завдання\nдля своєї цілі",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Готово"),
    "dup": MessageLookupByLibrary.simpleMessage("Дублювати"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Дублювати на наступний день",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Оберіть емодзі"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Вітаю,"),
    "eml": MessageLookupByLibrary.simpleMessage("Ваш ім’я користувача"),
    "en": MessageLookupByLibrary.simpleMessage("Англійська"),
    "enable": MessageLookupByLibrary.simpleMessage("Увімкнути"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Можна використовувати Touch ID або Face ID замість введення коду-пароля.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Увімкнути біометрію?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Введіть PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Сталася помилка. Спробуйте пізніше",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("вечір"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Обговорити"),
    "feb": MessageLookupByLibrary.simpleMessage("лют"),
    "feb1": MessageLookupByLibrary.simpleMessage("лютий"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Створити API-ключ"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Не вдалося знайти картку цілі на головному екрані.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "до якої хочете досягти",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Ціль"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Ціль готова"),
    "goals": MessageLookupByLibrary.simpleMessage("Мої цілі"),
    "hello": MessageLookupByLibrary.simpleMessage("Вітаємо!"),
    "high": MessageLookupByLibrary.simpleMessage("Високий"),
    "history": MessageLookupByLibrary.simpleMessage("Історія"),
    "hlp": MessageLookupByLibrary.simpleMessage("Допомога"),
    "hr": MessageLookupByLibrary.simpleMessage("Ваші цілі будуть тут"),
    "ikn": MessageLookupByLibrary.simpleMessage("Іконка застосунку"),
    "importance": MessageLookupByLibrary.simpleMessage("Пріоритет"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "За проблем з інтернетом і великої кількості звернень\nвідповідь на ваше запитання може зайняти\nвід 5 до 30 днів і більше.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Історія чатів"),
    "istorp": MessageLookupByLibrary.simpleMessage("Історія порожня"),
    "istr": MessageLookupByLibrary.simpleMessage("Історія поповнень"),
    "izmen": MessageLookupByLibrary.simpleMessage("Змінити"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Редагувати завдання"),
    "izuch": MessageLookupByLibrary.simpleMessage("Докладніше про w+"),
    "jan": MessageLookupByLibrary.simpleMessage("січ"),
    "jan1": MessageLookupByLibrary.simpleMessage("січень"),
    "jir": MessageLookupByLibrary.simpleMessage("Жирний текст"),
    "jul": MessageLookupByLibrary.simpleMessage("лип"),
    "jul1": MessageLookupByLibrary.simpleMessage("липень"),
    "jun": MessageLookupByLibrary.simpleMessage("чер"),
    "jun1": MessageLookupByLibrary.simpleMessage("червень"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("яке буде поруч із назвою"),
    "key": MessageLookupByLibrary.simpleMessage("Ключі доступу"),
    "kod": MessageLookupByLibrary.simpleMessage("Код доступу"),
    "lngv": MessageLookupByLibrary.simpleMessage("Мова"),
    "low": MessageLookupByLibrary.simpleMessage("Низький"),
    "mar": MessageLookupByLibrary.simpleMessage("бер"),
    "mar1": MessageLookupByLibrary.simpleMessage("березень"),
    "may": MessageLookupByLibrary.simpleMessage("тра"),
    "may1": MessageLookupByLibrary.simpleMessage("травень"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP config скопійовано",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Ціль створено!"),
    "medium": MessageLookupByLibrary.simpleMessage("Середній"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "до якої хочете накопичити",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Накопичення готове"),
    "morn": MessageLookupByLibrary.simpleMessage("ранок"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Оберіть спосіб,\nяким ви\nзв’яжетеся з нами",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Накопичити"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Накопичено більше, ніж потрібно",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Ім’я"),
    "nap": MessageLookupByLibrary.simpleMessage("Нагадування"),
    "napozad": MessageLookupByLibrary.simpleMessage("Нагадування про завдання"),
    "naz": MessageLookupByLibrary.simpleMessage("Введіть назву цілі"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Новий пароль не повинен збігатися зі старим",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Немає поповнень"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Немає облікового запису?\nНатисніть, щоб створити",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Невірний пароль"),
    "newchat": MessageLookupByLibrary.simpleMessage("Новий чат"),
    "newdial": MessageLookupByLibrary.simpleMessage("Новий діалог"),
    "ng": MessageLookupByLibrary.simpleMessage("натисніть потрібний варіант"),
    "nhv": MessageLookupByLibrary.simpleMessage("Натисніть, щоб обрати"),
    "night": MessageLookupByLibrary.simpleMessage("ніч"),
    "nml": MessageLookupByLibrary.simpleMessage("Без імені користувача"),
    "nnm": MessageLookupByLibrary.simpleMessage("Без імені"),
    "no": MessageLookupByLibrary.simpleMessage("Ні"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("API-ключа ще немає"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Залиште порожнім, якщо пріоритету немає",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Цього тижня завдань немає",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Незавершених завдань немає",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Не зараз"),
    "nov": MessageLookupByLibrary.simpleMessage("лис"),
    "nov1": MessageLookupByLibrary.simpleMessage("листопад"),
    "novprl": MessageLookupByLibrary.simpleMessage("Новий пароль"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Налаштуйте застосунок"),
    "ntreb": MessageLookupByLibrary.simpleMessage("Символ @ не потрібен"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Нове завдання"),
    "nz": MessageLookupByLibrary.simpleMessage("Немає завдань"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Назва завдання"),
    "ob": MessageLookupByLibrary.simpleMessage("Звичайна ціль"),
    "obzorak": MessageLookupByLibrary.simpleMessage("огляд активності"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Очистити все"),
    "oct": MessageLookupByLibrary.simpleMessage("жов"),
    "oct1": MessageLookupByLibrary.simpleMessage("жовтень"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Оформлення"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Закінчення — "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Усі ваші дані захищені наскрізним шифруванням ws1.1.\n\nШифрування відбувається локально на пристрої перед відправкою в хмару. Сервер wave бачить лише випадковий набір символів.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Оплатити"),
    "ot": MessageLookupByLibrary.simpleMessage("Скасувати"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Відкріпити"),
    "otnt": MessageLookupByLibrary.simpleMessage("Зняти"),
    "pcht": MessageLookupByLibrary.simpleMessage("Електронна пошта"),
    "pdcb": MessageLookupByLibrary.simpleMessage("під себе"),
    "pdrbn": MessageLookupByLibrary.simpleMessage("Докладніше — натисніть тут"),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Підтвердьте особу"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Дозвіл на точні нагадування — щоб сповіщення приходили саме в указаний час.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Дозвіл на роботу у фоні — на деяких пристроях без цього нагадування можуть не працювати.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Зараз система запросить три дозволи. Вони потрібні, щоб нагадування про завдання приходили вчасно й коректно працювали.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Ми не використовуємо ці дозволи для чогось поганого — лише для коректної роботи нагадувань.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Дозвіл на сповіщення — щоб отримувати нагадування.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Зрозуміло"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Увага!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Читання"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Читання цілей"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Перегляд звичайних і грошових цілей",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Читання статистики"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Перегляд вашого прогресу",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Читання завдань"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Перегляд завдань і щоденника",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Запис"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Керування цілями"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Створення, редагування, видалення й закріплення цілей",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage(
      "Керування завданнями",
    ),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Створення, редагування, видалення й виконання завдань",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Особистий API-ключ",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN не збігаються, спробуйте ще раз",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("піки\nактивності"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 рік"),
    "planner": MessageLookupByLibrary.simpleMessage("Щоденник"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Політика конфіденційності"),
    "pn": MessageLookupByLibrary.simpleMessage("понеділок"),
    "pn1": MessageLookupByLibrary.simpleMessage("Цілі"),
    "pn2": MessageLookupByLibrary.simpleMessage("пн"),
    "pod": MessageLookupByLibrary.simpleMessage("Поділитися"),
    "polnn": MessageLookupByLibrary.simpleMessage("Користувача не знайдено"),
    "pop": MessageLookupByLibrary.simpleMessage("Поповнити"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Якщо підтвердите цю дію, усі ваші дані буде видалено.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Якщо підтвердите цю дію, ви вийдете з цього облікового запису. Обліковий запис не видалиться, дані не зникнуть.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Запишіть ім’я користувача й пароль;\nякщо втратите ці дані, ви\nне зможете отримати доступ до облікового запису.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Ви записали\nім’я користувача й пароль?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Якщо втратите ім’я користувача, пароль або обидва, увійти знову й відновити дані не вийде. Рекомендуємо записати пароль і ім’я користувача, щоб не втратити доступ. Натискаючи кнопку, ви підтверджуєте, що берете відповідальність за збереження даних і доступ до них у будь-який час.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Про застосунок"),
    "prl": MessageLookupByLibrary.simpleMessage("Пароль"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Пароль має містити щонайменше 6 символів",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Продовжити"),
    "prochl": MessageLookupByLibrary.simpleMessage("Минулі дні"),
    "produc": MessageLookupByLibrary.simpleMessage("продуктивність"),
    "producday": MessageLookupByLibrary.simpleMessage("продуктивний\nдень"),
    "producmonth": MessageLookupByLibrary.simpleMessage("продуктивний\nмісяць"),
    "profile": MessageLookupByLibrary.simpleMessage("Профіль"),
    "pt": MessageLookupByLibrary.simpleMessage("п’ятниця"),
    "pt2": MessageLookupByLibrary.simpleMessage("пт"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Фото профілю"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "У вас заплановане завдання",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("нагадування wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Дозвольте сповіщення в налаштуваннях системи",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Редагувати"),
    "reg": MessageLookupByLibrary.simpleMessage("Реєстрація"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Перестворити API-ключ",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Повторіть PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Російська"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Розмір тексту"),
    "s": MessageLookupByLibrary.simpleMessage("Системна"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Не вдалося зберегти ціль. Спробуйте ще раз.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("субота"),
    "sb2": MessageLookupByLibrary.simpleMessage("сб"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Термін:"),
    "seg": MessageLookupByLibrary.simpleMessage("Сьогодні"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Обрати дату"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Оберіть пріоритет",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Обрати спосіб оплати",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Оберіть дату й час"),
    "sep": MessageLookupByLibrary.simpleMessage("вер"),
    "sep1": MessageLookupByLibrary.simpleMessage("вересень"),
    "setPin": MessageLookupByLibrary.simpleMessage("Встановіть PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Ціль:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Поділитися з Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Пропустити"),
    "skop": MessageLookupByLibrary.simpleMessage("Скопійовано в буфер обміну"),
    "smen": MessageLookupByLibrary.simpleMessage("Змінити"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Ціль накопичити"),
    "sox": MessageLookupByLibrary.simpleMessage("Зберегти"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Прогрес:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Спосіб оплати"),
    "sr": MessageLookupByLibrary.simpleMessage("середа"),
    "sr2": MessageLookupByLibrary.simpleMessage("ср"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Нагадування"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Статистика"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " — Статистика з ударним режимом",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Налаштування застосунку"),
    "sub": MessageLookupByLibrary.simpleMessage("Підписка"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Уже накопичено"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("проведіть, щоб додати"),
    "tdy": MessageLookupByLibrary.simpleMessage("Сьогодні о"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Поточний пароль"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram-канал wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Майже фініш"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("У вашому темпі"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Темп нижче плану"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Розбийте на кроки"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Додайте 3 маленькі завдання на цей тиждень — ціль стане відчутнішою.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("Термін минув"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Оновіть дату або прискоріть кроки. Краще короткий реалістичний термін, ніж безкінечний дедлайн.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Дедлайн близько"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Дедлайн сьогодні"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Перший внесок"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Почніть із невеликої суми сьогодні — звичка важливіша за розмір.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Ціль виконано"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Чудова робота. Закріпіть звичку: почніть подібну ціль у тому ж ритмі.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Тримайте ритм"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Порада"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Потрібен наступний крок",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Порада періоду"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("План до дати"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Поки тихо"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "У цьому періоді ще немає завдань. Додайте 2–3 у щоденник — статистика оживе.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Стабільні внески",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Ударний режим"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Сильний період"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Суму зібрано"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Ціль досягнута. Відсвяткуйте й поставте наступний фінансовий орієнтир.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage(
      "Забагато відкритого",
    ),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Завтра о"),
    "tmv": MessageLookupByLibrary.simpleMessage("Тема застосунку"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Завтра"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Оберіть тип цілі"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Вимкнути"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Вимкнути код-пароль",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Ви впевнені, що хочете вимкнути код-пароль? Це знизить безпеку застосунку.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Вимкнути код-пароль?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage(
      "Увімкнути код-пароль",
    ),
    "tx": MessageLookupByLibrary.simpleMessage("Показувати текст"),
    "udalit": MessageLookupByLibrary.simpleMessage("Видалити"),
    "udlz": MessageLookupByLibrary.simpleMessage("Видалити завдання?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Уже є обліковий запис?\nНатисніть, щоб увійти",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Незавершені завдання",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Умови користування"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("Реєстрація успішна!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Ім’я користувача — унікальне, легке для запам’ятовування ім’я замість адреси електронної пошти.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Ім’я користувача"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Сповіщення про завдання"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Сповіщення"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Оберіть дату"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Оберіть план:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Введіть назву"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Введіть ім’я користувача"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Введіть ім’я"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Вчора"),
    "vib": MessageLookupByLibrary.simpleMessage("Вібрація"),
    "viti": MessageLookupByLibrary.simpleMessage("Вийти"),
    "voivsv": MessageLookupByLibrary.simpleMessage(
      "Увійдіть до облікового запису",
    ),
    "vps": MessageLookupByLibrary.simpleMessage("введіть суму"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Введіть суму й натисніть «\$»,\nщоб обрати валюту",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Час: "),
    "vs": MessageLookupByLibrary.simpleMessage("неділя"),
    "vs2": MessageLookupByLibrary.simpleMessage("нд"),
    "vt": MessageLookupByLibrary.simpleMessage("вівторок"),
    "vt2": MessageLookupByLibrary.simpleMessage("вт"),
    "vti": MessageLookupByLibrary.simpleMessage("Увійти"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Введіть суму"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Введіть запит"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Введіть значення"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Оберіть час"),
    "vvpv": MessageLookupByLibrary.simpleMessage("введіть у поле нижче"),
    "w": MessageLookupByLibrary.simpleMessage("Світла"),
    "w1": MessageLookupByLibrary.simpleMessage("Більше можливостей"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Без обмежень. Статистика. wave Ai.\nІ все це в підписці w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Перейти на w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Підключіть зовнішній Ai до wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Хочете створити ще одну?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Невірний PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Що це? Це наша власна система шифрування ws1.1, що захищає ваші особисті дані від сторонніх очей.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Так"),
    "yesido": MessageLookupByLibrary.simpleMessage("Так, я записав(ла)"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Як вас звати?"),
    "zad": MessageLookupByLibrary.simpleMessage("Завдання"),
    "zadach": MessageLookupByLibrary.simpleMessage("Завдання: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Поставте запитання\nі ми відповімо\nякомога швидше",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Закріпити"),
    "zakzad": MessageLookupByLibrary.simpleMessage("закриті\nзавдання"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Це ім’я користувача вже зайняте, оберіть інше!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Тут буде ваше емодзі"),
    "zgd": MessageLookupByLibrary.simpleMessage("За рік"),
    "zmc": MessageLookupByLibrary.simpleMessage("За місяць"),
    "znd": MessageLookupByLibrary.simpleMessage("За тиждень"),
    "zv": MessageLookupByLibrary.simpleMessage("Звук"),
  };
}
