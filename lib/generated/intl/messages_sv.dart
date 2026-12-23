// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a sv locale. All the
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
  String get localeName => 'sv';

  static String m0(tip) => "Hjälp mig med detta tips: ${tip}";

  static String m1(name, country) =>
      "Ny inloggning: ${name}, ${country}. Var det du?";

  static String m2(name) => "Ny inloggning: ${name}. Var det du?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Din Plus-prenumeration slutar om ${days} dag', other: 'Din Plus-prenumeration slutar om ${days} dagar')}";

  static String m4(count) => "${count} månad";

  static String m5(price) => "${price} ⭐️/mån";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "${pct}% kvar. Avsluta 1–2 uppgifter idag för att runda av.";

  static String m8(avg, count) =>
      "Snittinsättning ≈ ${avg}. Cirka ${count} till sådana.";

  static String m9(days) =>
      "${days} dagar kvar. Små dagliga steg hinner ikapp snabbare än stora topputtag.";

  static String m10(left) =>
      "${left} kvar. Uppdatera datumet eller höj regelbundna insättningar.";

  static String m11(days, pct) =>
      "${days} dagar kvar, framsteg ${pct}%. Välj en viktig uppgift för idag.";

  static String m12(left) =>
      "${left} kvar. Vilken insättning som helst idag hjälper.";

  static String m13(pct) =>
      "Framsteg ${pct}%. Ett litet steg idag slår en perfekt plan.";

  static String m14(pct) =>
      "Uppgifterna är klara men framstegen är ${pct}%. Lägg till ett nytt steg för att hålla tempot.";

  static String m15(current, total) => "Tips ${current} av ${total}";

  static String m16(pct, peak) =>
      "Produktivitet ${pct}%. Du är oftast starkare på “${peak}” — planera viktigt arbete då.";

  static String m17(days, perDay, pct) =>
      "${days} dagar kvar. ≈ ${perDay}/dag (framsteg ${pct}%).";

  static String m18(pct) =>
      "Framsteg ${pct}%. Regelbundenhet slår sällsynta stora insättningar.";

  static String m19(days) =>
      "${days} dagars svit. Bryt den inte: en liten uppgift idag räcker.";

  static String m20(pct, peak, day) =>
      "Produktivitet ${pct}%. Topp: ${peak}, bästa dag: ${day}. Behåll den här rytmen.";

  static String m21(done, total) =>
      "Avslutade ${done} av ${total}. Korta listan eller omplanera extra — färre uppgifter, högre slutförandegrad.";

  static String m22(version) => "Version ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Uppgift tillagd"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Lägg till mål"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Läser…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI-installation kopierad",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Tänker…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Detta API är avsett för Ai-klienter från tredje part och externa tjänster som kan ansluta till wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Kunde inte generera API-nyckel",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Håll din API-nyckel privat. Den som har åtkomst kan komma åt ditt wave-konto.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API-nyckel klar"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Sparad säkert på denna enhet och kopierad till urklipp.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API-behörigheter"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Välj vad din Ai-assistent får göra med ditt WAVE-konto.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Av"),
    "apr": MessageLookupByLibrary.simpleMessage("apr"),
    "apr1": MessageLookupByLibrary.simpleMessage("april"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("aug"),
    "aug1": MessageLookupByLibrary.simpleMessage("augusti"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Autolås"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Efter 5 timmar"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Efter 5 minuter",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Omedelbart"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Efter 1 timme"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Efter 1 minut"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Automatisk förnyelse"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " - Obegränsade uppgifter och mål",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Säkerhet"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Nej, avsluta session"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Öppna"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Förnya"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Din Plus-prenumeration har avslutats",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Din Plus-prenumeration slutar idag",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Ingen påminnelse"),
    "canSkip": MessageLookupByLibrary.simpleMessage("du kan hoppa över"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Byt låskod"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions-installation kopierad",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Hur kan jag hjälpa dig?"),
    "cht": MessageLookupByLibrary.simpleMessage("torsdag"),
    "cht2": MessageLookupByLibrary.simpleMessage("tor"),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "Detta ingår i prenumerationen:",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Hur mycket har du redan sparat?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "CLI-installation kopierad",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("Hur mycket vill du spara?"),
    "copy": MessageLookupByLibrary.simpleMessage("Kopiera"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage(
      "Klistra in i en Ai-chatt",
    ),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage(
      "Kopiera Ai-installation",
    ),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Anpassad GPT i webbläsaren",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Kopiera ChatGPT Actions-installation",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage(
      "Kopiera CLI-installation",
    ),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "Kopiera MCP-konfiguration",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Skapa konto"),
    "d": MessageLookupByLibrary.simpleMessage("Mörkt"),
    "danzah": MessageLookupByLibrary.simpleMessage("Data skyddad"),
    "dat": MessageLookupByLibrary.simpleMessage("Datum: "),
    "day": MessageLookupByLibrary.simpleMessage("dag"),
    "days": MessageLookupByLibrary.simpleMessage("dagars\nsvit"),
    "db": MessageLookupByLibrary.simpleMessage("Lägg till"),
    "dd": MessageLookupByLibrary.simpleMessage(" Till "),
    "dec": MessageLookupByLibrary.simpleMessage("dec"),
    "dec1": MessageLookupByLibrary.simpleMessage("december"),
    "delete": MessageLookupByLibrary.simpleMessage("Uppgift borttagen"),
    "den": MessageLookupByLibrary.simpleMessage("Sparmål"),
    "devActive": MessageLookupByLibrary.simpleMessage("Aktiva sessioner"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Avsluta inaktiva sessioner automatiskt efter",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Land"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Första inloggning"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Avsluta session"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Avsluta denna session? Du måste logga in igen på den enheten.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Avsluta alla andra sessioner",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Avsluta alla andra sessioner? Du måste logga in igen på de enheterna.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Senaste aktivitet"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 månad"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 månader"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 månader"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Inga andra aktiva sessioner",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Av"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("På"),
    "devOnline": MessageLookupByLibrary.simpleMessage("online"),
    "devThis": MessageLookupByLibrary.simpleMessage("Denna enhet"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Enheter"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Kunde inte läsa in sessioner",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Okänt"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 vecka"),
    "dkhk": MessageLookupByLibrary.simpleMessage("till när du vill spara"),
    "dlt": MessageLookupByLibrary.simpleMessage("Radera konto"),
    "dob": MessageLookupByLibrary.simpleMessage("Lägg till uppgift"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Lägg till första uppgiften\nför ditt mål",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Klar"),
    "dup": MessageLookupByLibrary.simpleMessage("Duplicera"),
    "duptond": MessageLookupByLibrary.simpleMessage("Duplicera till nästa dag"),
    "em": MessageLookupByLibrary.simpleMessage("Välj en emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Hej,"),
    "eml": MessageLookupByLibrary.simpleMessage("Ditt användarnamn"),
    "en": MessageLookupByLibrary.simpleMessage("Engelska"),
    "enable": MessageLookupByLibrary.simpleMessage("Aktivera"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Du kan använda Touch ID eller Face ID i stället för att ange låskod.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Aktivera biometri?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Ange PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Ett fel uppstod. Försök igen senare",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("kväll"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Utforska"),
    "feb": MessageLookupByLibrary.simpleMessage("feb"),
    "feb1": MessageLookupByLibrary.simpleMessage("februari"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage(
      "Generera API-nyckel",
    ),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Kunde inte hitta målkortet på startskärmen.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "till när du vill nå det",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Mål"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Mål klart"),
    "goals": MessageLookupByLibrary.simpleMessage("Mina mål"),
    "hello": MessageLookupByLibrary.simpleMessage("Hej!"),
    "high": MessageLookupByLibrary.simpleMessage("Hög"),
    "history": MessageLookupByLibrary.simpleMessage("Historik"),
    "hlp": MessageLookupByLibrary.simpleMessage("Hjälp"),
    "hr": MessageLookupByLibrary.simpleMessage("Dina mål visas här"),
    "ikn": MessageLookupByLibrary.simpleMessage("Appikon"),
    "importance": MessageLookupByLibrary.simpleMessage("Prioritet"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Vid internetproblem eller ett mycket stort antal förfrågningar\nkan svar på din fråga ta\nfrån 5 till 30 dagar eller mer.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Chatthistorik"),
    "istorp": MessageLookupByLibrary.simpleMessage("Historiken är tom"),
    "istr": MessageLookupByLibrary.simpleMessage("Historik för påfyllning"),
    "izmen": MessageLookupByLibrary.simpleMessage("Redigera"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Redigera uppgift"),
    "izuch": MessageLookupByLibrary.simpleMessage("Läs mer om w+"),
    "jan": MessageLookupByLibrary.simpleMessage("jan"),
    "jan1": MessageLookupByLibrary.simpleMessage("januari"),
    "jir": MessageLookupByLibrary.simpleMessage("Fet text"),
    "jul": MessageLookupByLibrary.simpleMessage("jul"),
    "jul1": MessageLookupByLibrary.simpleMessage("juli"),
    "jun": MessageLookupByLibrary.simpleMessage("jun"),
    "jun1": MessageLookupByLibrary.simpleMessage("juni"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("som visas bredvid namnet"),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Låskod"),
    "lngv": MessageLookupByLibrary.simpleMessage("Språk"),
    "low": MessageLookupByLibrary.simpleMessage("Låg"),
    "mar": MessageLookupByLibrary.simpleMessage("mar"),
    "mar1": MessageLookupByLibrary.simpleMessage("mars"),
    "may": MessageLookupByLibrary.simpleMessage("maj"),
    "may1": MessageLookupByLibrary.simpleMessage("maj"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP-konfiguration kopierad",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Mål skapat!"),
    "medium": MessageLookupByLibrary.simpleMessage("Medel"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "till när du vill spara",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Sparkonto klart"),
    "morn": MessageLookupByLibrary.simpleMessage("morgon"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Välj hur du\nvill kontakta oss",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Spara"),
    "nakbols": MessageLookupByLibrary.simpleMessage("Sparat mer än nödvändigt"),
    "name": MessageLookupByLibrary.simpleMessage("Namn"),
    "nap": MessageLookupByLibrary.simpleMessage("Påminnelser"),
    "napozad": MessageLookupByLibrary.simpleMessage("Uppgiftspåminnelse"),
    "naz": MessageLookupByLibrary.simpleMessage("Ange målets namn"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Det nya lösenordet får inte vara samma som det gamla",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Inga insättningar"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Har du inget konto?\nTryck för att skapa ett",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Fel lösenord"),
    "newchat": MessageLookupByLibrary.simpleMessage("Ny chatt"),
    "newdial": MessageLookupByLibrary.simpleMessage("Ny dialog"),
    "ng": MessageLookupByLibrary.simpleMessage("tryck på önskat alternativ"),
    "nhv": MessageLookupByLibrary.simpleMessage("Tryck för att välja"),
    "night": MessageLookupByLibrary.simpleMessage("natt"),
    "nml": MessageLookupByLibrary.simpleMessage("Inget användarnamn"),
    "nnm": MessageLookupByLibrary.simpleMessage("Inget namn"),
    "no": MessageLookupByLibrary.simpleMessage("Nej"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage(
      "Ingen API-nyckel ännu",
    ),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Lämna tomt om det inte finns prioritet",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Inga uppgifter denna vecka",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Inga oavslutade uppgifter",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Inte nu"),
    "nov": MessageLookupByLibrary.simpleMessage("nov"),
    "nov1": MessageLookupByLibrary.simpleMessage("november"),
    "novprl": MessageLookupByLibrary.simpleMessage("Nytt lösenord"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Anpassa appen"),
    "ntreb": MessageLookupByLibrary.simpleMessage("Symbolen @ krävs inte"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Ny uppgift"),
    "nz": MessageLookupByLibrary.simpleMessage("Inga uppgifter"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Uppgiftsnamn"),
    "ob": MessageLookupByLibrary.simpleMessage("Vanligt mål"),
    "obzorak": MessageLookupByLibrary.simpleMessage("aktivitetsöversikt"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Rensa allt"),
    "oct": MessageLookupByLibrary.simpleMessage("okt"),
    "oct1": MessageLookupByLibrary.simpleMessage("oktober"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Utseende"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Slutdatum - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "All din data skyddas med ws1.1 end-to-end-kryptering.\n\nKryptering sker lokalt på enheten innan data skickas till molnet. wave-servern ser bara en slumpmässig teckensträng.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Betala"),
    "ot": MessageLookupByLibrary.simpleMessage("Avbryt"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Lossa"),
    "otnt": MessageLookupByLibrary.simpleMessage("Ta ut"),
    "pcht": MessageLookupByLibrary.simpleMessage("E-post"),
    "pdcb": MessageLookupByLibrary.simpleMessage("för dig"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Klicka här för mer information",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Verifiera identitet"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Exakta påminnelser — så att aviseringar kommer precis när du ställt in dem.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Bakgrundsaktivitet — på vissa enheter fungerar inte påminnelser utan detta.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Systemet kommer att be om tre behörigheter. De behövs så att uppgiftspåminnelser kommer i tid och fungerar korrekt.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Vi använder inte dessa behörigheter till något annat — bara så att påminnelser ska fungera.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Aviseringar — så att du kan få påminnelser.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Okej"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Observera!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Läsa"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Läsa mål"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Visa vanliga och sparmål",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Läsa statistik"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Visa dina framsteg",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Läsa uppgifter"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Visa uppgifter och planerare",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Skriva"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Hantera mål"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Skapa, redigera, ta bort och fästa mål",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Hantera uppgifter"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Skapa, redigera, ta bort och slutföra uppgifter",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Personlig API-nyckel",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN-koderna matchar inte, försök igen",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("toppar\ni aktivitet"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 år"),
    "planner": MessageLookupByLibrary.simpleMessage("Planerare"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Integritetspolicy"),
    "pn": MessageLookupByLibrary.simpleMessage("måndag"),
    "pn1": MessageLookupByLibrary.simpleMessage("Mål"),
    "pn2": MessageLookupByLibrary.simpleMessage("mån"),
    "pod": MessageLookupByLibrary.simpleMessage("Dela"),
    "polnn": MessageLookupByLibrary.simpleMessage("Användaren hittades inte"),
    "pop": MessageLookupByLibrary.simpleMessage("Lägg till"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Om du bekräftar detta raderas all din data.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Om du bekräftar detta loggas du ut från kontot. Kontot raderas inte och ingen data försvinner.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Skriv ner ditt användarnamn och lösenord;\nom du tappar den informationen kan du\ninte komma åt ditt konto.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Har du skrivit ner\nditt användarnamn och lösenord?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Om du tappar användarnamn, lösenord eller båda kan du inte logga in igen eller återställa data. Vi rekommenderar att du skriver ner inloggningsuppgifterna. Genom att trycka på knappen bekräftar du att du tar ansvar för att skydda din data och alltid kunna komma åt den.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Om appen"),
    "prl": MessageLookupByLibrary.simpleMessage("Lösenord"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Lösenordet måste vara minst 6 tecken",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Fortsätt"),
    "prochl": MessageLookupByLibrary.simpleMessage("Tidigare dagar"),
    "produc": MessageLookupByLibrary.simpleMessage("produktivitet"),
    "producday": MessageLookupByLibrary.simpleMessage("produktiv\ndag"),
    "producmonth": MessageLookupByLibrary.simpleMessage("produktiv\nmånad"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "pt": MessageLookupByLibrary.simpleMessage("fredag"),
    "pt2": MessageLookupByLibrary.simpleMessage("fre"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Profilbild"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Du har en schemalagd uppgift",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("wave-påminnelse"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Tillåt aviseringar i systeminställningarna",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Redigera"),
    "reg": MessageLookupByLibrary.simpleMessage("Registrering"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Generera API-nyckel på nytt",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Upprepa PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Ryska"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Textstorlek"),
    "s": MessageLookupByLibrary.simpleMessage("System"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Kunde inte spara målet. Försök igen.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("lördag"),
    "sb2": MessageLookupByLibrary.simpleMessage("lör"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Deadline:"),
    "seg": MessageLookupByLibrary.simpleMessage("Idag"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Välj datum"),
    "selectImportance": MessageLookupByLibrary.simpleMessage("Välj prioritet"),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Välj betalningsmetod",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Välj datum och tid"),
    "sep": MessageLookupByLibrary.simpleMessage("sep"),
    "sep1": MessageLookupByLibrary.simpleMessage("september"),
    "setPin": MessageLookupByLibrary.simpleMessage("Ange PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Mål:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Dela med Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Hoppa över"),
    "skop": MessageLookupByLibrary.simpleMessage("Kopierat till urklipp"),
    "smen": MessageLookupByLibrary.simpleMessage("Byt"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Mål att spara"),
    "sox": MessageLookupByLibrary.simpleMessage("Spara"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Framsteg:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Betalningsmetod"),
    "sr": MessageLookupByLibrary.simpleMessage("onsdag"),
    "sr2": MessageLookupByLibrary.simpleMessage("ons"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Påminnelse"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Statistik"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Statistik med Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Appinställningar"),
    "sub": MessageLookupByLibrary.simpleMessage("Prenumeration"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Redan sparat"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage(
      "svep för att lägga till",
    ),
    "tdy": MessageLookupByLibrary.simpleMessage("Idag kl."),
    "tekprl": MessageLookupByLibrary.simpleMessage("Nuvarande lösenord"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram-kanal wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Nästan klart"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("I din takt"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Efter i planen"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Dela upp"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Lägg till 3 små uppgifter denna vecka — då blir målet konkret.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage(
      "Deadline har passerat",
    ),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Uppdatera datumet eller öka takten. En kort realistisk deadline slår en oändlig.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Deadline snart"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Förfaller idag"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage(
      "Första insättningen",
    ),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Börja med ett litet belopp idag — vanan betyder mer än storleken.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Mål uppnått"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Bra jobbat. Förankra vanan: starta ett liknande mål i samma takt.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Håll rytmen"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Tips"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Behöver nästa steg",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Periodtips"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("Plan till datum"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Lugnt hittills"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Inga uppgifter denna period ännu. Lägg till 2–3 i planeraren för att väcka statistik.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Stadiga insättningar",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Svits-läge"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Stark period"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Målbelopp nått"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Du nådde målet. Fira och sätt nästa sparmilstolpe.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("För mycket öppet"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Imorgon kl."),
    "tmv": MessageLookupByLibrary.simpleMessage("Apptema"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Imorgon"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Välj måltyp"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Stäng av"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Inaktivera låskod",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Vill du verkligen inaktivera låskoden? Det sänker appens säkerhet.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Inaktivera låskod?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Aktivera låskod"),
    "tx": MessageLookupByLibrary.simpleMessage("Visa text"),
    "udalit": MessageLookupByLibrary.simpleMessage("Ta bort"),
    "udlz": MessageLookupByLibrary.simpleMessage("Ta bort uppgift?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Har du redan ett konto?\nTryck för att logga in",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Oavslutade uppgifter",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Användarvillkor"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage(
      "Registreringen lyckades!",
    ),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Ett användarnamn är ett unikt, lättanvänt namn i stället för en e-postadress.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Användarnamn"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Uppgiftsaviseringar"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Aviseringar"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Välj datum"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Välj abonnemang:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Ange namn"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Ange ditt användarnamn"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Ange namn"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Igår"),
    "vib": MessageLookupByLibrary.simpleMessage("Vibration"),
    "viti": MessageLookupByLibrary.simpleMessage("Logga ut"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Logga in på ditt konto"),
    "vps": MessageLookupByLibrary.simpleMessage("ange beloppet"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Ange beloppet och tryck på \'\$\'\nför att välja valuta",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Tid: "),
    "vs": MessageLookupByLibrary.simpleMessage("söndag"),
    "vs2": MessageLookupByLibrary.simpleMessage("sön"),
    "vt": MessageLookupByLibrary.simpleMessage("tisdag"),
    "vt2": MessageLookupByLibrary.simpleMessage("tis"),
    "vti": MessageLookupByLibrary.simpleMessage("Logga in"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Ange beloppet"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Ange fråga"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Ange ett värde"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Välj tid"),
    "vvpv": MessageLookupByLibrary.simpleMessage("skriv i fältet nedan"),
    "w": MessageLookupByLibrary.simpleMessage("Ljust"),
    "w1": MessageLookupByLibrary.simpleMessage("Fler möjligheter"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Inga gränser. Statistik. wave AI.\nOch allt detta ingår i w+-prenumerationen.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Byt till w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Anslut extern Ai till wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Vill du skapa ett till?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Fel PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Vad är detta? Det är vårt eget ws1.1-krypteringssystem som skyddar dina personuppgifter från nyfikna.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Ja"),
    "yesido": MessageLookupByLibrary.simpleMessage(
      "Ja, jag har skrivit ner dem",
    ),
    "yrnm": MessageLookupByLibrary.simpleMessage("Vad heter du?"),
    "zad": MessageLookupByLibrary.simpleMessage("Uppgifter"),
    "zadach": MessageLookupByLibrary.simpleMessage("Uppgift: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Ställ en fråga\nså svarar vi\nså snart som möjligt",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Fäst"),
    "zakzad": MessageLookupByLibrary.simpleMessage("avslutade\nuppgifter"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Det här användarnamnet är upptaget, välj ett annat!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Din emoji visas här"),
    "zgd": MessageLookupByLibrary.simpleMessage("Per år"),
    "zmc": MessageLookupByLibrary.simpleMessage("Per månad"),
    "znd": MessageLookupByLibrary.simpleMessage("Per vecka"),
    "zv": MessageLookupByLibrary.simpleMessage("Ljud"),
  };
}
