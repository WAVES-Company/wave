// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ko locale. All the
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
  String get localeName => 'ko';

  static String m0(tip) => "이 팁 도와줘: ${tip}";

  static String m1(name, country) => "새 로그인: ${name}, ${country}. 본인인가요?";

  static String m2(name) => "새 로그인: ${name}. 본인인가요?";

  static String m3(days) =>
      "${Intl.plural(days, other: 'Plus 구독이 ${days}일 후 종료됩니다')}";

  static String m4(count) => "${count}개월";

  static String m5(price) => "${price} ⭐️/월";

  static String m6(count) => "${count} Stars";

  static String m7(pct) => "${pct}% 남음. 오늘 1~2개 할 일을 끝내 마무리하세요.";

  static String m8(avg, count) => "평균 입금 ≈ ${avg}. 비슷하게 약 ${count}번 더.";

  static String m9(days) => "${days}일 남음. 매일 작은 걸음이 큰 몰아치기보다 빠릅니다.";

  static String m10(left) => "${left} 남음. 날짜를 수정하거나 정기 입금을 늘리세요.";

  static String m11(days, pct) =>
      "${days}일 남음, 진행 ${pct}%. 오늘 핵심 할 일 하나를 고르세요.";

  static String m12(left) => "${left} 남음. 오늘 아무 입금이나 진전입니다.";

  static String m13(pct) => "진행 ${pct}%. 완벽한 계획보다 오늘의 작은 한 걸음.";

  static String m14(pct) => "할 일은 끝났지만 진행은 ${pct}%입니다. 흐름을 유지하려면 새 단계를 추가하세요.";

  static String m15(current, total) => "팁 ${current} / ${total}";

  static String m16(pct, peak) =>
      "생산성 ${pct}%. 보통 “${peak}”에 강합니다 — 중요한 일은 그때 하세요.";

  static String m17(days, perDay, pct) =>
      "${days}일 남음. ≈ ${perDay}/일 (진행 ${pct}%).";

  static String m18(pct) => "진행 ${pct}%. 가끔 큰 입금보다 꾸준함이 이깁니다.";

  static String m19(days) => "${days}일 연속. 끊지 마세요: 오늘 작은 할 일 하나면 충분합니다.";

  static String m20(pct, peak, day) =>
      "생산성 ${pct}%. 피크: ${peak}, 최고의 날: ${day}. 이 리듬을 유지하세요.";

  static String m21(done, total) =>
      "${total}중 ${done} 완료. 목록을 줄이거나 여분을 재배치 — 할 일은 적게, 완료율은 높게.";

  static String m22(version) => "버전 ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("할 일이 추가되었습니다"),
    "addGoal": MessageLookupByLibrary.simpleMessage("목표 추가"),
    "aiReading": MessageLookupByLibrary.simpleMessage("읽는 중…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage("WAVE AI 설정 복사됨"),
    "aiThinking": MessageLookupByLibrary.simpleMessage("생각 중…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("활성"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "이 API는 wave에 연결할 수 있는 서드파티 Ai 클라이언트와 외부 서비스용입니다.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage("API 키 생성 실패"),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "API 키는 비공개로 유지하세요. 접근한 사람은 wave 계정에 접근할 수 있습니다.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API 키 준비됨"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "이 기기에 안전하게 저장되었고 클립보드에 복사되었습니다.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API 권한"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Ai 어시스턴트가 WAVE 계정에서 할 수 있는 일을 선택하세요.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("활성"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("끔"),
    "apr": MessageLookupByLibrary.simpleMessage("4월"),
    "apr1": MessageLookupByLibrary.simpleMessage("4월"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("8월"),
    "aug1": MessageLookupByLibrary.simpleMessage("8월"),
    "autoLock": MessageLookupByLibrary.simpleMessage("자동 잠금"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("5시간 후"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage("5분 후"),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("즉시"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("1시간 후"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("1분 후"),
    "avtprod": MessageLookupByLibrary.simpleMessage("자동 갱신"),
    "bez": MessageLookupByLibrary.simpleMessage(" - 할 일과 목표 무제한"),
    "bezv": MessageLookupByLibrary.simpleMessage("보안"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("아니요, 세션 종료"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("열기"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("갱신"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage("Plus 구독이 종료되었습니다"),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage("Plus 구독이 오늘 종료됩니다"),
    "bznp": MessageLookupByLibrary.simpleMessage("알림 없음"),
    "canSkip": MessageLookupByLibrary.simpleMessage("건너뛸 수 있습니다"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("암호 변경"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions 설정 복사됨",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("무엇을 도와드릴까요?"),
    "cht": MessageLookupByLibrary.simpleMessage("목요일"),
    "cht2": MessageLookupByLibrary.simpleMessage("목"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("구독에 포함된 항목:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage("이미 얼마나 모았나요?"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("CLI 설정 복사됨"),
    "clol": MessageLookupByLibrary.simpleMessage("얼마를 모으고 싶나요?"),
    "copy": MessageLookupByLibrary.simpleMessage("복사"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Ai 채팅에 붙여넣기"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Ai 설정 복사"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage("브라우저의 맞춤 GPT"),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions 설정 복사",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("CLI 설정 복사"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("MCP 설정 복사"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("계정 만들기"),
    "d": MessageLookupByLibrary.simpleMessage("다크"),
    "danzah": MessageLookupByLibrary.simpleMessage("데이터 보호됨"),
    "dat": MessageLookupByLibrary.simpleMessage("날짜: "),
    "day": MessageLookupByLibrary.simpleMessage("낮"),
    "days": MessageLookupByLibrary.simpleMessage("일\n연속"),
    "db": MessageLookupByLibrary.simpleMessage("추가"),
    "dd": MessageLookupByLibrary.simpleMessage(" ~ "),
    "dec": MessageLookupByLibrary.simpleMessage("12월"),
    "dec1": MessageLookupByLibrary.simpleMessage("12월"),
    "delete": MessageLookupByLibrary.simpleMessage("할 일이 삭제되었습니다"),
    "den": MessageLookupByLibrary.simpleMessage("저축 목표"),
    "devActive": MessageLookupByLibrary.simpleMessage("활성 세션"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage("비활성 세션 자동 종료"),
    "devCountry": MessageLookupByLibrary.simpleMessage("국가"),
    "devCreated": MessageLookupByLibrary.simpleMessage("첫 로그인"),
    "devEnd": MessageLookupByLibrary.simpleMessage("세션 종료"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "이 세션을 종료할까요? 해당 기기에서 다시 로그인해야 합니다.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage("다른 모든 세션 종료"),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "다른 모든 세션을 종료할까요? 해당 기기에서 다시 로그인해야 합니다.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("마지막 활동"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1개월"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3개월"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6개월"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage("다른 활성 세션 없음"),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("꺼짐"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("켜짐"),
    "devOnline": MessageLookupByLibrary.simpleMessage("온라인"),
    "devThis": MessageLookupByLibrary.simpleMessage("이 기기"),
    "devTitle": MessageLookupByLibrary.simpleMessage("기기"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage("세션을 불러오지 못했습니다"),
    "devUnknown": MessageLookupByLibrary.simpleMessage("알 수 없음"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1주"),
    "dkhk": MessageLookupByLibrary.simpleMessage("언제까지 모을지"),
    "dlt": MessageLookupByLibrary.simpleMessage("계정 삭제"),
    "dob": MessageLookupByLibrary.simpleMessage("할 일 추가"),
    "dobpz": MessageLookupByLibrary.simpleMessage("목표의 첫 할 일을\n추가하세요"),
    "done": MessageLookupByLibrary.simpleMessage("완료"),
    "dup": MessageLookupByLibrary.simpleMessage("복제"),
    "duptond": MessageLookupByLibrary.simpleMessage("다음 날로 복제"),
    "em": MessageLookupByLibrary.simpleMessage("이모지 선택"),
    "emailBody": MessageLookupByLibrary.simpleMessage("안녕하세요,"),
    "eml": MessageLookupByLibrary.simpleMessage("사용자 이름"),
    "en": MessageLookupByLibrary.simpleMessage("영어"),
    "enable": MessageLookupByLibrary.simpleMessage("켜기"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "암호 대신 Touch ID 또는 Face ID를 사용할 수 있습니다.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "생체 인증을 켤까요?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("PIN 입력"),
    "err": MessageLookupByLibrary.simpleMessage("오류가 발생했습니다. 나중에 다시 시도해 주세요"),
    "evn": MessageLookupByLibrary.simpleMessage("저녁"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("살펴보기"),
    "feb": MessageLookupByLibrary.simpleMessage("2월"),
    "feb1": MessageLookupByLibrary.simpleMessage("2월"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("API 키 생성"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "홈 화면에서 목표 카드를 찾지 못했습니다.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage("언제까지 달성할지"),
    "goalLabel": MessageLookupByLibrary.simpleMessage("목표"),
    "goalReady": MessageLookupByLibrary.simpleMessage("목표 준비 완료"),
    "goals": MessageLookupByLibrary.simpleMessage("내 목표"),
    "hello": MessageLookupByLibrary.simpleMessage("안녕하세요!"),
    "high": MessageLookupByLibrary.simpleMessage("높음"),
    "history": MessageLookupByLibrary.simpleMessage("기록"),
    "hlp": MessageLookupByLibrary.simpleMessage("도움말"),
    "hr": MessageLookupByLibrary.simpleMessage("목표가 여기에 표시됩니다"),
    "ikn": MessageLookupByLibrary.simpleMessage("앱 아이콘"),
    "importance": MessageLookupByLibrary.simpleMessage("우선순위"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "인터넷이나 요청에 문제가 있거나\n요청이 매우 많을 경우\n답변에 5~30일 이상 걸릴 수 있습니다.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("채팅 기록"),
    "istorp": MessageLookupByLibrary.simpleMessage("기록이 비어 있습니다"),
    "istr": MessageLookupByLibrary.simpleMessage("입금 기록"),
    "izmen": MessageLookupByLibrary.simpleMessage("편집"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("할 일 편집"),
    "izuch": MessageLookupByLibrary.simpleMessage("w+ 자세히 보기"),
    "jan": MessageLookupByLibrary.simpleMessage("1월"),
    "jan1": MessageLookupByLibrary.simpleMessage("1월"),
    "jir": MessageLookupByLibrary.simpleMessage("굵은 글씨"),
    "jul": MessageLookupByLibrary.simpleMessage("7월"),
    "jul1": MessageLookupByLibrary.simpleMessage("7월"),
    "jun": MessageLookupByLibrary.simpleMessage("6월"),
    "jun1": MessageLookupByLibrary.simpleMessage("6월"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("이름 옆에 표시됩니다"),
    "key": MessageLookupByLibrary.simpleMessage("패스키"),
    "kod": MessageLookupByLibrary.simpleMessage("암호 잠금"),
    "lngv": MessageLookupByLibrary.simpleMessage("언어"),
    "low": MessageLookupByLibrary.simpleMessage("낮음"),
    "mar": MessageLookupByLibrary.simpleMessage("3월"),
    "mar1": MessageLookupByLibrary.simpleMessage("3월"),
    "may": MessageLookupByLibrary.simpleMessage("5월"),
    "may1": MessageLookupByLibrary.simpleMessage("5월"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage("WAVE MCP 설정 복사됨"),
    "md": MessageLookupByLibrary.simpleMessage("목표가 만들어졌습니다!"),
    "medium": MessageLookupByLibrary.simpleMessage("보통"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage("언제까지 모을지"),
    "moneyReady": MessageLookupByLibrary.simpleMessage("저축 준비 완료"),
    "morn": MessageLookupByLibrary.simpleMessage("아침"),
    "msngr": MessageLookupByLibrary.simpleMessage("문의 방법을\n선택해 주세요"),
    "nak": MessageLookupByLibrary.simpleMessage("모으기"),
    "nakbols": MessageLookupByLibrary.simpleMessage("필요 이상으로 모았습니다"),
    "name": MessageLookupByLibrary.simpleMessage("이름"),
    "nap": MessageLookupByLibrary.simpleMessage("리마인더"),
    "napozad": MessageLookupByLibrary.simpleMessage("할 일 리마인더"),
    "naz": MessageLookupByLibrary.simpleMessage("목표 이름 입력"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage("새 비밀번호는 이전과 같을 수 없습니다"),
    "netpop": MessageLookupByLibrary.simpleMessage("입금 없음"),
    "netsoz": MessageLookupByLibrary.simpleMessage("계정이 없나요?\n눌러서 만들기"),
    "nevprl": MessageLookupByLibrary.simpleMessage("비밀번호가 올바르지 않습니다"),
    "newchat": MessageLookupByLibrary.simpleMessage("새 채팅"),
    "newdial": MessageLookupByLibrary.simpleMessage("새 대화"),
    "ng": MessageLookupByLibrary.simpleMessage("원하는 항목을 누르세요"),
    "nhv": MessageLookupByLibrary.simpleMessage("눌러서 선택"),
    "night": MessageLookupByLibrary.simpleMessage("밤"),
    "nml": MessageLookupByLibrary.simpleMessage("사용자 이름 없음"),
    "nnm": MessageLookupByLibrary.simpleMessage("이름 없음"),
    "no": MessageLookupByLibrary.simpleMessage("아니요"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("아직 API 키 없음"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "우선순위가 없으면 비워 두세요",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("이번 주 할 일 없음"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage("미완료 할 일 없음"),
    "notNow": MessageLookupByLibrary.simpleMessage("나중에"),
    "nov": MessageLookupByLibrary.simpleMessage("11월"),
    "nov1": MessageLookupByLibrary.simpleMessage("11월"),
    "novprl": MessageLookupByLibrary.simpleMessage("새 비밀번호"),
    "nstrt": MessageLookupByLibrary.simpleMessage("앱 맞춤 설정"),
    "ntreb": MessageLookupByLibrary.simpleMessage("@ 기호는 필요 없습니다"),
    "nvzad": MessageLookupByLibrary.simpleMessage("새 할 일"),
    "nz": MessageLookupByLibrary.simpleMessage("할 일 없음"),
    "nzzad": MessageLookupByLibrary.simpleMessage("할 일 이름"),
    "ob": MessageLookupByLibrary.simpleMessage("일반 목표"),
    "obzorak": MessageLookupByLibrary.simpleMessage("활동 개요"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("모두 지우기"),
    "oct": MessageLookupByLibrary.simpleMessage("10월"),
    "oct1": MessageLookupByLibrary.simpleMessage("10월"),
    "ofrv": MessageLookupByLibrary.simpleMessage("디자인"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("종료일 - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "모든 데이터는 ws1.1 엔드투엔드 암호화로 보호됩니다.\n\n암호화는 클라우드로 보내기 전 기기에서 로컬로 수행됩니다. wave 서버는 무작위 문자열만 봅니다.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("결제"),
    "ot": MessageLookupByLibrary.simpleMessage("취소"),
    "otkrp": MessageLookupByLibrary.simpleMessage("고정 해제"),
    "otnt": MessageLookupByLibrary.simpleMessage("인출"),
    "pcht": MessageLookupByLibrary.simpleMessage("이메일"),
    "pdcb": MessageLookupByLibrary.simpleMessage("나에게 맞게"),
    "pdrbn": MessageLookupByLibrary.simpleMessage("자세한 내용은 여기를 누르세요"),
    "pdtlic": MessageLookupByLibrary.simpleMessage("신원 확인"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "정확한 알림 — 설정한 시각에 도착하기 위해.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "백그라운드 활동 — 일부 기기에서는 없으면 동작하지 않을 수 있습니다.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "시스템이 세 가지 권한을 요청합니다. 할 일 리마인더가 제때 도착하려면 필요합니다.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "나쁜 용도로 쓰지 않습니다 — 리마인더 작동을 위해서만 사용합니다.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage("알림 — 리마인더를 받기 위해."),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("알겠습니다"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("주의!"),
    "permRead": MessageLookupByLibrary.simpleMessage("읽기"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("목표 읽기"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage("일반·저축 목표 보기"),
    "permReadStats": MessageLookupByLibrary.simpleMessage("통계 읽기"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage("진행 상황 보기"),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("할 일 읽기"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage("할 일과 플래너 보기"),
    "permWrite": MessageLookupByLibrary.simpleMessage("쓰기"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("목표 관리"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "목표 만들기·편집·삭제·고정",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("할 일 관리"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "할 일 만들기·편집·삭제·완료",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("개인 API 키"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN이 일치하지 않습니다. 다시 시도하세요",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("활동\n피크"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1년"),
    "planner": MessageLookupByLibrary.simpleMessage("플래너"),
    "pltknf": MessageLookupByLibrary.simpleMessage("개인정보 처리방침"),
    "pn": MessageLookupByLibrary.simpleMessage("월요일"),
    "pn1": MessageLookupByLibrary.simpleMessage("목표"),
    "pn2": MessageLookupByLibrary.simpleMessage("월"),
    "pod": MessageLookupByLibrary.simpleMessage("공유"),
    "polnn": MessageLookupByLibrary.simpleMessage("사용자를 찾을 수 없습니다"),
    "pop": MessageLookupByLibrary.simpleMessage("추가"),
    "potverudal": MessageLookupByLibrary.simpleMessage("확인하면 모든 데이터가 삭제됩니다."),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "확인하면 이 계정에서 로그아웃합니다. 계정은 삭제되지 않으며 데이터도 유지됩니다.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "사용자 이름과 비밀번호를 적어 두세요.\n잃어버리면 계정에 접근할 수 없습니다.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage("사용자 이름과 비밀번호를\n적어 두었나요?"),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "사용자 이름이나 비밀번호를 잃으면 다시 로그인하거나 데이터를 복구할 수 없습니다. 적어 두는 것을 권장합니다. 버튼을 누르면 데이터 보호 책임을 수락한 것입니다.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("앱 정보"),
    "prl": MessageLookupByLibrary.simpleMessage("비밀번호"),
    "prlot": MessageLookupByLibrary.simpleMessage("비밀번호는 6자 이상이어야 합니다"),
    "pro": MessageLookupByLibrary.simpleMessage("계속"),
    "prochl": MessageLookupByLibrary.simpleMessage("지난 날"),
    "produc": MessageLookupByLibrary.simpleMessage("생산성"),
    "producday": MessageLookupByLibrary.simpleMessage("생산적인\n하루"),
    "producmonth": MessageLookupByLibrary.simpleMessage("생산적인\n달"),
    "profile": MessageLookupByLibrary.simpleMessage("프로필"),
    "pt": MessageLookupByLibrary.simpleMessage("금요일"),
    "pt2": MessageLookupByLibrary.simpleMessage("금"),
    "ptpr": MessageLookupByLibrary.simpleMessage("프로필 사진"),
    "pushBody": MessageLookupByLibrary.simpleMessage("예정된 할 일이 있습니다"),
    "pushTitle": MessageLookupByLibrary.simpleMessage("wave 알림"),
    "razuved": MessageLookupByLibrary.simpleMessage("시스템 설정에서 알림을 허용해 주세요"),
    "rdkt": MessageLookupByLibrary.simpleMessage("편집"),
    "reg": MessageLookupByLibrary.simpleMessage("가입"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage("API 키 다시 생성"),
    "repeatPin": MessageLookupByLibrary.simpleMessage("PIN 다시 입력"),
    "rus": MessageLookupByLibrary.simpleMessage("러시아어"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("글자 크기"),
    "s": MessageLookupByLibrary.simpleMessage("시스템"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "목표를 저장하지 못했습니다. 다시 시도해 주세요.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("토요일"),
    "sb2": MessageLookupByLibrary.simpleMessage("토"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 마감:"),
    "seg": MessageLookupByLibrary.simpleMessage("오늘"),
    "selectDate": MessageLookupByLibrary.simpleMessage("날짜 선택"),
    "selectImportance": MessageLookupByLibrary.simpleMessage("우선순위 선택"),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage("결제 수단 선택"),
    "selectTime": MessageLookupByLibrary.simpleMessage("날짜와 시간 선택"),
    "sep": MessageLookupByLibrary.simpleMessage("9월"),
    "sep1": MessageLookupByLibrary.simpleMessage("9월"),
    "setPin": MessageLookupByLibrary.simpleMessage("PIN 설정"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 목표:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Ai와 공유"),
    "skip": MessageLookupByLibrary.simpleMessage("건너뛰기"),
    "skop": MessageLookupByLibrary.simpleMessage("클립보드에 복사됨"),
    "smen": MessageLookupByLibrary.simpleMessage("변경"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 모을 목표"),
    "sox": MessageLookupByLibrary.simpleMessage("저장"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 진행:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("결제 수단"),
    "sr": MessageLookupByLibrary.simpleMessage("수요일"),
    "sr2": MessageLookupByLibrary.simpleMessage("수"),
    "srttkst": MessageLookupByLibrary.simpleMessage("리마인더"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("통계"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(" - Strike Mode 통계"),
    "sttapp": MessageLookupByLibrary.simpleMessage("앱 설정"),
    "sub": MessageLookupByLibrary.simpleMessage("구독"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 이미 모은 금액"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("밀어서 추가"),
    "tdy": MessageLookupByLibrary.simpleMessage("오늘"),
    "tekprl": MessageLookupByLibrary.simpleMessage("현재 비밀번호"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram 채널 wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("거의 다 왔어요"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("내 속도로"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("페이스 뒤처짐"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("나누기"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "이번 주 작은 할 일 3개를 추가하면 목표가 구체해집니다.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("마감 지남"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "날짜를 수정하거나 속도를 올리세요. 짧고 현실적인 마감이 끝없는 연기보다 낫습니다.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("마감 임박"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("오늘 마감"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("첫 입금"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "오늘 작은 금액부터 — 금액보다 습관이 중요합니다.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("목표 달성"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "잘하셨습니다. 습관을 굳히세요: 비슷한 목표를 같은 속도로 시작해 보세요.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("리듬 유지"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("팁"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage("다음 단계 필요"),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("기간 팁"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("지금까지 계획"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("아직 조용함"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "이 기간에 할 일이 아직 없습니다. 플래너에 2~3개 추가해 통계를 깨우세요.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage("꾸준한 입금"),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("연속 모드"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("좋은 시기"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("목표 금액 달성"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "목표에 도달했습니다. 축하하고 다음 저축 마일스톤을 설정하세요.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("미완이 많음"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("내일"),
    "tmv": MessageLookupByLibrary.simpleMessage("앱 테마"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("내일"),
    "tpcl": MessageLookupByLibrary.simpleMessage("목표 유형 선택"),
    "turnOff": MessageLookupByLibrary.simpleMessage("끄기"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("암호 끄기"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "암호를 끄면 앱 보안이 낮아집니다. 계속할까요?",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage("암호를 끌까요?"),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("암호 켜기"),
    "tx": MessageLookupByLibrary.simpleMessage("텍스트 표시"),
    "udalit": MessageLookupByLibrary.simpleMessage("삭제"),
    "udlz": MessageLookupByLibrary.simpleMessage("할 일을 삭제할까요?"),
    "uject": MessageLookupByLibrary.simpleMessage("이미 계정이 있나요?\n눌러서 로그인"),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage("미완료 할 일"),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("서비스 약관"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("가입이 완료되었습니다!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*사용자 이름은 이메일 대신 쓰는 기억하기 쉬운 고유 이름입니다.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("사용자 이름"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("할 일 알림"),
    "uvedv": MessageLookupByLibrary.simpleMessage("알림"),
    "vbdt": MessageLookupByLibrary.simpleMessage("날짜 선택"),
    "vbtar": MessageLookupByLibrary.simpleMessage("요금제 선택:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("이름 입력"),
    "vdteml": MessageLookupByLibrary.simpleMessage("사용자 이름 입력"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("이름 입력"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("어제"),
    "vib": MessageLookupByLibrary.simpleMessage("진동"),
    "viti": MessageLookupByLibrary.simpleMessage("로그아웃"),
    "voivsv": MessageLookupByLibrary.simpleMessage("계정에 로그인"),
    "vps": MessageLookupByLibrary.simpleMessage("금액 입력"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "금액을 입력하고 \'\$\'를 눌러\n통화를 선택하세요",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("시간: "),
    "vs": MessageLookupByLibrary.simpleMessage("일요일"),
    "vs2": MessageLookupByLibrary.simpleMessage("일"),
    "vt": MessageLookupByLibrary.simpleMessage("화요일"),
    "vt2": MessageLookupByLibrary.simpleMessage("화"),
    "vti": MessageLookupByLibrary.simpleMessage("로그인"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("금액 입력"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("질문 입력"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("값 입력"),
    "vvnap": MessageLookupByLibrary.simpleMessage("시간 선택"),
    "vvpv": MessageLookupByLibrary.simpleMessage("아래 칸에 입력"),
    "w": MessageLookupByLibrary.simpleMessage("라이트"),
    "w1": MessageLookupByLibrary.simpleMessage("더 많은 기능"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "제한 없음. 통계. wave AI.\n모두 w+ 구독에 포함됩니다.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("w+로 전환"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage("외부 Ai를 wave에 연결"),
    "wnt": MessageLookupByLibrary.simpleMessage("하나 더 만들까요?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("잘못된 PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "이것은 무엇인가요? 개인 정보를 보호하는 우리만의 ws1.1 암호화 시스템입니다.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("예"),
    "yesido": MessageLookupByLibrary.simpleMessage("예, 적어 두었습니다"),
    "yrnm": MessageLookupByLibrary.simpleMessage("이름이 무엇인가요?"),
    "zad": MessageLookupByLibrary.simpleMessage("할 일"),
    "zadach": MessageLookupByLibrary.simpleMessage("할 일: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "질문을 남겨 주세요\n최대한 빨리\n답변드리겠습니다",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("고정"),
    "zakzad": MessageLookupByLibrary.simpleMessage("완료한\n할 일"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "이 사용자 이름은 이미 사용 중입니다. 다른 이름을 선택하세요!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("이모지가 여기 표시됩니다"),
    "zgd": MessageLookupByLibrary.simpleMessage("연간"),
    "zmc": MessageLookupByLibrary.simpleMessage("월간"),
    "znd": MessageLookupByLibrary.simpleMessage("주간"),
    "zv": MessageLookupByLibrary.simpleMessage("소리"),
  };
}
