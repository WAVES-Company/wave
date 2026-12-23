// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a pl locale. All the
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
  String get localeName => 'pl';

  static String m0(tip) => "Pomóż mi z tą wskazówką: ${tip}";

  static String m1(name, country) =>
      "Nowe logowanie: ${name}, ${country}. To Ty?";

  static String m2(name) => "Nowe logowanie: ${name}. To Ty?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Twoja subskrypcja Plus kończy się za ${days} dzień', few: 'Twoja subskrypcja Plus kończy się za ${days} dni', many: 'Twoja subskrypcja Plus kończy się za ${days} dni', other: 'Twoja subskrypcja Plus kończy się za ${days} dnia')}";

  static String m4(count) => "${count} mies.";

  static String m5(price) => "${price} ⭐️/mies.";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Zostało ${pct}%. Dokończ dziś 1–2 zadania, by to zamknąć.";

  static String m8(avg, count) =>
      "Śr. wpłata ≈ ${avg}. Jeszcze ok. ${count} takich.";

  static String m9(days) =>
      "Zostało ${days} dni. Małe codzienne kroki nadrabiają szybciej niż rzadkie zrywy.";

  static String m10(left) =>
      "Zostało ${left}. Zaktualizuj datę lub zwiększ regularne wpłaty.";

  static String m11(days, pct) =>
      "Zostało ${days} dni, postęp ${pct}%. Wybierz jedno kluczowe zadanie na dziś.";

  static String m12(left) =>
      "Zostało ${left}. Każda wpłata dziś nadal Cię przybliża.";

  static String m13(pct) =>
      "Postęp ${pct}%. Jeden mały krok dziś wygrywa z idealnym planem.";

  static String m14(pct) =>
      "Zadania zrobione, ale postęp to ${pct}%. Dodaj nowy krok, by utrzymać momentum.";

  static String m15(current, total) => "Wskazówka ${current} z ${total}";

  static String m16(pct, peak) =>
      "Produktywność ${pct}%. Zwykle jesteś silniejszy w „${peak}” — wtedy planuj ważne rzeczy.";

  static String m17(days, perDay, pct) =>
      "Zostało ${days} dni. ≈ ${perDay}/dzień (postęp ${pct}%).";

  static String m18(pct) =>
      "Postęp ${pct}%. Regularność wygrywa z rzadkimi dużymi wpłatami.";

  static String m19(days) =>
      "Seria ${days} dni. Nie przerywaj: jedno małe zadanie dziś wystarczy.";

  static String m20(pct, peak, day) =>
      "Produktywność ${pct}%. Szczyt: ${peak}, najlepszy dzień: ${day}. Utrzymaj ten rytm.";

  static String m21(done, total) =>
      "Zamknięto ${done} z ${total}. Skróć listę lub przełóż dodatkowe — mniej zadań, wyższy wskaźnik ukończenia.";

  static String m22(version) => "Wersja ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Zadanie dodane"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Dodaj cel"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Czytanie…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup WAVE AI skopiowany",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Myślenie…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Aktywna"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "To API jest przeznaczone dla zewnętrznych klientów Ai i usług, które mogą łączyć się z wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Nie udało się wygenerować klucza API",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Trzymaj klucz API w tajemnicy. Ktokolwiek ma do niego dostęp, może wejść na Twoje konto wave.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("Klucz API gotowy"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Zapisany bezpiecznie na tym urządzeniu i skopiowany do schowka.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Uprawnienia API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Wybierz, co asystent Ai może robić z Twoim kontem WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Aktywny"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Wył."),
    "apr": MessageLookupByLibrary.simpleMessage("kwi"),
    "apr1": MessageLookupByLibrary.simpleMessage("kwiecień"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("sie"),
    "aug1": MessageLookupByLibrary.simpleMessage("sierpień"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Automatyczna blokada"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Po 5 godzinach"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Po 5 minutach",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Natychmiast"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Po 1 godzinie"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Po 1 minucie"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Automatyczne odnawianie"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " - Nieograniczone zadania i cele",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Bezpieczeństwo"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Nie, zakończ sesję"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Przejdź"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Odnów"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Twoja subskrypcja Plus dobiegła końca",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Twoja subskrypcja Plus kończy się dziś",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Bez przypomnienia"),
    "canSkip": MessageLookupByLibrary.simpleMessage("możesz pominąć"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Zmień kod"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup ChatGPT Actions skopiowany",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Jak mogę Ci pomóc?"),
    "cht": MessageLookupByLibrary.simpleMessage("czwartek"),
    "cht2": MessageLookupByLibrary.simpleMessage("czw"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("Co obejmuje subskrypcja:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage("Ile już zgromadziłeś?"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup CLI skopiowany",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("Ile chcesz zaoszczędzić?"),
    "copy": MessageLookupByLibrary.simpleMessage("Kopiuj"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Wklej do czatu Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Kopiuj setup Ai"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT w przeglądarce",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Kopiuj setup ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Kopiuj setup CLI"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("Kopiuj config MCP"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Utwórz konto"),
    "d": MessageLookupByLibrary.simpleMessage("Ciemny"),
    "danzah": MessageLookupByLibrary.simpleMessage("Dane chronione"),
    "dat": MessageLookupByLibrary.simpleMessage("Data: "),
    "day": MessageLookupByLibrary.simpleMessage("dzień"),
    "days": MessageLookupByLibrary.simpleMessage("dni\nserii"),
    "db": MessageLookupByLibrary.simpleMessage("Dodaj"),
    "dd": MessageLookupByLibrary.simpleMessage(" Do "),
    "dec": MessageLookupByLibrary.simpleMessage("gru"),
    "dec1": MessageLookupByLibrary.simpleMessage("grudzień"),
    "delete": MessageLookupByLibrary.simpleMessage("Zadanie usunięte"),
    "den": MessageLookupByLibrary.simpleMessage("Cel pieniężny"),
    "devActive": MessageLookupByLibrary.simpleMessage("Aktywne sesje"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Automatycznie kończ nieaktywne sesje po",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Kraj"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Pierwsze logowanie"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Zakończ sesję"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Zakończyć tę sesję? Będziesz musiał zalogować się ponownie na tym urządzeniu.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Zakończ wszystkie inne sesje",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Zakończyć wszystkie inne sesje? Będziesz musiał zalogować się ponownie na tych urządzeniach.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Ostatnia aktywność"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 miesiąc"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 miesiące"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 miesięcy"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Brak innych aktywnych sesji",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Wył."),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Wł."),
    "devOnline": MessageLookupByLibrary.simpleMessage("online"),
    "devThis": MessageLookupByLibrary.simpleMessage("To urządzenie"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Urządzenia"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Nie udało się wczytać sesji",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Nieznane"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 tydzień"),
    "dkhk": MessageLookupByLibrary.simpleMessage("do kiedy chcesz oszczędzać"),
    "dlt": MessageLookupByLibrary.simpleMessage("Usuń konto"),
    "dob": MessageLookupByLibrary.simpleMessage("Dodaj zadanie"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Dodaj pierwsze zadanie\ndo swojego celu",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Gotowe"),
    "dup": MessageLookupByLibrary.simpleMessage("Duplikuj"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Duplikuj na następny dzień",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Wybierz emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Cześć,"),
    "eml": MessageLookupByLibrary.simpleMessage("Twoja nazwa użytkownika"),
    "en": MessageLookupByLibrary.simpleMessage("Angielski"),
    "enable": MessageLookupByLibrary.simpleMessage("Włącz"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Możesz używać Touch ID lub Face ID zamiast wpisywania kodu.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Włączyć biometrię?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Wpisz PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Wystąpił błąd. Spróbuj ponownie później",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("wieczór"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Odkryj"),
    "feb": MessageLookupByLibrary.simpleMessage("lut"),
    "feb1": MessageLookupByLibrary.simpleMessage("luty"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage(
      "Wygeneruj klucz API",
    ),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Nie znaleziono karty celu na ekranie głównym.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "do kiedy chcesz to osiągnąć",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Cel"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Cel gotowy"),
    "goals": MessageLookupByLibrary.simpleMessage("Moje cele"),
    "hello": MessageLookupByLibrary.simpleMessage("Cześć!"),
    "high": MessageLookupByLibrary.simpleMessage("Wysoki"),
    "history": MessageLookupByLibrary.simpleMessage("Historia"),
    "hlp": MessageLookupByLibrary.simpleMessage("Pomoc"),
    "hr": MessageLookupByLibrary.simpleMessage("Twoje cele pojawią się tutaj"),
    "ikn": MessageLookupByLibrary.simpleMessage("Ikona aplikacji"),
    "importance": MessageLookupByLibrary.simpleMessage("Priorytet"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "W razie problemów z internetem lub zapytaniami\nalbo przy bardzo dużej liczbie zapytań\nodpowiedź na Twoje pytanie\nmoże zająć od 5 do 30 dni lub dłużej.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Historia czatu"),
    "istorp": MessageLookupByLibrary.simpleMessage("Historia jest pusta"),
    "istr": MessageLookupByLibrary.simpleMessage("Historia wpłat"),
    "izmen": MessageLookupByLibrary.simpleMessage("Edytuj"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Edytuj zadanie"),
    "izuch": MessageLookupByLibrary.simpleMessage("Dowiedz się więcej o w+"),
    "jan": MessageLookupByLibrary.simpleMessage("sty"),
    "jan1": MessageLookupByLibrary.simpleMessage("styczeń"),
    "jir": MessageLookupByLibrary.simpleMessage("Pogrubiony tekst"),
    "jul": MessageLookupByLibrary.simpleMessage("lip"),
    "jul1": MessageLookupByLibrary.simpleMessage("lipiec"),
    "jun": MessageLookupByLibrary.simpleMessage("cze"),
    "jun1": MessageLookupByLibrary.simpleMessage("czerwiec"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "które pojawi się obok nazwy",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Kod dostępu"),
    "lngv": MessageLookupByLibrary.simpleMessage("Język"),
    "low": MessageLookupByLibrary.simpleMessage("Niski"),
    "mar": MessageLookupByLibrary.simpleMessage("mar"),
    "mar1": MessageLookupByLibrary.simpleMessage("marzec"),
    "may": MessageLookupByLibrary.simpleMessage("maj"),
    "may1": MessageLookupByLibrary.simpleMessage("maj"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "Config MCP WAVE skopiowany",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Cel utworzony!"),
    "medium": MessageLookupByLibrary.simpleMessage("Średni"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "do kiedy chcesz oszczędzać",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Oszczędności gotowe"),
    "morn": MessageLookupByLibrary.simpleMessage("rano"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Wybierz opcję,\nprzez którą\nnas skontaktujesz",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Gromadź"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Zaoszczędzono więcej niż potrzeba",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Imię"),
    "nap": MessageLookupByLibrary.simpleMessage("Przypomnienia"),
    "napozad": MessageLookupByLibrary.simpleMessage("Przypomnienie o zadaniu"),
    "naz": MessageLookupByLibrary.simpleMessage("Wpisz nazwę celu"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Nowe hasło nie może być takie samo jak stare",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Brak wpłat"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Nie masz konta?\nDotknij, aby je utworzyć",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Nieprawidłowe hasło"),
    "newchat": MessageLookupByLibrary.simpleMessage("Nowy czat"),
    "newdial": MessageLookupByLibrary.simpleMessage("Nowa rozmowa"),
    "ng": MessageLookupByLibrary.simpleMessage("dotknij wybranej opcji"),
    "nhv": MessageLookupByLibrary.simpleMessage("Dotknij, aby wybrać"),
    "night": MessageLookupByLibrary.simpleMessage("noc"),
    "nml": MessageLookupByLibrary.simpleMessage("Brak nazwy użytkownika"),
    "nnm": MessageLookupByLibrary.simpleMessage("Brak imienia"),
    "no": MessageLookupByLibrary.simpleMessage("Nie"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("Brak klucza API"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Zostaw puste, jeśli nie ma priorytetu",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Brak zadań w tym tygodniu",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Brak niedokończonych zadań",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Nie teraz"),
    "nov": MessageLookupByLibrary.simpleMessage("lis"),
    "nov1": MessageLookupByLibrary.simpleMessage("listopad"),
    "novprl": MessageLookupByLibrary.simpleMessage("Nowe hasło"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Dostosuj aplikację"),
    "ntreb": MessageLookupByLibrary.simpleMessage("Symbol @ nie jest wymagany"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Nowe zadanie"),
    "nz": MessageLookupByLibrary.simpleMessage("Brak zadań"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Nazwa zadania"),
    "ob": MessageLookupByLibrary.simpleMessage("Zwykły cel"),
    "obzorak": MessageLookupByLibrary.simpleMessage("przegląd aktywności"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Wyczyść wszystko"),
    "oct": MessageLookupByLibrary.simpleMessage("paź"),
    "oct1": MessageLookupByLibrary.simpleMessage("październik"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Wygląd"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Data zakończenia - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Wszystkie Twoje dane są chronione szyfrowaniem end-to-end ws1.1.\n\nSzyfrowanie odbywa się lokalnie na urządzeniu przed wysłaniem do chmury. Serwer wave widzi tylko losowy ciąg znaków.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Zapłać"),
    "ot": MessageLookupByLibrary.simpleMessage("Anuluj"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Odepnij"),
    "otnt": MessageLookupByLibrary.simpleMessage("Wypłać"),
    "pcht": MessageLookupByLibrary.simpleMessage("E-mail"),
    "pdcb": MessageLookupByLibrary.simpleMessage("pod siebie"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Więcej informacji znajdziesz tutaj",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Zweryfikuj tożsamość"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Uprawnienie do dokładnych przypomnień — aby powiadomienia przychodziły dokładnie wtedy, gdy je ustawisz.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Uprawnienie do działania w tle — na niektórych urządzeniach bez tego przypomnienia mogą nie działać.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "System zaraz poprosi o trzy uprawnienia. Są potrzebne, aby przypomnienia o zadaniach przychodziły na czas i działały poprawnie.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Nie używamy tych uprawnień do niczego złego — są potrzebne tylko do prawidłowego działania przypomnień.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Uprawnienie do powiadomień — aby otrzymywać przypomnienia.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Rozumiem"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Uwaga!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Odczyt"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Odczyt celów"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Podgląd zwykłych i pieniężnych celów",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Odczyt statystyk"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Podgląd Twojego postępu",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Odczyt zadań"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Podgląd zadań i planera",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Zapis"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage(
      "Zarządzanie celami",
    ),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Tworzenie, edycja, usuwanie i przypinanie celów",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage(
      "Zarządzanie zadaniami",
    ),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Tworzenie, edycja, usuwanie i kończenie zadań",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Osobisty klucz API",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN-y nie są zgodne, spróbuj ponownie",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("szczyty\naktywności"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 rok"),
    "planner": MessageLookupByLibrary.simpleMessage("Planer"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Polityka prywatności"),
    "pn": MessageLookupByLibrary.simpleMessage("poniedziałek"),
    "pn1": MessageLookupByLibrary.simpleMessage("Cele"),
    "pn2": MessageLookupByLibrary.simpleMessage("pon"),
    "pod": MessageLookupByLibrary.simpleMessage("Udostępnij"),
    "polnn": MessageLookupByLibrary.simpleMessage("Nie znaleziono użytkownika"),
    "pop": MessageLookupByLibrary.simpleMessage("Dodaj"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Jeśli potwierdzisz tę czynność, wszystkie Twoje dane zostaną usunięte.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Jeśli potwierdzisz tę czynność, wylogujesz się z tego konta. Konto nie zostanie usunięte i żadne dane nie zostaną utracone.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Zapisz swoją nazwę użytkownika i hasło; \njeśli je zgubisz, nie \nbędziesz mógł uzyskać dostępu do konta.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Czy zapisałeś swoją \nnazwę użytkownika i hasło?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Jeśli zgubisz nazwę użytkownika, hasło lub oba, nie będziesz mógł się zalogować ani odzyskać danych; dlatego zalecamy zapisanie ich, aby nie stracić dostępu. Klikając przycisk, potwierdzasz, że przyjmujesz odpowiedzialność za ochronę swoich danych i zapewnienie sobie do nich dostępu w dowolnym momencie.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("O aplikacji"),
    "prl": MessageLookupByLibrary.simpleMessage("Hasło"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Hasło musi mieć co najmniej 6 znaków",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Dalej"),
    "prochl": MessageLookupByLibrary.simpleMessage("Minione dni"),
    "produc": MessageLookupByLibrary.simpleMessage("produktywność"),
    "producday": MessageLookupByLibrary.simpleMessage("produktywny\ndzień"),
    "producmonth": MessageLookupByLibrary.simpleMessage("produktywny\nmiesiąc"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "pt": MessageLookupByLibrary.simpleMessage("piątek"),
    "pt2": MessageLookupByLibrary.simpleMessage("pt"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Zdjęcie profilowe"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Masz zaplanowane zadanie",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("przypomnienie wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Zezwól na powiadomienia w ustawieniach systemowych",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Edytuj"),
    "reg": MessageLookupByLibrary.simpleMessage("Rejestracja"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Wygeneruj klucz API ponownie",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Powtórz PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Rosyjski"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Rozmiar tekstu"),
    "s": MessageLookupByLibrary.simpleMessage("Systemowy"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Nie udało się zapisać celu. Spróbuj ponownie.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("sobota"),
    "sb2": MessageLookupByLibrary.simpleMessage("sob"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Termin:"),
    "seg": MessageLookupByLibrary.simpleMessage("Dziś"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Wybierz datę"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Wybierz priorytet",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Wybierz metodę płatności",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage(
      "Wybierz datę i godzinę",
    ),
    "sep": MessageLookupByLibrary.simpleMessage("wrz"),
    "sep1": MessageLookupByLibrary.simpleMessage("wrzesień"),
    "setPin": MessageLookupByLibrary.simpleMessage("Ustaw PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Cel:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Udostępnij Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Pomiń"),
    "skop": MessageLookupByLibrary.simpleMessage("Skopiowano do schowka"),
    "smen": MessageLookupByLibrary.simpleMessage("Zmień"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Cel do zgromadzenia"),
    "sox": MessageLookupByLibrary.simpleMessage("Zapisz"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Postęp:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Metoda płatności"),
    "sr": MessageLookupByLibrary.simpleMessage("środa"),
    "sr2": MessageLookupByLibrary.simpleMessage("śr"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Przypomnienie"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Statystyki"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Statystyki ze Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Ustawienia aplikacji"),
    "sub": MessageLookupByLibrary.simpleMessage("Subskrypcja"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Już zgromadzono"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("przesuń, aby dodać"),
    "tdy": MessageLookupByLibrary.simpleMessage("Dziś o"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Obecne hasło"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Kanał Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Prawie gotowe"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("W Twoim tempie"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Za tempem"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Rozbij na części"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Dodaj 3 małe zadania na ten tydzień — cel staje się namacalny.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("Termin minął"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Zaktualizuj datę lub przyspiesz. Krótki, realistyczny termin wygrywa z nieskończonym.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Termin wkrótce"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Termin dziś"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Pierwsza wpłata"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Zacznij dziś od małej kwoty — nawyk liczy się bardziej niż wysokość.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Cel ukończony"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Świetna robota. Utrwal nawyk: zacznij podobny cel w tym samym tempie.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Utrzymaj rytm"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Wskazówka"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Potrzebny kolejny krok",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Wskazówka okresu"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("Plan do daty"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Na razie spokojnie"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Brak zadań w tym okresie. Dodaj 2–3 w planerze, by ożywić statystyki.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage("Stałe wpłaty"),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Tryb serii"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Silny okres"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Cel osiągnięty"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Osiągnąłeś cel. Świętuj, a potem ustaw kolejny pieniężny kamień milowy.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Za dużo otwartych"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Jutro o"),
    "tmv": MessageLookupByLibrary.simpleMessage("Motyw aplikacji"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Jutro"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Wybierz typ celu"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Wyłącz"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("Wyłącz kod"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Czy na pewno chcesz wyłączyć kod? Zmniejszy to bezpieczeństwo aplikacji.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Wyłączyć kod?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Włącz kod"),
    "tx": MessageLookupByLibrary.simpleMessage("Pokaż tekst"),
    "udalit": MessageLookupByLibrary.simpleMessage("Usuń"),
    "udlz": MessageLookupByLibrary.simpleMessage("Usunąć zadanie?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Masz już konto?\nDotknij, aby się zalogować",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Niedokończone zadania",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Warunki korzystania"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage(
      "Rejestracja zakończona powodzeniem!",
    ),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Nazwa użytkownika to unikalna, łatwa do zapamiętania nazwa używana zamiast adresu e-mail.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Nazwa użytkownika"),
    "uvedozad": MessageLookupByLibrary.simpleMessage(
      "Powiadomienia o zadaniach",
    ),
    "uvedv": MessageLookupByLibrary.simpleMessage("Powiadomienia"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Wybierz datę"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Wybierz plan:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Wpisz nazwę"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Wpisz nazwę użytkownika"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Wpisz imię"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Wczoraj"),
    "vib": MessageLookupByLibrary.simpleMessage("Wibracje"),
    "viti": MessageLookupByLibrary.simpleMessage("Wyloguj się"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Zaloguj się na konto"),
    "vps": MessageLookupByLibrary.simpleMessage("wpisz kwotę"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Wpisz kwotę i naciśnij «\$»,\naby wybrać walutę",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Godzina: "),
    "vs": MessageLookupByLibrary.simpleMessage("niedziela"),
    "vs2": MessageLookupByLibrary.simpleMessage("nd"),
    "vt": MessageLookupByLibrary.simpleMessage("wtorek"),
    "vt2": MessageLookupByLibrary.simpleMessage("wt"),
    "vti": MessageLookupByLibrary.simpleMessage("Zaloguj się"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Wpisz kwotę"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Wpisz zapytanie"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Wpisz wartość"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Wybierz godzinę"),
    "vvpv": MessageLookupByLibrary.simpleMessage("wpisz w polu poniżej"),
    "w": MessageLookupByLibrary.simpleMessage("Jasny"),
    "w1": MessageLookupByLibrary.simpleMessage("Więcej możliwości"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Bez limitów. Statystyki. wave AI.\nI to wszystko w subskrypcji w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Przejdź na w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Podłącz zewnętrzną Ai do wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Chcesz utworzyć kolejny?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Błędny PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Co to jest? To nasz autorski system szyfrowania ws1.1, chroniący Twoje dane osobowe przed cudzymi oczami.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Tak"),
    "yesido": MessageLookupByLibrary.simpleMessage("Tak, zapisałem"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Jak masz na imię?"),
    "zad": MessageLookupByLibrary.simpleMessage("Zadania"),
    "zadach": MessageLookupByLibrary.simpleMessage("Zadanie: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Zadaj pytanie\na odpowiemy\nnajszybciej jak to możliwe",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Przypnij"),
    "zakzad": MessageLookupByLibrary.simpleMessage("zamknięte\nzadania"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Ta nazwa użytkownika jest już zajęta, wybierz inną!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage(
      "Twoje emoji pojawi się tutaj",
    ),
    "zgd": MessageLookupByLibrary.simpleMessage("Na rok"),
    "zmc": MessageLookupByLibrary.simpleMessage("Na miesiąc"),
    "znd": MessageLookupByLibrary.simpleMessage("Na tydzień"),
    "zv": MessageLookupByLibrary.simpleMessage("Dźwięk"),
  };
}
