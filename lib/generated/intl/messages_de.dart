// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a de locale. All the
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
  String get localeName => 'de';

  static String m0(tip) => "Hilf mir mit diesem Tipp: ${tip}";

  static String m1(name, country) =>
      "Neue Anmeldung: ${name}, ${country}. Warst du das?";

  static String m2(name) => "Neue Anmeldung: ${name}. Warst du das?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Dein Plus-Abo endet in ${days} Tag', other: 'Dein Plus-Abo endet in ${days} Tagen')}";

  static String m4(count) => "${count} Monat";

  static String m5(price) => "${price} ⭐️/Mo.";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Noch ${pct} %. Erledige heute 1–2 Aufgaben, um durchzuziehen.";

  static String m8(avg, count) =>
      "Ø Einzahlung ≈ ${avg}. Etwa ${count} weitere davon.";

  static String m9(days) =>
      "Noch ${days} Tage. Kleine tägliche Schritte holen schneller auf als seltene Große.";

  static String m10(left) =>
      "Noch ${left}. Datum anpassen oder regelmäßige Einzahlungen erhöhen.";

  static String m11(days, pct) =>
      "Noch ${days} Tage, Fortschritt ${pct} %. Wähle eine Schlüsselaufgabe für heute.";

  static String m12(left) =>
      "Noch ${left}. Jede Einzahlung heute bringt dich weiter.";

  static String m13(pct) =>
      "Fortschritt ${pct} %. Ein kleiner Schritt heute schlägt einen perfekten Plan.";

  static String m14(pct) =>
      "Aufgaben erledigt, Fortschritt aber ${pct} %. Füge einen neuen Schritt hinzu.";

  static String m15(current, total) => "Tipp ${current} von ${total}";

  static String m16(pct, peak) =>
      "Produktivität ${pct} %. Du bist meist stärker am „${peak}“ — plane Wichtiges dann.";

  static String m17(days, perDay, pct) =>
      "Noch ${days} Tage. ≈ ${perDay}/Tag (Fortschritt ${pct} %).";

  static String m18(pct) =>
      "Fortschritt ${pct} %. Kontinuität schlägt seltene große Beträge.";

  static String m19(days) =>
      "${days}-Tage-Serie. Nicht abbrechen: eine kleine Aufgabe heute reicht.";

  static String m20(pct, peak, day) =>
      "Produktivität ${pct} %. Spitze: ${peak}, bester Tag: ${day}. Behalte diesen Rhythmus.";

  static String m21(done, total) =>
      "Erledigt ${done} von ${total}. Kürze die Liste oder verschiebe Extras — weniger Aufgaben, höhere Abschlussrate.";

  static String m22(version) => "Version ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Aufgabe hinzugefügt"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Ziel hinzufügen"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Liest…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI setup kopiert",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Denkt nach…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Diese API ist für Drittanbieter-Ai-Clients und externe Dienste gedacht, die sich mit wave verbinden.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "API-Schlüssel konnte nicht erzeugt werden",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Halte deinen API-Schlüssel geheim. Wer Zugriff hat, kann auf dein wave-Konto zugreifen.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API-Schlüssel bereit"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Sicher auf diesem Gerät gespeichert und in die Zwischenablage kopiert.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API-Berechtigungen"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Wähle, was dein Ai-Assistent mit deinem WAVE-Konto tun darf.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Aus"),
    "apr": MessageLookupByLibrary.simpleMessage("Apr"),
    "apr1": MessageLookupByLibrary.simpleMessage("April"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("Aug"),
    "aug1": MessageLookupByLibrary.simpleMessage("August"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Automatische Sperre"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Nach 5 Stunden"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Nach 5 Minuten",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Sofort"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Nach 1 Stunde"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Nach 1 Minute"),
    "avtprod": MessageLookupByLibrary.simpleMessage(
      "Automatische Verlängerung",
    ),
    "bez": MessageLookupByLibrary.simpleMessage(
      " — Unbegrenzte Aufgaben und Ziele",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Sicherheit"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Nein, Sitzung beenden"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Öffnen"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Verlängern"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Dein Plus-Abo ist beendet",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Dein Plus-Abo endet heute",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Keine Erinnerung"),
    "canSkip": MessageLookupByLibrary.simpleMessage("kann übersprungen werden"),
    "changePasscode": MessageLookupByLibrary.simpleMessage(
      "Zugangscode ändern",
    ),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup kopiert",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Wie kann ich helfen?"),
    "cht": MessageLookupByLibrary.simpleMessage("Donnerstag"),
    "cht2": MessageLookupByLibrary.simpleMessage("Do"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("Im Abo enthalten:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Wie viel hast du schon angespart?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("CLI setup kopiert"),
    "clol": MessageLookupByLibrary.simpleMessage(
      "Wie viel möchtest du sparen?",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Kopieren"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage(
      "In einen Ai-Chat einfügen",
    ),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Ai setup kopieren"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT im Browser",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup kopieren",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("CLI setup kopieren"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "MCP config kopieren",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Konto erstellen"),
    "d": MessageLookupByLibrary.simpleMessage("Dunkel"),
    "danzah": MessageLookupByLibrary.simpleMessage("Daten geschützt"),
    "dat": MessageLookupByLibrary.simpleMessage("Datum: "),
    "day": MessageLookupByLibrary.simpleMessage("Tag"),
    "days": MessageLookupByLibrary.simpleMessage("Tage\nin Folge"),
    "db": MessageLookupByLibrary.simpleMessage("Hinzufügen"),
    "dd": MessageLookupByLibrary.simpleMessage(" Bis "),
    "dec": MessageLookupByLibrary.simpleMessage("Dez"),
    "dec1": MessageLookupByLibrary.simpleMessage("Dezember"),
    "delete": MessageLookupByLibrary.simpleMessage("Aufgabe gelöscht"),
    "den": MessageLookupByLibrary.simpleMessage("Geldziel"),
    "devActive": MessageLookupByLibrary.simpleMessage("Aktive Sitzungen"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Inaktive Sitzungen automatisch beenden nach",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Land"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Erste Anmeldung"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Sitzung beenden"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Diese Sitzung beenden? Auf diesem Gerät musst du dich erneut anmelden.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Alle anderen Sitzungen beenden",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Alle anderen Sitzungen beenden? Auf diesen Geräten musst du dich erneut anmelden.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Letzte Aktivität"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 Monat"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 Monaten"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 Monaten"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Keine anderen aktiven Sitzungen",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Aus"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Ein"),
    "devOnline": MessageLookupByLibrary.simpleMessage("online"),
    "devThis": MessageLookupByLibrary.simpleMessage("Dieses Gerät"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Geräte"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Sitzungen konnten nicht geladen werden",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Unbekannt"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 Woche"),
    "dkhk": MessageLookupByLibrary.simpleMessage("bis wann du sparen willst"),
    "dlt": MessageLookupByLibrary.simpleMessage("Konto löschen"),
    "dob": MessageLookupByLibrary.simpleMessage("Aufgabe hinzufügen"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Füge die erste Aufgabe\nfür dein Ziel hinzu",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Fertig"),
    "dup": MessageLookupByLibrary.simpleMessage("Duplizieren"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Auf den nächsten Tag duplizieren",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Emoji wählen"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Hallo,"),
    "eml": MessageLookupByLibrary.simpleMessage("Dein Benutzername"),
    "en": MessageLookupByLibrary.simpleMessage("Englisch"),
    "enable": MessageLookupByLibrary.simpleMessage("Aktivieren"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Du kannst Touch ID oder Face ID statt des Zugangscodes verwenden.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Biometrie aktivieren?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("PIN eingeben"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Ein Fehler ist aufgetreten. Bitte versuche es später erneut",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("Abend"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Entdecken"),
    "feb": MessageLookupByLibrary.simpleMessage("Feb"),
    "feb1": MessageLookupByLibrary.simpleMessage("Februar"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage(
      "API-Schlüssel erzeugen",
    ),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Zielkarte auf dem Startbildschirm nicht gefunden.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "bis wann du es erreichen willst",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Ziel"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Ziel bereit"),
    "goals": MessageLookupByLibrary.simpleMessage("Meine Ziele"),
    "hello": MessageLookupByLibrary.simpleMessage("Hallo!"),
    "high": MessageLookupByLibrary.simpleMessage("Hoch"),
    "history": MessageLookupByLibrary.simpleMessage("Verlauf"),
    "hlp": MessageLookupByLibrary.simpleMessage("Hilfe"),
    "hr": MessageLookupByLibrary.simpleMessage("Deine Ziele erscheinen hier"),
    "ikn": MessageLookupByLibrary.simpleMessage("App-Symbol"),
    "importance": MessageLookupByLibrary.simpleMessage("Priorität"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Bei Internet- oder Anfrageproblemen\noder bei sehr vielen Anfragen\nkann die Antwort 5 bis 30 Tage\noder länger dauern.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Chatverlauf"),
    "istorp": MessageLookupByLibrary.simpleMessage("Der Verlauf ist leer"),
    "istr": MessageLookupByLibrary.simpleMessage("Einzahlungsverlauf"),
    "izmen": MessageLookupByLibrary.simpleMessage("Bearbeiten"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Aufgabe bearbeiten"),
    "izuch": MessageLookupByLibrary.simpleMessage("Mehr über w+"),
    "jan": MessageLookupByLibrary.simpleMessage("Jan"),
    "jan1": MessageLookupByLibrary.simpleMessage("Januar"),
    "jir": MessageLookupByLibrary.simpleMessage("Fetter Text"),
    "jul": MessageLookupByLibrary.simpleMessage("Jul"),
    "jul1": MessageLookupByLibrary.simpleMessage("Juli"),
    "jun": MessageLookupByLibrary.simpleMessage("Jun"),
    "jun1": MessageLookupByLibrary.simpleMessage("Juni"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "das neben dem Namen erscheint",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Zugangscode"),
    "lngv": MessageLookupByLibrary.simpleMessage("Sprache"),
    "low": MessageLookupByLibrary.simpleMessage("Niedrig"),
    "mar": MessageLookupByLibrary.simpleMessage("Mär"),
    "mar1": MessageLookupByLibrary.simpleMessage("März"),
    "may": MessageLookupByLibrary.simpleMessage("Mai"),
    "may1": MessageLookupByLibrary.simpleMessage("Mai"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP config kopiert",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Ziel erstellt!"),
    "medium": MessageLookupByLibrary.simpleMessage("Mittel"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "bis wann du sparen willst",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Sparen bereit"),
    "morn": MessageLookupByLibrary.simpleMessage("Morgen"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Wähle die Option,\nmit der du\nuns kontaktierst",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Ansparen"),
    "nakbols": MessageLookupByLibrary.simpleMessage("Mehr gespart als nötig"),
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "nap": MessageLookupByLibrary.simpleMessage("Erinnerungen"),
    "napozad": MessageLookupByLibrary.simpleMessage("Aufgabenerinnerung"),
    "naz": MessageLookupByLibrary.simpleMessage("Zielnamen eingeben"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Das neue Passwort darf nicht mit dem alten übereinstimmen",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Keine Einzahlungen"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Noch kein Konto?\nTippe zum Erstellen",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Falsches Passwort"),
    "newchat": MessageLookupByLibrary.simpleMessage("Neuer Chat"),
    "newdial": MessageLookupByLibrary.simpleMessage("Neuer Dialog"),
    "ng": MessageLookupByLibrary.simpleMessage(
      "tippe auf die gewünschte Option",
    ),
    "nhv": MessageLookupByLibrary.simpleMessage("Tippen zum Auswählen"),
    "night": MessageLookupByLibrary.simpleMessage("Nacht"),
    "nml": MessageLookupByLibrary.simpleMessage("Kein Benutzername"),
    "nnm": MessageLookupByLibrary.simpleMessage("Kein Name"),
    "no": MessageLookupByLibrary.simpleMessage("Nein"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage(
      "Noch kein API-Schlüssel",
    ),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Leer lassen, wenn keine Priorität",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Diese Woche keine Aufgaben",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Keine offenen Aufgaben",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Nicht jetzt"),
    "nov": MessageLookupByLibrary.simpleMessage("Nov"),
    "nov1": MessageLookupByLibrary.simpleMessage("November"),
    "novprl": MessageLookupByLibrary.simpleMessage("Neues Passwort"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Passe die App an"),
    "ntreb": MessageLookupByLibrary.simpleMessage(
      "Das @-Symbol ist nicht nötig",
    ),
    "nvzad": MessageLookupByLibrary.simpleMessage("Neue Aufgabe"),
    "nz": MessageLookupByLibrary.simpleMessage("Keine Aufgaben"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Aufgabenname"),
    "ob": MessageLookupByLibrary.simpleMessage("Normales Ziel"),
    "obzorak": MessageLookupByLibrary.simpleMessage("Aktivitätsüberblick"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Alles löschen"),
    "oct": MessageLookupByLibrary.simpleMessage("Okt"),
    "oct1": MessageLookupByLibrary.simpleMessage("Oktober"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Design"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Endet am "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Alle deine Daten sind durch ws1.1-Ende-zu-Ende-Verschlüsselung geschützt.\n\nDie Verschlüsselung erfolgt lokal auf deinem Gerät, bevor etwas in die Cloud geht. Der wave-Server sieht nur eine zufällige Zeichenkette.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Bezahlen"),
    "ot": MessageLookupByLibrary.simpleMessage("Abbrechen"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Loslösen"),
    "otnt": MessageLookupByLibrary.simpleMessage("Abheben"),
    "pcht": MessageLookupByLibrary.simpleMessage("E-Mail"),
    "pdcb": MessageLookupByLibrary.simpleMessage("an dich"),
    "pdrbn": MessageLookupByLibrary.simpleMessage("Mehr Infos findest du hier"),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Identität bestätigen"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Exakte Erinnerungen — damit Benachrichtigungen genau zur eingestellten Zeit kommen.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Hintergrundaktivität — auf manchen Geräten funktionieren Erinnerungen sonst nicht.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Das System fragt gleich drei Berechtigungen an. Sie sind nötig, damit Aufgabenerinnerungen pünktlich und zuverlässig funktionieren.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Wir missbrauchen diese Berechtigungen nicht — sie dienen nur den Erinnerungen.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungen — damit du Erinnerungen erhältst.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Verstanden"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Achtung!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Lesen"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Ziele lesen"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Normale und Geldziele anzeigen",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Statistik lesen"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Deinen Fortschritt anzeigen",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Aufgaben lesen"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Aufgaben und Planer anzeigen",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Schreiben"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Ziele verwalten"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Ziele erstellen, bearbeiten, löschen und anheften",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage(
      "Aufgaben verwalten",
    ),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Aufgaben erstellen, bearbeiten, löschen und erledigen",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Persönlicher API-Schlüssel",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PINs stimmen nicht überein, versuche es erneut",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("Aktivitäts-\nspitzen"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 Jahr"),
    "planner": MessageLookupByLibrary.simpleMessage("Planer"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Datenschutz"),
    "pn": MessageLookupByLibrary.simpleMessage("Montag"),
    "pn1": MessageLookupByLibrary.simpleMessage("Ziele"),
    "pn2": MessageLookupByLibrary.simpleMessage("Mo"),
    "pod": MessageLookupByLibrary.simpleMessage("Teilen"),
    "polnn": MessageLookupByLibrary.simpleMessage("Benutzer nicht gefunden"),
    "pop": MessageLookupByLibrary.simpleMessage("Einzahlen"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Wenn du bestätigst, werden alle deine Daten gelöscht.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Wenn du bestätigst, meldest du dich von diesem Konto ab. Das Konto wird nicht gelöscht und keine Daten gehen verloren.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Notiere Benutzername und Passwort;\nverlierst du sie, hast du\nkeinen Zugriff mehr auf dein Konto.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Hast du Benutzername\nund Passwort notiert?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Verlierst du Benutzername, Passwort oder beides, kannst du dich nicht wieder anmelden und Daten nicht wiederherstellen. Notiere sie daher am besten. Mit dem Button bestätigst du, dass du für den Schutz und Zugriff auf deine Daten verantwortlich bist.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Über die App"),
    "prl": MessageLookupByLibrary.simpleMessage("Passwort"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Das Passwort muss mindestens 6 Zeichen lang sein",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Weiter"),
    "prochl": MessageLookupByLibrary.simpleMessage("Vergangene Tage"),
    "produc": MessageLookupByLibrary.simpleMessage("Produktivität"),
    "producday": MessageLookupByLibrary.simpleMessage("produktiver\nTag"),
    "producmonth": MessageLookupByLibrary.simpleMessage("produktiver\nMonat"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "pt": MessageLookupByLibrary.simpleMessage("Freitag"),
    "pt2": MessageLookupByLibrary.simpleMessage("Fr"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Profilbild"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Du hast eine geplante Aufgabe",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("wave-Erinnerung"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungen in den Systemeinstellungen erlauben",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Bearbeiten"),
    "reg": MessageLookupByLibrary.simpleMessage("Registrierung"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "API-Schlüssel neu erzeugen",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("PIN wiederholen"),
    "rus": MessageLookupByLibrary.simpleMessage("Russisch"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Textgröße"),
    "s": MessageLookupByLibrary.simpleMessage("System"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Ziel konnte nicht gespeichert werden. Bitte erneut versuchen.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("Samstag"),
    "sb2": MessageLookupByLibrary.simpleMessage("Sa"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Frist:"),
    "seg": MessageLookupByLibrary.simpleMessage("Heute"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Datum wählen"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Priorität wählen",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Zahlungsmethode wählen",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage(
      "Datum und Uhrzeit wählen",
    ),
    "sep": MessageLookupByLibrary.simpleMessage("Sep"),
    "sep1": MessageLookupByLibrary.simpleMessage("September"),
    "setPin": MessageLookupByLibrary.simpleMessage("PIN festlegen"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Ziel:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Mit Ai teilen"),
    "skip": MessageLookupByLibrary.simpleMessage("Überspringen"),
    "skop": MessageLookupByLibrary.simpleMessage(
      "In die Zwischenablage kopiert",
    ),
    "smen": MessageLookupByLibrary.simpleMessage("Ändern"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Sparziel"),
    "sox": MessageLookupByLibrary.simpleMessage("Speichern"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Fortschritt:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Zahlungsmethode"),
    "sr": MessageLookupByLibrary.simpleMessage("Mittwoch"),
    "sr2": MessageLookupByLibrary.simpleMessage("Mi"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Erinnerung"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Statistik"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " — Statistik mit Streak-Modus",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("App-Einstellungen"),
    "sub": MessageLookupByLibrary.simpleMessage("Abo"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Bereits angespart"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage(
      "wischen zum Hinzufügen",
    ),
    "tdy": MessageLookupByLibrary.simpleMessage("Heute um"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Aktuelles Passwort"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram-Kanal wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Fast geschafft"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("In deinem Tempo"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Hinter dem Plan"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Herunterbrechen"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Füge 3 kleine Aufgaben für diese Woche hinzu — so wird das Ziel greifbar.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage(
      "Frist abgelaufen",
    ),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Datum anpassen oder Tempo erhöhen. Ein kurzes realistisches Datum schlägt eine endlose Frist.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Frist bald"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Heute fällig"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Erste Einzahlung"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Starte heute mit einem kleinen Betrag — die Gewohnheit zählt mehr als die Höhe.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Ziel erledigt"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Gut gemacht. Festige die Gewohnheit: starte ein ähnliches Ziel im gleichen Tempo.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Rhythmus halten"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Tipp"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Nächster Schritt nötig",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Zeitraum-Tipp"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("Plan bis zum Datum"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Bisher ruhig"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Noch keine Aufgaben in diesem Zeitraum. Füge 2–3 im Planer hinzu — die Statistik lebt auf.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Regelmäßige Einzahlungen",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Streak-Modus"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Starker Zeitraum"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Ziel erreicht"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Zielbetrag erreicht. Feiere kurz und setz den nächsten Geldmeilenstein.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Zu viel offen"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Morgen um"),
    "tmv": MessageLookupByLibrary.simpleMessage("App-Design"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Morgen"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Zieltyp wählen"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Deaktivieren"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Zugangscode deaktivieren",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Möchtest du den Zugangscode wirklich deaktivieren? Das verringert die Sicherheit der App.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Zugangscode deaktivieren?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage(
      "Zugangscode aktivieren",
    ),
    "tx": MessageLookupByLibrary.simpleMessage("Text anzeigen"),
    "udalit": MessageLookupByLibrary.simpleMessage("Löschen"),
    "udlz": MessageLookupByLibrary.simpleMessage("Aufgabe löschen?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Schon ein Konto?\nTippe zum Anmelden",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage("Offene Aufgaben"),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Nutzungsbedingungen"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage(
      "Registrierung erfolgreich!",
    ),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Ein Benutzername ist ein eindeutiger, leicht merkbarer Name statt einer E-Mail-Adresse.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Benutzername"),
    "uvedozad": MessageLookupByLibrary.simpleMessage(
      "Aufgabenbenachrichtigungen",
    ),
    "uvedv": MessageLookupByLibrary.simpleMessage("Benachrichtigungen"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Datum wählen"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Tarif wählen:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Namen eingeben"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Benutzername eingeben"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Namen eingeben"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Gestern"),
    "vib": MessageLookupByLibrary.simpleMessage("Vibration"),
    "viti": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "voivsv": MessageLookupByLibrary.simpleMessage(
      "Melde dich in deinem Konto an",
    ),
    "vps": MessageLookupByLibrary.simpleMessage("Betrag eingeben"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Betrag eingeben und auf „\$“ tippen,\num die Währung zu wählen",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Uhrzeit: "),
    "vs": MessageLookupByLibrary.simpleMessage("Sonntag"),
    "vs2": MessageLookupByLibrary.simpleMessage("So"),
    "vt": MessageLookupByLibrary.simpleMessage("Dienstag"),
    "vt2": MessageLookupByLibrary.simpleMessage("Di"),
    "vti": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Betrag eingeben"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Anfrage eingeben"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Wert eingeben"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Uhrzeit wählen"),
    "vvpv": MessageLookupByLibrary.simpleMessage("im Feld unten eingeben"),
    "w": MessageLookupByLibrary.simpleMessage("Hell"),
    "w1": MessageLookupByLibrary.simpleMessage("Mehr Möglichkeiten"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Keine Limits. Statistik. wave Ai.\nAlles inklusive im w+-Abo.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Zu w+ wechseln"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Externes Ai mit wave verbinden",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage(
      "Möchtest du noch eines erstellen?",
    ),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Falsche PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Was ist das? Unser eigenes ws1.1-Verschlüsselungssystem schützt deine persönlichen Daten vor neugierigen Blicken.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Ja"),
    "yesido": MessageLookupByLibrary.simpleMessage("Ja, notiert"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Wie heißt du?"),
    "zad": MessageLookupByLibrary.simpleMessage("Aufgaben"),
    "zadach": MessageLookupByLibrary.simpleMessage("Aufgabe: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Stell eine Frage\nund wir antworten\nso schnell wie möglich",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Anheften"),
    "zakzad": MessageLookupByLibrary.simpleMessage("erledigte\nAufgaben"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Dieser Benutzername ist schon vergeben, wähle einen anderen!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Dein Emoji erscheint hier"),
    "zgd": MessageLookupByLibrary.simpleMessage("Pro Jahr"),
    "zmc": MessageLookupByLibrary.simpleMessage("Pro Monat"),
    "znd": MessageLookupByLibrary.simpleMessage("Pro Woche"),
    "zv": MessageLookupByLibrary.simpleMessage("Ton"),
  };
}
