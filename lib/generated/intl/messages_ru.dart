// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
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
  String get localeName => 'ru';

  static String m0(tip) => "Помоги мне разобраться с этим советом: ${tip}";

  static String m1(name, country) =>
      "Вход с нового устройства: ${name}, ${country}. Это вы?";

  static String m2(name) => "Вход с нового устройства: ${name}. Это вы?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Подписка Plus закончится через ${days} день', few: 'Подписка Plus закончится через ${days} дня', many: 'Подписка Plus закончится через ${days} дней', other: 'Подписка Plus закончится через ${days} дня')}";

  static String m4(count) => "${count} мес.";

  static String m5(price) => "${price} ⭐️/мес";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Осталось ${pct}%. Закройте 1–2 задачи сегодня — так проще дожать.";

  static String m8(avg, count) =>
      "Средний вклад ≈ ${avg}. Ещё примерно ${count} таких пополнений.";

  static String m9(days) =>
      "До даты ещё ${days} дн. Закладывайте по чуть-чуть каждый день — так легче догнать.";

  static String m10(left) =>
      "Осталось ${left}. Обновите дату или увеличьте регулярный вклад.";

  static String m11(days, pct) =>
      "Осталось ${days} дн., прогресс ${pct}%. Выберите одну ключевую задачу на сегодня.";

  static String m12(left) =>
      "До цели ${left}. Любой вклад сегодня всё ещё двигает прогресс.";

  static String m13(pct) =>
      "Прогресс ${pct}%. Один небольшой шаг сегодня важнее идеального плана.";

  static String m14(pct) =>
      "Все задачи закрыты, а прогресс ${pct}%. Добавьте новый шаг, чтобы не потерять темп.";

  static String m15(current, total) => "Совет ${current} из ${total}";

  static String m16(pct, peak) =>
      "Продуктивность ${pct}%. Обычно вы активнее в «${peak}» — планируйте важное на это время.";

  static String m17(days, perDay, pct) =>
      "До срока ${days} дн. Нужно ≈ ${perDay} в день (прогресс ${pct}%).";

  static String m18(pct) =>
      "Прогресс ${pct}%. Регулярность важнее редких крупных сумм.";

  static String m19(days) =>
      "Серия ${days} дн. Не ломайте цепочку: одна маленькая задача сегодня достаточно.";

  static String m20(pct, peak, day) =>
      "Продуктивность ${pct}%. Пик — ${peak}, лучший день — ${day}. Сохраните этот ритм.";

  static String m21(done, total) =>
      "Закрыто ${done} из ${total}. Урежьте список или перенесите лишнее — меньше задач, выше шанс закрыть.";

  static String m22(version) => "Версия ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Задача добавлена"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Добавить цель"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Читает…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI setup скопирован",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Думает…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Активна"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Этот API предназначен для сторонних Ai-клиентов и внешних сервисов, которые могут подключаться к wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Не удалось создать API-ключ",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Держите API-ключ в тайне. У кого он есть — тот может получить доступ к вашему аккаунту wave.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API-ключ готов"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Надёжно сохранён на этом устройстве и скопирован в буфер обмена.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Права API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Выберите, что Ai-ассистент может делать с вашим аккаунтом WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Активен"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Выкл"),
    "apr": MessageLookupByLibrary.simpleMessage("апр"),
    "apr1": MessageLookupByLibrary.simpleMessage("апрель"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("авг"),
    "aug1": MessageLookupByLibrary.simpleMessage("август"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Автоблокировка"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Через 5 часов"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Через 5 минут",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Сразу"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Через один час"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Через 1 минуту"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Автопродление"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " - Безлимит для задач и целей",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Безопасность"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Нет, завершить сеанс"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Перейти"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Продлить"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Подписка Plus закончилась",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Подписка Plus закончится сегодня",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Без напоминания"),
    "canSkip": MessageLookupByLibrary.simpleMessage("можно пропустить"),
    "changePasscode": MessageLookupByLibrary.simpleMessage(
      "Изменить код-пароль",
    ),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup скопирован",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Чем могу помочь?"),
    "cht": MessageLookupByLibrary.simpleMessage("четверг"),
    "cht2": MessageLookupByLibrary.simpleMessage("чт"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("Что входит в подписку:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Сколько у Вас уже накоплено",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "CLI setup скопирован",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("Сколько хотите накопить?"),
    "copy": MessageLookupByLibrary.simpleMessage("Копировать"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Вставьте в чат с Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Копировать Ai setup"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT в браузере",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Копировать ChatGPT Actions setup",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage(
      "Копировать CLI setup",
    ),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "Копировать MCP config",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Создать аккаунт"),
    "d": MessageLookupByLibrary.simpleMessage("Черная"),
    "danzah": MessageLookupByLibrary.simpleMessage("Данные защищены"),
    "dat": MessageLookupByLibrary.simpleMessage("Дата: "),
    "day": MessageLookupByLibrary.simpleMessage("день"),
    "days": MessageLookupByLibrary.simpleMessage("дней\nв ударе"),
    "db": MessageLookupByLibrary.simpleMessage("Добавить"),
    "dd": MessageLookupByLibrary.simpleMessage("До "),
    "dec": MessageLookupByLibrary.simpleMessage("дек"),
    "dec1": MessageLookupByLibrary.simpleMessage("декабрь"),
    "delete": MessageLookupByLibrary.simpleMessage("Задача удалена"),
    "den": MessageLookupByLibrary.simpleMessage("Денежная цель"),
    "devActive": MessageLookupByLibrary.simpleMessage("Активные сеансы"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Автоматически завершать неактивные сеансы через",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Страна"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Первый вход"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Завершить сеанс"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Завершить этот сеанс? На этом устройстве нужно будет войти заново.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Завершить все другие сеансы",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Завершить все другие сеансы? На этих устройствах нужно будет войти заново.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Последняя активность"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 месяц"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 месяца"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 месяцев"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Других активных сеансов нет",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Выключены"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Включены"),
    "devOnline": MessageLookupByLibrary.simpleMessage("в сети"),
    "devThis": MessageLookupByLibrary.simpleMessage("Это устройство"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Устройства"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить сеансы",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Неизвестно"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 неделю"),
    "dkhk": MessageLookupByLibrary.simpleMessage("до которой хотите копить"),
    "dlt": MessageLookupByLibrary.simpleMessage("Удалить аккаунт"),
    "dob": MessageLookupByLibrary.simpleMessage("Добавить задачу"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Добавьте первую задачу\nдля своей цели",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Готово"),
    "dup": MessageLookupByLibrary.simpleMessage("Дублировать"),
    "duptond": MessageLookupByLibrary.simpleMessage("Дублировать на след день"),
    "em": MessageLookupByLibrary.simpleMessage("Выберите эмодзи"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Здравствуйте,"),
    "eml": MessageLookupByLibrary.simpleMessage("Ваш юзернейм"),
    "en": MessageLookupByLibrary.simpleMessage("Английский"),
    "enable": MessageLookupByLibrary.simpleMessage("Включить"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Вы можете использовать Face ID или Touch ID  вместо ввода кода-пароля.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Включить биометрию?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Введите PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Произошла ошибка. Попробуйте позже",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("вечер"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Обсудить"),
    "feb": MessageLookupByLibrary.simpleMessage("фев"),
    "feb1": MessageLookupByLibrary.simpleMessage("февраль"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Создать API-ключ"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Не удалось найти карточку цели на главном экране.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage("достижения цели"),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Цель"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Цель готова"),
    "goals": MessageLookupByLibrary.simpleMessage("Мои Цели"),
    "hello": MessageLookupByLibrary.simpleMessage("Здравствуйте!"),
    "high": MessageLookupByLibrary.simpleMessage("Высокая"),
    "history": MessageLookupByLibrary.simpleMessage("История"),
    "hlp": MessageLookupByLibrary.simpleMessage("Помощь"),
    "hr": MessageLookupByLibrary.simpleMessage("Ваши цели будут здесь"),
    "ikn": MessageLookupByLibrary.simpleMessage("Иконка приложения"),
    "importance": MessageLookupByLibrary.simpleMessage("Важность"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "При проблемах с интернетом и заявками,\nа также с очень большим количеством\nзаявок, ответ на Ваш вопрос может занимать\nот 5 до 30 дней и больше",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("История чатов"),
    "istorp": MessageLookupByLibrary.simpleMessage("История пуста"),
    "istr": MessageLookupByLibrary.simpleMessage("История пополнения"),
    "izmen": MessageLookupByLibrary.simpleMessage("Изменить"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Изменить задачу"),
    "izuch": MessageLookupByLibrary.simpleMessage("Узнать больше о w+"),
    "jan": MessageLookupByLibrary.simpleMessage("янв"),
    "jan1": MessageLookupByLibrary.simpleMessage("январь"),
    "jir": MessageLookupByLibrary.simpleMessage("Жирный текст"),
    "jul": MessageLookupByLibrary.simpleMessage("июл"),
    "jul1": MessageLookupByLibrary.simpleMessage("июль"),
    "jun": MessageLookupByLibrary.simpleMessage("июн"),
    "jun1": MessageLookupByLibrary.simpleMessage("июнь"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "которое будет рядом с названием",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Ключи доступа"),
    "kod": MessageLookupByLibrary.simpleMessage("Код-пароль"),
    "lngv": MessageLookupByLibrary.simpleMessage("Язык"),
    "low": MessageLookupByLibrary.simpleMessage("Низкая"),
    "mar": MessageLookupByLibrary.simpleMessage("мар"),
    "mar1": MessageLookupByLibrary.simpleMessage("март"),
    "may": MessageLookupByLibrary.simpleMessage("мая"),
    "may1": MessageLookupByLibrary.simpleMessage("май"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP config скопирован",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Цель создана!"),
    "medium": MessageLookupByLibrary.simpleMessage("Средняя"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "достижения накопления",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Накопление готово"),
    "morn": MessageLookupByLibrary.simpleMessage("утро"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "выберите вариант\nс помощью которого\nВы с нами свяжетесь",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Накопить"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Накоплено больше, чем нужно",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Имя"),
    "nap": MessageLookupByLibrary.simpleMessage("Напоминания"),
    "napozad": MessageLookupByLibrary.simpleMessage("Напоминание о задаче"),
    "naz": MessageLookupByLibrary.simpleMessage("Напишите название цели"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Новый пароль не должен совпадать со старым",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Нет пополнений"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Нет аккаунта?\nнажмите чтобы создать его",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Неверный пароль"),
    "newchat": MessageLookupByLibrary.simpleMessage("Новый чат"),
    "newdial": MessageLookupByLibrary.simpleMessage("Новый диалог"),
    "ng": MessageLookupByLibrary.simpleMessage("нажмите на нужный вариант"),
    "nhv": MessageLookupByLibrary.simpleMessage("Нажмите чтобы выбрать"),
    "night": MessageLookupByLibrary.simpleMessage("ночь"),
    "nml": MessageLookupByLibrary.simpleMessage("Нет юзернейма"),
    "nnm": MessageLookupByLibrary.simpleMessage("Нет имени"),
    "no": MessageLookupByLibrary.simpleMessage("Нет"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("API-ключа пока нет"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Если без важности, ничего не выбирайте",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("На этой неделе задач нет"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Нет невыполненных задач",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Не сейчас"),
    "nov": MessageLookupByLibrary.simpleMessage("ноя"),
    "nov1": MessageLookupByLibrary.simpleMessage("ноябрь"),
    "novprl": MessageLookupByLibrary.simpleMessage("Новый пароль"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Настройте приложение"),
    "ntreb": MessageLookupByLibrary.simpleMessage("Символ @ не требуется"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Новая задача"),
    "nz": MessageLookupByLibrary.simpleMessage("Нет задач"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Название задачи"),
    "ob": MessageLookupByLibrary.simpleMessage("Обычная цель"),
    "obzorak": MessageLookupByLibrary.simpleMessage("обзор активности"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Очистить все"),
    "oct": MessageLookupByLibrary.simpleMessage("окт"),
    "oct1": MessageLookupByLibrary.simpleMessage("октябрь"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Оформление"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Окончание - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Все ваши данные защищены сквозным шифрованием ws1.1.\n\nШифрование происходит локально на вашем устройстве перед отправкой в облако. Сервер wave видит только случайный набор символов.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Оплатить"),
    "ot": MessageLookupByLibrary.simpleMessage("Отмена"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Открепить"),
    "otnt": MessageLookupByLibrary.simpleMessage("Отнять"),
    "pcht": MessageLookupByLibrary.simpleMessage("Почта"),
    "pdcb": MessageLookupByLibrary.simpleMessage("под себя"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "А для подробной информации нажмите здесь",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Подтвердите личность"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Разрешение на точные напоминания — чтобы уведомления приходили именно в указанное время.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Разрешение на работу в фоне — на некоторых устройствах без этого напоминания могут не приходить.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Сейчас система запросит у Вас три разрешения. Это нужно, чтобы напоминания о задачах приходили вовремя и работали корректно.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Мы не используем эти разрешения ни для чего плохого — они нужны только для корректной работы напоминаний.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Разрешение на уведомления — чтобы Вы могли получать напоминания.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Понятно"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Внимание!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Чтение"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Чтение целей"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Просмотр обычных и денежных целей",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Чтение статистики"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Просмотр вашего прогресса",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Чтение задач"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Просмотр задач и планера",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Запись"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Управление целями"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Создание, изменение, удаление и закрепление целей",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage(
      "Управление задачами",
    ),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Создание, изменение, удаление и выполнение задач",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("Личный API-ключ"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN не совпадает, попробуйте снова",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("пики\nактивности"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 год"),
    "planner": MessageLookupByLibrary.simpleMessage("Ежедневник"),
    "pltknf": MessageLookupByLibrary.simpleMessage(
      "Политика конфиденциальности",
    ),
    "pn": MessageLookupByLibrary.simpleMessage("понедельник"),
    "pn1": MessageLookupByLibrary.simpleMessage("Цели"),
    "pn2": MessageLookupByLibrary.simpleMessage("пн"),
    "pod": MessageLookupByLibrary.simpleMessage("Поделиться"),
    "polnn": MessageLookupByLibrary.simpleMessage("Пользователь не найден"),
    "pop": MessageLookupByLibrary.simpleMessage("Пополнить"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Если вы подтвердите это действие, то все ваши данные будут удалены.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Если вы подтвердите это действие то вы завершите сеанс на этом аккаунте. Аккаунт не удалится и данные не потеряются.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Запишите свой юзернейм и пароль,\nпри утере этих данных получить\nдоступ к аккаунту не получится.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Вы записали свой\nюзернейм и пароль?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "При утере юзернейма, пароля или всего вместе, войти в аккаунт снова не получится и восстановить данные тоже, поэтому рекомендуем вам записать пароль и юзернейм, чтобы не потерять доступ. Нажимая на кнопку, вы подтверждаете, что берете ответственность за сохранность своих данных и возможность в любой момент получить к ним доступ.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("О приложении"),
    "prl": MessageLookupByLibrary.simpleMessage("Пароль"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Пароль должен быть от 6 символов",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Продолжить"),
    "prochl": MessageLookupByLibrary.simpleMessage("Прошлые дни"),
    "produc": MessageLookupByLibrary.simpleMessage("продуктивность"),
    "producday": MessageLookupByLibrary.simpleMessage("продуктивный\nдень"),
    "producmonth": MessageLookupByLibrary.simpleMessage("продуктивный\nмесяц"),
    "profile": MessageLookupByLibrary.simpleMessage("Профиль"),
    "pt": MessageLookupByLibrary.simpleMessage("пятница"),
    "pt2": MessageLookupByLibrary.simpleMessage("пт"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Фото профиля"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "У тебя запланирована задача",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("Напоминание wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Разрешите уведомления в настройках системы",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Редактировать"),
    "reg": MessageLookupByLibrary.simpleMessage("Регистрация"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Пересоздать API-ключ",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Повторите PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Русский"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Размер текста"),
    "s": MessageLookupByLibrary.simpleMessage("Системная"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Не удалось сохранить цель. Попробуйте ещё раз.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("суббота"),
    "sb2": MessageLookupByLibrary.simpleMessage("сб"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Срок:"),
    "seg": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Выбрать дату"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Выберите важность",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Выбрать способ оплаты",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Выберите дату и время"),
    "sep": MessageLookupByLibrary.simpleMessage("сен"),
    "sep1": MessageLookupByLibrary.simpleMessage("сентябрь"),
    "setPin": MessageLookupByLibrary.simpleMessage("Установите PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Цель:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Поделиться с Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Пропустить"),
    "skop": MessageLookupByLibrary.simpleMessage("Скопировано в буфер обмена"),
    "smen": MessageLookupByLibrary.simpleMessage("Сменить"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Цель накопить"),
    "sox": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Прогресс:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Способ оплаты"),
    "sr": MessageLookupByLibrary.simpleMessage("среда"),
    "sr2": MessageLookupByLibrary.simpleMessage("ср"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Напоминание"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Статистика"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Статистика с Ударным Режимом",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Настройка приложения"),
    "sub": MessageLookupByLibrary.simpleMessage("Подписка"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Уже накоплено"),
    "supportEmail": MessageLookupByLibrary.simpleMessage("wave.ru@outlook.com"),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage(
      "проведите, чтобы добавить",
    ),
    "tdy": MessageLookupByLibrary.simpleMessage("Сегодня в"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Текущий пароль"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Телеграм канал wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Почти финиш"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("По вашему темпу"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Темп ниже плана"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Разбейте на шаги"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Добавьте 3 маленькие задачи на эту неделю — цель станет ощутимой.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("Срок прошёл"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Обновите дату или ускорьте шаги. Лучше короткий реалистичный срок, чем вечный дедлайн.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Дедлайн близко"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Сегодня дедлайн"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Первый вклад"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Начните с небольшой суммы сегодня — привычка важнее размера первого взноса.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Цель закрыта"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Отличная работа. Можно закрепить привычку: заведите следующую цель в том же ритме.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Держите ритм"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Совет"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Нужен следующий шаг",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Подсказка периода"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("План до даты"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Пока тихо"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "В этом периоде ещё нет задач. Добавьте 2–3 в планировщик — статистика оживёт.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Стабильные вклады",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Ударный режим"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Сильный период"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Сумма собрана"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Цель достигнута. Можно зафиксировать победу и поставить следующий финансовый ориентир.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage(
      "Слишком много открытого",
    ),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Завтра в"),
    "tmv": MessageLookupByLibrary.simpleMessage("Тема приложения"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Завтра"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Выберите тип цели"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Отключить"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Отключить код-пароль",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите отключить код-пароль? Это снизит безопасность приложения.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Отключить код-пароль?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage(
      "Включить код-пароль",
    ),
    "tx": MessageLookupByLibrary.simpleMessage("Показывать текст"),
    "udalit": MessageLookupByLibrary.simpleMessage("Удалить"),
    "udlz": MessageLookupByLibrary.simpleMessage("Удалить задачу?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Уже есть аккаунт?\nнажмите чтобы войти",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Невыполненные задачи",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Условия обслуживания"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("Успешная регистрация!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Юзернейм - это уникальное имя пользователя которое легко запоминается и используется вместо почты",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Юзернейм"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Уведомления о задачах"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Уведомления"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Выберите дату"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Выберите тариф:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Введите название"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Введите юзернейм"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Введите имя"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Вчера"),
    "vib": MessageLookupByLibrary.simpleMessage("Вибрация"),
    "viti": MessageLookupByLibrary.simpleMessage("Выйти из аккаунта"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Войдите в свой аккаунт"),
    "vps": MessageLookupByLibrary.simpleMessage("впишите сумму"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "впишите сумму а также\nнажмите на \'\$\' чтобы выбрать валюту",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Время: "),
    "vs": MessageLookupByLibrary.simpleMessage("воскресенье"),
    "vs2": MessageLookupByLibrary.simpleMessage("вс"),
    "vt": MessageLookupByLibrary.simpleMessage("вторник"),
    "vt2": MessageLookupByLibrary.simpleMessage("вт"),
    "vti": MessageLookupByLibrary.simpleMessage("Войти"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Введите сумму"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Введите запрос"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Введите значение"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Выберите время"),
    "vvpv": MessageLookupByLibrary.simpleMessage("введите в поле внизу"),
    "w": MessageLookupByLibrary.simpleMessage("Белая"),
    "w1": MessageLookupByLibrary.simpleMessage("Больше возможностей"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Отсутствие лимитов. Статистика. wave Ai.\nИ все это в подписке w+",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Перейти к w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Подключите внешний Ai к wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("хотите создать еще одну?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Неверный PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "- что это? Это наша собственная система шифрования ws1.1 и защита личных данных от посторонних глаз.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Да"),
    "yesido": MessageLookupByLibrary.simpleMessage("Да, я записал"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Как Вас зовут?"),
    "zad": MessageLookupByLibrary.simpleMessage("Задачи"),
    "zadach": MessageLookupByLibrary.simpleMessage("Задача: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Задайте вопрос\nи мы ответим\nкак можно скорее",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Закрепить"),
    "zakzad": MessageLookupByLibrary.simpleMessage("закрытые\nзадачи"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Этот юзернейм уже занят, выберите другой!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Здесь будет Ваше эмодзи"),
    "zgd": MessageLookupByLibrary.simpleMessage("За год"),
    "zmc": MessageLookupByLibrary.simpleMessage("За месяц"),
    "znd": MessageLookupByLibrary.simpleMessage("За неделю"),
    "zv": MessageLookupByLibrary.simpleMessage("Звук"),
  };
}
