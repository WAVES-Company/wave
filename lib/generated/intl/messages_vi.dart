// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a vi locale. All the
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
  String get localeName => 'vi';

  static String m0(tip) => "Giúp tôi với mẹo này: ${tip}";

  static String m1(name, country) =>
      "Đăng nhập mới: ${name}, ${country}. Có phải bạn không?";

  static String m2(name) => "Đăng nhập mới: ${name}. Có phải bạn không?";

  static String m3(days) =>
      "${Intl.plural(days, other: 'Gói Plus của bạn sẽ hết hạn sau ${days} ngày')}";

  static String m4(count) => "${count} tháng";

  static String m5(price) => "${price} ⭐️/tháng";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Còn ${pct}%. Hoàn thành 1–2 nhiệm vụ hôm nay để kết thúc.";

  static String m8(avg, count) =>
      "Nạp trung bình ≈ ${avg}. Khoảng ${count} lần nữa như vậy.";

  static String m9(days) =>
      "Còn ${days} ngày. Bước nhỏ mỗi ngày bắt kịp nhanh hơn bùng nổ lớn.";

  static String m10(left) =>
      "Còn ${left}. Cập nhật ngày hoặc tăng khoản nạp đều đặn.";

  static String m11(days, pct) =>
      "Còn ${days} ngày, tiến độ ${pct}%. Chọn một nhiệm vụ then chốt hôm nay.";

  static String m12(left) =>
      "Còn ${left}. Mọi khoản nạp hôm nay vẫn giúp tiến lên.";

  static String m13(pct) =>
      "Tiến độ ${pct}%. Một bước nhỏ hôm nay hơn một kế hoạch hoàn hảo.";

  static String m14(pct) =>
      "Nhiệm vụ đã xong nhưng tiến độ còn ${pct}%. Thêm bước mới để giữ đà.";

  static String m15(current, total) => "Mẹo ${current} / ${total}";

  static String m16(pct, peak) =>
      "Năng suất ${pct}%. Bạn thường mạnh hơn vào “${peak}” — hãy xếp việc quan trọng lúc đó.";

  static String m17(days, perDay, pct) =>
      "Còn ${days} ngày. ≈ ${perDay}/ngày (tiến độ ${pct}%).";

  static String m18(pct) =>
      "Tiến độ ${pct}%. Kiên trì hơn những lần nạp lớn hiếm hoi.";

  static String m19(days) =>
      "Chuỗi ${days} ngày. Đừng đứt: một nhiệm vụ nhỏ hôm nay là đủ.";

  static String m20(pct, peak, day) =>
      "Năng suất ${pct}%. Đỉnh: ${peak}, ngày tốt nhất: ${day}. Giữ nhịp này.";

  static String m21(done, total) =>
      "Đã đóng ${done}/${total}. Rút gọn danh sách hoặc dời lịch — ít việc hơn, tỷ lệ hoàn thành cao hơn.";

  static String m22(version) => "Phiên bản ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Đã thêm nhiệm vụ"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Thêm mục tiêu"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Đang đọc…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Đã sao chép thiết lập WAVE AI",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Đang nghĩ…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Đang hoạt động"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "API này dành cho các ứng dụng Ai bên thứ ba và dịch vụ bên ngoài có thể kết nối với wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Không tạo được khóa API",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Giữ khóa API ở chế độ riêng tư. Ai có khóa này có thể truy cập tài khoản wave của bạn.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("Khóa API đã sẵn sàng"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Đã lưu an toàn trên thiết bị này và sao chép vào clipboard.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Quyền API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Chọn trợ lý Ai của bạn có thể làm gì với tài khoản WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Đang hoạt động"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Tắt"),
    "apr": MessageLookupByLibrary.simpleMessage("Th4"),
    "apr1": MessageLookupByLibrary.simpleMessage("tháng tư"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("Th8"),
    "aug1": MessageLookupByLibrary.simpleMessage("tháng tám"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Tự khóa"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Sau 5 giờ"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage("Sau 5 phút"),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Ngay lập tức"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Sau 1 giờ"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Sau 1 phút"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Tự gia hạn"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " - Nhiệm vụ và mục tiêu không giới hạn",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Bảo mật"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Không, kết thúc phiên"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Đi tới"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Gia hạn"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Gói Plus của bạn đã kết thúc",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Gói Plus của bạn hết hạn hôm nay",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Không nhắc"),
    "canSkip": MessageLookupByLibrary.simpleMessage("có thể bỏ qua"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Đổi mã PIN"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Đã sao chép thiết lập ChatGPT Actions",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Tôi có thể giúp gì?"),
    "cht": MessageLookupByLibrary.simpleMessage("thứ năm"),
    "cht2": MessageLookupByLibrary.simpleMessage("T5"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("Bao gồm trong gói:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Bạn đã tích lũy được bao nhiêu?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Đã sao chép thiết lập CLI",
    ),
    "clol": MessageLookupByLibrary.simpleMessage(
      "Bạn muốn tiết kiệm bao nhiêu?",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Sao chép"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage(
      "Dán vào cuộc trò chuyện Ai",
    ),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage(
      "Sao chép thiết lập Ai",
    ),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT trên trình duyệt",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Sao chép thiết lập ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage(
      "Sao chép thiết lập CLI",
    ),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "Sao chép cấu hình MCP",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Tạo tài khoản"),
    "d": MessageLookupByLibrary.simpleMessage("Tối"),
    "danzah": MessageLookupByLibrary.simpleMessage("Dữ liệu được bảo vệ"),
    "dat": MessageLookupByLibrary.simpleMessage("Ngày: "),
    "day": MessageLookupByLibrary.simpleMessage("ngày"),
    "days": MessageLookupByLibrary.simpleMessage("ngày\nliên tiếp"),
    "db": MessageLookupByLibrary.simpleMessage("Thêm"),
    "dd": MessageLookupByLibrary.simpleMessage(" Đến "),
    "dec": MessageLookupByLibrary.simpleMessage("Th12"),
    "dec1": MessageLookupByLibrary.simpleMessage("tháng mười hai"),
    "delete": MessageLookupByLibrary.simpleMessage("Đã xóa nhiệm vụ"),
    "den": MessageLookupByLibrary.simpleMessage("Mục tiêu tiền"),
    "devActive": MessageLookupByLibrary.simpleMessage("Phiên đang hoạt động"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Tự động kết thúc phiên không hoạt động sau",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Quốc gia"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Đăng nhập lần đầu"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Kết thúc phiên"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Kết thúc phiên này? Bạn sẽ cần đăng nhập lại trên thiết bị đó.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Kết thúc mọi phiên khác",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Kết thúc mọi phiên khác? Bạn sẽ cần đăng nhập lại trên các thiết bị đó.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Hoạt động gần nhất"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 tháng"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 tháng"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 tháng"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Không có phiên đang hoạt động khác",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Tắt"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Bật"),
    "devOnline": MessageLookupByLibrary.simpleMessage("trực tuyến"),
    "devThis": MessageLookupByLibrary.simpleMessage("Thiết bị này"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Thiết bị"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Không tải được phiên",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Không rõ"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 tuần"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "đến khi nào bạn muốn tiết kiệm",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("Xóa tài khoản"),
    "dob": MessageLookupByLibrary.simpleMessage("Thêm nhiệm vụ"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Thêm nhiệm vụ đầu tiên\ncho mục tiêu của bạn",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Xong"),
    "dup": MessageLookupByLibrary.simpleMessage("Nhân bản"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Nhân bản sang ngày hôm sau",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Chọn emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Xin chào,"),
    "eml": MessageLookupByLibrary.simpleMessage("Tên người dùng của bạn"),
    "en": MessageLookupByLibrary.simpleMessage("Tiếng Anh"),
    "enable": MessageLookupByLibrary.simpleMessage("Bật"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Bạn có thể dùng Touch ID hoặc Face ID thay vì nhập mã PIN.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Bật sinh trắc học?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Nhập PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Đã xảy ra lỗi. Vui lòng thử lại sau",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("chiều"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Khám phá"),
    "feb": MessageLookupByLibrary.simpleMessage("Th2"),
    "feb1": MessageLookupByLibrary.simpleMessage("tháng hai"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Tạo khóa API"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy thẻ mục tiêu trên màn hình chính.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "đến khi nào bạn muốn đạt được",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Mục tiêu"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Mục tiêu sẵn sàng"),
    "goals": MessageLookupByLibrary.simpleMessage("Mục tiêu của tôi"),
    "hello": MessageLookupByLibrary.simpleMessage("Xin chào!"),
    "high": MessageLookupByLibrary.simpleMessage("Cao"),
    "history": MessageLookupByLibrary.simpleMessage("Lịch sử"),
    "hlp": MessageLookupByLibrary.simpleMessage("Trợ giúp"),
    "hr": MessageLookupByLibrary.simpleMessage("Mục tiêu của bạn sẽ ở đây"),
    "ikn": MessageLookupByLibrary.simpleMessage("Biểu tượng ứng dụng"),
    "importance": MessageLookupByLibrary.simpleMessage("Ưu tiên"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Khi có sự cố về internet và yêu cầu,\nhoặc số lượng yêu cầu rất lớn,\ncâu trả lời cho câu hỏi của bạn\ncó thể mất từ 5 đến 30 ngày hoặc hơn.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Lịch sử trò chuyện"),
    "istorp": MessageLookupByLibrary.simpleMessage("Lịch sử trống"),
    "istr": MessageLookupByLibrary.simpleMessage("Lịch sử nạp"),
    "izmen": MessageLookupByLibrary.simpleMessage("Chỉnh sửa"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Sửa nhiệm vụ"),
    "izuch": MessageLookupByLibrary.simpleMessage("Tìm hiểu thêm về w+"),
    "jan": MessageLookupByLibrary.simpleMessage("Th1"),
    "jan1": MessageLookupByLibrary.simpleMessage("tháng một"),
    "jir": MessageLookupByLibrary.simpleMessage("Chữ đậm"),
    "jul": MessageLookupByLibrary.simpleMessage("Th7"),
    "jul1": MessageLookupByLibrary.simpleMessage("tháng bảy"),
    "jun": MessageLookupByLibrary.simpleMessage("Th6"),
    "jun1": MessageLookupByLibrary.simpleMessage("tháng sáu"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("sẽ hiện bên cạnh tên"),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Khóa mã PIN"),
    "lngv": MessageLookupByLibrary.simpleMessage("Ngôn ngữ"),
    "low": MessageLookupByLibrary.simpleMessage("Thấp"),
    "mar": MessageLookupByLibrary.simpleMessage("Th3"),
    "mar1": MessageLookupByLibrary.simpleMessage("tháng ba"),
    "may": MessageLookupByLibrary.simpleMessage("Th5"),
    "may1": MessageLookupByLibrary.simpleMessage("tháng năm"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "Đã sao chép cấu hình WAVE MCP",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Đã tạo mục tiêu!"),
    "medium": MessageLookupByLibrary.simpleMessage("Trung bình"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "đến khi nào bạn muốn tiết kiệm",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Sẵn sàng tiết kiệm"),
    "morn": MessageLookupByLibrary.simpleMessage("sáng"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Chọn cách\nbạn muốn\nliên hệ với chúng tôi",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Tích lũy"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Đã tiết kiệm nhiều hơn cần thiết",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Tên"),
    "nap": MessageLookupByLibrary.simpleMessage("Nhắc nhở"),
    "napozad": MessageLookupByLibrary.simpleMessage("Nhắc nhiệm vụ"),
    "naz": MessageLookupByLibrary.simpleMessage("Nhập tên mục tiêu"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Mật khẩu mới không được trùng mật khẩu cũ",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Chưa có lần nạp nào"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Chưa có tài khoản?\nNhấn để tạo",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Mật khẩu không đúng"),
    "newchat": MessageLookupByLibrary.simpleMessage("Trò chuyện mới"),
    "newdial": MessageLookupByLibrary.simpleMessage("Hội thoại mới"),
    "ng": MessageLookupByLibrary.simpleMessage("nhấn tùy chọn bạn muốn"),
    "nhv": MessageLookupByLibrary.simpleMessage("Nhấn để chọn"),
    "night": MessageLookupByLibrary.simpleMessage("đêm"),
    "nml": MessageLookupByLibrary.simpleMessage("Chưa có tên người dùng"),
    "nnm": MessageLookupByLibrary.simpleMessage("Chưa có tên"),
    "no": MessageLookupByLibrary.simpleMessage("Không"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("Chưa có khóa API"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Để trống nếu không có ưu tiên",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Không có nhiệm vụ tuần này",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Không có nhiệm vụ chưa xong",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Để sau"),
    "nov": MessageLookupByLibrary.simpleMessage("Th11"),
    "nov1": MessageLookupByLibrary.simpleMessage("tháng mười một"),
    "novprl": MessageLookupByLibrary.simpleMessage("Mật khẩu mới"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Tùy chỉnh ứng dụng"),
    "ntreb": MessageLookupByLibrary.simpleMessage("Không cần ký hiệu @"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Nhiệm vụ mới"),
    "nz": MessageLookupByLibrary.simpleMessage("Không có nhiệm vụ"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Tên nhiệm vụ"),
    "ob": MessageLookupByLibrary.simpleMessage("Mục tiêu thường"),
    "obzorak": MessageLookupByLibrary.simpleMessage("tổng quan hoạt động"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Xóa tất cả"),
    "oct": MessageLookupByLibrary.simpleMessage("Th10"),
    "oct1": MessageLookupByLibrary.simpleMessage("tháng mười"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Thiết kế"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Ngày kết thúc - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Mọi dữ liệu của bạn được bảo vệ bằng mã hóa đầu-cuối ws1.1.\n\nMã hóa diễn ra cục bộ trên thiết bị trước khi gửi lên đám mây. Máy chủ wave chỉ thấy một chuỗi ký tự ngẫu nhiên.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Thanh toán"),
    "ot": MessageLookupByLibrary.simpleMessage("Hủy"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Bỏ ghim"),
    "otnt": MessageLookupByLibrary.simpleMessage("Rút"),
    "pcht": MessageLookupByLibrary.simpleMessage("Email"),
    "pdcb": MessageLookupByLibrary.simpleMessage("theo ý bạn"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Để biết thêm thông tin hãy nhấn vào đây",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Xác minh danh tính"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Quyền nhắc chính xác — để thông báo đến đúng lúc bạn đặt.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Quyền chạy nền — trên một số thiết bị, nhắc nhở có thể không hoạt động nếu thiếu quyền này.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Hệ thống sắp yêu cầu ba quyền. Chúng cần thiết để nhắc nhiệm vụ đến đúng giờ và hoạt động chính xác.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Chúng tôi không dùng các quyền này vào việc xấu — chỉ để nhắc nhở hoạt động đúng.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Quyền thông báo — để bạn nhận được nhắc nhở.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Đã hiểu"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Chú ý!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Đọc"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Đọc mục tiêu"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Xem mục tiêu thường và mục tiêu tiền",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Đọc thống kê"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Xem tiến độ của bạn",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Đọc nhiệm vụ"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Xem nhiệm vụ và kế hoạch của bạn",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Ghi"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Quản lý mục tiêu"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Tạo, sửa, xóa và ghim mục tiêu",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Quản lý nhiệm vụ"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Tạo, sửa, xóa và hoàn thành nhiệm vụ",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("Khóa API cá nhân"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN không khớp, thử lại",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("đỉnh\nhoạt động"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 năm"),
    "planner": MessageLookupByLibrary.simpleMessage("Kế hoạch"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Chính sách quyền riêng tư"),
    "pn": MessageLookupByLibrary.simpleMessage("thứ hai"),
    "pn1": MessageLookupByLibrary.simpleMessage("Mục tiêu"),
    "pn2": MessageLookupByLibrary.simpleMessage("T2"),
    "pod": MessageLookupByLibrary.simpleMessage("Chia sẻ"),
    "polnn": MessageLookupByLibrary.simpleMessage("Không tìm thấy người dùng"),
    "pop": MessageLookupByLibrary.simpleMessage("Nạp"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Nếu bạn xác nhận, mọi dữ liệu của bạn sẽ bị xóa.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Nếu bạn xác nhận, bạn sẽ đăng xuất khỏi tài khoản này. Tài khoản không bị xóa và dữ liệu không mất.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Hãy ghi lại tên người dùng và mật khẩu;\nnếu mất thông tin này, bạn\nsẽ không thể truy cập tài khoản.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Bạn đã ghi lại\ntên người dùng và mật khẩu chưa?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Nếu bạn mất tên người dùng, mật khẩu hoặc cả hai, bạn sẽ không thể đăng nhập lại hay khôi phục dữ liệu; vì vậy hãy ghi lại để không mất quyền truy cập. Khi nhấn nút, bạn xác nhận chịu trách nhiệm bảo vệ dữ liệu và đảm bảo có thể truy cập bất cứ lúc nào.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Về ứng dụng"),
    "prl": MessageLookupByLibrary.simpleMessage("Mật khẩu"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Mật khẩu phải có ít nhất 6 ký tự",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Tiếp tục"),
    "prochl": MessageLookupByLibrary.simpleMessage("Ngày đã qua"),
    "produc": MessageLookupByLibrary.simpleMessage("năng suất"),
    "producday": MessageLookupByLibrary.simpleMessage("ngày\nnăng suất"),
    "producmonth": MessageLookupByLibrary.simpleMessage("tháng\nnăng suất"),
    "profile": MessageLookupByLibrary.simpleMessage("Hồ sơ"),
    "pt": MessageLookupByLibrary.simpleMessage("thứ sáu"),
    "pt2": MessageLookupByLibrary.simpleMessage("T6"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Ảnh hồ sơ"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Bạn có nhiệm vụ đã lên lịch",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("nhắc nhở wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Cho phép thông báo trong cài đặt hệ thống",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Chỉnh sửa"),
    "reg": MessageLookupByLibrary.simpleMessage("Đăng ký"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Tạo lại khóa API",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Nhập lại PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Tiếng Nga"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Cỡ chữ"),
    "s": MessageLookupByLibrary.simpleMessage("Hệ thống"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Không lưu được mục tiêu. Vui lòng thử lại.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("thứ bảy"),
    "sb2": MessageLookupByLibrary.simpleMessage("T7"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Hạn:"),
    "seg": MessageLookupByLibrary.simpleMessage("Hôm nay"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Chọn ngày"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Chọn mức ưu tiên",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Chọn phương thức thanh toán",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Chọn ngày và giờ"),
    "sep": MessageLookupByLibrary.simpleMessage("Th9"),
    "sep1": MessageLookupByLibrary.simpleMessage("tháng chín"),
    "setPin": MessageLookupByLibrary.simpleMessage("Đặt PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Mục tiêu:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Chia sẻ với Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Bỏ qua"),
    "skop": MessageLookupByLibrary.simpleMessage("Đã sao chép vào clipboard"),
    "smen": MessageLookupByLibrary.simpleMessage("Đổi"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Mục tiêu tích lũy"),
    "sox": MessageLookupByLibrary.simpleMessage("Lưu"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Tiến độ:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Phương thức thanh toán"),
    "sr": MessageLookupByLibrary.simpleMessage("thứ tư"),
    "sr2": MessageLookupByLibrary.simpleMessage("T4"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Nhắc nhở"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Thống kê"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Thống kê với Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Cài đặt ứng dụng"),
    "sub": MessageLookupByLibrary.simpleMessage("Gói đăng ký"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Đã tích lũy"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("vuốt để thêm"),
    "tdy": MessageLookupByLibrary.simpleMessage("Hôm nay lúc"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Mật khẩu hiện tại"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Kênh Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Sắp xong"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("Theo nhịp của bạn"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Chậm nhịp"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Chia nhỏ"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Thêm 3 nhiệm vụ nhỏ tuần này — mục tiêu sẽ trở nên cụ thể.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("Đã quá hạn"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Cập nhật ngày hoặc tăng tốc. Hạn ngắn thực tế tốt hơn hạn vô tận.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Sắp đến hạn"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Đến hạn hôm nay"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Lần nạp đầu"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Bắt đầu với số nhỏ hôm nay — thói quen quan trọng hơn số lượng.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Hoàn thành mục tiêu"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Làm tốt lắm. Củng cố thói quen: bắt đầu mục tiêu tương tự với nhịp độ như vậy.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Giữ nhịp"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Mẹo"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Cần bước tiếp theo",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Mẹo theo kỳ"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("Kế hoạch đến hạn"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Vẫn im ắng"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Chưa có nhiệm vụ trong kỳ này. Thêm 2–3 trong kế hoạch để thống kê sống lại.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage("Nạp đều đặn"),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Chế độ chuỗi"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Kỳ mạnh"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Đạt mục tiêu"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Bạn đã đạt mục tiêu. Hãy ăn mừng, rồi đặt cột mốc tiền tiếp theo.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Quá nhiều đang mở"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Ngày mai lúc"),
    "tmv": MessageLookupByLibrary.simpleMessage("Giao diện ứng dụng"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Ngày mai"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Chọn loại mục tiêu"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Tắt"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("Tắt mã PIN"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Bạn có chắc muốn tắt mã PIN? Việc này sẽ giảm bảo mật ứng dụng.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage("Tắt mã PIN?"),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Bật mã PIN"),
    "tx": MessageLookupByLibrary.simpleMessage("Hiện văn bản"),
    "udalit": MessageLookupByLibrary.simpleMessage("Xóa"),
    "udlz": MessageLookupByLibrary.simpleMessage("Xóa nhiệm vụ?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Đã có tài khoản?\nNhấn để đăng nhập",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Nhiệm vụ chưa xong",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Điều khoản dịch vụ"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("Đăng ký thành công!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Tên người dùng là tên duy nhất, dễ nhớ, dùng thay cho địa chỉ email.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Tên người dùng"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Thông báo nhiệm vụ"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Thông báo"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Chọn ngày"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Chọn gói:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Nhập tên"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Nhập tên người dùng"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Nhập tên"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Hôm qua"),
    "vib": MessageLookupByLibrary.simpleMessage("Rung"),
    "viti": MessageLookupByLibrary.simpleMessage("Đăng xuất"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Đăng nhập vào tài khoản"),
    "vps": MessageLookupByLibrary.simpleMessage("nhập số tiền"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Nhập số tiền và nhấn \'\$\'\nđể chọn đơn vị tiền",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Giờ: "),
    "vs": MessageLookupByLibrary.simpleMessage("chủ nhật"),
    "vs2": MessageLookupByLibrary.simpleMessage("CN"),
    "vt": MessageLookupByLibrary.simpleMessage("thứ ba"),
    "vt2": MessageLookupByLibrary.simpleMessage("T3"),
    "vti": MessageLookupByLibrary.simpleMessage("Đăng nhập"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Nhập số tiền"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Nhập câu hỏi"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Nhập giá trị"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Chọn giờ"),
    "vvpv": MessageLookupByLibrary.simpleMessage("nhập vào ô bên dưới"),
    "w": MessageLookupByLibrary.simpleMessage("Sáng"),
    "w1": MessageLookupByLibrary.simpleMessage("Nhiều khả năng hơn"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Không giới hạn. Thống kê. wave AI.\nVà tất cả đều có trong gói w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Chuyển sang w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Kết nối Ai bên ngoài với wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage(
      "Bạn muốn tạo thêm một mục tiêu nữa?",
    ),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PIN sai"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Đây là gì? Hệ thống mã hóa độc quyền ws1.1 của chúng tôi, bảo vệ dữ liệu cá nhân khỏi ánh mắt tò mò.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Có"),
    "yesido": MessageLookupByLibrary.simpleMessage("Vâng, tôi đã ghi lại"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Bạn tên gì?"),
    "zad": MessageLookupByLibrary.simpleMessage("Nhiệm vụ"),
    "zadach": MessageLookupByLibrary.simpleMessage("Nhiệm vụ: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Đặt câu hỏi\nvà chúng tôi sẽ trả lời\ncàng sớm càng tốt",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Ghim"),
    "zakzad": MessageLookupByLibrary.simpleMessage("nhiệm vụ\nđã đóng"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Tên người dùng này đã được dùng, hãy chọn tên khác!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Emoji của bạn ở đây"),
    "zgd": MessageLookupByLibrary.simpleMessage("Theo năm"),
    "zmc": MessageLookupByLibrary.simpleMessage("Theo tháng"),
    "znd": MessageLookupByLibrary.simpleMessage("Theo tuần"),
    "zv": MessageLookupByLibrary.simpleMessage("Âm thanh"),
  };
}
