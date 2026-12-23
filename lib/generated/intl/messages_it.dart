// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a it locale. All the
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
  String get localeName => 'it';

  static String m0(tip) => "Aiutami con questo suggerimento: ${tip}";

  static String m1(name, country) =>
      "Nuovo accesso: ${name}, ${country}. Sei stato tu?";

  static String m2(name) => "Nuovo accesso: ${name}. Sei stato tu?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Il tuo abbonamento Plus scade tra ${days} giorno', other: 'Il tuo abbonamento Plus scade tra ${days} giorni')}";

  static String m4(count) => "${count} mese";

  static String m5(price) => "${price} ⭐️/mese";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Manca il ${pct}%. Completa 1–2 attività oggi per chiuderlo.";

  static String m8(avg, count) =>
      "Deposito medio ≈ ${avg}. Circa altri ${count} così.";

  static String m9(days) =>
      "${days} giorni rimasti. Piccoli passi quotidiani recuperano più in fretta delle grandi spinte.";

  static String m10(left) =>
      "Mancano ${left}. Aggiorna la data o aumenta i depositi regolari.";

  static String m11(days, pct) =>
      "${days} giorni rimasti, progresso ${pct}%. Scegli un’attività chiave per oggi.";

  static String m12(left) =>
      "Mancano ${left}. Qualsiasi deposito oggi ti fa avanzare.";

  static String m13(pct) =>
      "Progresso ${pct}%. Un piccolo passo oggi batte un piano perfetto.";

  static String m14(pct) =>
      "Le attività sono fatte ma il progresso è al ${pct}%. Aggiungi un nuovo passo per mantenere lo slancio.";

  static String m15(current, total) => "Suggerimento ${current} di ${total}";

  static String m16(pct, peak) =>
      "Produttività ${pct}%. Di solito sei più forte in “${peak}” — programma lì le cose importanti.";

  static String m17(days, perDay, pct) =>
      "${days} giorni rimasti. ≈ ${perDay}/giorno (progresso ${pct}%).";

  static String m18(pct) =>
      "Progresso ${pct}%. La costanza batte i depositi grandi e rari.";

  static String m19(days) =>
      "Serie di ${days} giorni. Non interromperla: basta una piccola attività oggi.";

  static String m20(pct, peak, day) =>
      "Produttività ${pct}%. Picco: ${peak}, giorno migliore: ${day}. Mantieni questo ritmo.";

  static String m21(done, total) =>
      "Chiuse ${done} su ${total}. Riduci l’elenco o riprogramma gli extras — meno attività, tasso di completamento più alto.";

  static String m22(version) => "Versione ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Attività aggiunta"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Aggiungi obiettivo"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Lettura…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup WAVE AI copiato",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Sto pensando…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Attivo"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Questa API è destinata a client Ai di terze parti e servizi esterni che possono connettersi a wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Generazione della chiave API non riuscita",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Mantieni privata la tua chiave API. Chiunque vi abbia accesso può accedere al tuo account wave.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("Chiave API pronta"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Salvata in modo sicuro su questo dispositivo e copiata negli appunti.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Autorizzazioni API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Scegli cosa può fare il tuo assistente Ai con il tuo account WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Attivo"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Disattivo"),
    "apr": MessageLookupByLibrary.simpleMessage("apr"),
    "apr1": MessageLookupByLibrary.simpleMessage("aprile"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("ago"),
    "aug1": MessageLookupByLibrary.simpleMessage("agosto"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Blocco automatico"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Dopo 5 ore"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Dopo 5 minuti",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Subito"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Dopo 1 ora"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Dopo 1 minuto"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Rinnovo automatico"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " - Attività e obiettivi illimitati",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Sicurezza"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("No, termina sessione"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Vai"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Rinnova"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Il tuo abbonamento Plus è terminato",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Il tuo abbonamento Plus scade oggi",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Nessun promemoria"),
    "canSkip": MessageLookupByLibrary.simpleMessage("puoi saltare"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Cambia codice"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup ChatGPT Actions copiato",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Come posso aiutarti?"),
    "cht": MessageLookupByLibrary.simpleMessage("giovedì"),
    "cht2": MessageLookupByLibrary.simpleMessage("gio"),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "Cosa include l’abbonamento:",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Quanto hai già accumulato?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("Setup CLI copiato"),
    "clol": MessageLookupByLibrary.simpleMessage("Quanto vuoi risparmiare?"),
    "copy": MessageLookupByLibrary.simpleMessage("Copia"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage(
      "Incolla in una chat Ai",
    ),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Copia setup Ai"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT nel browser",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Copia setup ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Copia setup CLI"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("Copia config MCP"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Crea account"),
    "d": MessageLookupByLibrary.simpleMessage("Scuro"),
    "danzah": MessageLookupByLibrary.simpleMessage("Dati protetti"),
    "dat": MessageLookupByLibrary.simpleMessage("Data: "),
    "day": MessageLookupByLibrary.simpleMessage("giorno"),
    "days": MessageLookupByLibrary.simpleMessage("giorni\ndi serie"),
    "db": MessageLookupByLibrary.simpleMessage("Aggiungi"),
    "dd": MessageLookupByLibrary.simpleMessage(" Fino al "),
    "dec": MessageLookupByLibrary.simpleMessage("dic"),
    "dec1": MessageLookupByLibrary.simpleMessage("dicembre"),
    "delete": MessageLookupByLibrary.simpleMessage("Attività eliminata"),
    "den": MessageLookupByLibrary.simpleMessage("Obiettivo di denaro"),
    "devActive": MessageLookupByLibrary.simpleMessage("Sessioni attive"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Termina automaticamente le sessioni inattive dopo",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Paese"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Primo accesso"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Termina sessione"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Terminare questa sessione? Dovrai accedere di nuovo su quel dispositivo.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Termina tutte le altre sessioni",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Terminare tutte le altre sessioni? Dovrai accedere di nuovo su quei dispositivi.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Ultima attività"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 mese"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 mesi"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 mesi"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Nessuna altra sessione attiva",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Disattivo"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Attivo"),
    "devOnline": MessageLookupByLibrary.simpleMessage("online"),
    "devThis": MessageLookupByLibrary.simpleMessage("Questo dispositivo"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Dispositivi"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare le sessioni",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Sconosciuto"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 settimana"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "fino a quando vuoi risparmiare",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("Elimina account"),
    "dob": MessageLookupByLibrary.simpleMessage("Aggiungi attività"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Aggiungi la prima attività\nper il tuo obiettivo",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Fatto"),
    "dup": MessageLookupByLibrary.simpleMessage("Duplica"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Duplica al giorno successivo",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Seleziona un emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Ciao,"),
    "eml": MessageLookupByLibrary.simpleMessage("Il tuo nome utente"),
    "en": MessageLookupByLibrary.simpleMessage("Inglese"),
    "enable": MessageLookupByLibrary.simpleMessage("Attiva"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Puoi usare Touch ID o Face ID al posto del codice.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Attivare la biometria?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Inserisci PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Si è verificato un errore. Riprova più tardi",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("sera"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Esplora"),
    "feb": MessageLookupByLibrary.simpleMessage("feb"),
    "feb1": MessageLookupByLibrary.simpleMessage("febbraio"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Genera chiave API"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Impossibile trovare la scheda dell’obiettivo nella schermata iniziale.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "fino a quando vuoi raggiungerlo",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Obiettivo"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Obiettivo pronto"),
    "goals": MessageLookupByLibrary.simpleMessage("I miei obiettivi"),
    "hello": MessageLookupByLibrary.simpleMessage("Ciao!"),
    "high": MessageLookupByLibrary.simpleMessage("Alta"),
    "history": MessageLookupByLibrary.simpleMessage("Cronologia"),
    "hlp": MessageLookupByLibrary.simpleMessage("Aiuto"),
    "hr": MessageLookupByLibrary.simpleMessage(
      "I tuoi obiettivi appariranno qui",
    ),
    "ikn": MessageLookupByLibrary.simpleMessage("Icona dell’app"),
    "importance": MessageLookupByLibrary.simpleMessage("Priorità"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "In caso di problemi di internet o di richieste,\no con un numero molto elevato di richieste,\nla risposta alla tua domanda\npuò richiedere da 5 a 30 giorni o più.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Cronologia chat"),
    "istorp": MessageLookupByLibrary.simpleMessage("La cronologia è vuota"),
    "istr": MessageLookupByLibrary.simpleMessage("Cronologia versamenti"),
    "izmen": MessageLookupByLibrary.simpleMessage("Modifica"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Modifica attività"),
    "izuch": MessageLookupByLibrary.simpleMessage("Scopri di più su w+"),
    "jan": MessageLookupByLibrary.simpleMessage("gen"),
    "jan1": MessageLookupByLibrary.simpleMessage("gennaio"),
    "jir": MessageLookupByLibrary.simpleMessage("Testo in grassetto"),
    "jul": MessageLookupByLibrary.simpleMessage("lug"),
    "jul1": MessageLookupByLibrary.simpleMessage("luglio"),
    "jun": MessageLookupByLibrary.simpleMessage("giu"),
    "jun1": MessageLookupByLibrary.simpleMessage("giugno"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "che apparirà accanto al nome",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Codice di accesso"),
    "lngv": MessageLookupByLibrary.simpleMessage("Lingua"),
    "low": MessageLookupByLibrary.simpleMessage("Bassa"),
    "mar": MessageLookupByLibrary.simpleMessage("mar"),
    "mar1": MessageLookupByLibrary.simpleMessage("marzo"),
    "may": MessageLookupByLibrary.simpleMessage("mag"),
    "may1": MessageLookupByLibrary.simpleMessage("maggio"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "Config MCP WAVE copiata",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Obiettivo creato!"),
    "medium": MessageLookupByLibrary.simpleMessage("Media"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "fino a quando vuoi risparmiare",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Risparmio pronto"),
    "morn": MessageLookupByLibrary.simpleMessage("mattina"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Scegli l’opzione\ncon cui\nci contatterai",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Accumula"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Hai risparmiato più del necessario",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Nome"),
    "nap": MessageLookupByLibrary.simpleMessage("Promemoria"),
    "napozad": MessageLookupByLibrary.simpleMessage("Promemoria attività"),
    "naz": MessageLookupByLibrary.simpleMessage(
      "Inserisci il nome dell’obiettivo",
    ),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "La nuova password non deve coincidere con la vecchia",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Nessun versamento"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Non hai un account?\nTocca per crearne uno",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Password errata"),
    "newchat": MessageLookupByLibrary.simpleMessage("Nuova chat"),
    "newdial": MessageLookupByLibrary.simpleMessage("Nuovo dialogo"),
    "ng": MessageLookupByLibrary.simpleMessage("tocca l’opzione desiderata"),
    "nhv": MessageLookupByLibrary.simpleMessage("Tocca per selezionare"),
    "night": MessageLookupByLibrary.simpleMessage("notte"),
    "nml": MessageLookupByLibrary.simpleMessage("Nessun nome utente"),
    "nnm": MessageLookupByLibrary.simpleMessage("Nessun nome"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage(
      "Ancora nessuna chiave API",
    ),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Lascia vuoto se non c’è priorità",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Nessuna attività questa settimana",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Nessuna attività incompleta",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Non ora"),
    "nov": MessageLookupByLibrary.simpleMessage("nov"),
    "nov1": MessageLookupByLibrary.simpleMessage("novembre"),
    "novprl": MessageLookupByLibrary.simpleMessage("Nuova password"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Personalizza l’app"),
    "ntreb": MessageLookupByLibrary.simpleMessage(
      "Il simbolo @ non è obbligatorio",
    ),
    "nvzad": MessageLookupByLibrary.simpleMessage("Nuova attività"),
    "nz": MessageLookupByLibrary.simpleMessage("Nessuna attività"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Nome attività"),
    "ob": MessageLookupByLibrary.simpleMessage("Obiettivo normale"),
    "obzorak": MessageLookupByLibrary.simpleMessage("panoramica attività"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Cancella tutto"),
    "oct": MessageLookupByLibrary.simpleMessage("ott"),
    "oct1": MessageLookupByLibrary.simpleMessage("ottobre"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Aspetto"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Data di fine - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Tutti i tuoi dati sono protetti dalla crittografia end-to-end ws1.1.\n\nLa crittografia avviene in locale sul tuo dispositivo prima della trasmissione al cloud. Il server wave vede solo una stringa casuale di caratteri.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Paga"),
    "ot": MessageLookupByLibrary.simpleMessage("Annulla"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Sblocca"),
    "otnt": MessageLookupByLibrary.simpleMessage("Preleva"),
    "pcht": MessageLookupByLibrary.simpleMessage("Email"),
    "pdcb": MessageLookupByLibrary.simpleMessage("per te"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Per maggiori informazioni tocca qui",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Verifica identità"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Autorizzazione promemoria esatti — affinché le notifiche arrivino esattamente quando le imposti.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Autorizzazione attività in background — su alcuni dispositivi, senza di essa i promemoria potrebbero non funzionare.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Il sistema ti chiederà tre autorizzazioni. Servono affinché i promemoria delle attività arrivino in tempo e funzionino correttamente.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Non usiamo queste autorizzazioni per nulla di male — servono solo al corretto funzionamento dei promemoria.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Autorizzazione notifiche — per ricevere i promemoria.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Ho capito"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Attenzione!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Lettura"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Leggi obiettivi"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Visualizza obiettivi normali e di denaro",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Leggi statistiche"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Visualizza i tuoi progressi",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Leggi attività"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Visualizza le tue attività e il planner",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Scrittura"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage(
      "Gestisci obiettivi",
    ),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Crea, modifica, elimina e fissa obiettivi",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Gestisci attività"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Crea, modifica, elimina e completa attività",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Chiave API personale",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "I PIN non coincidono, riprova",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("picchi\ndi attività"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 anno"),
    "planner": MessageLookupByLibrary.simpleMessage("Agenda"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Informativa sulla privacy"),
    "pn": MessageLookupByLibrary.simpleMessage("lunedì"),
    "pn1": MessageLookupByLibrary.simpleMessage("Obiettivi"),
    "pn2": MessageLookupByLibrary.simpleMessage("lun"),
    "pod": MessageLookupByLibrary.simpleMessage("Condividi"),
    "polnn": MessageLookupByLibrary.simpleMessage("Utente non trovato"),
    "pop": MessageLookupByLibrary.simpleMessage("Aggiungi"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Se confermi questa azione, tutti i tuoi dati verranno eliminati.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Se confermi questa azione, uscirai da questo account. L’account non verrà eliminato e nessun dato andrà perso.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Annota il tuo nome utente e la password; \nse perdi queste informazioni, non \npotrai accedere al tuo account.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Hai annotato il tuo \nnome utente e la password?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Se perdi il nome utente, la password o entrambi, non potrai più accedere né recuperare i tuoi dati; ti consigliamo quindi di annotarli per non perdere l’accesso. Tocando il pulsante, confermi di assumerti la responsabilità di proteggere i tuoi dati e di potervi accedere in qualsiasi momento.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Informazioni sull’app"),
    "prl": MessageLookupByLibrary.simpleMessage("Password"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "La password deve avere almeno 6 caratteri",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Continua"),
    "prochl": MessageLookupByLibrary.simpleMessage("Giorni passati"),
    "produc": MessageLookupByLibrary.simpleMessage("produttività"),
    "producday": MessageLookupByLibrary.simpleMessage("giorno\nproduttivo"),
    "producmonth": MessageLookupByLibrary.simpleMessage("mese\nproduttivo"),
    "profile": MessageLookupByLibrary.simpleMessage("Profilo"),
    "pt": MessageLookupByLibrary.simpleMessage("venerdì"),
    "pt2": MessageLookupByLibrary.simpleMessage("ven"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Foto profilo"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Hai un’attività programmata",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("promemoria wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Consenti le notifiche nelle impostazioni di sistema",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Modifica"),
    "reg": MessageLookupByLibrary.simpleMessage("Registrazione"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Rigenera chiave API",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Ripeti PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Russo"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Dimensione del testo"),
    "s": MessageLookupByLibrary.simpleMessage("Sistema"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Impossibile salvare l’obiettivo. Riprova.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("sabato"),
    "sb2": MessageLookupByLibrary.simpleMessage("sab"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Scadenza:"),
    "seg": MessageLookupByLibrary.simpleMessage("Oggi"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Seleziona data"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Seleziona la priorità",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Seleziona metodo di pagamento",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Seleziona data e ora"),
    "sep": MessageLookupByLibrary.simpleMessage("set"),
    "sep1": MessageLookupByLibrary.simpleMessage("settembre"),
    "setPin": MessageLookupByLibrary.simpleMessage("Imposta PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Obiettivo:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Condividi con Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Salta"),
    "skop": MessageLookupByLibrary.simpleMessage("Copiato negli appunti"),
    "smen": MessageLookupByLibrary.simpleMessage("Cambia"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Obiettivo da accumulare"),
    "sox": MessageLookupByLibrary.simpleMessage("Salva"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Progresso:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Metodo di pagamento"),
    "sr": MessageLookupByLibrary.simpleMessage("mercoledì"),
    "sr2": MessageLookupByLibrary.simpleMessage("mer"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Promemoria"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Statistiche"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Statistiche con Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Impostazioni app"),
    "sub": MessageLookupByLibrary.simpleMessage("Abbonamento"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Già accumulato"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("scorri per aggiungere"),
    "tdy": MessageLookupByLibrary.simpleMessage("Oggi alle"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Password attuale"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Canale Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Quasi fatto"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("Al tuo ritmo"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Dietro al ritmo"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Scomponilo"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Aggiungi 3 piccole attività per questa settimana — l’obiettivo diventa tangibile.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage(
      "Scadenza superata",
    ),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Aggiorna la data o accelera. Una scadenza breve e realistica batte una interminabile.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Scadenza vicina"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Scade oggi"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Primo deposito"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Inizia oggi con un piccolo importo — l’abitudine conta più dell’importo.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Obiettivo completato"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Ottimo lavoro. Consolida l’abitudine: inizia un obiettivo simile allo stesso ritmo.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Mantieni il ritmo"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Suggerimento"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Serve il passo successivo",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage(
      "Suggerimento del periodo",
    ),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage(
      "Piano fino alla data",
    ),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Tranquillo finora"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Ancora nessuna attività in questo periodo. Aggiungine 2–3 nel planner per attivare le statistiche.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Depositi costanti",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Modalità serie"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Periodo forte"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage(
      "Obiettivo raggiunto",
    ),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Hai raggiunto l’obiettivo. Festeggia e imposta il prossimo traguardo di denaro.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Troppo aperto"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Domani alle"),
    "tmv": MessageLookupByLibrary.simpleMessage("Tema dell’app"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Domani"),
    "tpcl": MessageLookupByLibrary.simpleMessage(
      "Seleziona un tipo di obiettivo",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("Disattiva"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("Disattiva codice"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Sei sicuro di voler disattivare il codice? Questo ridurrà la sicurezza dell’app.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Disattivare il codice?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Attiva codice"),
    "tx": MessageLookupByLibrary.simpleMessage("Mostra testo"),
    "udalit": MessageLookupByLibrary.simpleMessage("Elimina"),
    "udlz": MessageLookupByLibrary.simpleMessage("Eliminare l’attività?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Hai già un account?\nTocca per accedere",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Attività incomplete",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Termini di servizio"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage(
      "Registrazione riuscita!",
    ),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Un nome utente è un nome univoco e facile da ricordare, usato al posto di un indirizzo email.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Nome utente"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Notifiche attività"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Notifiche"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Seleziona la data"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Seleziona un piano:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Inserisci il nome"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Inserisci il nome utente"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Inserisci il nome"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Ieri"),
    "vib": MessageLookupByLibrary.simpleMessage("Vibrazione"),
    "viti": MessageLookupByLibrary.simpleMessage("Esci"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Accedi al tuo account"),
    "vps": MessageLookupByLibrary.simpleMessage("inserisci l’importo"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Inserisci l’importo e tocca «\$»\nper selezionare la valuta",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Ora: "),
    "vs": MessageLookupByLibrary.simpleMessage("domenica"),
    "vs2": MessageLookupByLibrary.simpleMessage("dom"),
    "vt": MessageLookupByLibrary.simpleMessage("martedì"),
    "vt2": MessageLookupByLibrary.simpleMessage("mar"),
    "vti": MessageLookupByLibrary.simpleMessage("Accedi"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Inserisci l’importo"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Inserisci la query"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Inserisci un valore"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Seleziona un orario"),
    "vvpv": MessageLookupByLibrary.simpleMessage("inserisci nel campo sotto"),
    "w": MessageLookupByLibrary.simpleMessage("Chiaro"),
    "w1": MessageLookupByLibrary.simpleMessage("Più possibilità"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Nessun limite. Statistiche. wave AI.\nE tutto questo è incluso nell’abbonamento w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Passa a w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Collega un’Ai esterna a wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Vuoi crearne un altro?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PIN errato"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Cos’è? È il nostro sistema di crittografia proprietario ws1.1, che protegge i tuoi dati personali da occhi indiscreti.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Sì"),
    "yesido": MessageLookupByLibrary.simpleMessage("Sì, l’ho annotato"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Come ti chiami?"),
    "zad": MessageLookupByLibrary.simpleMessage("Attività"),
    "zadach": MessageLookupByLibrary.simpleMessage("Attività: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Fai una domanda\ne risponderemo\nil prima possibile",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Fissa"),
    "zakzad": MessageLookupByLibrary.simpleMessage("attività\nchiuse"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Questo nome utente è già in uso, scegline un altro!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Il tuo emoji va qui"),
    "zgd": MessageLookupByLibrary.simpleMessage("All’anno"),
    "zmc": MessageLookupByLibrary.simpleMessage("Al mese"),
    "znd": MessageLookupByLibrary.simpleMessage("A settimana"),
    "zv": MessageLookupByLibrary.simpleMessage("Suono"),
  };
}
