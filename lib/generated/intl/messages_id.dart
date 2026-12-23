// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a id locale. All the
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
  String get localeName => 'id';

  static String m0(tip) => "Bantu saya dengan tips ini: ${tip}";

  static String m1(name, country) =>
      "Masuk baru: ${name}, ${country}. Apakah Anda?";

  static String m2(name) => "Masuk baru: ${name}. Apakah Anda?";

  static String m3(days) =>
      "${Intl.plural(days, other: 'Langganan Plus Anda berakhir dalam ${days} hari')}";

  static String m4(count) => "${count} bulan";

  static String m5(price) => "${price} ⭐️/bln";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Sisa ${pct}%. Selesaikan 1–2 tugas hari ini untuk menutupnya.";

  static String m8(avg, count) =>
      "Rata-rata setoran ≈ ${avg}. Sekitar ${count} lagi seperti itu.";

  static String m9(days) =>
      "Sisa ${days} hari. Langkah kecil harian mengejar lebih cepat daripada lonjakan besar.";

  static String m10(left) =>
      "Sisa ${left}. Perbarui tanggal atau naikkan setoran rutin.";

  static String m11(days, pct) =>
      "Sisa ${days} hari, progres ${pct}%. Pilih satu tugas penting hari ini.";

  static String m12(left) =>
      "Sisa ${left}. Setoran apa pun hari ini tetap maju.";

  static String m13(pct) =>
      "Progres ${pct}%. Satu langkah kecil hari ini lebih baik daripada rencana sempurna.";

  static String m14(pct) =>
      "Tugas selesai tapi progres ${pct}%. Tambah langkah baru agar momentum tetap jalan.";

  static String m15(current, total) => "Tips ${current} dari ${total}";

  static String m16(pct, peak) =>
      "Produktivitas ${pct}%. Anda biasanya lebih kuat di “${peak}” — jadwalkan pekerjaan penting saat itu.";

  static String m17(days, perDay, pct) =>
      "Sisa ${days} hari. ≈ ${perDay}/hari (progres ${pct}%).";

  static String m18(pct) =>
      "Progres ${pct}%. Konsistensi mengalahkan setoran besar yang jarang.";

  static String m19(days) =>
      "Streak ${days} hari. Jangan putus: satu tugas kecil hari ini sudah cukup.";

  static String m20(pct, peak, day) =>
      "Produktivitas ${pct}%. Puncak: ${peak}, hari terbaik: ${day}. Pertahankan ritme ini.";

  static String m21(done, total) =>
      "Selesai ${done} dari ${total}. Potong daftar atau jadwalkan ulang — lebih sedikit tugas, lebih tinggi penyelesaian.";

  static String m22(version) => "Versi ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Tugas ditambahkan"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Tambah tujuan"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Membaca…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup WAVE AI disalin",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Berpikir…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Aktif"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "API ini ditujukan untuk klien Ai pihak ketiga dan layanan eksternal yang dapat terhubung ke wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Gagal membuat kunci API",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Jaga kerahasiaan kunci API Anda. Siapa pun yang memilikinya dapat mengakses akun wave Anda.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("Kunci API siap"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Disimpan aman di perangkat ini dan disalin ke clipboard.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Izin API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Pilih apa yang asisten Ai Anda dapat lakukan dengan akun WAVE Anda.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Aktif"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Nonaktif"),
    "apr": MessageLookupByLibrary.simpleMessage("Apr"),
    "apr1": MessageLookupByLibrary.simpleMessage("April"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("Agu"),
    "aug1": MessageLookupByLibrary.simpleMessage("agustus"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Kunci otomatis"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Setelah 5 jam"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Setelah 5 menit",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Segera"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Setelah 1 jam"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage(
      "Setelah 1 menit",
    ),
    "avtprod": MessageLookupByLibrary.simpleMessage("Perpanjangan otomatis"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " - Tugas dan tujuan tanpa batas",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Keamanan"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Tidak, akhiri sesi"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Buka"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Perpanjang"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Langganan Plus Anda telah berakhir",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Langganan Plus Anda berakhir hari ini",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Tanpa pengingat"),
    "canSkip": MessageLookupByLibrary.simpleMessage("bisa dilewati"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Ubah kode sandi"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup ChatGPT Actions disalin",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Ada yang bisa dibantu?"),
    "cht": MessageLookupByLibrary.simpleMessage("kamis"),
    "cht2": MessageLookupByLibrary.simpleMessage("kam"),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "Yang termasuk dalam langganan:",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "Berapa yang sudah Anda kumpulkan?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("Setup CLI disalin"),
    "clol": MessageLookupByLibrary.simpleMessage(
      "Berapa yang ingin Anda tabung?",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Salin"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Tempel ke chat Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Salin setup Ai"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT di browser",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Salin setup ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Salin setup CLI"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage(
      "Salin konfigurasi MCP",
    ),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Buat akun"),
    "d": MessageLookupByLibrary.simpleMessage("Gelap"),
    "danzah": MessageLookupByLibrary.simpleMessage("Data dilindungi"),
    "dat": MessageLookupByLibrary.simpleMessage("Tanggal: "),
    "day": MessageLookupByLibrary.simpleMessage("siang"),
    "days": MessageLookupByLibrary.simpleMessage("hari\nberturut"),
    "db": MessageLookupByLibrary.simpleMessage("Tambah"),
    "dd": MessageLookupByLibrary.simpleMessage(" Hingga "),
    "dec": MessageLookupByLibrary.simpleMessage("Des"),
    "dec1": MessageLookupByLibrary.simpleMessage("desember"),
    "delete": MessageLookupByLibrary.simpleMessage("Tugas dihapus"),
    "den": MessageLookupByLibrary.simpleMessage("Tujuan uang"),
    "devActive": MessageLookupByLibrary.simpleMessage("Sesi aktif"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Otomatis akhiri sesi tidak aktif setelah",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("Negara"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Masuk pertama"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Akhiri sesi"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Akhiri sesi ini? Anda perlu masuk lagi di perangkat itu.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Akhiri semua sesi lain",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Akhiri semua sesi lain? Anda perlu masuk lagi di perangkat tersebut.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Aktivitas terakhir"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 bulan"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 bulan"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 bulan"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Tidak ada sesi aktif lain",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Nonaktif"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Aktif"),
    "devOnline": MessageLookupByLibrary.simpleMessage("online"),
    "devThis": MessageLookupByLibrary.simpleMessage("Perangkat ini"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Perangkat"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Tidak bisa memuat sesi",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Tidak diketahui"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 minggu"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "hingga kapan Anda ingin menabung",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("Hapus akun"),
    "dob": MessageLookupByLibrary.simpleMessage("Tambah tugas"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Tambahkan tugas pertama\nuntuk tujuan Anda",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Selesai"),
    "dup": MessageLookupByLibrary.simpleMessage("Duplikat"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Duplikat ke hari berikutnya",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Pilih emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Halo,"),
    "eml": MessageLookupByLibrary.simpleMessage("Nama pengguna Anda"),
    "en": MessageLookupByLibrary.simpleMessage("Inggris"),
    "enable": MessageLookupByLibrary.simpleMessage("Aktifkan"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Anda dapat menggunakan Touch ID atau Face ID alih-alih memasukkan kode sandi.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Aktifkan biometrik?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Masukkan PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan. Silakan coba lagi nanti",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("sore"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Jelajahi"),
    "feb": MessageLookupByLibrary.simpleMessage("Feb"),
    "feb1": MessageLookupByLibrary.simpleMessage("februari"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Buat kunci API"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Kartu tujuan tidak ditemukan di layar utama.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "hingga kapan Anda ingin mencapainya",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Tujuan"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Tujuan siap"),
    "goals": MessageLookupByLibrary.simpleMessage("Tujuan Saya"),
    "hello": MessageLookupByLibrary.simpleMessage("Halo!"),
    "high": MessageLookupByLibrary.simpleMessage("Tinggi"),
    "history": MessageLookupByLibrary.simpleMessage("Riwayat"),
    "hlp": MessageLookupByLibrary.simpleMessage("Bantuan"),
    "hr": MessageLookupByLibrary.simpleMessage("Tujuan Anda akan ada di sini"),
    "ikn": MessageLookupByLibrary.simpleMessage("Ikon aplikasi"),
    "importance": MessageLookupByLibrary.simpleMessage("Prioritas"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Jika ada masalah dengan internet dan permintaan,\natau jumlah permintaan sangat banyak,\njawaban atas pertanyaan Anda\nbisa memakan waktu 5 hingga 30 hari atau lebih.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Riwayat chat"),
    "istorp": MessageLookupByLibrary.simpleMessage("Riwayat kosong"),
    "istr": MessageLookupByLibrary.simpleMessage("Riwayat isi ulang"),
    "izmen": MessageLookupByLibrary.simpleMessage("Ubah"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Edit tugas"),
    "izuch": MessageLookupByLibrary.simpleMessage(
      "Pelajari lebih lanjut tentang w+",
    ),
    "jan": MessageLookupByLibrary.simpleMessage("Jan"),
    "jan1": MessageLookupByLibrary.simpleMessage("januari"),
    "jir": MessageLookupByLibrary.simpleMessage("Teks tebal"),
    "jul": MessageLookupByLibrary.simpleMessage("Jul"),
    "jul1": MessageLookupByLibrary.simpleMessage("juli"),
    "jun": MessageLookupByLibrary.simpleMessage("Jun"),
    "jun1": MessageLookupByLibrary.simpleMessage("juni"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "yang akan muncul di samping nama",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Kunci kode sandi"),
    "lngv": MessageLookupByLibrary.simpleMessage("Bahasa"),
    "low": MessageLookupByLibrary.simpleMessage("Rendah"),
    "mar": MessageLookupByLibrary.simpleMessage("Mar"),
    "mar1": MessageLookupByLibrary.simpleMessage("maret"),
    "may": MessageLookupByLibrary.simpleMessage("Mei"),
    "may1": MessageLookupByLibrary.simpleMessage("mei"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "Konfigurasi WAVE MCP disalin",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Tujuan dibuat!"),
    "medium": MessageLookupByLibrary.simpleMessage("Sedang"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "hingga kapan Anda ingin menabung",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Tabungan siap"),
    "morn": MessageLookupByLibrary.simpleMessage("pagi"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Pilih cara\nuntuk\nmenghubungi kami",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Tabung"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Menabung lebih dari yang dibutuhkan",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Nama"),
    "nap": MessageLookupByLibrary.simpleMessage("Pengingat"),
    "napozad": MessageLookupByLibrary.simpleMessage("Pengingat tugas"),
    "naz": MessageLookupByLibrary.simpleMessage("Masukkan nama tujuan Anda"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "Kata sandi baru tidak boleh sama dengan yang lama",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Belum ada isi ulang"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Belum punya akun?\nKlik untuk membuat",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Kata sandi salah"),
    "newchat": MessageLookupByLibrary.simpleMessage("Chat baru"),
    "newdial": MessageLookupByLibrary.simpleMessage("Dialog baru"),
    "ng": MessageLookupByLibrary.simpleMessage("klik opsi yang diinginkan"),
    "nhv": MessageLookupByLibrary.simpleMessage("Klik untuk memilih"),
    "night": MessageLookupByLibrary.simpleMessage("malam"),
    "nml": MessageLookupByLibrary.simpleMessage("Tanpa nama pengguna"),
    "nnm": MessageLookupByLibrary.simpleMessage("Tanpa nama"),
    "no": MessageLookupByLibrary.simpleMessage("Tidak"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("Belum ada kunci API"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Biarkan kosong jika tidak ada prioritas",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Tidak ada tugas minggu ini",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Tidak ada tugas belum selesai",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Nanti saja"),
    "nov": MessageLookupByLibrary.simpleMessage("Nov"),
    "nov1": MessageLookupByLibrary.simpleMessage("November"),
    "novprl": MessageLookupByLibrary.simpleMessage("Kata sandi baru"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Sesuaikan aplikasi"),
    "ntreb": MessageLookupByLibrary.simpleMessage("Simbol @ tidak diperlukan"),
    "nvzad": MessageLookupByLibrary.simpleMessage("Tugas baru"),
    "nz": MessageLookupByLibrary.simpleMessage("Tidak ada tugas"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Nama tugas"),
    "ob": MessageLookupByLibrary.simpleMessage("Tujuan biasa"),
    "obzorak": MessageLookupByLibrary.simpleMessage("ringkasan aktivitas"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Hapus semua"),
    "oct": MessageLookupByLibrary.simpleMessage("Okt"),
    "oct1": MessageLookupByLibrary.simpleMessage("oktober"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Desain"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Tanggal berakhir - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Semua data Anda dilindungi enkripsi ujung-ke-ujung ws1.1.\n\nEnkripsi dilakukan secara lokal di perangkat Anda sebelum dikirim ke cloud. Server wave hanya melihat rangkaian karakter acak.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Bayar"),
    "ot": MessageLookupByLibrary.simpleMessage("Batal"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Lepas pin"),
    "otnt": MessageLookupByLibrary.simpleMessage("Tarik"),
    "pcht": MessageLookupByLibrary.simpleMessage("Email"),
    "pdcb": MessageLookupByLibrary.simpleMessage("untuk Anda"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Untuk informasi lebih lanjut klik di sini",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Verifikasi identitas"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Izin pengingat tepat — agar notifikasi datang tepat saat Anda atur.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Izin aktivitas latar — di beberapa perangkat, pengingat mungkin tidak bekerja tanpa ini.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "Sistem akan meminta tiga izin. Diperlukan agar pengingat tugas datang tepat waktu dan berfungsi dengan benar.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Kami tidak memakai izin ini untuk hal buruk — hanya agar pengingat berfungsi dengan baik.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Izin notifikasi — agar Anda menerima pengingat.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Mengerti"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Perhatian!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Baca"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Baca tujuan"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Lihat tujuan biasa dan uang",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Baca statistik"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Lihat progres Anda",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Baca tugas"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Lihat tugas dan perencana Anda",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Tulis"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("Kelola tujuan"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Buat, edit, hapus, dan sematkan tujuan",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Kelola tugas"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Buat, edit, hapus, dan selesaikan tugas",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("Kunci API pribadi"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN tidak cocok, coba lagi",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("puncak\naktivitas"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 tahun"),
    "planner": MessageLookupByLibrary.simpleMessage("Perencana"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Kebijakan Privasi"),
    "pn": MessageLookupByLibrary.simpleMessage("senin"),
    "pn1": MessageLookupByLibrary.simpleMessage("Tujuan"),
    "pn2": MessageLookupByLibrary.simpleMessage("sen"),
    "pod": MessageLookupByLibrary.simpleMessage("Bagikan"),
    "polnn": MessageLookupByLibrary.simpleMessage("Pengguna tidak ditemukan"),
    "pop": MessageLookupByLibrary.simpleMessage("Tambah"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Jika Anda mengonfirmasi, semua data Anda akan dihapus.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Jika Anda mengonfirmasi, Anda akan keluar dari akun ini. Akun tidak dihapus dan data tidak hilang.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Catat nama pengguna dan kata sandi Anda;\njika Anda kehilangan informasi ini, Anda\ntidak akan bisa mengakses akun.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Sudahkah Anda mencatat\nnama pengguna dan kata sandi?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Jika Anda kehilangan nama pengguna, kata sandi, atau keduanya, Anda tidak akan bisa masuk kembali atau memulihkan data; kami menyarankan Anda mencatatnya agar akses tidak hilang. Dengan mengklik tombol, Anda menegaskan tanggung jawab menjaga data dan memastikan Anda dapat mengaksesnya kapan saja.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Tentang aplikasi"),
    "prl": MessageLookupByLibrary.simpleMessage("Kata sandi"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "Kata sandi minimal 6 karakter",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Lanjutkan"),
    "prochl": MessageLookupByLibrary.simpleMessage("Hari sebelumnya"),
    "produc": MessageLookupByLibrary.simpleMessage("produktivitas"),
    "producday": MessageLookupByLibrary.simpleMessage("hari\nproduktif"),
    "producmonth": MessageLookupByLibrary.simpleMessage("bulan\nproduktif"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "pt": MessageLookupByLibrary.simpleMessage("jumat"),
    "pt2": MessageLookupByLibrary.simpleMessage("jum"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Foto profil"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Anda punya tugas terjadwal",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("pengingat wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Izinkan notifikasi di pengaturan sistem",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Ubah"),
    "reg": MessageLookupByLibrary.simpleMessage("Pendaftaran"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Buat ulang kunci API",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Ulangi PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Rusia"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Ukuran teks"),
    "s": MessageLookupByLibrary.simpleMessage("Sistem"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Tidak bisa menyimpan tujuan. Silakan coba lagi.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("sabtu"),
    "sb2": MessageLookupByLibrary.simpleMessage("sab"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Tenggat:"),
    "seg": MessageLookupByLibrary.simpleMessage("Hari ini"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Pilih tanggal"),
    "selectImportance": MessageLookupByLibrary.simpleMessage("Pilih prioritas"),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Pilih metode pembayaran",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage(
      "Pilih tanggal dan waktu",
    ),
    "sep": MessageLookupByLibrary.simpleMessage("Sep"),
    "sep1": MessageLookupByLibrary.simpleMessage("September"),
    "setPin": MessageLookupByLibrary.simpleMessage("Atur PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Tujuan:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Bagikan dengan Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Lewati"),
    "skop": MessageLookupByLibrary.simpleMessage("Disalin ke clipboard"),
    "smen": MessageLookupByLibrary.simpleMessage("Ubah"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Target tabungan"),
    "sox": MessageLookupByLibrary.simpleMessage("Simpan"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Progres:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Metode pembayaran"),
    "sr": MessageLookupByLibrary.simpleMessage("rabu"),
    "sr2": MessageLookupByLibrary.simpleMessage("rab"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Pengingat"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Statistik"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Statistik dengan Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Pengaturan aplikasi"),
    "sub": MessageLookupByLibrary.simpleMessage("Langganan"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Sudah terkumpul"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("geser untuk menambah"),
    "tdy": MessageLookupByLibrary.simpleMessage("Hari ini pukul"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Kata sandi saat ini"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Saluran Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Hampir selesai"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("Dengan tempo Anda"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Tertinggal tempo"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Pecah jadi kecil"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Tambahkan 3 tugas kecil minggu ini — tujuan jadi nyata.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("Tenggat lewat"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Perbarui tanggal atau percepat. Tenggat realistis singkat lebih baik daripada tanpa batas.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Tenggat segera"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Jatuh tempo hari ini"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Setoran pertama"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Mulai dengan jumlah kecil hari ini — kebiasaan lebih penting daripada besarnya.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Tujuan selesai"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Kerja bagus. Kunci kebiasaannya: mulai tujuan serupa dengan kecepatan yang sama.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Jaga ritme"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Tips"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Butuh langkah berikutnya",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Tips periode"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage(
      "Rencana hingga tanggal",
    ),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Masih sepi"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Belum ada tugas di periode ini. Tambah 2–3 di perencana agar statistik hidup.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage("Setoran stabil"),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Mode streak"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Periode kuat"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Target tercapai"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Anda mencapai target. Rayakan, lalu tetapkan tonggak uang berikutnya.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage(
      "Terlalu banyak terbuka",
    ),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Besok pukul"),
    "tmv": MessageLookupByLibrary.simpleMessage("Tema aplikasi"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Besok"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Pilih jenis tujuan"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Nonaktifkan"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Nonaktifkan kode sandi",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Yakin ingin menonaktifkan kode sandi? Ini akan mengurangi keamanan aplikasi.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Nonaktifkan kode sandi?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage(
      "Aktifkan kode sandi",
    ),
    "tx": MessageLookupByLibrary.simpleMessage("Tampilkan teks"),
    "udalit": MessageLookupByLibrary.simpleMessage("Hapus"),
    "udlz": MessageLookupByLibrary.simpleMessage("Hapus tugas?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Sudah punya akun?\nKlik untuk masuk",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Tugas belum selesai",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Ketentuan Layanan"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("Pendaftaran berhasil!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Nama pengguna adalah nama unik yang mudah diingat, digunakan sebagai pengganti alamat email.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Nama pengguna"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Notifikasi tugas"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Notifikasi"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Pilih tanggal"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Pilih paket:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Masukkan nama"),
    "vdteml": MessageLookupByLibrary.simpleMessage("Masukkan nama pengguna"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Masukkan nama"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Kemarin"),
    "vib": MessageLookupByLibrary.simpleMessage("Getaran"),
    "viti": MessageLookupByLibrary.simpleMessage("Keluar"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Masuk ke akun Anda"),
    "vps": MessageLookupByLibrary.simpleMessage("masukkan jumlah"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Masukkan jumlah dan klik \'\$\'\nuntuk memilih mata uang",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Waktu: "),
    "vs": MessageLookupByLibrary.simpleMessage("minggu"),
    "vs2": MessageLookupByLibrary.simpleMessage("min"),
    "vt": MessageLookupByLibrary.simpleMessage("selasa"),
    "vt2": MessageLookupByLibrary.simpleMessage("sel"),
    "vti": MessageLookupByLibrary.simpleMessage("Masuk"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Masukkan jumlah"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Masukkan pertanyaan"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Masukkan nilai"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Pilih waktu"),
    "vvpv": MessageLookupByLibrary.simpleMessage("masukkan di kolom di bawah"),
    "w": MessageLookupByLibrary.simpleMessage("Terang"),
    "w1": MessageLookupByLibrary.simpleMessage("Lebih banyak kemungkinan"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Tanpa batas. Statistik. wave AI.\nDan semua ini termasuk dalam langganan w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Beralih ke w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Hubungkan Ai eksternal ke wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Ingin membuat yang lain?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PIN salah"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "Apa ini? Ini sistem enkripsi milik kami ws1.1, yang melindungi data pribadi Anda dari mata yang ingin tahu.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Ya"),
    "yesido": MessageLookupByLibrary.simpleMessage("Ya, sudah saya catat"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Siapa nama Anda?"),
    "zad": MessageLookupByLibrary.simpleMessage("Tugas"),
    "zadach": MessageLookupByLibrary.simpleMessage("Tugas: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Ajukan pertanyaan\ndan kami akan menjawab\nsesegera mungkin",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Sematkan"),
    "zakzad": MessageLookupByLibrary.simpleMessage("tugas\nselesai"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Nama pengguna ini sudah dipakai, pilih yang lain!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Emoji Anda di sini"),
    "zgd": MessageLookupByLibrary.simpleMessage("Per tahun"),
    "zmc": MessageLookupByLibrary.simpleMessage("Per bulan"),
    "znd": MessageLookupByLibrary.simpleMessage("Per minggu"),
    "zv": MessageLookupByLibrary.simpleMessage("Suara"),
  };
}
