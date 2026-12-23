// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a hi locale. All the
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
  String get localeName => 'hi';

  static String m0(tip) => "इस सुझाव में मेरी मदद करें: ${tip}";

  static String m1(name, country) =>
      "नया साइन-इन: ${name}, ${country}। क्या यह आप थे?";

  static String m2(name) => "नया साइन-इन: ${name}। क्या यह आप थे?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'आपकी Plus सदस्यता ${days} दिन में समाप्त होगी', other: 'आपकी Plus सदस्यता ${days} दिनों में समाप्त होगी')}";

  static String m4(count) => "${count} महीना";

  static String m5(price) => "${price} ⭐️/माह";

  static String m6(count) => "${count} Stars";

  static String m7(pct) => "${pct}% बाकी। आज 1–2 कार्य पूरे करके इसे बंद करें।";

  static String m8(avg, count) => "औसत जमा ≈ ${avg}। लगभग ${count} और ऐसे।";

  static String m9(days) =>
      "${days} दिन बाकी। छोटी दैनिक कदम बड़े झटकों से तेज़ी से पकड़ते हैं।";

  static String m10(left) =>
      "${left} बाकी। तारीख अपडेट करें या नियमित जमा बढ़ाएँ।";

  static String m11(days, pct) =>
      "${days} दिन बाकी, प्रगति ${pct}%। आज एक मुख्य कार्य चुनें।";

  static String m12(left) => "${left} बाकी। आज कोई भी जमा प्रगति बढ़ाता है।";

  static String m13(pct) =>
      "प्रगति ${pct}%। आज एक छोटा कदम सही योजना से बेहतर है।";

  static String m14(pct) =>
      "कार्य पूरे हैं पर प्रगति ${pct}% है। गति बनाए रखने के लिए नया कदम जोड़ें।";

  static String m15(current, total) => "सुझाव ${current} / ${total}";

  static String m16(pct, peak) =>
      "उत्पादकता ${pct}%। आप आमतौर पर “${peak}” में मज़बूत होते हैं — महत्वपूर्ण काम तब शेड्यूल करें।";

  static String m17(days, perDay, pct) =>
      "${days} दिन बाकी। ≈ ${perDay}/दिन (प्रगति ${pct}%)।";

  static String m18(pct) =>
      "प्रगति ${pct}%। निरंतरता कभी-कभी बड़ी जमा से बेहतर है।";

  static String m19(days) =>
      "${days}-दिन की स्ट्रीक। तोड़ें नहीं: आज एक छोटा कार्य काफ़ी है।";

  static String m20(pct, peak, day) =>
      "उत्पादकता ${pct}%। शिखर: ${peak}, सर्वश्रेष्ठ दिन: ${day}। यही ताल बनाए रखें।";

  static String m21(done, total) =>
      "${total} में से ${done} बंद। सूची काटें या अतिरिक्त पुनर्निर्धारित करें — कम कार्य, अधिक पूर्णता।";

  static String m22(version) => "संस्करण ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("कार्य जोड़ा गया"),
    "addGoal": MessageLookupByLibrary.simpleMessage("लक्ष्य जोड़ें"),
    "aiReading": MessageLookupByLibrary.simpleMessage("पढ़ रहा है…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI सेटअप कॉपी हो गया",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("सोच रहा है…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("सक्रिय"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "यह API तृतीय-पक्ष Ai क्लाइंट और बाहरी सेवाओं के लिए है जो wave से जुड़ सकती हैं।",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "API कुंजी बनाने में विफल",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "अपनी API कुंजी निजी रखें। जिसके पास यह हो, वह आपके wave खाते तक पहुँच सकता है।",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API कुंजी तैयार"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "इस डिवाइस पर सुरक्षित रूप से सहेजी गई और क्लिपबोर्ड पर कॉपी की गई।",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API अनुमतियाँ"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "चुनें कि आपका Ai सहायक आपके WAVE खाते से क्या कर सकता है।",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("सक्रिय"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("बंद"),
    "apr": MessageLookupByLibrary.simpleMessage("अप्रै"),
    "apr1": MessageLookupByLibrary.simpleMessage("अप्रैल"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("अग"),
    "aug1": MessageLookupByLibrary.simpleMessage("अगस्त"),
    "autoLock": MessageLookupByLibrary.simpleMessage("ऑटो-लॉक"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("5 घंटे बाद"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage("5 मिनट बाद"),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("तुरंत"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("1 घंटे बाद"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("1 मिनट बाद"),
    "avtprod": MessageLookupByLibrary.simpleMessage("ऑटो-रिन्यूअल"),
    "bez": MessageLookupByLibrary.simpleMessage(" - असीमित कार्य और लक्ष्य"),
    "bezv": MessageLookupByLibrary.simpleMessage("सुरक्षा"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("नहीं, सत्र समाप्त करें"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("जाएँ"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("नवीनीकरण"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "आपकी Plus सदस्यता समाप्त हो गई है",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "आपकी Plus सदस्यता आज समाप्त होती है",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("कोई अनुस्मारक नहीं"),
    "canSkip": MessageLookupByLibrary.simpleMessage("छोड़ सकते हैं"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("पासकोड बदलें"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions सेटअप कॉपी हो गया",
    ),
    "chem": MessageLookupByLibrary.simpleMessage(
      "मैं आपकी कैसे मदद कर सकता हूँ?",
    ),
    "cht": MessageLookupByLibrary.simpleMessage("गुरुवार"),
    "cht2": MessageLookupByLibrary.simpleMessage("गुरु"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("सदस्यता में शामिल:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "आपने पहले से कितना जमा किया है?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "CLI सेटअप कॉपी हो गया",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("आप कितना बचाना चाहते हैं?"),
    "copy": MessageLookupByLibrary.simpleMessage("कॉपी"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Ai चैट में पेस्ट करें"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Ai सेटअप कॉपी करें"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "ब्राउज़र में Custom GPT",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions सेटअप कॉपी करें",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("CLI सेटअप कॉपी करें"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "MCP कॉन्फ़िग कॉपी करें",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("खाता बनाएँ"),
    "d": MessageLookupByLibrary.simpleMessage("डार्क"),
    "danzah": MessageLookupByLibrary.simpleMessage("डेटा सुरक्षित"),
    "dat": MessageLookupByLibrary.simpleMessage("तारीख: "),
    "day": MessageLookupByLibrary.simpleMessage("दिन"),
    "days": MessageLookupByLibrary.simpleMessage("दिन\nस्ट्रीक"),
    "db": MessageLookupByLibrary.simpleMessage("जोड़ें"),
    "dd": MessageLookupByLibrary.simpleMessage(" तक "),
    "dec": MessageLookupByLibrary.simpleMessage("दिस"),
    "dec1": MessageLookupByLibrary.simpleMessage("दिसंबर"),
    "delete": MessageLookupByLibrary.simpleMessage("कार्य हटाया गया"),
    "den": MessageLookupByLibrary.simpleMessage("पैसे का लक्ष्य"),
    "devActive": MessageLookupByLibrary.simpleMessage("सक्रिय सत्र"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "निष्क्रिय सत्र स्वतः समाप्त करें, बाद में",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("देश"),
    "devCreated": MessageLookupByLibrary.simpleMessage("पहला साइन-इन"),
    "devEnd": MessageLookupByLibrary.simpleMessage("सत्र समाप्त करें"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "यह सत्र समाप्त करें? उस डिवाइस पर फिर से साइन इन करना होगा।",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "अन्य सभी सत्र समाप्त करें",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "अन्य सभी सत्र समाप्त करें? उन डिवाइस पर फिर से साइन इन करना होगा।",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("अंतिम गतिविधि"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 महीना"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 महीने"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 महीने"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "कोई अन्य सक्रिय सत्र नहीं",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("बंद"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("चालू"),
    "devOnline": MessageLookupByLibrary.simpleMessage("ऑनलाइन"),
    "devThis": MessageLookupByLibrary.simpleMessage("यह डिवाइस"),
    "devTitle": MessageLookupByLibrary.simpleMessage("डिवाइस"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "सत्र लोड नहीं हो सके",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("अज्ञात"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 सप्ताह"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "किस तारीख तक आप बचाना चाहते हैं",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("खाता हटाएँ"),
    "dob": MessageLookupByLibrary.simpleMessage("कार्य जोड़ें"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "अपने लक्ष्य के लिए\nपहला कार्य जोड़ें",
    ),
    "done": MessageLookupByLibrary.simpleMessage("हो गया"),
    "dup": MessageLookupByLibrary.simpleMessage("डुप्लिकेट"),
    "duptond": MessageLookupByLibrary.simpleMessage("अगले दिन डुप्लिकेट करें"),
    "em": MessageLookupByLibrary.simpleMessage("इमोजी चुनें"),
    "emailBody": MessageLookupByLibrary.simpleMessage("नमस्ते,"),
    "eml": MessageLookupByLibrary.simpleMessage("आपका उपयोगकर्ता नाम"),
    "en": MessageLookupByLibrary.simpleMessage("अंग्रेज़ी"),
    "enable": MessageLookupByLibrary.simpleMessage("सक्षम करें"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "आप पासकोड दर्ज करने के बजाय Touch ID या Face ID का उपयोग कर सकते हैं।",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "बायोमेट्रिक्स सक्षम करें?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("PIN दर्ज करें"),
    "err": MessageLookupByLibrary.simpleMessage(
      "एक त्रुटि हुई। कृपया बाद में पुनः प्रयास करें",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("शाम"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("देखें"),
    "feb": MessageLookupByLibrary.simpleMessage("फ़र"),
    "feb1": MessageLookupByLibrary.simpleMessage("फ़रवरी"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("API कुंजी बनाएँ"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "होम स्क्रीन पर लक्ष्य कार्ड नहीं मिला।",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "किस तारीख तक आप इसे हासिल करना चाहते हैं",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("लक्ष्य"),
    "goalReady": MessageLookupByLibrary.simpleMessage("लक्ष्य तैयार"),
    "goals": MessageLookupByLibrary.simpleMessage("मेरे लक्ष्य"),
    "hello": MessageLookupByLibrary.simpleMessage("नमस्ते!"),
    "high": MessageLookupByLibrary.simpleMessage("उच्च"),
    "history": MessageLookupByLibrary.simpleMessage("इतिहास"),
    "hlp": MessageLookupByLibrary.simpleMessage("सहायता"),
    "hr": MessageLookupByLibrary.simpleMessage("आपके लक्ष्य यहाँ होंगे"),
    "ikn": MessageLookupByLibrary.simpleMessage("ऐप आइकन"),
    "importance": MessageLookupByLibrary.simpleMessage("प्राथमिकता"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "इंटरनेट और अनुरोधों में समस्या होने पर,\nया बहुत अधिक अनुरोध होने पर,\nआपके प्रश्न का उत्तर\n5 से 30 दिन या उससे अधिक लग सकता है।",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("चैट इतिहास"),
    "istorp": MessageLookupByLibrary.simpleMessage("इतिहास खाली है"),
    "istr": MessageLookupByLibrary.simpleMessage("रिचार्ज इतिहास"),
    "izmen": MessageLookupByLibrary.simpleMessage("संपादित करें"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("कार्य संपादित करें"),
    "izuch": MessageLookupByLibrary.simpleMessage("w+ के बारे में और जानें"),
    "jan": MessageLookupByLibrary.simpleMessage("जन"),
    "jan1": MessageLookupByLibrary.simpleMessage("जनवरी"),
    "jir": MessageLookupByLibrary.simpleMessage("बोल्ड टेक्स्ट"),
    "jul": MessageLookupByLibrary.simpleMessage("जुल"),
    "jul1": MessageLookupByLibrary.simpleMessage("जुलाई"),
    "jun": MessageLookupByLibrary.simpleMessage("जून"),
    "jun1": MessageLookupByLibrary.simpleMessage("जून"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("जो नाम के पास दिखेगा"),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("पासकोड लॉक"),
    "lngv": MessageLookupByLibrary.simpleMessage("भाषा"),
    "low": MessageLookupByLibrary.simpleMessage("निम्न"),
    "mar": MessageLookupByLibrary.simpleMessage("मार्च"),
    "mar1": MessageLookupByLibrary.simpleMessage("मार्च"),
    "may": MessageLookupByLibrary.simpleMessage("मई"),
    "may1": MessageLookupByLibrary.simpleMessage("मई"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP कॉन्फ़िग कॉपी हो गई",
    ),
    "md": MessageLookupByLibrary.simpleMessage("लक्ष्य बनाया गया!"),
    "medium": MessageLookupByLibrary.simpleMessage("मध्यम"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "किस तारीख तक आप बचाना चाहते हैं",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("बचत तैयार"),
    "morn": MessageLookupByLibrary.simpleMessage("सुबह"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "वह विकल्प चुनें\nजिससे\nआप हमसे संपर्क करेंगे",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("जमा करें"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "ज़रूरत से अधिक जमा हो गया",
    ),
    "name": MessageLookupByLibrary.simpleMessage("नाम"),
    "nap": MessageLookupByLibrary.simpleMessage("अनुस्मारक"),
    "napozad": MessageLookupByLibrary.simpleMessage("कार्य अनुस्मारक"),
    "naz": MessageLookupByLibrary.simpleMessage("अपने लक्ष्य का नाम दर्ज करें"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "नया पासवर्ड पुराने से मेल नहीं खाना चाहिए",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("कोई टॉप-अप नहीं"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "खाता नहीं है?\nबनाने के लिए क्लिक करें",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("गलत पासवर्ड"),
    "newchat": MessageLookupByLibrary.simpleMessage("नई चैट"),
    "newdial": MessageLookupByLibrary.simpleMessage("नई बातचीत"),
    "ng": MessageLookupByLibrary.simpleMessage("वांछित विकल्प पर क्लिक करें"),
    "nhv": MessageLookupByLibrary.simpleMessage("चुनने के लिए क्लिक करें"),
    "night": MessageLookupByLibrary.simpleMessage("रात"),
    "nml": MessageLookupByLibrary.simpleMessage("कोई उपयोगकर्ता नाम नहीं"),
    "nnm": MessageLookupByLibrary.simpleMessage("कोई नाम नहीं"),
    "no": MessageLookupByLibrary.simpleMessage("नहीं"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage(
      "अभी कोई API कुंजी नहीं",
    ),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "यदि कोई प्राथमिकता नहीं है तो खाली छोड़ें",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("इस सप्ताह कोई कार्य नहीं"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "कोई अधूरा कार्य नहीं",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("अभी नहीं"),
    "nov": MessageLookupByLibrary.simpleMessage("नव"),
    "nov1": MessageLookupByLibrary.simpleMessage("नवंबर"),
    "novprl": MessageLookupByLibrary.simpleMessage("नया पासवर्ड"),
    "nstrt": MessageLookupByLibrary.simpleMessage("ऐप को अनुकूलित करें"),
    "ntreb": MessageLookupByLibrary.simpleMessage("@ चिह्न आवश्यक नहीं है"),
    "nvzad": MessageLookupByLibrary.simpleMessage("नया कार्य"),
    "nz": MessageLookupByLibrary.simpleMessage("कोई कार्य नहीं"),
    "nzzad": MessageLookupByLibrary.simpleMessage("कार्य का नाम"),
    "ob": MessageLookupByLibrary.simpleMessage("सामान्य लक्ष्य"),
    "obzorak": MessageLookupByLibrary.simpleMessage("गतिविधि अवलोकन"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("सब साफ़ करें"),
    "oct": MessageLookupByLibrary.simpleMessage("अक्टू"),
    "oct1": MessageLookupByLibrary.simpleMessage("अक्टूबर"),
    "ofrv": MessageLookupByLibrary.simpleMessage("डिज़ाइन"),
    "ok": MessageLookupByLibrary.simpleMessage("ठीक"),
    "okonchn": MessageLookupByLibrary.simpleMessage("समाप्ति तिथि - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "आपका सारा डेटा ws1.1 एंड-टू-एंड एन्क्रिप्शन से सुरक्षित है।\n\nएन्क्रिप्शन क्लाउड में भेजने से पहले आपके डिवाइस पर स्थानीय रूप से होता है। wave सर्वर केवल अक्षरों की एक यादृच्छिक स्ट्रिंग देखता है।",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("भुगतान करें"),
    "ot": MessageLookupByLibrary.simpleMessage("रद्द करें"),
    "otkrp": MessageLookupByLibrary.simpleMessage("अनपिन"),
    "otnt": MessageLookupByLibrary.simpleMessage("निकालें"),
    "pcht": MessageLookupByLibrary.simpleMessage("ईमेल"),
    "pdcb": MessageLookupByLibrary.simpleMessage("अपने अनुसार"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "अधिक जानकारी के लिए यहाँ क्लिक करें",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("पहचान सत्यापित करें"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "सटीक अनुस्मारक अनुमति — ताकि सूचनाएँ ठीक उसी समय आएँ जब आपने सेट किया हो।",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "बैकग्राउंड गतिविधि अनुमति — कुछ डिवाइस पर इसके बिना अनुस्मारक काम नहीं कर सकते।",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "सिस्टम आपसे तीन अनुमतियाँ माँगेगा। ये ज़रूरी हैं ताकि कार्य अनुस्मारक समय पर आएँ और सही काम करें।",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "हम इन अनुमतियों का दुरुपयोग नहीं करते — ये केवल अनुस्मारक सही काम करने के लिए हैं।",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "सूचना अनुमति — ताकि आपको अनुस्मारक मिल सकें।",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("समझ गया"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("ध्यान दें!"),
    "permRead": MessageLookupByLibrary.simpleMessage("पढ़ें"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("लक्ष्य पढ़ें"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "सामान्य और पैसे के लक्ष्य देखें",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("आँकड़े पढ़ें"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "अपनी प्रगति देखें",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("कार्य पढ़ें"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "अपने कार्य और प्लानर देखें",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("लिखें"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage(
      "लक्ष्य प्रबंधित करें",
    ),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "लक्ष्य बनाएँ, संपादित करें, हटाएँ और पिन करें",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage(
      "कार्य प्रबंधित करें",
    ),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "कार्य बनाएँ, संपादित करें, हटाएँ और पूरा करें",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "व्यक्तिगत API कुंजी",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN मेल नहीं खाते, पुनः प्रयास करें",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("गतिविधि\nकी चोटियाँ"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 वर्ष"),
    "planner": MessageLookupByLibrary.simpleMessage("प्लानर"),
    "pltknf": MessageLookupByLibrary.simpleMessage("गोपनीयता नीति"),
    "pn": MessageLookupByLibrary.simpleMessage("सोमवार"),
    "pn1": MessageLookupByLibrary.simpleMessage("लक्ष्य"),
    "pn2": MessageLookupByLibrary.simpleMessage("सोम"),
    "pod": MessageLookupByLibrary.simpleMessage("शेयर करें"),
    "polnn": MessageLookupByLibrary.simpleMessage("उपयोगकर्ता नहीं मिला"),
    "pop": MessageLookupByLibrary.simpleMessage("जोड़ें"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "यदि आप पुष्टि करते हैं, तो आपका सारा डेटा हटा दिया जाएगा।",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "यदि आप पुष्टि करते हैं, तो आप इस खाते से लॉग आउट हो जाएँगे। खाता नहीं हटेगा और कोई डेटा नहीं खोएगा।",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "अपना उपयोगकर्ता नाम और पासवर्ड लिख लें;\nयदि यह जानकारी खो गई, तो आप\nअपने खाते तक पहुँच नहीं पाएँगे।",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "क्या आपने अपना\nउपयोगकर्ता नाम और पासवर्ड लिख लिया है?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "यदि आप अपना उपयोगकर्ता नाम, पासवर्ड या दोनों खो देते हैं, तो आप फिर से लॉग इन या डेटा पुनर्प्राप्त नहीं कर पाएँगे; इसलिए पहुँच न खोने के लिए इन्हें लिख लें। बटन पर क्लिक करके आप पुष्टि करते हैं कि डेटा सुरक्षित रखने और कभी भी पहुँच सुनिश्चित करने की ज़िम्मेदारी आपकी है।",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("ऐप के बारे में"),
    "prl": MessageLookupByLibrary.simpleMessage("पासवर्ड"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "पासवर्ड कम से कम 6 अक्षर का होना चाहिए",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("जारी रखें"),
    "prochl": MessageLookupByLibrary.simpleMessage("पिछले दिन"),
    "produc": MessageLookupByLibrary.simpleMessage("उत्पादकता"),
    "producday": MessageLookupByLibrary.simpleMessage("उत्पादक\nदिन"),
    "producmonth": MessageLookupByLibrary.simpleMessage("उत्पादक\nमाह"),
    "profile": MessageLookupByLibrary.simpleMessage("प्रोफ़ाइल"),
    "pt": MessageLookupByLibrary.simpleMessage("शुक्रवार"),
    "pt2": MessageLookupByLibrary.simpleMessage("शुक्र"),
    "ptpr": MessageLookupByLibrary.simpleMessage("प्रोफ़ाइल फ़ोटो"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "आपका एक निर्धारित कार्य है",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("wave अनुस्मारक"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "सिस्टम सेटिंग्स में सूचनाएँ अनुमति दें",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("संपादित करें"),
    "reg": MessageLookupByLibrary.simpleMessage("पंजीकरण"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "API कुंजी पुनः बनाएँ",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("PIN दोहराएँ"),
    "rus": MessageLookupByLibrary.simpleMessage("रूसी"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("टेक्स्ट आकार"),
    "s": MessageLookupByLibrary.simpleMessage("सिस्टम"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "लक्ष्य सहेजा नहीं जा सका। कृपया पुनः प्रयास करें।",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("शनिवार"),
    "sb2": MessageLookupByLibrary.simpleMessage("शनि"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 समयसीमा:"),
    "seg": MessageLookupByLibrary.simpleMessage("आज"),
    "selectDate": MessageLookupByLibrary.simpleMessage("तारीख चुनें"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "प्राथमिकता चुनें",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "भुगतान विधि चुनें",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("तारीख और समय चुनें"),
    "sep": MessageLookupByLibrary.simpleMessage("सित"),
    "sep1": MessageLookupByLibrary.simpleMessage("सितंबर"),
    "setPin": MessageLookupByLibrary.simpleMessage("PIN सेट करें"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 लक्ष्य:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Ai के साथ साझा करें"),
    "skip": MessageLookupByLibrary.simpleMessage("छोड़ें"),
    "skop": MessageLookupByLibrary.simpleMessage("क्लिपबोर्ड पर कॉपी किया गया"),
    "smen": MessageLookupByLibrary.simpleMessage("बदलें"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 जमा करने का लक्ष्य"),
    "sox": MessageLookupByLibrary.simpleMessage("सहेजें"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 प्रगति:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("भुगतान विधि"),
    "sr": MessageLookupByLibrary.simpleMessage("बुधवार"),
    "sr2": MessageLookupByLibrary.simpleMessage("बुध"),
    "srttkst": MessageLookupByLibrary.simpleMessage("अनुस्मारक"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("आँकड़े"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Strike Mode के साथ आँकड़े",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("ऐप सेटिंग्स"),
    "sub": MessageLookupByLibrary.simpleMessage("सदस्यता"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 पहले से जमा"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage(
      "जोड़ने के लिए स्वाइप करें",
    ),
    "tdy": MessageLookupByLibrary.simpleMessage("आज"),
    "tekprl": MessageLookupByLibrary.simpleMessage("वर्तमान पासवर्ड"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram चैनल wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("लगभग पूरा"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("आपकी गति पर"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("गति से पीछे"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("टुकड़ों में बाँटें"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "इस सप्ताह 3 छोटे कार्य जोड़ें — लक्ष्य ठोस लगेगा।",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("समयसीमा बीत गई"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "तारीख अपडेट करें या गति बढ़ाएँ। छोटी यथार्थवादी समयसीमा अनंत से बेहतर है।",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("समयसीमा निकट"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("आज देय"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("पहली जमा"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "आज छोटी राशि से शुरू करें — आदत आकार से ज़्यादा मायने रखती है।",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("लक्ष्य पूरा"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "बहुत बढ़िया। आदत मजबूत करें: उसी गति से मिलता-जुलता लक्ष्य शुरू करें।",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("ताल बनाए रखें"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("सुझाव"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage("अगला कदम चाहिए"),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("अवधि सुझाव"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("तारीख तक योजना"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("अभी तक शांत"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "इस अवधि में अभी कोई कार्य नहीं। आँकड़े जगाने के लिए प्लानर में 2–3 जोड़ें।",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage("नियमित जमा"),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("स्ट्रीक मोड"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("मज़बूत अवधि"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("लक्ष्य हासिल"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "आपने लक्ष्य छू लिया। जश्न मनाएँ, फिर अगला पैसे का मीलस्टोन सेट करें।",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("बहुत कुछ खुला"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("कल"),
    "tmv": MessageLookupByLibrary.simpleMessage("ऐप थीम"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("कल"),
    "tpcl": MessageLookupByLibrary.simpleMessage("लक्ष्य प्रकार चुनें"),
    "turnOff": MessageLookupByLibrary.simpleMessage("बंद करें"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("पासकोड बंद करें"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "क्या आप वाकई पासकोड बंद करना चाहते हैं? इससे ऐप की सुरक्षा कम हो जाएगी।",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "पासकोड बंद करें?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("पासकोड चालू करें"),
    "tx": MessageLookupByLibrary.simpleMessage("टेक्स्ट दिखाएँ"),
    "udalit": MessageLookupByLibrary.simpleMessage("हटाएँ"),
    "udlz": MessageLookupByLibrary.simpleMessage("कार्य हटाएँ?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "पहले से खाता है?\nलॉग इन करने के लिए क्लिक करें",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage("अधूरे कार्य"),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("सेवा की शर्तें"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("पंजीकरण सफल!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*उपयोगकर्ता नाम एक अनोखा, आसानी से याद रहने वाला नाम है जो ईमेल पते की जगह उपयोग होता है।",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("उपयोगकर्ता नाम"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("कार्य सूचनाएँ"),
    "uvedv": MessageLookupByLibrary.simpleMessage("सूचनाएँ"),
    "vbdt": MessageLookupByLibrary.simpleMessage("तारीख चुनें"),
    "vbtar": MessageLookupByLibrary.simpleMessage("योजना चुनें:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("नाम दर्ज करें"),
    "vdteml": MessageLookupByLibrary.simpleMessage("उपयोगकर्ता नाम दर्ज करें"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("नाम दर्ज करें"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("कल"),
    "vib": MessageLookupByLibrary.simpleMessage("वाइब्रेशन"),
    "viti": MessageLookupByLibrary.simpleMessage("लॉग आउट"),
    "voivsv": MessageLookupByLibrary.simpleMessage("अपने खाते में लॉग इन करें"),
    "vps": MessageLookupByLibrary.simpleMessage("राशि दर्ज करें"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "राशि दर्ज करें और मुद्रा चुनने के लिए\n\'\$\' पर क्लिक करें",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("समय: "),
    "vs": MessageLookupByLibrary.simpleMessage("रविवार"),
    "vs2": MessageLookupByLibrary.simpleMessage("रवि"),
    "vt": MessageLookupByLibrary.simpleMessage("मंगलवार"),
    "vt2": MessageLookupByLibrary.simpleMessage("मंगल"),
    "vti": MessageLookupByLibrary.simpleMessage("लॉग इन"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("राशि दर्ज करें"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("प्रश्न दर्ज करें"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("मान दर्ज करें"),
    "vvnap": MessageLookupByLibrary.simpleMessage("समय चुनें"),
    "vvpv": MessageLookupByLibrary.simpleMessage(
      "नीचे दिए गए फ़ील्ड में दर्ज करें",
    ),
    "w": MessageLookupByLibrary.simpleMessage("सफ़ेद"),
    "w1": MessageLookupByLibrary.simpleMessage("और संभावनाएँ"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "कोई सीमा नहीं। आंकड़े। wave AI।\nऔर यह सब w+ सदस्यता में शामिल है।",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("w+ पर जाएँ"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "बाहरी Ai को wave से कनेक्ट करें",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage(
      "क्या आप एक और बनाना चाहते हैं?",
    ),
    "wrongPin": MessageLookupByLibrary.simpleMessage("गलत PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "यह क्या है? यह हमारी स्वनिर्धारित ws1.1 एन्क्रिप्शन प्रणाली है, जो आपके व्यक्तिगत डेटा को निगरानी से बचाती है।",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("हाँ"),
    "yesido": MessageLookupByLibrary.simpleMessage("हाँ, मैंने लिख लिया है"),
    "yrnm": MessageLookupByLibrary.simpleMessage("आपका नाम क्या है?"),
    "zad": MessageLookupByLibrary.simpleMessage("कार्य"),
    "zadach": MessageLookupByLibrary.simpleMessage("कार्य: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "एक प्रश्न पूछें\nऔर हम जल्द से जल्द\nउत्तर देंगे",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("पिन"),
    "zakzad": MessageLookupByLibrary.simpleMessage("बंद\nकार्य"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "यह उपयोगकर्ता नाम पहले से लिया जा चुका है, कृपया दूसरा चुनें!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("आपका इमोजी यहाँ"),
    "zgd": MessageLookupByLibrary.simpleMessage("प्रति वर्ष"),
    "zmc": MessageLookupByLibrary.simpleMessage("प्रति माह"),
    "znd": MessageLookupByLibrary.simpleMessage("प्रति सप्ताह"),
    "zv": MessageLookupByLibrary.simpleMessage("ध्वनि"),
  };
}
