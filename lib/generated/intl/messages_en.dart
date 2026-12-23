// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(tip) => "Help me with this tip: ${tip}";

  static String m1(name, country) =>
      "New sign-in: ${name}, ${country}. Was it you?";

  static String m2(name) => "New sign-in: ${name}. Was it you?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Your Plus subscription ends in ${days} day', other: 'Your Plus subscription ends in ${days} days')}";

  static String m4(count) => "${count} month";

  static String m5(price) => "${price} ⭐️/mo";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "${pct}% left. Finish 1–2 tasks today to close it out.";

  static String m8(avg, count) =>
      "Avg deposit ≈ ${avg}. About ${count} more like that.";

  static String m9(days) =>
      "${days} days left. Small daily steps catch up faster than big bursts.";

  static String m10(left) =>
      "${left} left. Update the date or raise regular deposits.";

  static String m11(days, pct) =>
      "${days} days left, progress ${pct}%. Pick one key task for today.";

  static String m12(left) =>
      "${left} to go. Any deposit today still moves the needle.";

  static String m13(pct) =>
      "Progress ${pct}%. One small step today beats a perfect plan.";

  static String m14(pct) =>
      "Tasks are done but progress is ${pct}%. Add a new step to keep momentum.";

  static String m15(current, total) => "Tip ${current} of ${total}";

  static String m16(pct, peak) =>
      "Productivity ${pct}%. You’re usually stronger in “${peak}” — schedule important work then.";

  static String m17(days, perDay, pct) =>
      "${days} days left. ≈ ${perDay}/day (progress ${pct}%).";

  static String m18(pct) =>
      "Progress ${pct}%. Consistency beats rare big deposits.";

  static String m19(days) =>
      "${days}-day streak. Don’t break it: one small task today is enough.";

  static String m20(pct, peak, day) =>
      "Productivity ${pct}%. Peak: ${peak}, best day: ${day}. Keep this rhythm.";

  static String m21(done, total) =>
      "Closed ${done} of ${total}. Cut the list or reschedule extras — fewer tasks, higher finish rate.";

  static String m22(version) => "Version ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Task added"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Add goal"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Reading…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI setup copied",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Thinking…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Active"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "This API is intended for third-party Ai clients and external services that can connect to wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Failed to generate API Key",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Keep your API key private. Anyone with access to it may access your wave account.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API key ready"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Saved securely on this device and copied to your clipboard.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API permissions"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Choose what your Ai assistant can do with your WAVE account.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Active"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Off"),
    "apr": MessageLookupByLibrary.simpleMessage("Apr"),
    "apr1": MessageLookupByLibrary.simpleMessage("april"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("Aug"),
    "aug1": MessageLookupByLibrary.simpleMessage("august"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Auto-Lock"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("After 5 hours"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "After 5 minutes",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Immediately"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("After 1 hour"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("After 1 minute"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Auto-renewal"),
    "bez": MessageLookupByLibrary.simpleMessage(" - Unlimited tasks and goals"),
    "bezv": MessageLookupByLibrary.simpleMessage("Security"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("No, terminate session"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Go"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Renew"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Your Plus subscription has ended",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Your Plus subscription ends today",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("No reminder"),
    "canSkip": MessageLookupByLibrary.simpleMessage("you can skip"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Change Passcode"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup copied",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("How can I help you?"),
    "cht": MessageLookupByLibrary.simpleMessage("thursday"),
    "cht2": MessageLookupByLibrary.simpleMessage("thu"),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "What\'s included in the subscription:",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "How much have you already accumulated?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("CLI setup copied"),
    "clol": MessageLookupByLibrary.simpleMessage(
      "How much do you want to save?",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Copy"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Paste into an Ai chat"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Copy Ai setup"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT in browser",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Copy ChatGPT Actions setup",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Copy CLI setup"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("Copy MCP config"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Create account"),
    "d": MessageLookupByLibrary.simpleMessage("Dark"),
    "danzah": MessageLookupByLibrary.simpleMessage("Data protected"),
    "dat": MessageLookupByLibrary.simpleMessage("Date: "),
    "day": MessageLookupByLibrary.simpleMessage("day"),
    "days": MessageLookupByLibrary.simpleMessage("day\nstreak"),
    "db": MessageLookupByLibrary.simpleMessage("Add"),
    "dd": MessageLookupByLibrary.simpleMessage(" Until "),
    "dec": MessageLookupByLibrary.simpleMessage("Dec"),
    "dec1": MessageLookupByLibrary.simpleMessage("december"),
    "delete": MessageLookupByLibrary.simpleMessage("Task deleted"),
    "den": MessageLookupByLibrary.simpleMessage("Money goal"),
    "devActive": MessageLookupByLibrary.simpleMessage("Active sessions"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Automatically terminate inactive sessions after",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Country"),
    "devCreated": MessageLookupByLibrary.simpleMessage("First sign-in"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Terminate session"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Terminate this session? You will need to sign in again on that device.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Terminate all other sessions",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Terminate all other sessions? You will need to sign in again on those devices.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Last activity"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 month"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 months"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 months"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "No other active sessions",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Off"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("On"),
    "devOnline": MessageLookupByLibrary.simpleMessage("online"),
    "devThis": MessageLookupByLibrary.simpleMessage("This device"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Devices"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load sessions",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Unknown"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 week"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "until which you want to save",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("Delete account"),
    "dob": MessageLookupByLibrary.simpleMessage("Add task"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Add the first task\nfor your goal",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Done"),
    "dup": MessageLookupByLibrary.simpleMessage("Duplicate"),
    "duptond": MessageLookupByLibrary.simpleMessage("Duplicate to next day"),
    "em": MessageLookupByLibrary.simpleMessage("Select an emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Hello,"),
    "eml": MessageLookupByLibrary.simpleMessage("Your username"),
    "en": MessageLookupByLibrary.simpleMessage("English"),
    "enable": MessageLookupByLibrary.simpleMessage("Enable"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "You can use Touch ID or Face ID instead of entering your passcode.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Enable Biometrics?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Enter PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "An error occurred. Please try again later",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("evening"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Explore"),
    "feb": MessageLookupByLibrary.simpleMessage("Feb"),
    "feb1": MessageLookupByLibrary.simpleMessage("february"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Generate API key"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t find the goal card on the home screen.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "by which you want to achieve it",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Goal"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Goal ready"),
    "goals": MessageLookupByLibrary.simpleMessage("My Goals"),
    "hello": MessageLookupByLibrary.simpleMessage("Hello!"),
    "high": MessageLookupByLibrary.simpleMessage("High"),
    "history": MessageLookupByLibrary.simpleMessage("History"),
    "hlp": MessageLookupByLibrary.simpleMessage("Help"),
    "hr": MessageLookupByLibrary.simpleMessage("Your goals will be here"),
    "ikn": MessageLookupByLibrary.simpleMessage("App icon"),
    "importance": MessageLookupByLibrary.simpleMessage("Priority"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "In case of problems with the internet and requests,\nor with a very large number of requests,\nthe answer to your question\nmay take from 5 to 30 days or more.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Chat history"),
    "istorp": MessageLookupByLibrary.simpleMessage("The story is empty"),
    "istr": MessageLookupByLibrary.simpleMessage("Replenishment history"),
    "izmen": MessageLookupByLibrary.simpleMessage("Edit"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Edit task"),
    "izuch": MessageLookupByLibrary.simpleMessage("Learn more about w+"),
    "jan": MessageLookupByLibrary.simpleMessage("Jan"),
    "jan1": MessageLookupByLibrary.simpleMessage("january"),
    "jir": MessageLookupByLibrary.simpleMessage("Bold Text"),
    "jul": MessageLookupByLibrary.simpleMessage("Jul"),
    "jul1": MessageLookupByLibrary.simpleMessage("jule"),
    "jun": MessageLookupByLibrary.simpleMessage("Jun"),
    "jun1": MessageLookupByLibrary.simpleMessage("june"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "which will appear next to the name",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Passcode Lock"),
    "lngv": MessageLookupByLibrary.simpleMessage("Language"),
    "low": MessageLookupByLibrary.simpleMessage("Low"),
    "mar": MessageLookupByLibrary.simpleMessage("Mar"),
    "mar1": MessageLookupByLibrary.simpleMessage("march"),
    "may": MessageLookupByLibrary.simpleMessage("May"),
    "may1": MessageLookupByLibrary.simpleMessage("may"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP config copied",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Goal created!"),
    "medium": MessageLookupByLibrary.simpleMessage("Medium"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "by which you want to save",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Savings ready"),
    "morn": MessageLookupByLibrary.simpleMessage("morning"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Choose the option\nby which\nyou will contact us",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Accumulate"),
    "nakbols": MessageLookupByLibrary.simpleMessage("Saved more than needed"),
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "nap": MessageLookupByLibrary.simpleMessage("Reminders"),
    "napozad": MessageLookupByLibrary.simpleMessage("Task reminder"),
    "naz": MessageLookupByLibrary.simpleMessage("Enter your goal name"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "The new password must not match the old one",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("No top-ups"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account?\nClick to create one",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Incorrect password"),
    "newchat": MessageLookupByLibrary.simpleMessage("New chat"),
    "newdial": MessageLookupByLibrary.simpleMessage("New Dialogue"),
    "ng": MessageLookupByLibrary.simpleMessage("click the desired option"),
    "nhv": MessageLookupByLibrary.simpleMessage("Click to select"),
    "night": MessageLookupByLibrary.simpleMessage("night"),
    "nml": MessageLookupByLibrary.simpleMessage("No username"),
    "nnm": MessageLookupByLibrary.simpleMessage("No name"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("No API key yet"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Leave empty if there is no priority",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("No tasks this week"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "No unfinished tasks",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Not Now"),
    "nov": MessageLookupByLibrary.simpleMessage("Nov"),
    "nov1": MessageLookupByLibrary.simpleMessage("november"),
    "novprl": MessageLookupByLibrary.simpleMessage("New password"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Customize the app"),
    "ntreb": MessageLookupByLibrary.simpleMessage(
      "The @ symbol is not required",
    ),
    "nvzad": MessageLookupByLibrary.simpleMessage("New task"),
    "nz": MessageLookupByLibrary.simpleMessage("No tasks"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Task Name"),
    "ob": MessageLookupByLibrary.simpleMessage("Regular goal"),
    "obzorak": MessageLookupByLibrary.simpleMessage("activity overview"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Clear everything"),
    "oct": MessageLookupByLibrary.simpleMessage("Oct"),
    "oct1": MessageLookupByLibrary.simpleMessage("october"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Design"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("End date - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "All your data is protected by ws1.1 end-to-end encryption.\n\nEncryption takes place locally on your device before transmission to the cloud. The wave server sees only a random string of characters.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Pay"),
    "ot": MessageLookupByLibrary.simpleMessage("Cancel"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Unpin"),
    "otnt": MessageLookupByLibrary.simpleMessage("Withdraw"),
    "pcht": MessageLookupByLibrary.simpleMessage("Email"),
    "pdcb": MessageLookupByLibrary.simpleMessage("for yourself"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "For more information click here",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Verify identity"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Exact reminders permission — so notifications arrive exactly when you set them.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Background activity permission — on some devices, reminders may not work without this.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "The system is about to ask you for three permissions. They\'re needed so that task reminders arrive on time and work correctly.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "We don\'t use these permissions for anything bad — they\'re only needed for reminders to work properly.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Notification permission — so you can receive reminders.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Got it"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Attention!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Read"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Read goals"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "View regular and money goals",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Read statistics"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "View your progress",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Read tasks"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "View your tasks and planner",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Write"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Manage goals"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Create, edit, delete and pin goals",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Manage tasks"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Create, edit, delete and complete tasks",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("Personal API key"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PINs don\'t match, try again",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("peaks\nof activity"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 year"),
    "planner": MessageLookupByLibrary.simpleMessage("Planner"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "pn": MessageLookupByLibrary.simpleMessage("monday"),
    "pn1": MessageLookupByLibrary.simpleMessage("Goals"),
    "pn2": MessageLookupByLibrary.simpleMessage("mon"),
    "pod": MessageLookupByLibrary.simpleMessage("Share"),
    "polnn": MessageLookupByLibrary.simpleMessage("User not found"),
    "pop": MessageLookupByLibrary.simpleMessage("Add"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "If you confirm this action, all your data will be deleted.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "If you confirm this action, you will log out of this account. The account will not be deleted, and no data will be lost.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Write down your username and password; \nif you lose this information, you will \nnot be able to access your account.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Have you written down your \nusername and password?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "If you lose your username, password, or both, you will not be able to log back into your account or recover your data; therefore, we recommend writing down your password and username to avoid losing access. By clicking the button, you confirm that you accept responsibility for safeguarding your data and ensuring you can access it at any time.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("About the app"),
    "prl": MessageLookupByLibrary.simpleMessage("Password"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 6 characters long",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Continue"),
    "prochl": MessageLookupByLibrary.simpleMessage("Past days"),
    "produc": MessageLookupByLibrary.simpleMessage("productivity"),
    "producday": MessageLookupByLibrary.simpleMessage("productive\nday"),
    "producmonth": MessageLookupByLibrary.simpleMessage("productive\nmonth"),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "pt": MessageLookupByLibrary.simpleMessage("friday"),
    "pt2": MessageLookupByLibrary.simpleMessage("fri"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Profile photo"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "You have a scheduled task",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("wave reminder"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Allow notifications in system settings",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Edit"),
    "reg": MessageLookupByLibrary.simpleMessage("Registration"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Regenerate API key",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Repeat PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Russian"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Text size"),
    "s": MessageLookupByLibrary.simpleMessage("System"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t save the goal. Please try again.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("saturday"),
    "sb2": MessageLookupByLibrary.simpleMessage("sat"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Deadline:"),
    "seg": MessageLookupByLibrary.simpleMessage("Today"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Select date"),
    "selectImportance": MessageLookupByLibrary.simpleMessage("Select priority"),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Select payment method",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Select date and time"),
    "sep": MessageLookupByLibrary.simpleMessage("Sep"),
    "sep1": MessageLookupByLibrary.simpleMessage("september"),
    "setPin": MessageLookupByLibrary.simpleMessage("Set PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Goal:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Share with Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "skop": MessageLookupByLibrary.simpleMessage("Copied to clipboard"),
    "smen": MessageLookupByLibrary.simpleMessage("Change"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Goal to accumulate"),
    "sox": MessageLookupByLibrary.simpleMessage("Save"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Progress:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Payment method"),
    "sr": MessageLookupByLibrary.simpleMessage("wednesday"),
    "sr2": MessageLookupByLibrary.simpleMessage("wed"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Reminder"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Statistics"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Statistics with Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("App settings"),
    "sub": MessageLookupByLibrary.simpleMessage("Subscription"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Already accumulated"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("swipe to add"),
    "tdy": MessageLookupByLibrary.simpleMessage("Today at"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Current password"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram channel wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Almost there"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("At your pace"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Behind pace"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Break it down"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Add 3 small tasks for this week — the goal becomes tangible.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage(
      "Deadline passed",
    ),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Update the date or speed up. A short realistic deadline beats an endless one.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Deadline soon"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Due today"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("First deposit"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Start with a small amount today — the habit matters more than size.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Goal done"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Great work. Lock the habit in: start a similar goal at the same pace.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Keep the rhythm"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Tip"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage("Need a next step"),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Period tip"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("Plan to date"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Quiet so far"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "No tasks in this period yet. Add 2–3 in the planner to wake stats up.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Steady deposits",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Streak mode"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Strong period"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Target reached"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "You hit the target. Celebrate it, then set the next money milestone.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Too much open"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Tomorrow at"),
    "tmv": MessageLookupByLibrary.simpleMessage("App theme"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Tomorrow"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Select a goal type"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Turn Off"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Turn Off Passcode",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to turn off the passcode? This will reduce the app\'s security.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Turn Off Passcode?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Turn On Passcode"),
    "tx": MessageLookupByLibrary.simpleMessage("Show text"),
    "udalit": MessageLookupByLibrary.simpleMessage("Delete"),
    "udlz": MessageLookupByLibrary.simpleMessage("Delete task?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Already have an account?\nClick to log in",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage("Unfinished tasks"),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Terms of Service"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage(
      "Registration successful!",
    ),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*A username is a unique, easy-to-remember name used instead of an email address.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Username"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Task Notifications"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Notifications"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Select the date"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Select a plan:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Enter name"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Enter your username"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Enter name"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Yesterday"),
    "vib": MessageLookupByLibrary.simpleMessage("Vibration"),
    "viti": MessageLookupByLibrary.simpleMessage("Log out"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Log in to your account"),
    "vps": MessageLookupByLibrary.simpleMessage("enter the amount"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Enter the amount and click \'\$\'\nto select the currency",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Time: "),
    "vs": MessageLookupByLibrary.simpleMessage("sunday"),
    "vs2": MessageLookupByLibrary.simpleMessage("sun"),
    "vt": MessageLookupByLibrary.simpleMessage("tuesday"),
    "vt2": MessageLookupByLibrary.simpleMessage("tue"),
    "vti": MessageLookupByLibrary.simpleMessage("Log in"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Enter the amount"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Enter query"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Enter a value"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Select a time"),
    "vvpv": MessageLookupByLibrary.simpleMessage("enter in the field below"),
    "w": MessageLookupByLibrary.simpleMessage("White"),
    "w1": MessageLookupByLibrary.simpleMessage("More possibilities"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "No limits. Statistics. wave AI.\nAnd all this is included in the w+ subscription.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Switch to w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Connect external Ai to wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage(
      "Do you want to create another one?",
    ),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Wrong PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "What is this? This is our proprietary ws1.1 encryption system, protecting your personal data from prying eyes.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "yesido": MessageLookupByLibrary.simpleMessage(
      "Yes, I have written it down",
    ),
    "yrnm": MessageLookupByLibrary.simpleMessage("What\'s your name?"),
    "zad": MessageLookupByLibrary.simpleMessage("Tasks"),
    "zadach": MessageLookupByLibrary.simpleMessage("Task: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Ask a question\nand we will answer\nas soon as possible",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Pin"),
    "zakzad": MessageLookupByLibrary.simpleMessage("closed\ntasks"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "This username is already taken, please choose another one!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Your emoji goes here"),
    "zgd": MessageLookupByLibrary.simpleMessage("Per year"),
    "zmc": MessageLookupByLibrary.simpleMessage("Per month"),
    "znd": MessageLookupByLibrary.simpleMessage("Per week"),
    "zv": MessageLookupByLibrary.simpleMessage("Sound"),
  };
}
