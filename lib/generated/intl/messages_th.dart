// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a th locale. All the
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
  String get localeName => 'th';

  static String m0(tip) => "ช่วยฉันกับเคล็ดลับนี้: ${tip}";

  static String m1(name, country) =>
      "เข้าสู่ระบบใหม่: ${name}, ${country} เป็นคุณหรือไม่?";

  static String m2(name) => "เข้าสู่ระบบใหม่: ${name} เป็นคุณหรือไม่?";

  static String m3(days) =>
      "${Intl.plural(days, other: 'การสมัคร Plus ของคุณจะสิ้นสุดใน ${days} วัน')}";

  static String m4(count) => "${count} เดือน";

  static String m5(price) => "${price} ⭐️/เดือน";

  static String m6(count) => "${count} Stars";

  static String m7(pct) => "เหลือ ${pct}% ทำอีก 1–2 งานวันนี้เพื่อปิดให้จบ";

  static String m8(avg, count) =>
      "เงินฝากเฉลี่ย ≈ ${avg} อีกประมาณ ${count} ครั้งแบบนั้น";

  static String m9(days) =>
      "เหลือ ${days} วัน ก้าวเล็กๆ ทุกวันไล่ทันเร็วกว่าแรงระเบิดครั้งใหญ่";

  static String m10(left) => "เหลือ ${left} อัปเดตวันที่หรือเพิ่มเงินฝากประจำ";

  static String m11(days, pct) =>
      "เหลือ ${days} วัน ความคืบหน้า ${pct}% เลือกงานสำคัญหนึ่งอย่างสำหรับวันนี้";

  static String m12(left) =>
      "เหลือ ${left} ฝากเท่าไหร่วันนี้ก็ยังช่วยให้คืบหน้า";

  static String m13(pct) =>
      "ความคืบหน้า ${pct}% ก้าวเล็กวันนี้ดีกว่าแผนที่สมบูรณ์แบบ";

  static String m14(pct) =>
      "งานเสร็จแล้วแต่ความคืบหน้า ${pct}% เพิ่มขั้นใหม่เพื่อรักษาโมเมนตัม";

  static String m15(current, total) => "เคล็ดลับ ${current} จาก ${total}";

  static String m16(pct, peak) =>
      "ผลิตภาพ ${pct}% คุณมักแข็งแรงกว่าในช่วง “${peak}” — จัดงานสำคัญไว้ตอนนั้น";

  static String m17(days, perDay, pct) =>
      "เหลือ ${days} วัน ≈ ${perDay}/วัน (ความคืบหน้า ${pct}%)";

  static String m18(pct) =>
      "ความคืบหน้า ${pct}% ความสม่ำเสมอดีกว่าฝากก้อนใหญ่เป็นครั้งคราว";

  static String m19(days) =>
      "สตรีค ${days} วัน อย่าให้ขาด: งานเล็กหนึ่งชิ้นวันนี้ก็พอ";

  static String m20(pct, peak, day) =>
      "ผลิตภาพ ${pct}% พีค: ${peak} วันที่ดีที่สุด: ${day} รักษาจังหวะนี้ไว้";

  static String m21(done, total) =>
      "ปิดแล้ว ${done} จาก ${total} ตัดรายการหรือเลื่อนงานส่วนเกิน — งานน้อยลง อัตราปิดสูงขึ้น";

  static String m22(version) => "เวอร์ชัน ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("เพิ่มงานแล้ว"),
    "addGoal": MessageLookupByLibrary.simpleMessage("เพิ่มเป้าหมาย"),
    "aiReading": MessageLookupByLibrary.simpleMessage("กำลังอ่าน…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "คัดลอกการตั้งค่า WAVE AI แล้ว",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("กำลังคิด…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("ใช้งานอยู่"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "API นี้มีไว้สำหรับไคลเอนต์ Ai ภายนอกและบริการภายนอกที่เชื่อมต่อกับ wave ได้",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "สร้างคีย์ API ไม่สำเร็จ",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "เก็บคีย์ API เป็นความลับ ผู้ที่มีคีย์อาจเข้าถึงบัญชี wave ของคุณได้",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("คีย์ API พร้อมแล้ว"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "บันทึกอย่างปลอดภัยบนอุปกรณ์นี้และคัดลอกไปยังคลิปบอร์ดแล้ว",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("สิทธิ์ API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "เลือกว่าผู้ช่วย Ai ของคุณทำอะไรกับบัญชี WAVE ได้บ้าง",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("ใช้งานอยู่"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("ปิด"),
    "apr": MessageLookupByLibrary.simpleMessage("เม.ย."),
    "apr1": MessageLookupByLibrary.simpleMessage("เมษายน"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("ส.ค."),
    "aug1": MessageLookupByLibrary.simpleMessage("สิงหาคม"),
    "autoLock": MessageLookupByLibrary.simpleMessage("ล็อกอัตโนมัติ"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("หลัง 5 ชั่วโมง"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage("หลัง 5 นาที"),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("ทันที"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("หลัง 1 ชั่วโมง"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("หลัง 1 นาที"),
    "avtprod": MessageLookupByLibrary.simpleMessage("ต่ออายุอัตโนมัติ"),
    "bez": MessageLookupByLibrary.simpleMessage(" - งานและเป้าหมายไม่จำกัด"),
    "bezv": MessageLookupByLibrary.simpleMessage("ความปลอดภัย"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("ไม่ใช่ สิ้นสุดเซสชัน"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("ไป"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("ต่ออายุ"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "การสมัคร Plus ของคุณสิ้นสุดแล้ว",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "การสมัคร Plus ของคุณสิ้นสุดวันนี้",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("ไม่มีการเตือน"),
    "canSkip": MessageLookupByLibrary.simpleMessage("ข้ามได้"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("เปลี่ยนรหัสผ่าน"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "คัดลอกการตั้งค่า ChatGPT Actions แล้ว",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("ช่วยอะไรได้บ้าง?"),
    "cht": MessageLookupByLibrary.simpleMessage("พฤหัสบดี"),
    "cht2": MessageLookupByLibrary.simpleMessage("พฤ."),
    "chtvhd": MessageLookupByLibrary.simpleMessage("สิ่งที่รวมในการสมัคร:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage("คุณสะสมไปแล้วเท่าไหร่?"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "คัดลอกการตั้งค่า CLI แล้ว",
    ),
    "clol": MessageLookupByLibrary.simpleMessage("คุณอยากออมเท่าไหร่?"),
    "copy": MessageLookupByLibrary.simpleMessage("คัดลอก"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("วางลงในแชท Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("คัดลอกการตั้งค่า Ai"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT ในเบราว์เซอร์",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "คัดลอกการตั้งค่า ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage(
      "คัดลอกการตั้งค่า CLI",
    ),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "คัดลอกการตั้งค่า MCP",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("สร้างบัญชี"),
    "d": MessageLookupByLibrary.simpleMessage("มืด"),
    "danzah": MessageLookupByLibrary.simpleMessage("ข้อมูลได้รับการปกป้อง"),
    "dat": MessageLookupByLibrary.simpleMessage("วันที่: "),
    "day": MessageLookupByLibrary.simpleMessage("กลางวัน"),
    "days": MessageLookupByLibrary.simpleMessage("วัน\nติดต่อกัน"),
    "db": MessageLookupByLibrary.simpleMessage("เพิ่ม"),
    "dd": MessageLookupByLibrary.simpleMessage(" จนถึง "),
    "dec": MessageLookupByLibrary.simpleMessage("ธ.ค."),
    "dec1": MessageLookupByLibrary.simpleMessage("ธันวาคม"),
    "delete": MessageLookupByLibrary.simpleMessage("ลบงานแล้ว"),
    "den": MessageLookupByLibrary.simpleMessage("เป้าหมายเงิน"),
    "devActive": MessageLookupByLibrary.simpleMessage("เซสชันที่ใช้งานอยู่"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "สิ้นสุดเซสชันที่ไม่ใช้งานโดยอัตโนมัติหลังจาก",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("ประเทศ"),
    "devCreated": MessageLookupByLibrary.simpleMessage("เข้าสู่ระบบครั้งแรก"),
    "devEnd": MessageLookupByLibrary.simpleMessage("สิ้นสุดเซสชัน"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "สิ้นสุดเซสชันนี้? คุณจะต้องเข้าสู่ระบบใหม่บนอุปกรณ์นั้น",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "สิ้นสุดเซสชันอื่นทั้งหมด",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "สิ้นสุดเซสชันอื่นทั้งหมด? คุณจะต้องเข้าสู่ระบบใหม่บนอุปกรณ์เหล่านั้น",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("กิจกรรมล่าสุด"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 เดือน"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 เดือน"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 เดือน"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "ไม่มีเซสชันอื่นที่ใช้งานอยู่",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("ปิด"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("เปิด"),
    "devOnline": MessageLookupByLibrary.simpleMessage("ออนไลน์"),
    "devThis": MessageLookupByLibrary.simpleMessage("อุปกรณ์นี้"),
    "devTitle": MessageLookupByLibrary.simpleMessage("อุปกรณ์"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage("โหลดเซสชันไม่ได้"),
    "devUnknown": MessageLookupByLibrary.simpleMessage("ไม่ทราบ"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 สัปดาห์"),
    "dkhk": MessageLookupByLibrary.simpleMessage("จนถึงวันไหนที่คุณอยากออม"),
    "dlt": MessageLookupByLibrary.simpleMessage("ลบบัญชี"),
    "dob": MessageLookupByLibrary.simpleMessage("เพิ่มงาน"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "เพิ่มงานแรก\nสำหรับเป้าหมายของคุณ",
    ),
    "done": MessageLookupByLibrary.simpleMessage("เสร็จสิ้น"),
    "dup": MessageLookupByLibrary.simpleMessage("ทำซ้ำ"),
    "duptond": MessageLookupByLibrary.simpleMessage("ทำซ้ำไปวันถัดไป"),
    "em": MessageLookupByLibrary.simpleMessage("เลือกอีโมจิ"),
    "emailBody": MessageLookupByLibrary.simpleMessage("สวัสดี,"),
    "eml": MessageLookupByLibrary.simpleMessage("ชื่อผู้ใช้ของคุณ"),
    "en": MessageLookupByLibrary.simpleMessage("อังกฤษ"),
    "enable": MessageLookupByLibrary.simpleMessage("เปิด"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "คุณสามารถใช้ Touch ID หรือ Face ID แทนการใส่รหัสผ่านได้",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "เปิดไบโอเมตริกซ์?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("ใส่ PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "เกิดข้อผิดพลาด กรุณาลองใหม่ภายหลัง",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("เย็น"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("สำรวจ"),
    "feb": MessageLookupByLibrary.simpleMessage("ก.พ."),
    "feb1": MessageLookupByLibrary.simpleMessage("กุมภาพันธ์"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("สร้างคีย์ API"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "ไม่พบการ์ดเป้าหมายบนหน้าหลัก",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "จนถึงวันไหนที่คุณอยากบรรลุ",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("เป้าหมาย"),
    "goalReady": MessageLookupByLibrary.simpleMessage("เป้าหมายพร้อมแล้ว"),
    "goals": MessageLookupByLibrary.simpleMessage("เป้าหมายของฉัน"),
    "hello": MessageLookupByLibrary.simpleMessage("สวัสดี!"),
    "high": MessageLookupByLibrary.simpleMessage("สูง"),
    "history": MessageLookupByLibrary.simpleMessage("ประวัติ"),
    "hlp": MessageLookupByLibrary.simpleMessage("ช่วยเหลือ"),
    "hr": MessageLookupByLibrary.simpleMessage("เป้าหมายของคุณจะอยู่ที่นี่"),
    "ikn": MessageLookupByLibrary.simpleMessage("ไอคอนแอป"),
    "importance": MessageLookupByLibrary.simpleMessage("ความสำคัญ"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "หากมีปัญหาเกี่ยวกับอินเทอร์เน็ตและคำขอ\nหรือมีคำขอจำนวนมากมาก\nคำตอบสำหรับคำถามของคุณ\nอาจใช้เวลา 5 ถึง 30 วันหรือมากกว่า",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("ประวัติแชท"),
    "istorp": MessageLookupByLibrary.simpleMessage("ประวัติว่างเปล่า"),
    "istr": MessageLookupByLibrary.simpleMessage("ประวัติการเติม"),
    "izmen": MessageLookupByLibrary.simpleMessage("แก้ไข"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("แก้ไขงาน"),
    "izuch": MessageLookupByLibrary.simpleMessage(
      "เรียนรู้เพิ่มเติมเกี่ยวกับ w+",
    ),
    "jan": MessageLookupByLibrary.simpleMessage("ม.ค."),
    "jan1": MessageLookupByLibrary.simpleMessage("มกราคม"),
    "jir": MessageLookupByLibrary.simpleMessage("ตัวหนา"),
    "jul": MessageLookupByLibrary.simpleMessage("ก.ค."),
    "jul1": MessageLookupByLibrary.simpleMessage("กรกฎาคม"),
    "jun": MessageLookupByLibrary.simpleMessage("มิ.ย."),
    "jun1": MessageLookupByLibrary.simpleMessage("มิถุนายน"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("ที่จะแสดงข้างชื่อ"),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("ล็อกด้วยรหัสผ่าน"),
    "lngv": MessageLookupByLibrary.simpleMessage("ภาษา"),
    "low": MessageLookupByLibrary.simpleMessage("ต่ำ"),
    "mar": MessageLookupByLibrary.simpleMessage("มี.ค."),
    "mar1": MessageLookupByLibrary.simpleMessage("มีนาคม"),
    "may": MessageLookupByLibrary.simpleMessage("พ.ค."),
    "may1": MessageLookupByLibrary.simpleMessage("พฤษภาคม"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "คัดลอกการตั้งค่า WAVE MCP แล้ว",
    ),
    "md": MessageLookupByLibrary.simpleMessage("สร้างเป้าหมายแล้ว!"),
    "medium": MessageLookupByLibrary.simpleMessage("ปานกลาง"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "จนถึงวันไหนที่คุณอยากออม",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("พร้อมออมแล้ว"),
    "morn": MessageLookupByLibrary.simpleMessage("เช้า"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "เลือกช่องทาง\nที่คุณจะ\nติดต่อเรา",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("สะสม"),
    "nakbols": MessageLookupByLibrary.simpleMessage("ออมเกินที่ต้องการแล้ว"),
    "name": MessageLookupByLibrary.simpleMessage("ชื่อ"),
    "nap": MessageLookupByLibrary.simpleMessage("การเตือน"),
    "napozad": MessageLookupByLibrary.simpleMessage("เตือนงาน"),
    "naz": MessageLookupByLibrary.simpleMessage("กรอกชื่อเป้าหมาย"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสเดิม",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("ยังไม่มีการเติม"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "ยังไม่มีบัญชี?\nแตะเพื่อสร้าง",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("รหัสผ่านไม่ถูกต้อง"),
    "newchat": MessageLookupByLibrary.simpleMessage("แชทใหม่"),
    "newdial": MessageLookupByLibrary.simpleMessage("บทสนทนาใหม่"),
    "ng": MessageLookupByLibrary.simpleMessage("แตะตัวเลือกที่ต้องการ"),
    "nhv": MessageLookupByLibrary.simpleMessage("แตะเพื่อเลือก"),
    "night": MessageLookupByLibrary.simpleMessage("กลางคืน"),
    "nml": MessageLookupByLibrary.simpleMessage("ไม่มีชื่อผู้ใช้"),
    "nnm": MessageLookupByLibrary.simpleMessage("ไม่มีชื่อ"),
    "no": MessageLookupByLibrary.simpleMessage("ไม่"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("ยังไม่มีคีย์ API"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "เว้นว่างหากไม่มีความสำคัญ",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("ไม่มีงานในสัปดาห์นี้"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "ไม่มีงานที่ยังไม่เสร็จ",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("ไว้ทีหลัง"),
    "nov": MessageLookupByLibrary.simpleMessage("พ.ย."),
    "nov1": MessageLookupByLibrary.simpleMessage("พฤศจิกายน"),
    "novprl": MessageLookupByLibrary.simpleMessage("รหัสผ่านใหม่"),
    "nstrt": MessageLookupByLibrary.simpleMessage("ปรับแต่งแอป"),
    "ntreb": MessageLookupByLibrary.simpleMessage("ไม่จำเป็นต้องมีสัญลักษณ์ @"),
    "nvzad": MessageLookupByLibrary.simpleMessage("งานใหม่"),
    "nz": MessageLookupByLibrary.simpleMessage("ไม่มีงาน"),
    "nzzad": MessageLookupByLibrary.simpleMessage("ชื่องาน"),
    "ob": MessageLookupByLibrary.simpleMessage("เป้าหมายทั่วไป"),
    "obzorak": MessageLookupByLibrary.simpleMessage("ภาพรวมกิจกรรม"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("ล้างทั้งหมด"),
    "oct": MessageLookupByLibrary.simpleMessage("ต.ค."),
    "oct1": MessageLookupByLibrary.simpleMessage("ตุลาคม"),
    "ofrv": MessageLookupByLibrary.simpleMessage("การออกแบบ"),
    "ok": MessageLookupByLibrary.simpleMessage("ตกลง"),
    "okonchn": MessageLookupByLibrary.simpleMessage("วันสิ้นสุด - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "ข้อมูลทั้งหมดของคุณได้รับการปกป้องด้วยการเข้ารหัสแบบ end-to-end ws1.1\n\nการเข้ารหัสเกิดขึ้นบนอุปกรณ์ของคุณก่อนส่งไปยังคลาวด์ เซิร์ฟเวอร์ wave เห็นเพียงสตริงอักขระแบบสุ่ม",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("ชำระเงิน"),
    "ot": MessageLookupByLibrary.simpleMessage("ยกเลิก"),
    "otkrp": MessageLookupByLibrary.simpleMessage("เลิกปักหมุด"),
    "otnt": MessageLookupByLibrary.simpleMessage("ถอน"),
    "pcht": MessageLookupByLibrary.simpleMessage("อีเมล"),
    "pdcb": MessageLookupByLibrary.simpleMessage("ให้เหมาะกับคุณ"),
    "pdrbn": MessageLookupByLibrary.simpleMessage("ดูข้อมูลเพิ่มเติมได้ที่นี่"),
    "pdtlic": MessageLookupByLibrary.simpleMessage("ยืนยันตัวตน"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "สิทธิ์การเตือนแบบตรงเวลา — เพื่อให้การแจ้งเตือนมาถึงตามที่ตั้งไว้",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "สิทธิ์การทำงานพื้นหลัง — บนบางอุปกรณ์ การเตือนอาจไม่ทำงานหากไม่มีสิทธิ์นี้",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "ระบบกำลังจะขอสิทธิ์สามอย่าง จำเป็นเพื่อให้การเตือนงานมาถึงตรงเวลาและทำงานถูกต้อง",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "เราไม่ใช้สิทธิ์เหล่านี้ในทางไม่ดี — จำเป็นเฉพาะเพื่อให้การเตือนทำงานได้ถูกต้อง",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "สิทธิ์การแจ้งเตือน — เพื่อให้คุณได้รับการเตือน",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("เข้าใจแล้ว"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("โปรดทราบ!"),
    "permRead": MessageLookupByLibrary.simpleMessage("อ่าน"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("อ่านเป้าหมาย"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "ดูเป้าหมายทั่วไปและเป้าหมายเงิน",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("อ่านสถิติ"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "ดูความคืบหน้าของคุณ",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("อ่านงาน"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "ดูงานและตัววางแผนของคุณ",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("เขียน"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("จัดการเป้าหมาย"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "สร้าง แก้ไข ลบ และปักหมุดเป้าหมาย",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("จัดการงาน"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "สร้าง แก้ไข ลบ และทำงานให้เสร็จ",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("คีย์ API ส่วนตัว"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN ไม่ตรงกัน ลองอีกครั้ง",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("จุดพีค\nของกิจกรรม"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 ปี"),
    "planner": MessageLookupByLibrary.simpleMessage("ตัววางแผน"),
    "pltknf": MessageLookupByLibrary.simpleMessage("นโยบายความเป็นส่วนตัว"),
    "pn": MessageLookupByLibrary.simpleMessage("จันทร์"),
    "pn1": MessageLookupByLibrary.simpleMessage("เป้าหมาย"),
    "pn2": MessageLookupByLibrary.simpleMessage("จ."),
    "pod": MessageLookupByLibrary.simpleMessage("แชร์"),
    "polnn": MessageLookupByLibrary.simpleMessage("ไม่พบผู้ใช้"),
    "pop": MessageLookupByLibrary.simpleMessage("เติม"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "หากยืนยัน การกระทำนี้จะลบข้อมูลทั้งหมดของคุณ",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "หากยืนยัน คุณจะออกจากบัญชีนี้ บัญชีจะไม่ถูกลบและข้อมูลจะไม่หาย",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "จดชื่อผู้ใช้และรหัสผ่านไว้;\nหากคุณทำข้อมูลนี้หาย คุณจะ\nไม่สามารถเข้าถึงบัญชีได้",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "คุณจด\nชื่อผู้ใช้และรหัสผ่านแล้วหรือยัง?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "หากคุณทำชื่อผู้ใช้ รหัสผ่าน หรือทั้งสองอย่างหาย คุณจะไม่สามารถเข้าสู่ระบบหรือกู้ข้อมูลได้ ดังนั้นเราแนะนำให้จดไว้เพื่อไม่เสียการเข้าถึง เมื่อกดปุ่ม คุณยืนยันว่าคุณรับผิดชอบในการดูแลข้อมูลและเข้าถึงได้ทุกเมื่อ",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("เกี่ยวกับแอป"),
    "prl": MessageLookupByLibrary.simpleMessage("รหัสผ่าน"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("ดำเนินการต่อ"),
    "prochl": MessageLookupByLibrary.simpleMessage("วันที่ผ่านมา"),
    "produc": MessageLookupByLibrary.simpleMessage("ผลิตภาพ"),
    "producday": MessageLookupByLibrary.simpleMessage("วัน\nที่มีผลผลิต"),
    "producmonth": MessageLookupByLibrary.simpleMessage("เดือน\nที่มีผลผลิต"),
    "profile": MessageLookupByLibrary.simpleMessage("โปรไฟล์"),
    "pt": MessageLookupByLibrary.simpleMessage("ศุกร์"),
    "pt2": MessageLookupByLibrary.simpleMessage("ศ."),
    "ptpr": MessageLookupByLibrary.simpleMessage("รูปโปรไฟล์"),
    "pushBody": MessageLookupByLibrary.simpleMessage("คุณมีงานที่กำหนดไว้"),
    "pushTitle": MessageLookupByLibrary.simpleMessage("การเตือน wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "อนุญาตการแจ้งเตือนในการตั้งค่าระบบ",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("แก้ไข"),
    "reg": MessageLookupByLibrary.simpleMessage("ลงทะเบียน"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "สร้างคีย์ API ใหม่",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("ใส่ PIN อีกครั้ง"),
    "rus": MessageLookupByLibrary.simpleMessage("รัสเซีย"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("ขนาดข้อความ"),
    "s": MessageLookupByLibrary.simpleMessage("ระบบ"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "บันทึกเป้าหมายไม่ได้ กรุณาลองอีกครั้ง",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("เสาร์"),
    "sb2": MessageLookupByLibrary.simpleMessage("ส."),
    "sd": MessageLookupByLibrary.simpleMessage("📅 กำหนดเวลา:"),
    "seg": MessageLookupByLibrary.simpleMessage("วันนี้"),
    "selectDate": MessageLookupByLibrary.simpleMessage("เลือกวันที่"),
    "selectImportance": MessageLookupByLibrary.simpleMessage("เลือกความสำคัญ"),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "เลือกวิธีการชำระเงิน",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("เลือกวันและเวลา"),
    "sep": MessageLookupByLibrary.simpleMessage("ก.ย."),
    "sep1": MessageLookupByLibrary.simpleMessage("กันยายน"),
    "setPin": MessageLookupByLibrary.simpleMessage("ตั้ง PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 เป้าหมาย:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("แชร์กับ Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("ข้าม"),
    "skop": MessageLookupByLibrary.simpleMessage("คัดลอกไปยังคลิปบอร์ดแล้ว"),
    "smen": MessageLookupByLibrary.simpleMessage("เปลี่ยน"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 เป้าหมายสะสม"),
    "sox": MessageLookupByLibrary.simpleMessage("บันทึก"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 ความคืบหน้า:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("วิธีการชำระเงิน"),
    "sr": MessageLookupByLibrary.simpleMessage("พุธ"),
    "sr2": MessageLookupByLibrary.simpleMessage("พ."),
    "srttkst": MessageLookupByLibrary.simpleMessage("การเตือน"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("สถิติ"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - สถิติพร้อม Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("การตั้งค่าแอป"),
    "sub": MessageLookupByLibrary.simpleMessage("การสมัครสมาชิก"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 สะสมแล้ว"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("ปัดเพื่อเพิ่ม"),
    "tdy": MessageLookupByLibrary.simpleMessage("วันนี้เวลา"),
    "tekprl": MessageLookupByLibrary.simpleMessage("รหัสผ่านปัจจุบัน"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("ช่อง Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("ใกล้แล้ว"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("ตามจังหวะของคุณ"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("ช้ากว่าจังหวะ"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("แบ่งย่อย"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "เพิ่ม 3 งานเล็กสัปดาห์นี้ — เป้าหมายจะจับต้องได้",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("เลยกำหนดแล้ว"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "อัปเดตวันที่หรือเร่งให้เร็วขึ้น กำหนดสั้นที่สมจริงดีกว่าไม่มีกำหนด",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("ใกล้กำหนด"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("ครบกำหนดวันนี้"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("ฝากครั้งแรก"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "เริ่มด้วยจำนวนเล็กน้อยวันนี้ — นิสัยสำคัญกว่าขนาด",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("เป้าหมายสำเร็จ"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "เยี่ยมมาก รักษาพฤติกรรม: เริ่มเป้าหมายคล้ายกันด้วยจังหวะเดิม",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("รักษาจังหวะ"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("เคล็ดลับ"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage("ต้องการขั้นถัดไป"),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("เคล็ดลับช่วงเวลา"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("แผนถึงวันที่"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("เงียบอยู่นี่"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "ยังไม่มีงานในช่วงนี้ เพิ่ม 2–3 งานในตัววางแผนเพื่อปลุกสถิติ",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage("ฝากสม่ำเสมอ"),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("โหมดสตรีค"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("ช่วงแข็งแกร่ง"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("ถึงเป้าแล้ว"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "คุณถึงเป้าแล้ว ฉลองสักหน่อย แล้วตั้งหลักไมล์เงินถัดไป",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("เปิดไว้มากเกินไป"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("พรุ่งนี้เวลา"),
    "tmv": MessageLookupByLibrary.simpleMessage("ธีมแอป"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("พรุ่งนี้"),
    "tpcl": MessageLookupByLibrary.simpleMessage("เลือกประเภทเป้าหมาย"),
    "turnOff": MessageLookupByLibrary.simpleMessage("ปิด"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("ปิดรหัสผ่าน"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "แน่ใจหรือว่าต้องการปิดรหัสผ่าน? จะทำให้ความปลอดภัยของแอปน้อยลง",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "ปิดรหัสผ่าน?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("เปิดรหัสผ่าน"),
    "tx": MessageLookupByLibrary.simpleMessage("แสดงข้อความ"),
    "udalit": MessageLookupByLibrary.simpleMessage("ลบ"),
    "udlz": MessageLookupByLibrary.simpleMessage("ลบงาน?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "มีบัญชีอยู่แล้ว?\nแตะเพื่อเข้าสู่ระบบ",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "งานที่ยังไม่เสร็จ",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("เงื่อนไขการให้บริการ"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("ลงทะเบียนสำเร็จ!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*ชื่อผู้ใช้คือชื่อเฉพาะที่จำง่าย ใช้แทนที่อยู่อีเมล",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("ชื่อผู้ใช้"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("การแจ้งเตือนงาน"),
    "uvedv": MessageLookupByLibrary.simpleMessage("การแจ้งเตือน"),
    "vbdt": MessageLookupByLibrary.simpleMessage("เลือกวันที่"),
    "vbtar": MessageLookupByLibrary.simpleMessage("เลือกแพ็กเกจ:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("กรอกชื่อ"),
    "vdteml": MessageLookupByLibrary.simpleMessage("กรอกชื่อผู้ใช้"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("กรอกชื่อ"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("เมื่อวาน"),
    "vib": MessageLookupByLibrary.simpleMessage("การสั่น"),
    "viti": MessageLookupByLibrary.simpleMessage("ออกจากระบบ"),
    "voivsv": MessageLookupByLibrary.simpleMessage("เข้าสู่ระบบบัญชีของคุณ"),
    "vps": MessageLookupByLibrary.simpleMessage("กรอกจำนวนเงิน"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "กรอกจำนวนเงินแล้วแตะ \'\$\'\nเพื่อเลือกสกุลเงิน",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("เวลา: "),
    "vs": MessageLookupByLibrary.simpleMessage("อาทิตย์"),
    "vs2": MessageLookupByLibrary.simpleMessage("อา."),
    "vt": MessageLookupByLibrary.simpleMessage("อังคาร"),
    "vt2": MessageLookupByLibrary.simpleMessage("อ."),
    "vti": MessageLookupByLibrary.simpleMessage("เข้าสู่ระบบ"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("กรอกจำนวนเงิน"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("กรอกคำถาม"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("กรอกค่า"),
    "vvnap": MessageLookupByLibrary.simpleMessage("เลือกเวลา"),
    "vvpv": MessageLookupByLibrary.simpleMessage("กรอกในช่องด้านล่าง"),
    "w": MessageLookupByLibrary.simpleMessage("สว่าง"),
    "w1": MessageLookupByLibrary.simpleMessage("ความเป็นไปได้มากขึ้น"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "ไม่จำกัด สถิติ wave AI\nและทั้งหมดนี้รวมในการสมัคร w+",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("เปลี่ยนไปใช้ w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "เชื่อม Ai ภายนอกกับ wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("อยากสร้างอีกอันไหม?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PIN ผิด"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "นี่คืออะไร? ระบบเข้ารหัส ws1.1 ของเราเอง ปกป้องข้อมูลส่วนตัวจากการสอดส่อง",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("ใช่"),
    "yesido": MessageLookupByLibrary.simpleMessage("ใช่ ฉันจดไว้แล้ว"),
    "yrnm": MessageLookupByLibrary.simpleMessage("คุณชื่ออะไร?"),
    "zad": MessageLookupByLibrary.simpleMessage("งาน"),
    "zadach": MessageLookupByLibrary.simpleMessage("งาน: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "ถามคำถาม\nแล้วเราจะตอบ\nโดยเร็วที่สุด",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("ปักหมุด"),
    "zakzad": MessageLookupByLibrary.simpleMessage("งาน\nที่ปิดแล้ว"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "ชื่อผู้ใช้นี้ถูกใช้แล้ว กรุณาเลือกชื่ออื่น!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("อีโมจิของคุณอยู่ตรงนี้"),
    "zgd": MessageLookupByLibrary.simpleMessage("ต่อปี"),
    "zmc": MessageLookupByLibrary.simpleMessage("ต่อเดือน"),
    "znd": MessageLookupByLibrary.simpleMessage("ต่อสัปดาห์"),
    "zv": MessageLookupByLibrary.simpleMessage("เสียง"),
  };
}
