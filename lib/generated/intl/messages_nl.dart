// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a nl locale. All the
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
  String get localeName => 'nl';

  static String m0(tip) => "Help me met deze tip: ${tip}";

  static String m1(name, country) =>
      "Nieuwe aanmelding: ${name}, ${country}. Was jij dat?";

  static String m2(name) => "Nieuwe aanmelding: ${name}. Was jij dat?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Je Plus-abonnement eindigt over ${days} dag', other: 'Je Plus-abonnement eindigt over ${days} dagen')}";

  static String m4(count) => "${count} maand";

  static String m5(price) => "${price} ⭐️/mnd";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Nog ${pct}% te gaan. Rond vandaag 1–2 taken af om het af te maken.";

  static String m8(avg, count) =>
      "Gem. storting ≈ ${avg}. Ongeveer ${count} keer zo nog nodig.";

  static String m9(days) =>
      "Nog ${days} dagen. Kleine dagelijkse stappen inhalen sneller dan grote pieken.";

  static String m10(left) =>
      "Nog ${left} te gaan. Werk de datum bij of verhoog je vaste stortingen.";

  static String m11(days, pct) =>
      "Nog ${days} dagen, voortgang ${pct}%. Kies één belangrijke taak voor vandaag.";

  static String m12(left) =>
      "Nog ${left} te gaan. Elke storting vandaag helpt nog.";

  static String m13(pct) =>
      "Voortgang ${pct}%. Eén kleine stap vandaag is beter dan een perfect plan.";

  static String m14(pct) =>
      "Taken zijn klaar, maar de voortgang is ${pct}%. Voeg een nieuwe stap toe om momentum te houden.";

  static String m15(current, total) => "Tip ${current} van ${total}";

  static String m16(pct, peak) =>
      "Productiviteit ${pct}%. Je bent meestal sterker in “${peak}” — plan belangrijk werk dan.";

  static String m17(days, perDay, pct) =>
      "Nog ${days} dagen. ≈ ${perDay}/dag (voortgang ${pct}%).";

  static String m18(pct) =>
      "Voortgang ${pct}%. Regelmaat wint van zeldzame grote stortingen.";

  static String m19(days) =>
      "Reeks van ${days} dagen. Breek hem niet: één kleine taak vandaag is genoeg.";

  static String m20(pct, peak, day) =>
      "Productiviteit ${pct}%. Piek: ${peak}, beste dag: ${day}. Houd dit ritme vast.";

  static String m21(done, total) =>
      "${done} van ${total} afgerond. Verkort de lijst of plan extras opnieuw — minder taken, hogere afrondingsratio.";

  static String m22(version) => "Versie ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Taak toegevoegd"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Doel toevoegen"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Lezen…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI-installatie gekopieerd",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Denken…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Actief"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Deze API is bedoeld voor Ai-clients van derden en externe services die verbinding kunnen maken met wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "API-sleutel genereren mislukt",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Houd je API-sleutel privé. Wie toegang heeft, kan mogelijk je wave-account gebruiken.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API-sleutel gereed"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Veilig opgeslagen op dit apparaat en gekopieerd naar je klembord.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API-machtigingen"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Kies wat je Ai-assistent met je WAVE-account mag doen.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Actief"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Uit"),
    "apr": MessageLookupByLibrary.simpleMessage("apr"),
    "apr1": MessageLookupByLibrary.simpleMessage("april"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("aug"),
    "aug1": MessageLookupByLibrary.simpleMessage("augustus"),
    "autoLock": MessageLookupByLibrary.simpleMessage(
      "Automatisch vergrendelen",
    ),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Na 5 uur"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage("Na 5 minuten"),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Direct"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Na 1 uur"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Na 1 minuut"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Automatisch verlengen"),
    "bez": MessageLookupByLibrary.simpleMessage(" - Onbeperkt taken en doelen"),
    "bezv": MessageLookupByLibrary.simpleMessage("Beveiliging"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Nee, sessie beëindigen"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Ga"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Verlengen"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Je Plus-abonnement is geëindigd",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Je Plus-abonnement eindigt vandaag",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Geen herinnering"),
    "canSkip": MessageLookupByLibrary.simpleMessage("je kunt overslaan"),
    "changePasscode": MessageLookupByLibrary.simpleMessage(
      "Toegangscode wijzigen",
    ),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions-installatie gekopieerd",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Hoe kan ik je helpen?"),
    "cht": MessageLookupByLibrary.simpleMessage("donderdag"),
    "cht2": MessageLookupByLibrary.simpleMessage("do"),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "Wat zit er in het abonnement:",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Hoeveel heb je al gespaard?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "CLI-installatie gekopieerd",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("Hoeveel wil je sparen?"),
    "copy": MessageLookupByLibrary.simpleMessage("Kopiëren"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Plak in een Ai-chat"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage(
      "Ai-installatie kopiëren",
    ),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Aangepaste GPT in de browser",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions-installatie kopiëren",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage(
      "CLI-installatie kopiëren",
    ),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "MCP-configuratie kopiëren",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Account aanmaken"),
    "d": MessageLookupByLibrary.simpleMessage("Donker"),
    "danzah": MessageLookupByLibrary.simpleMessage("Gegevens beschermd"),
    "dat": MessageLookupByLibrary.simpleMessage("Datum: "),
    "day": MessageLookupByLibrary.simpleMessage("dag"),
    "days": MessageLookupByLibrary.simpleMessage("dagen\nreeks"),
    "db": MessageLookupByLibrary.simpleMessage("Toevoegen"),
    "dd": MessageLookupByLibrary.simpleMessage(" Tot "),
    "dec": MessageLookupByLibrary.simpleMessage("dec"),
    "dec1": MessageLookupByLibrary.simpleMessage("december"),
    "delete": MessageLookupByLibrary.simpleMessage("Taak verwijderd"),
    "den": MessageLookupByLibrary.simpleMessage("Spaardoel"),
    "devActive": MessageLookupByLibrary.simpleMessage("Actieve sessies"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Inactieve sessies automatisch beëindigen na",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Land"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Eerste aanmelding"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Sessie beëindigen"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Deze sessie beëindigen? Je moet op dat apparaat opnieuw inloggen.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Alle andere sessies beëindigen",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Alle andere sessies beëindigen? Je moet op die apparaten opnieuw inloggen.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Laatste activiteit"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 maand"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 maanden"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 maanden"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Geen andere actieve sessies",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Uit"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Aan"),
    "devOnline": MessageLookupByLibrary.simpleMessage("online"),
    "devThis": MessageLookupByLibrary.simpleMessage("Dit apparaat"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Apparaten"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Sessies laden mislukt",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Onbekend"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 week"),
    "dkhk": MessageLookupByLibrary.simpleMessage("tot wanneer je wilt sparen"),
    "dlt": MessageLookupByLibrary.simpleMessage("Account verwijderen"),
    "dob": MessageLookupByLibrary.simpleMessage("Taak toevoegen"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Voeg de eerste taak\ntoe aan je doel",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Klaar"),
    "dup": MessageLookupByLibrary.simpleMessage("Dupliceren"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Dupliceren naar volgende dag",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Kies een emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Hallo,"),
    "eml": MessageLookupByLibrary.simpleMessage("Je gebruikersnaam"),
    "en": MessageLookupByLibrary.simpleMessage("Engels"),
    "enable": MessageLookupByLibrary.simpleMessage("Inschakelen"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Je kunt Touch ID of Face ID gebruiken in plaats van je toegangscode in te voeren.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Biometrie inschakelen?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Voer pincode in"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Er is een fout opgetreden. Probeer het later opnieuw",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("avond"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Ontdekken"),
    "feb": MessageLookupByLibrary.simpleMessage("feb"),
    "feb1": MessageLookupByLibrary.simpleMessage("februari"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage(
      "API-sleutel genereren",
    ),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Doelkaart op het startscherm niet gevonden.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "tot wanneer je het wilt bereiken",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Doel"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Doel klaar"),
    "goals": MessageLookupByLibrary.simpleMessage("Mijn doelen"),
    "hello": MessageLookupByLibrary.simpleMessage("Hallo!"),
    "high": MessageLookupByLibrary.simpleMessage("Hoog"),
    "history": MessageLookupByLibrary.simpleMessage("Geschiedenis"),
    "hlp": MessageLookupByLibrary.simpleMessage("Hulp"),
    "hr": MessageLookupByLibrary.simpleMessage("Je doelen verschijnen hier"),
    "ikn": MessageLookupByLibrary.simpleMessage("App-pictogram"),
    "importance": MessageLookupByLibrary.simpleMessage("Prioriteit"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Bij internetproblemen of een zeer groot aantal verzoeken\nkan het antwoord op je vraag\n5 tot 30 dagen of langer duren.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Chatgeschiedenis"),
    "istorp": MessageLookupByLibrary.simpleMessage("De geschiedenis is leeg"),
    "istr": MessageLookupByLibrary.simpleMessage("Aanvullingsgeschiedenis"),
    "izmen": MessageLookupByLibrary.simpleMessage("Bewerken"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Taak bewerken"),
    "izuch": MessageLookupByLibrary.simpleMessage("Meer over w+"),
    "jan": MessageLookupByLibrary.simpleMessage("jan"),
    "jan1": MessageLookupByLibrary.simpleMessage("januari"),
    "jir": MessageLookupByLibrary.simpleMessage("Vetgedrukte tekst"),
    "jul": MessageLookupByLibrary.simpleMessage("jul"),
    "jul1": MessageLookupByLibrary.simpleMessage("juli"),
    "jun": MessageLookupByLibrary.simpleMessage("jun"),
    "jun1": MessageLookupByLibrary.simpleMessage("juni"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "die naast de naam verschijnt",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Toegangscode"),
    "lngv": MessageLookupByLibrary.simpleMessage("Taal"),
    "low": MessageLookupByLibrary.simpleMessage("Laag"),
    "mar": MessageLookupByLibrary.simpleMessage("mrt"),
    "mar1": MessageLookupByLibrary.simpleMessage("maart"),
    "may": MessageLookupByLibrary.simpleMessage("mei"),
    "may1": MessageLookupByLibrary.simpleMessage("mei"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP-configuratie gekopieerd",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Doel aangemaakt!"),
    "medium": MessageLookupByLibrary.simpleMessage("Gemiddeld"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "tot wanneer je wilt sparen",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Spaargeld klaar"),
    "morn": MessageLookupByLibrary.simpleMessage("ochtend"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Kies hoe je\ncontact met ons\nwilt opnemen",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Sparen"),
    "nakbols": MessageLookupByLibrary.simpleMessage("Meer gespaard dan nodig"),
    "name": MessageLookupByLibrary.simpleMessage("Naam"),
    "nap": MessageLookupByLibrary.simpleMessage("Herinneringen"),
    "napozad": MessageLookupByLibrary.simpleMessage("Taakherinnering"),
    "naz": MessageLookupByLibrary.simpleMessage("Voer de naam van je doel in"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Het nieuwe wachtwoord mag niet hetzelfde zijn als het oude",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Geen stortingen"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Nog geen account?\nTik om er een aan te maken",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Onjuist wachtwoord"),
    "newchat": MessageLookupByLibrary.simpleMessage("Nieuwe chat"),
    "newdial": MessageLookupByLibrary.simpleMessage("Nieuw gesprek"),
    "ng": MessageLookupByLibrary.simpleMessage("tik op de gewenste optie"),
    "nhv": MessageLookupByLibrary.simpleMessage("Tik om te kiezen"),
    "night": MessageLookupByLibrary.simpleMessage("nacht"),
    "nml": MessageLookupByLibrary.simpleMessage("Geen gebruikersnaam"),
    "nnm": MessageLookupByLibrary.simpleMessage("Geen naam"),
    "no": MessageLookupByLibrary.simpleMessage("Nee"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("Nog geen API-sleutel"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Laat leeg als er geen prioriteit is",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("Geen taken deze week"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Geen onafgeronde taken",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Niet nu"),
    "nov": MessageLookupByLibrary.simpleMessage("nov"),
    "nov1": MessageLookupByLibrary.simpleMessage("november"),
    "novprl": MessageLookupByLibrary.simpleMessage("Nieuw wachtwoord"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Pas de app aan"),
    "ntreb": MessageLookupByLibrary.simpleMessage(
      "Het @-symbool is niet nodig",
    ),
    "nvzad": MessageLookupByLibrary.simpleMessage("Nieuwe taak"),
    "nz": MessageLookupByLibrary.simpleMessage("Geen taken"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Taaknaam"),
    "ob": MessageLookupByLibrary.simpleMessage("Gewoon doel"),
    "obzorak": MessageLookupByLibrary.simpleMessage("activiteitsoverzicht"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Alles wissen"),
    "oct": MessageLookupByLibrary.simpleMessage("okt"),
    "oct1": MessageLookupByLibrary.simpleMessage("oktober"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Vormgeving"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Einddatum - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Al je gegevens zijn beschermd met ws1.1 end-to-end-versleuteling.\n\nVersleuteling gebeurt lokaal op je apparaat voordat gegevens naar de cloud gaan. De wave-server ziet alleen een willekeurige reeks tekens.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Betalen"),
    "ot": MessageLookupByLibrary.simpleMessage("Annuleren"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Losmaken"),
    "otnt": MessageLookupByLibrary.simpleMessage("Opnemen"),
    "pcht": MessageLookupByLibrary.simpleMessage("E-mail"),
    "pdcb": MessageLookupByLibrary.simpleMessage("voor jezelf"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Klik hier voor meer informatie",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Identiteit verifiëren"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Exacte herinneringen — zodat meldingen precies op het ingestelde moment aankomen.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Achtergrondactiviteit — op sommige apparaten werken herinneringen hiermee niet zonder deze machtiging.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Het systeem gaat je om drie machtigingen vragen. Die zijn nodig zodat taakherinneringen op tijd aankomen en goed werken.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "We gebruiken deze machtigingen niet voor iets anders — alleen zodat herinneringen goed werken.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Meldingen — zodat je herinneringen ontvangt.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Begrepen"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Let op!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Lezen"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Doelen lezen"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Gewone en spaardoelen bekijken",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Statistieken lezen"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Je voortgang bekijken",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Taken lezen"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Taken en planner bekijken",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Schrijven"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Doelen beheren"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Doelen maken, bewerken, verwijderen en vastzetten",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Taken beheren"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Taken maken, bewerken, verwijderen en voltooien",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Persoonlijke API-sleutel",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "Pincodes komen niet overeen, probeer opnieuw",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("pieken\nvan activiteit"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 jaar"),
    "planner": MessageLookupByLibrary.simpleMessage("Planner"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Privacybeleid"),
    "pn": MessageLookupByLibrary.simpleMessage("maandag"),
    "pn1": MessageLookupByLibrary.simpleMessage("Doelen"),
    "pn2": MessageLookupByLibrary.simpleMessage("ma"),
    "pod": MessageLookupByLibrary.simpleMessage("Delen"),
    "polnn": MessageLookupByLibrary.simpleMessage("Gebruiker niet gevonden"),
    "pop": MessageLookupByLibrary.simpleMessage("Toevoegen"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Als je dit bevestigt, worden al je gegevens verwijderd.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Als je dit bevestigt, log je uit van dit account. Het account wordt niet verwijderd en er gaan geen gegevens verloren.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Noteer je gebruikersnaam en wachtwoord;\nals je deze gegevens verliest,\nkun je geen toegang meer krijgen tot je account.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Heb je je\ngebruikersnaam en wachtwoord genoteerd?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Als je je gebruikersnaam, wachtwoord of beide verliest, kun je niet meer inloggen of je gegevens herstellen. We raden aan je wachtwoord en gebruikersnaam op te schrijven. Door op de knop te tikken bevestig je dat je de verantwoordelijkheid aanvaardt om je gegevens te beschermen en er altijd toegang toe te houden.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Over de app"),
    "prl": MessageLookupByLibrary.simpleMessage("Wachtwoord"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Wachtwoord moet minstens 6 tekens lang zijn",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Doorgaan"),
    "prochl": MessageLookupByLibrary.simpleMessage("Afgelopen dagen"),
    "produc": MessageLookupByLibrary.simpleMessage("productiviteit"),
    "producday": MessageLookupByLibrary.simpleMessage("productieve\ndag"),
    "producmonth": MessageLookupByLibrary.simpleMessage("productieve\nmaand"),
    "profile": MessageLookupByLibrary.simpleMessage("Profiel"),
    "pt": MessageLookupByLibrary.simpleMessage("vrijdag"),
    "pt2": MessageLookupByLibrary.simpleMessage("vr"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Profielfoto"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Je hebt een geplande taak",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("wave-herinnering"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Sta meldingen toe in de systeeminstellingen",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Bewerken"),
    "reg": MessageLookupByLibrary.simpleMessage("Registratie"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "API-sleutel opnieuw genereren",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Pincode herhalen"),
    "rus": MessageLookupByLibrary.simpleMessage("Russisch"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Tekstgrootte"),
    "s": MessageLookupByLibrary.simpleMessage("Systeem"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Doel opslaan mislukt. Probeer het opnieuw.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("zaterdag"),
    "sb2": MessageLookupByLibrary.simpleMessage("za"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Deadline:"),
    "seg": MessageLookupByLibrary.simpleMessage("Vandaag"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Datum kiezen"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Prioriteit kiezen",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Betaalmethode kiezen",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Datum en tijd kiezen"),
    "sep": MessageLookupByLibrary.simpleMessage("sep"),
    "sep1": MessageLookupByLibrary.simpleMessage("september"),
    "setPin": MessageLookupByLibrary.simpleMessage("Pincode instellen"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Doel:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Delen met Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Overslaan"),
    "skop": MessageLookupByLibrary.simpleMessage("Gekopieerd naar klembord"),
    "smen": MessageLookupByLibrary.simpleMessage("Wijzigen"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Doel om te sparen"),
    "sox": MessageLookupByLibrary.simpleMessage("Opslaan"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Voortgang:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Betaalmethode"),
    "sr": MessageLookupByLibrary.simpleMessage("woensdag"),
    "sr2": MessageLookupByLibrary.simpleMessage("wo"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Herinnering"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Statistieken"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Statistieken met Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("App-instellingen"),
    "sub": MessageLookupByLibrary.simpleMessage("Abonnement"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Al gespaard"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("veeg om toe te voegen"),
    "tdy": MessageLookupByLibrary.simpleMessage("Vandaag om"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Huidig wachtwoord"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram-kanaal wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Bijna klaar"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("In je eigen tempo"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Achter op schema"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Opsplitsen"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Voeg 3 kleine taken toe voor deze week — dan wordt het doel concreet.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage(
      "Deadline verstreken",
    ),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Werk de datum bij of versnel. Een korte realistische deadline is beter dan eindeloos uitstellen.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Deadline nadert"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Vandaag verschuldigd"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Eerste storting"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Begin vandaag met een klein bedrag — de gewoonte telt meer dan de grootte.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Doel behaald"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Goed gedaan. Veranker de gewoonte: start een vergelijkbaar doel in hetzelfde tempo.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage(
      "Houd het ritme vast",
    ),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Tip"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Volgende stap nodig",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Periodesuggestie"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("Plan tot nu"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Nog rustig"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Nog geen taken in deze periode. Voeg 2–3 toe in de planner om statistieken op gang te brengen.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Regelmatige stortingen",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Reeks-modus"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Sterke periode"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage(
      "Doelbedrag bereikt",
    ),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Je hebt het doel bereikt. Vier het en zet de volgende spaarmijlpaal.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Te veel open"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Morgen om"),
    "tmv": MessageLookupByLibrary.simpleMessage("App-thema"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Morgen"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Kies een doeltype"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Uitschakelen"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Toegangscode uitschakelen",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Weet je zeker dat je de toegangscode wilt uitschakelen? Dit verlaagt de beveiliging van de app.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Toegangscode uitschakelen?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage(
      "Toegangscode inschakelen",
    ),
    "tx": MessageLookupByLibrary.simpleMessage("Tekst tonen"),
    "udalit": MessageLookupByLibrary.simpleMessage("Verwijderen"),
    "udlz": MessageLookupByLibrary.simpleMessage("Taak verwijderen?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Heb je al een account?\nTik om in te loggen",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Onafgeronde taken",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Servicevoorwaarden"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("Registratie geslaagd!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Een gebruikersnaam is een unieke, makkelijk te onthouden naam in plaats van een e-mailadres.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Gebruikersnaam"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Taakmeldingen"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Meldingen"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Kies de datum"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Kies een abonnement:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Voer naam in"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Voer je gebruikersnaam in"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Voer naam in"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Gisteren"),
    "vib": MessageLookupByLibrary.simpleMessage("Trilling"),
    "viti": MessageLookupByLibrary.simpleMessage("Uitloggen"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Log in op je account"),
    "vps": MessageLookupByLibrary.simpleMessage("voer het bedrag in"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Voer het bedrag in en tik op \'\$\'\nom de valuta te kiezen",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Tijd: "),
    "vs": MessageLookupByLibrary.simpleMessage("zondag"),
    "vs2": MessageLookupByLibrary.simpleMessage("zo"),
    "vt": MessageLookupByLibrary.simpleMessage("dinsdag"),
    "vt2": MessageLookupByLibrary.simpleMessage("di"),
    "vti": MessageLookupByLibrary.simpleMessage("Inloggen"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Voer het bedrag in"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Voer een vraag in"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Voer een waarde in"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Kies een tijd"),
    "vvpv": MessageLookupByLibrary.simpleMessage("typ in het veld hieronder"),
    "w": MessageLookupByLibrary.simpleMessage("Licht"),
    "w1": MessageLookupByLibrary.simpleMessage("Meer mogelijkheden"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Geen limieten. Statistieken. wave AI.\nEn dit alles zit in het w+-abonnement.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Overstappen naar w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Externe Ai verbinden met wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Wil je nog een maken?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Onjuiste pincode"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Wat is dit? Dit is ons eigen ws1.1-versleutelingssysteem dat je persoonlijke gegevens beschermt tegen nieuwsgierigen.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Ja"),
    "yesido": MessageLookupByLibrary.simpleMessage("Ja, ik heb het genoteerd"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Wat is je naam?"),
    "zad": MessageLookupByLibrary.simpleMessage("Taken"),
    "zadach": MessageLookupByLibrary.simpleMessage("Taak: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Stel een vraag\nen we antwoorden\nzo snel mogelijk",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Vastzetten"),
    "zakzad": MessageLookupByLibrary.simpleMessage("afgeronde\ntaken"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Deze gebruikersnaam is al in gebruik, kies een andere!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Je emoji komt hier"),
    "zgd": MessageLookupByLibrary.simpleMessage("Per jaar"),
    "zmc": MessageLookupByLibrary.simpleMessage("Per maand"),
    "znd": MessageLookupByLibrary.simpleMessage("Per week"),
    "zv": MessageLookupByLibrary.simpleMessage("Geluid"),
  };
}
