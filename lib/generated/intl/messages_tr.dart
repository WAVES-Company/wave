// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a tr locale. All the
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
  String get localeName => 'tr';

  static String m0(tip) => "Bu ipucuyla bana yardım et: ${tip}";

  static String m1(name, country) =>
      "Yeni giriş: ${name}, ${country}. Siz miydiniz?";

  static String m2(name) => "Yeni giriş: ${name}. Siz miydiniz?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Plus aboneliğin ${days} gün içinde sona erecek', other: 'Plus aboneliğin ${days} gün içinde sona erecek')}";

  static String m4(count) => "${count} ay";

  static String m5(price) => "${price} ⭐️/ay";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "%${pct} kaldı. Bitirmek için bugün 1–2 görev tamamlayın.";

  static String m8(avg, count) =>
      "Ort. yatırma ≈ ${avg}. Yaklaşık ${count} tane daha böyle.";

  static String m9(days) =>
      "${days} gün kaldı. Küçük günlük adımlar nadir büyük atılımlardan daha hızlı yetişir.";

  static String m10(left) =>
      "${left} kaldı. Tarihi güncelleyin veya düzenli yatırmaları artırın.";

  static String m11(days, pct) =>
      "${days} gün kaldı, ilerleme %${pct}. Bugün için bir ana görev seçin.";

  static String m12(left) =>
      "${left} kaldı. Bugün herhangi bir yatırma yine ilerletir.";

  static String m13(pct) =>
      "İlerleme %${pct}. Bugün küçük bir adım mükemmel plandan iyidir.";

  static String m14(pct) =>
      "Görevler bitti ama ilerleme %${pct}. Momentum için yeni bir adım ekleyin.";

  static String m15(current, total) => "İpucu ${current} / ${total}";

  static String m16(pct, peak) =>
      "Üretkenlik %${pct}. Genelde “${peak}” döneminde daha güçlüsünüz — önemli işleri o zaman planlayın.";

  static String m17(days, perDay, pct) =>
      "${days} gün kaldı. ≈ ${perDay}/gün (ilerleme %${pct}).";

  static String m18(pct) =>
      "İlerleme %${pct}. Tutarlılık nadir büyük yatırmalardan iyidir.";

  static String m19(days) =>
      "${days} günlük seri. Bozmayın: bugün küçük bir görev yeterli.";

  static String m20(pct, peak, day) =>
      "Üretkenlik %${pct}. Zirve: ${peak}, en iyi gün: ${day}. Bu ritmi koruyun.";

  static String m21(done, total) =>
      "${total} içinden ${done} kapandı. Listeyi kısaltın veya fazlaları erteleyin — daha az görev, daha yüksek bitirme oranı.";

  static String m22(version) => "Sürüm ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Görev eklendi"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Hedef ekle"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Okunuyor…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE AI setup kopyalandı",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Düşünülüyor…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Aktif"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Bu API, wave’e bağlanabilen üçüncü taraf Ai istemcileri ve harici hizmetler içindir.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "API anahtarı oluşturulamadı",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "API anahtarınızı gizli tutun. Erişimi olan herkes wave hesabınıza erişebilir.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API anahtarı hazır"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Bu cihazda güvenle kaydedildi ve panoya kopyalandı.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API izinleri"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Ai asistanınızın WAVE hesabınızla neler yapabileceğini seçin.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Aktif"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Kapalı"),
    "apr": MessageLookupByLibrary.simpleMessage("Nis"),
    "apr1": MessageLookupByLibrary.simpleMessage("nisan"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("Ağu"),
    "aug1": MessageLookupByLibrary.simpleMessage("ağustos"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Otomatik kilit"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("5 saat sonra"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "5 dakika sonra",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Hemen"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("1 saat sonra"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("1 dakika sonra"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Otomatik yenileme"),
    "bez": MessageLookupByLibrary.simpleMessage(" - Sınırsız görev ve hedef"),
    "bezv": MessageLookupByLibrary.simpleMessage("Güvenlik"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Hayır, oturumu sonlandır"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Git"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Yenile"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Plus aboneliğin sona erdi",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Plus aboneliğin bugün sona eriyor",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Hatırlatıcı yok"),
    "canSkip": MessageLookupByLibrary.simpleMessage("atlayabilirsiniz"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Kodu değiştir"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup kopyalandı",
    ),
    "chem": MessageLookupByLibrary.simpleMessage(
      "Size nasıl yardımcı olabilirim?",
    ),
    "cht": MessageLookupByLibrary.simpleMessage("perşembe"),
    "cht2": MessageLookupByLibrary.simpleMessage("per"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("Aboneliğe neler dahil:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Şimdiye kadar ne kadar biriktirdiniz?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage(
      "CLI setup kopyalandı",
    ),
    "clol": MessageLookupByLibrary.simpleMessage(
      "Ne kadar biriktirmek istiyorsunuz?",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Kopyala"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage(
      "Bir Ai sohbetine yapıştırın",
    ),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Ai setup’ı kopyala"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıda Custom GPT",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions setup’ı kopyala",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("CLI setup’ı kopyala"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "MCP config’i kopyala",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Hesap oluştur"),
    "d": MessageLookupByLibrary.simpleMessage("Koyu"),
    "danzah": MessageLookupByLibrary.simpleMessage("Veriler korumalı"),
    "dat": MessageLookupByLibrary.simpleMessage("Tarih: "),
    "day": MessageLookupByLibrary.simpleMessage("gündüz"),
    "days": MessageLookupByLibrary.simpleMessage("gün\nserisi"),
    "db": MessageLookupByLibrary.simpleMessage("Ekle"),
    "dd": MessageLookupByLibrary.simpleMessage(" Kadar "),
    "dec": MessageLookupByLibrary.simpleMessage("Ara"),
    "dec1": MessageLookupByLibrary.simpleMessage("aralık"),
    "delete": MessageLookupByLibrary.simpleMessage("Görev silindi"),
    "den": MessageLookupByLibrary.simpleMessage("Para hedefi"),
    "devActive": MessageLookupByLibrary.simpleMessage("Aktif oturumlar"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Etkin olmayan oturumları otomatik sonlandır",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Ülke"),
    "devCreated": MessageLookupByLibrary.simpleMessage("İlk giriş"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Oturumu sonlandır"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Bu oturum sonlandırılsın mı? O cihazda yeniden giriş yapmanız gerekir.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Diğer tüm oturumları sonlandır",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Diğer tüm oturumlar sonlandırılsın mı? Bu cihazlarda yeniden giriş yapmanız gerekir.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Son etkinlik"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 ay"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 ay"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 ay"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Başka aktif oturum yok",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Kapalı"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Açık"),
    "devOnline": MessageLookupByLibrary.simpleMessage("çevrimiçi"),
    "devThis": MessageLookupByLibrary.simpleMessage("Bu cihaz"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Cihazlar"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Oturumlar yüklenemedi",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Bilinmiyor"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 hafta"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "ne zamana kadar biriktirmek istediğiniz",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("Hesabı sil"),
    "dob": MessageLookupByLibrary.simpleMessage("Görev ekle"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Hedefiniz için\nilk görevi ekleyin",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Tamam"),
    "dup": MessageLookupByLibrary.simpleMessage("Çoğalt"),
    "duptond": MessageLookupByLibrary.simpleMessage("Ertesi güne çoğalt"),
    "em": MessageLookupByLibrary.simpleMessage("Bir emoji seçin"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Merhaba,"),
    "eml": MessageLookupByLibrary.simpleMessage("Kullanıcı adınız"),
    "en": MessageLookupByLibrary.simpleMessage("İngilizce"),
    "enable": MessageLookupByLibrary.simpleMessage("Aç"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Kod girmek yerine Touch ID veya Face ID kullanabilirsiniz.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Biyometri açılsın mı?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("PIN girin"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Bir hata oluştu. Lütfen daha sonra tekrar deneyin",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("akşam"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Keşfet"),
    "feb": MessageLookupByLibrary.simpleMessage("Şub"),
    "feb1": MessageLookupByLibrary.simpleMessage("şubat"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage(
      "API anahtarı oluştur",
    ),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Ana ekranda hedef kartı bulunamadı.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "ne zamana kadar ulaşmak istediğiniz",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Hedef"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Hedef hazır"),
    "goals": MessageLookupByLibrary.simpleMessage("Hedeflerim"),
    "hello": MessageLookupByLibrary.simpleMessage("Merhaba!"),
    "high": MessageLookupByLibrary.simpleMessage("Yüksek"),
    "history": MessageLookupByLibrary.simpleMessage("Geçmiş"),
    "hlp": MessageLookupByLibrary.simpleMessage("Yardım"),
    "hr": MessageLookupByLibrary.simpleMessage("Hedefleriniz burada görünecek"),
    "ikn": MessageLookupByLibrary.simpleMessage("Uygulama simgesi"),
    "importance": MessageLookupByLibrary.simpleMessage("Öncelik"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "İnternet veya isteklerle ilgili sorunlarda\nya da çok sayıda istek olduğunda\nsorunuza yanıt\n5 ila 30 gün veya daha uzun sürebilir.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Sohbet geçmişi"),
    "istorp": MessageLookupByLibrary.simpleMessage("Geçmiş boş"),
    "istr": MessageLookupByLibrary.simpleMessage("Yükleme geçmişi"),
    "izmen": MessageLookupByLibrary.simpleMessage("Düzenle"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Görevi düzenle"),
    "izuch": MessageLookupByLibrary.simpleMessage(
      "w+ hakkında daha fazla bilgi",
    ),
    "jan": MessageLookupByLibrary.simpleMessage("Oca"),
    "jan1": MessageLookupByLibrary.simpleMessage("ocak"),
    "jir": MessageLookupByLibrary.simpleMessage("Kalın metin"),
    "jul": MessageLookupByLibrary.simpleMessage("Tem"),
    "jul1": MessageLookupByLibrary.simpleMessage("temmuz"),
    "jun": MessageLookupByLibrary.simpleMessage("Haz"),
    "jun1": MessageLookupByLibrary.simpleMessage("haziran"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("adın yanında görünecek"),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Erişim kodu"),
    "lngv": MessageLookupByLibrary.simpleMessage("Dil"),
    "low": MessageLookupByLibrary.simpleMessage("Düşük"),
    "mar": MessageLookupByLibrary.simpleMessage("Mar"),
    "mar1": MessageLookupByLibrary.simpleMessage("mart"),
    "may": MessageLookupByLibrary.simpleMessage("May"),
    "may1": MessageLookupByLibrary.simpleMessage("mayıs"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP config kopyalandı",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Hedef oluşturuldu!"),
    "medium": MessageLookupByLibrary.simpleMessage("Orta"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "ne zamana kadar biriktirmek istediğiniz",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Birikim hazır"),
    "morn": MessageLookupByLibrary.simpleMessage("sabah"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Bize ulaşacağınız\nseçeneği\nseçin",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Biriktir"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Gerekenden fazla biriktirdiniz",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Ad"),
    "nap": MessageLookupByLibrary.simpleMessage("Hatırlatıcılar"),
    "napozad": MessageLookupByLibrary.simpleMessage("Görev hatırlatıcısı"),
    "naz": MessageLookupByLibrary.simpleMessage("Hedef adını girin"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Yeni şifre eskisiyle aynı olmamalıdır",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Yükleme yok"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Hesabınız yok mu?\nOluşturmak için dokunun",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Yanlış şifre"),
    "newchat": MessageLookupByLibrary.simpleMessage("Yeni sohbet"),
    "newdial": MessageLookupByLibrary.simpleMessage("Yeni diyalog"),
    "ng": MessageLookupByLibrary.simpleMessage("istediğiniz seçeneğe dokunun"),
    "nhv": MessageLookupByLibrary.simpleMessage("Seçmek için dokunun"),
    "night": MessageLookupByLibrary.simpleMessage("gece"),
    "nml": MessageLookupByLibrary.simpleMessage("Kullanıcı adı yok"),
    "nnm": MessageLookupByLibrary.simpleMessage("Ad yok"),
    "no": MessageLookupByLibrary.simpleMessage("Hayır"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage(
      "Henüz API anahtarı yok",
    ),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Öncelik yoksa boş bırakın",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("Bu hafta görev yok"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Bitmemiş görev yok",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Şimdi değil"),
    "nov": MessageLookupByLibrary.simpleMessage("Kas"),
    "nov1": MessageLookupByLibrary.simpleMessage("kasım"),
    "novprl": MessageLookupByLibrary.simpleMessage("Yeni şifre"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Uygulamayı özelleştirin"),
    "ntreb": MessageLookupByLibrary.simpleMessage("@ sembolü zorunlu değildir"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Yeni görev"),
    "nz": MessageLookupByLibrary.simpleMessage("Görev yok"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Görev adı"),
    "ob": MessageLookupByLibrary.simpleMessage("Normal hedef"),
    "obzorak": MessageLookupByLibrary.simpleMessage("etkinlik özeti"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Her şeyi temizle"),
    "oct": MessageLookupByLibrary.simpleMessage("Eki"),
    "oct1": MessageLookupByLibrary.simpleMessage("ekim"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Tasarım"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Bitiş tarihi - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Tüm verileriniz ws1.1 uçtan uca şifreleme ile korunur.\n\nŞifreleme, buluta gönderilmeden önce cihazınızda yerel olarak yapılır. wave sunucusu yalnızca rastgele bir karakter dizisi görür.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Öde"),
    "ot": MessageLookupByLibrary.simpleMessage("İptal"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Sabitlemeyi kaldır"),
    "otnt": MessageLookupByLibrary.simpleMessage("Çek"),
    "pcht": MessageLookupByLibrary.simpleMessage("E-posta"),
    "pdcb": MessageLookupByLibrary.simpleMessage("kendinize göre"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Daha fazla bilgi için buraya tıklayın",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Kimliği doğrula"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Kesin hatırlatıcı izni — bildirimlerin ayarladığınız anda gelmesi için.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Arka plan etkinliği izni — bazı cihazlarda bu olmadan hatırlatıcılar çalışmayabilir.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Sistem sizden üç izin isteyecek. Bunlar, görev hatırlatıcılarının zamanında gelmesi ve doğru çalışması için gereklidir.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Bu izinleri kötü bir şey için kullanmıyoruz — yalnızca hatırlatıcıların düzgün çalışması için gerekir.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Bildirim izni — hatırlatıcıları alabilmeniz için.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Anladım"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Dikkat!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Okuma"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Hedefleri oku"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Normal ve para hedeflerini görüntüle",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("İstatistikleri oku"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "İlerlemenizi görüntüle",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Görevleri oku"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Görevlerinizi ve planlayıcıyı görüntüle",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Yazma"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Hedefleri yönet"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Hedef oluştur, düzenle, sil ve sabitle",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Görevleri yönet"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Görev oluştur, düzenle, sil ve tamamla",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Kişisel API anahtarı",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN’ler eşleşmiyor, tekrar deneyin",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("etkinlik\nzirveleri"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 yıl"),
    "planner": MessageLookupByLibrary.simpleMessage("Planlayıcı"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Gizlilik Politikası"),
    "pn": MessageLookupByLibrary.simpleMessage("pazartesi"),
    "pn1": MessageLookupByLibrary.simpleMessage("Hedefler"),
    "pn2": MessageLookupByLibrary.simpleMessage("pts"),
    "pod": MessageLookupByLibrary.simpleMessage("Paylaş"),
    "polnn": MessageLookupByLibrary.simpleMessage("Kullanıcı bulunamadı"),
    "pop": MessageLookupByLibrary.simpleMessage("Ekle"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Bu işlemi onaylarsanız tüm verileriniz silinir.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Bu işlemi onaylarsanız bu hesaptan çıkış yaparsınız. Hesap silinmez ve hiçbir veri kaybolmaz.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Kullanıcı adınızı ve şifrenizi not edin; \nbu bilgileri kaybederseniz hesabınıza\nerişemezsiniz.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Kullanıcı adınızı ve\nşifrenizi not ettiniz mi?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Kullanıcı adınızı, şifrenizi veya ikisini birden kaybederseniz hesabınıza tekrar giriş yapamaz veya verilerinizi kurtaramazsınız; bu nedenle erişimi kaybetmemek için bunları not etmenizi öneririz. Düğmeye dokunarak verilerinizi koruma ve istediğiniz zaman erişebilme sorumluluğunu kabul ettiğinizi onaylarsınız.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Uygulama hakkında"),
    "prl": MessageLookupByLibrary.simpleMessage("Şifre"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Şifre en az 6 karakter olmalıdır",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Devam"),
    "prochl": MessageLookupByLibrary.simpleMessage("Geçmiş günler"),
    "produc": MessageLookupByLibrary.simpleMessage("üretkenlik"),
    "producday": MessageLookupByLibrary.simpleMessage("üretken\ngün"),
    "producmonth": MessageLookupByLibrary.simpleMessage("üretken\nay"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "pt": MessageLookupByLibrary.simpleMessage("cuma"),
    "pt2": MessageLookupByLibrary.simpleMessage("cum"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Profil fotoğrafı"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Zamanlanmış bir göreviniz var",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("wave hatırlatıcısı"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Sistem ayarlarından bildirimlere izin verin",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Düzenle"),
    "reg": MessageLookupByLibrary.simpleMessage("Kayıt"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "API anahtarını yenile",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("PIN’i tekrarla"),
    "rus": MessageLookupByLibrary.simpleMessage("Rusça"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Metin boyutu"),
    "s": MessageLookupByLibrary.simpleMessage("Sistem"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Hedef kaydedilemedi. Lütfen tekrar deneyin.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("cumartesi"),
    "sb2": MessageLookupByLibrary.simpleMessage("cmt"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Son tarih:"),
    "seg": MessageLookupByLibrary.simpleMessage("Bugün"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Tarih seç"),
    "selectImportance": MessageLookupByLibrary.simpleMessage("Öncelik seçin"),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Ödeme yöntemi seçin",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Tarih ve saat seçin"),
    "sep": MessageLookupByLibrary.simpleMessage("Eyl"),
    "sep1": MessageLookupByLibrary.simpleMessage("eylül"),
    "setPin": MessageLookupByLibrary.simpleMessage("PIN belirle"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Hedef:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Ai ile paylaş"),
    "skip": MessageLookupByLibrary.simpleMessage("Atla"),
    "skop": MessageLookupByLibrary.simpleMessage("Panoya kopyalandı"),
    "smen": MessageLookupByLibrary.simpleMessage("Değiştir"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Biriktirilecek hedef"),
    "sox": MessageLookupByLibrary.simpleMessage("Kaydet"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 İlerleme:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Ödeme yöntemi"),
    "sr": MessageLookupByLibrary.simpleMessage("çarşamba"),
    "sr2": MessageLookupByLibrary.simpleMessage("çar"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Hatırlatıcı"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("İstatistikler"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Strike Mode’lu istatistikler",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Uygulama ayarları"),
    "sub": MessageLookupByLibrary.simpleMessage("Abonelik"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Şimdiye kadar biriken"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("eklemek için kaydırın"),
    "tdy": MessageLookupByLibrary.simpleMessage("Bugün saat"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Mevcut şifre"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegram kanalı wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Neredeyse bitti"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("Kendi temponuzda"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Temponun gerisinde"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Parçalara ayır"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Bu hafta için 3 küçük görev ekleyin — hedef somutlaşır.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage(
      "Son tarih geçti",
    ),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Tarihi güncelleyin veya hızlanın. Kısa gerçekçi bir son tarih sonsuz olandan iyidir.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage(
      "Son tarih yaklaşıyor",
    ),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Bugün son gün"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("İlk yatırma"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Bugün küçük bir tutarla başlayın — alışkanlık miktardan daha önemli.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Hedef tamam"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Harika iş. Alışkanlığı pekiştirin: aynı tempoda benzer bir hedef başlatın.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Ritmi koru"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("İpucu"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Sonraki adım gerekli",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Dönem ipucu"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("Tarihe göre plan"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Şimdilik sessiz"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Bu dönemde henüz görev yok. İstatistikleri canlandırmak için planlayıcıya 2–3 ekleyin.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Düzenli yatırmalar",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Seri modu"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Güçlü dönem"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Hedefe ulaşıldı"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Hedefe ulaştınız. Kutlayın, sonra bir sonraki para kilometre taşını belirleyin.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Çok fazla açık"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Yarın saat"),
    "tmv": MessageLookupByLibrary.simpleMessage("Uygulama teması"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Yarın"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Bir hedef türü seçin"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Kapat"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("Kodu kapat"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Kodu kapatmak istediğinizden emin misiniz? Bu, uygulamanın güvenliğini azaltır.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Kod kapatılsın mı?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Kodu aç"),
    "tx": MessageLookupByLibrary.simpleMessage("Metni göster"),
    "udalit": MessageLookupByLibrary.simpleMessage("Sil"),
    "udlz": MessageLookupByLibrary.simpleMessage("Görev silinsin mi?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Zaten hesabınız var mı?\nGiriş yapmak için dokunun",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Bitmemiş görevler",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Hizmet Şartları"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("Kayıt başarılı!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Kullanıcı adı, e-posta adresi yerine kullanılan benzersiz ve kolay hatırlanan bir addır.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Kullanıcı adı"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Görev bildirimleri"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Bildirimler"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Tarihi seçin"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Bir plan seçin:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Adı girin"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Kullanıcı adınızı girin"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Adı girin"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Dün"),
    "vib": MessageLookupByLibrary.simpleMessage("Titreşim"),
    "viti": MessageLookupByLibrary.simpleMessage("Çıkış yap"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Hesabınıza giriş yapın"),
    "vps": MessageLookupByLibrary.simpleMessage("tutarı girin"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Tutarı girin ve para birimini seçmek için\n«\$» öğesine dokunun",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Saat: "),
    "vs": MessageLookupByLibrary.simpleMessage("pazar"),
    "vs2": MessageLookupByLibrary.simpleMessage("paz"),
    "vt": MessageLookupByLibrary.simpleMessage("salı"),
    "vt2": MessageLookupByLibrary.simpleMessage("sal"),
    "vti": MessageLookupByLibrary.simpleMessage("Giriş yap"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Tutarı girin"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Sorguyu girin"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Bir değer girin"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Bir saat seçin"),
    "vvpv": MessageLookupByLibrary.simpleMessage("aşağıdaki alana yazın"),
    "w": MessageLookupByLibrary.simpleMessage("Açık"),
    "w1": MessageLookupByLibrary.simpleMessage("Daha fazla olanak"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Sınırsız. İstatistikler. wave AI.\nVe bunların hepsi w+ aboneliğine dahil.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("w+’a geç"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Harici Ai’yi wave’e bağlayın",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage(
      "Başka bir tane oluşturmak ister misiniz?",
    ),
    "wrongPin": MessageLookupByLibrary.simpleMessage("Yanlış PIN"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Bu nedir? Kişisel verilerinizi meraklı gözlerden koruyan özel ws1.1 şifreleme sistemimiz.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Evet"),
    "yesido": MessageLookupByLibrary.simpleMessage("Evet, not ettim"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Adınız nedir?"),
    "zad": MessageLookupByLibrary.simpleMessage("Görevler"),
    "zadach": MessageLookupByLibrary.simpleMessage("Görev: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Bir soru sorun\nve mümkün olan\nen kısa sürede yanıtlayalım",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Sabitle"),
    "zakzad": MessageLookupByLibrary.simpleMessage("kapanan\ngörevler"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Bu kullanıcı adı alınmış, lütfen başka birini seçin!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Emojiniz buraya gelir"),
    "zgd": MessageLookupByLibrary.simpleMessage("Yıllık"),
    "zmc": MessageLookupByLibrary.simpleMessage("Aylık"),
    "znd": MessageLookupByLibrary.simpleMessage("Haftalık"),
    "zv": MessageLookupByLibrary.simpleMessage("Ses"),
  };
}
