// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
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
  String get localeName => 'fr';

  static String m0(tip) => "Aide-moi avec ce conseil : ${tip}";

  static String m1(name, country) =>
      "Nouvelle connexion : ${name}, ${country}. Était-ce vous ?";

  static String m2(name) => "Nouvelle connexion : ${name}. Était-ce vous ?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Votre abonnement Plus se termine dans ${days} jour', other: 'Votre abonnement Plus se termine dans ${days} jours')}";

  static String m4(count) => "${count} mois";

  static String m5(price) => "${price} ⭐️/mois";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Il reste ${pct} %. Terminez 1–2 tâches aujourd’hui pour conclure.";

  static String m8(avg, count) =>
      "Versement moyen ≈ ${avg}. Environ ${count} de plus comme ça.";

  static String m9(days) =>
      "Il reste ${days} jours. De petits pas quotidiens rattrapent mieux que de gros efforts rares.";

  static String m10(left) =>
      "Il reste ${left}. Mettez à jour la date ou augmentez les versements réguliers.";

  static String m11(days, pct) =>
      "Il reste ${days} jours, progression ${pct} %. Choisissez une tâche clé pour aujourd’hui.";

  static String m12(left) =>
      "Il reste ${left}. Tout versement aujourd’hui fait avancer.";

  static String m13(pct) =>
      "Progression ${pct} %. Un petit pas aujourd’hui vaut mieux qu’un plan parfait.";

  static String m14(pct) =>
      "Tâches faites mais progression à ${pct} %. Ajoutez une étape pour garder l’élan.";

  static String m15(current, total) => "Conseil ${current} sur ${total}";

  static String m16(pct, peak) =>
      "Productivité ${pct} %. Vous êtes souvent plus fort le « ${peak} » — planifiez l’important à ce moment.";

  static String m17(days, perDay, pct) =>
      "Il reste ${days} jours. ≈ ${perDay}/jour (progression ${pct} %).";

  static String m18(pct) =>
      "Progression ${pct} %. La régularité bat les gros versements rares.";

  static String m19(days) =>
      "Série de ${days} jours. Ne la cassez pas : une petite tâche aujourd’hui suffit.";

  static String m20(pct, peak, day) =>
      "Productivité ${pct} %. Pic : ${peak}, meilleur jour : ${day}. Gardez ce rythme.";

  static String m21(done, total) =>
      "Terminé ${done} sur ${total}. Réduisez la liste ou reportez l’excédent — moins de tâches, meilleur taux de complétion.";

  static String m22(version) => "Version ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Tâche ajoutée"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Ajouter un objectif"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Lecture…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Configuration WAVE AI copiée",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Réflexion…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Actif"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Cette API est destinée aux clients Ai tiers et aux services externes pouvant se connecter à wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Échec de la génération de la clé API",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Gardez votre clé API privée. Quiconque y a accès peut accéder à votre compte wave.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("Clé API prête"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Enregistrée en sécurité sur cet appareil et copiée dans le presse-papiers.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Autorisations API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Choisissez ce que votre assistant Ai peut faire avec votre compte WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Actif"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Désactivé"),
    "apr": MessageLookupByLibrary.simpleMessage("avr."),
    "apr1": MessageLookupByLibrary.simpleMessage("avril"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("août"),
    "aug1": MessageLookupByLibrary.simpleMessage("août"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Verrouillage auto"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Après 5 heures"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Après 5 minutes",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Immédiatement"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Après 1 heure"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Après 1 minute"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Renouvellement auto"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " — Tâches et objectifs illimités",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Sécurité"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Non, terminer la session"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Ouvrir"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Renouveler"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Votre abonnement Plus est terminé",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Votre abonnement Plus se termine aujourd’hui",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Pas de rappel"),
    "canSkip": MessageLookupByLibrary.simpleMessage("vous pouvez passer"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Modifier le code"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Configuration ChatGPT Actions copiée",
    ),
    "chem": MessageLookupByLibrary.simpleMessage(
      "Comment puis-je vous aider ?",
    ),
    "cht": MessageLookupByLibrary.simpleMessage("jeudi"),
    "cht2": MessageLookupByLibrary.simpleMessage("jeu."),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "Inclus dans l’abonnement :",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Combien avez-vous déjà mis de côté ?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Configuration CLI copiée",
    ),
    "clol": MessageLookupByLibrary.simpleMessage(
      "Combien voulez-vous épargner ?",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Copier"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage(
      "Coller dans un chat Ai",
    ),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Copier le setup Ai"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT dans le navigateur",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Copier le setup ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Copier le setup CLI"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "Copier la config MCP",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Créer un compte"),
    "d": MessageLookupByLibrary.simpleMessage("Sombre"),
    "danzah": MessageLookupByLibrary.simpleMessage("Données protégées"),
    "dat": MessageLookupByLibrary.simpleMessage("Date : "),
    "day": MessageLookupByLibrary.simpleMessage("jour"),
    "days": MessageLookupByLibrary.simpleMessage("jours\nd’affilée"),
    "db": MessageLookupByLibrary.simpleMessage("Ajouter"),
    "dd": MessageLookupByLibrary.simpleMessage(" Jusqu’au "),
    "dec": MessageLookupByLibrary.simpleMessage("déc."),
    "dec1": MessageLookupByLibrary.simpleMessage("décembre"),
    "delete": MessageLookupByLibrary.simpleMessage("Tâche supprimée"),
    "den": MessageLookupByLibrary.simpleMessage("Objectif financier"),
    "devActive": MessageLookupByLibrary.simpleMessage("Sessions actives"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Terminer automatiquement les sessions inactives après",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Pays"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Première connexion"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Terminer la session"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Terminer cette session ? Il faudra se reconnecter sur cet appareil.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Terminer toutes les autres sessions",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Terminer toutes les autres sessions ? Il faudra se reconnecter sur ces appareils.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Dernière activité"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 mois"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 mois"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 mois"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Aucune autre session active",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Désactivées"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Activées"),
    "devOnline": MessageLookupByLibrary.simpleMessage("en ligne"),
    "devThis": MessageLookupByLibrary.simpleMessage("Cet appareil"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Appareils"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Impossible de charger les sessions",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Inconnu"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 semaine"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "jusqu’à quand vous voulez épargner",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("Supprimer le compte"),
    "dob": MessageLookupByLibrary.simpleMessage("Ajouter une tâche"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Ajoutez la première tâche\npour votre objectif",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Terminé"),
    "dup": MessageLookupByLibrary.simpleMessage("Dupliquer"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Dupliquer au jour suivant",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Choisir un emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Bonjour,"),
    "eml": MessageLookupByLibrary.simpleMessage("Votre nom d’utilisateur"),
    "en": MessageLookupByLibrary.simpleMessage("Anglais"),
    "enable": MessageLookupByLibrary.simpleMessage("Activer"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez utiliser Touch ID ou Face ID au lieu du code.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Activer la biométrie ?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Saisir le PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Une erreur s’est produite. Réessayez plus tard",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("soir"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Explorer"),
    "feb": MessageLookupByLibrary.simpleMessage("févr."),
    "feb1": MessageLookupByLibrary.simpleMessage("février"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage(
      "Générer une clé API",
    ),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Impossible de trouver la carte objectif sur l’écran d’accueil.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "jusqu’à quand vous voulez l’atteindre",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Objectif"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Objectif prêt"),
    "goals": MessageLookupByLibrary.simpleMessage("Mes objectifs"),
    "hello": MessageLookupByLibrary.simpleMessage("Bonjour !"),
    "high": MessageLookupByLibrary.simpleMessage("Élevée"),
    "history": MessageLookupByLibrary.simpleMessage("Historique"),
    "hlp": MessageLookupByLibrary.simpleMessage("Aide"),
    "hr": MessageLookupByLibrary.simpleMessage(
      "Vos objectifs apparaîtront ici",
    ),
    "ikn": MessageLookupByLibrary.simpleMessage("Icône de l’app"),
    "importance": MessageLookupByLibrary.simpleMessage("Priorité"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "En cas de problèmes Internet ou de volume très élevé de demandes,\nla réponse peut prendre\nde 5 à 30 jours ou plus.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Historique des chats"),
    "istorp": MessageLookupByLibrary.simpleMessage("L’historique est vide"),
    "istr": MessageLookupByLibrary.simpleMessage("Historique des versements"),
    "izmen": MessageLookupByLibrary.simpleMessage("Modifier"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Modifier la tâche"),
    "izuch": MessageLookupByLibrary.simpleMessage("En savoir plus sur w+"),
    "jan": MessageLookupByLibrary.simpleMessage("janv."),
    "jan1": MessageLookupByLibrary.simpleMessage("janvier"),
    "jir": MessageLookupByLibrary.simpleMessage("Texte en gras"),
    "jul": MessageLookupByLibrary.simpleMessage("juil."),
    "jul1": MessageLookupByLibrary.simpleMessage("juillet"),
    "jun": MessageLookupByLibrary.simpleMessage("juin"),
    "jun1": MessageLookupByLibrary.simpleMessage("juin"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "qui apparaîtra à côté du nom",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Code d’accès"),
    "lngv": MessageLookupByLibrary.simpleMessage("Langue"),
    "low": MessageLookupByLibrary.simpleMessage("Faible"),
    "mar": MessageLookupByLibrary.simpleMessage("mars"),
    "mar1": MessageLookupByLibrary.simpleMessage("mars"),
    "may": MessageLookupByLibrary.simpleMessage("mai"),
    "may1": MessageLookupByLibrary.simpleMessage("mai"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "Configuration WAVE MCP copiée",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Objectif créé !"),
    "medium": MessageLookupByLibrary.simpleMessage("Moyenne"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "jusqu’à quand vous voulez épargner",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Épargne prête"),
    "morn": MessageLookupByLibrary.simpleMessage("matin"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Choisissez le moyen\npar lequel vous\nnous contacterez",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Épargner"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Épargné plus que nécessaire",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Nom"),
    "nap": MessageLookupByLibrary.simpleMessage("Rappels"),
    "napozad": MessageLookupByLibrary.simpleMessage("Rappel de tâche"),
    "naz": MessageLookupByLibrary.simpleMessage(
      "Saisissez le nom de l’objectif",
    ),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Le nouveau mot de passe ne doit pas être identique à l’ancien",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Aucun versement"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Pas de compte ?\nAppuyez pour en créer un",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Mot de passe incorrect"),
    "newchat": MessageLookupByLibrary.simpleMessage("Nouveau chat"),
    "newdial": MessageLookupByLibrary.simpleMessage("Nouveau dialogue"),
    "ng": MessageLookupByLibrary.simpleMessage(
      "appuyez sur l’option souhaitée",
    ),
    "nhv": MessageLookupByLibrary.simpleMessage("Appuyer pour choisir"),
    "night": MessageLookupByLibrary.simpleMessage("nuit"),
    "nml": MessageLookupByLibrary.simpleMessage("Pas de nom d’utilisateur"),
    "nnm": MessageLookupByLibrary.simpleMessage("Pas de nom"),
    "no": MessageLookupByLibrary.simpleMessage("Non"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage(
      "Pas encore de clé API",
    ),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Laisser vide s’il n’y a pas de priorité",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Aucune tâche cette semaine",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Aucune tâche non terminée",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Pas maintenant"),
    "nov": MessageLookupByLibrary.simpleMessage("nov."),
    "nov1": MessageLookupByLibrary.simpleMessage("novembre"),
    "novprl": MessageLookupByLibrary.simpleMessage("Nouveau mot de passe"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Personnalisez l’app"),
    "ntreb": MessageLookupByLibrary.simpleMessage(
      "Le symbole @ n’est pas requis",
    ),
    "nvzad": MessageLookupByLibrary.simpleMessage("Nouvelle tâche"),
    "nz": MessageLookupByLibrary.simpleMessage("Aucune tâche"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Nom de la tâche"),
    "ob": MessageLookupByLibrary.simpleMessage("Objectif classique"),
    "obzorak": MessageLookupByLibrary.simpleMessage("aperçu d’activité"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Tout effacer"),
    "oct": MessageLookupByLibrary.simpleMessage("oct."),
    "oct1": MessageLookupByLibrary.simpleMessage("octobre"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Apparence"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Fin le "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Toutes vos données sont protégées par le chiffrement de bout en bout ws1.1.\n\nLe chiffrement se fait localement sur votre appareil avant l’envoi au cloud. Le serveur wave ne voit qu’une chaîne aléatoire.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Payer"),
    "ot": MessageLookupByLibrary.simpleMessage("Annuler"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Désépingler"),
    "otnt": MessageLookupByLibrary.simpleMessage("Retirer"),
    "pcht": MessageLookupByLibrary.simpleMessage("E-mail"),
    "pdcb": MessageLookupByLibrary.simpleMessage("pour vous"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Pour en savoir plus, appuyez ici",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Confirmer l’identité"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Rappels précis — pour que les notifications arrivent exactement à l’heure définie.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Activité en arrière-plan — sur certains appareils, les rappels ne fonctionnent pas sans cela.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Le système va demander trois autorisations. Elles sont nécessaires pour que les rappels de tâches arrivent à l’heure et fonctionnent correctement.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Nous n’utilisons pas ces autorisations à mauvais escient — uniquement pour les rappels.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Notifications — pour recevoir les rappels.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Compris"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Attention !"),
    "permRead": MessageLookupByLibrary.simpleMessage("Lecture"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Lire les objectifs"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Voir les objectifs classiques et financiers",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage(
      "Lire les statistiques",
    ),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Voir votre progression",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Lire les tâches"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Voir vos tâches et l’agenda",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Écriture"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage(
      "Gérer les objectifs",
    ),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Créer, modifier, supprimer et épingler des objectifs",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Gérer les tâches"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Créer, modifier, supprimer et terminer des tâches",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Clé API personnelle",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "Les PIN ne correspondent pas, réessayez",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("pics\nd’activité"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 an"),
    "planner": MessageLookupByLibrary.simpleMessage("Agenda"),
    "pltknf": MessageLookupByLibrary.simpleMessage(
      "Politique de confidentialité",
    ),
    "pn": MessageLookupByLibrary.simpleMessage("lundi"),
    "pn1": MessageLookupByLibrary.simpleMessage("Objectifs"),
    "pn2": MessageLookupByLibrary.simpleMessage("lun."),
    "pod": MessageLookupByLibrary.simpleMessage("Partager"),
    "polnn": MessageLookupByLibrary.simpleMessage("Utilisateur introuvable"),
    "pop": MessageLookupByLibrary.simpleMessage("Ajouter"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Si vous confirmez, toutes vos données seront supprimées.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Si vous confirmez, vous vous déconnecterez de ce compte. Le compte ne sera pas supprimé et aucune donnée ne sera perdue.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Notez votre nom d’utilisateur et mot de passe ;\nsi vous les perdez, vous ne pourrez\nplus accéder à votre compte.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Avez-vous noté votre\nnom d’utilisateur et mot de passe ?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Si vous perdez le nom d’utilisateur, le mot de passe ou les deux, vous ne pourrez plus vous connecter ni récupérer vos données. Nous vous conseillons de les noter. En appuyant sur le bouton, vous confirmez assumer la responsabilité de protéger vos données et d’y accéder à tout moment.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("À propos de l’app"),
    "prl": MessageLookupByLibrary.simpleMessage("Mot de passe"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Le mot de passe doit contenir au moins 6 caractères",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Continuer"),
    "prochl": MessageLookupByLibrary.simpleMessage("Jours passés"),
    "produc": MessageLookupByLibrary.simpleMessage("productivité"),
    "producday": MessageLookupByLibrary.simpleMessage("jour\nproductif"),
    "producmonth": MessageLookupByLibrary.simpleMessage("mois\nproductif"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "pt": MessageLookupByLibrary.simpleMessage("vendredi"),
    "pt2": MessageLookupByLibrary.simpleMessage("ven."),
    "ptpr": MessageLookupByLibrary.simpleMessage("Photo de profil"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Vous avez une tâche planifiée",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("rappel wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Autorisez les notifications dans les réglages système",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Modifier"),
    "reg": MessageLookupByLibrary.simpleMessage("Inscription"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Régénérer la clé API",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Répéter le PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Russe"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Taille du texte"),
    "s": MessageLookupByLibrary.simpleMessage("Système"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Impossible d’enregistrer l’objectif. Réessayez.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("samedi"),
    "sb2": MessageLookupByLibrary.simpleMessage("sam."),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Échéance :"),
    "seg": MessageLookupByLibrary.simpleMessage("Aujourd’hui"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Choisir la date"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Choisir la priorité",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Choisir le mode de paiement",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Choisir date et heure"),
    "sep": MessageLookupByLibrary.simpleMessage("sept."),
    "sep1": MessageLookupByLibrary.simpleMessage("septembre"),
    "setPin": MessageLookupByLibrary.simpleMessage("Définir le PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Objectif :"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Partager avec Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Passer"),
    "skop": MessageLookupByLibrary.simpleMessage(
      "Copié dans le presse-papiers",
    ),
    "smen": MessageLookupByLibrary.simpleMessage("Modifier"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Objectif d’épargne"),
    "sox": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Progression :"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Mode de paiement"),
    "sr": MessageLookupByLibrary.simpleMessage("mercredi"),
    "sr2": MessageLookupByLibrary.simpleMessage("mer."),
    "srttkst": MessageLookupByLibrary.simpleMessage("Rappel"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Statistiques"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " — Statistiques avec mode série",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Paramètres de l’app"),
    "sub": MessageLookupByLibrary.simpleMessage("Abonnement"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Déjà épargné"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("balayez pour ajouter"),
    "tdy": MessageLookupByLibrary.simpleMessage("Aujourd’hui à"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Mot de passe actuel"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Chaîne Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Presque fini"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("À votre rythme"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("En retard"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Découpez"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Ajoutez 3 petites tâches cette semaine — l’objectif devient concret.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage(
      "Échéance passée",
    ),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Mettez à jour la date ou accélérez. Une échéance courte et réaliste vaut mieux qu’une infinie.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Échéance proche"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Échéance aujourd’hui"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage(
      "Premier versement",
    ),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Commencez par un petit montant aujourd’hui — l’habitude compte plus que la taille.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Objectif atteint"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Beau travail. Ancrez l’habitude : commencez un objectif similaire au même rythme.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Gardez le rythme"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Conseil"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Prochaine étape nécessaire",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Conseil de période"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage(
      "Plan jusqu’à la date",
    ),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage(
      "Calme pour l’instant",
    ),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Pas encore de tâches sur cette période. Ajoutez-en 2–3 dans l’agenda pour réveiller les stats.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Versements réguliers",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Mode série"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Période forte"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage(
      "Objectif atteint",
    ),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Vous avez atteint le montant. Célébrez, puis fixez le prochain palier financier.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Trop d’ouvert"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Demain à"),
    "tmv": MessageLookupByLibrary.simpleMessage("Thème de l’app"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Demain"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Choisir un type d’objectif"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Désactiver"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Désactiver le code",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment désactiver le code ? Cela réduira la sécurité de l’app.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Désactiver le code ?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Activer le code"),
    "tx": MessageLookupByLibrary.simpleMessage("Afficher le texte"),
    "udalit": MessageLookupByLibrary.simpleMessage("Supprimer"),
    "udlz": MessageLookupByLibrary.simpleMessage("Supprimer la tâche ?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Déjà un compte ?\nAppuyez pour vous connecter",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Tâches non terminées",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Conditions d’utilisation"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("Inscription réussie !"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Un nom d’utilisateur est un identifiant unique et facile à retenir, utilisé à la place de l’e-mail.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Nom d’utilisateur"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Notifications de tâches"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Notifications"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Choisir la date"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Choisir une formule :"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Saisir le nom"),
    "vdteml": MessageLookupByLibrary.simpleMessage(
      "Saisir le nom d’utilisateur",
    ),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Saisir le nom"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Hier"),
    "vib": MessageLookupByLibrary.simpleMessage("Vibration"),
    "viti": MessageLookupByLibrary.simpleMessage("Se déconnecter"),
    "voivsv": MessageLookupByLibrary.simpleMessage(
      "Connectez-vous à votre compte",
    ),
    "vps": MessageLookupByLibrary.simpleMessage("saisissez le montant"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Saisissez le montant et appuyez sur « \$ »\npour choisir la devise",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Heure : "),
    "vs": MessageLookupByLibrary.simpleMessage("dimanche"),
    "vs2": MessageLookupByLibrary.simpleMessage("dim."),
    "vt": MessageLookupByLibrary.simpleMessage("mardi"),
    "vt2": MessageLookupByLibrary.simpleMessage("mar."),
    "vti": MessageLookupByLibrary.simpleMessage("Se connecter"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Saisir le montant"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Saisir une requête"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Saisir une valeur"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Choisir l’heure"),
    "vvpv": MessageLookupByLibrary.simpleMessage(
      "saisissez dans le champ ci-dessous",
    ),
    "w": MessageLookupByLibrary.simpleMessage("Clair"),
    "w1": MessageLookupByLibrary.simpleMessage("Plus de possibilités"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Sans limites. Statistiques. wave Ai.\nTout est inclus dans l’abonnement w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Passer à w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Connecter un Ai externe à wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous en créer un autre ?",
    ),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PIN incorrect"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Qu’est-ce que c’est ? Notre système de chiffrement ws1.1 protège vos données personnelles des regards indiscrets.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Oui"),
    "yesido": MessageLookupByLibrary.simpleMessage("Oui, c’est noté"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Comment vous appelez-vous ?"),
    "zad": MessageLookupByLibrary.simpleMessage("Tâches"),
    "zadach": MessageLookupByLibrary.simpleMessage("Tâche : "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Posez une question\net nous répondrons\ndès que possible",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Épingler"),
    "zakzad": MessageLookupByLibrary.simpleMessage("tâches\nterminées"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Ce nom d’utilisateur est déjà pris, choisissez-en un autre !",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Votre emoji apparaîtra ici"),
    "zgd": MessageLookupByLibrary.simpleMessage("Par an"),
    "zmc": MessageLookupByLibrary.simpleMessage("Par mois"),
    "znd": MessageLookupByLibrary.simpleMessage("Par semaine"),
    "zv": MessageLookupByLibrary.simpleMessage("Son"),
  };
}
