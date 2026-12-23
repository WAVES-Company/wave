// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ja locale. All the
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
  String get localeName => 'ja';

  static String m0(tip) => "このヒントを手伝って: ${tip}";

  static String m1(name, country) => "新しいサインイン: ${name}、${country}。あなたですか？";

  static String m2(name) => "新しいサインイン: ${name}。あなたですか？";

  static String m3(days) =>
      "${Intl.plural(days, other: 'Plus サブスクリプションの終了まであと ${days} 日')}";

  static String m4(count) => "${count} か月";

  static String m5(price) => "${price} ⭐️/月";

  static String m6(count) => "${count} Stars";

  static String m7(pct) => "あと ${pct}%。今日1〜2タスク終えて仕上げましょう。";

  static String m8(avg, count) => "平均入金 ≈ ${avg}。あと約 ${count} 回同程度。";

  static String m9(days) => "残り ${days} 日。毎日の小さな一歩が一気の大きな取り組みより効きます。";

  static String m10(left) => "残り ${left}。日付を更新するか定期入金を増やしましょう。";

  static String m11(days, pct) => "残り ${days} 日、進捗 ${pct}%。今日のキータスクを1つ選びましょう。";

  static String m12(left) => "残り ${left}。今日の入金なら何でも前進になります。";

  static String m13(pct) => "進捗 ${pct}%。完璧な計画より今日の小さな一歩。";

  static String m14(pct) => "タスクは終わりましたが進捗は ${pct}%。勢いを保つ新しいステップを追加しましょう。";

  static String m15(current, total) => "ヒント ${current} / ${total}";

  static String m16(pct, peak) => "生産性 ${pct}%。「${peak}」が得意な傾向 — 重要な作業はその時間に。";

  static String m17(days, perDay, pct) =>
      "残り ${days} 日。≈ ${perDay}/日（進捗 ${pct}%）。";

  static String m18(pct) => "進捗 ${pct}%。たまの大きな入金より継続が勝ちます。";

  static String m19(days) => "${days} 日連続。途切れさせない — 今日は小さなタスク1つで十分。";

  static String m20(pct, peak, day) =>
      "生産性 ${pct}%。ピーク: ${peak}、ベスト日: ${day}。このリズムを維持。";

  static String m21(done, total) =>
      "${total} 中 ${done} 完了。リストを減らすか余分を再スケジュール — 少なく、完了率を上げる。";

  static String m22(version) => "バージョン ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("タスクを追加しました"),
    "addGoal": MessageLookupByLibrary.simpleMessage("ゴールを追加"),
    "aiReading": MessageLookupByLibrary.simpleMessage("読み取り中…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage("WAVE AI 設定をコピーしました"),
    "aiThinking": MessageLookupByLibrary.simpleMessage("考え中…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("有効"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "この API は、wave に接続できるサードパーティの Ai クライアントや外部サービス向けです。",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage("API キーの生成に失敗しました"),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "API キーは非公開にしてください。知っている人は wave アカウントにアクセスできる可能性があります。",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("API キーの準備完了"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "この端末に安全に保存され、クリップボードにコピーしました。",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("API 権限"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Ai アシスタントが WAVE アカウントでできることを選びます。",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("有効"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("オフ"),
    "apr": MessageLookupByLibrary.simpleMessage("4月"),
    "apr1": MessageLookupByLibrary.simpleMessage("4月"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("8月"),
    "aug1": MessageLookupByLibrary.simpleMessage("8月"),
    "autoLock": MessageLookupByLibrary.simpleMessage("自動ロック"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("5時間後"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage("5分後"),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("すぐ"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("1時間後"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("1分後"),
    "avtprod": MessageLookupByLibrary.simpleMessage("自動更新"),
    "bez": MessageLookupByLibrary.simpleMessage(" - タスクとゴール無制限"),
    "bezv": MessageLookupByLibrary.simpleMessage("セキュリティ"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("いいえ、セッションを終了"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("開く"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("更新"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage("Plus サブスクリプションは終了しました"),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Plus サブスクリプションは今日終了します",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("リマインダーなし"),
    "canSkip": MessageLookupByLibrary.simpleMessage("スキップできます"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("パスコードを変更"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions 設定をコピーしました",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("何をお手伝いしましょうか？"),
    "cht": MessageLookupByLibrary.simpleMessage("木曜日"),
    "cht2": MessageLookupByLibrary.simpleMessage("木"),
    "chtvhd": MessageLookupByLibrary.simpleMessage("サブスクリプションに含まれるもの:"),
    "ckolnak": MessageLookupByLibrary.simpleMessage("すでにいくら貯まっていますか？"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("CLI 設定をコピーしました"),
    "clol": MessageLookupByLibrary.simpleMessage("いくら貯めたいですか？"),
    "copy": MessageLookupByLibrary.simpleMessage("コピー"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Ai チャットに貼り付け"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Ai 設定をコピー"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage("ブラウザのカスタム GPT"),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "ChatGPT Actions 設定をコピー",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code、Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("CLI 設定をコピー"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("MCP 設定をコピー"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop、Cursor、VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("アカウントを作成"),
    "d": MessageLookupByLibrary.simpleMessage("ダーク"),
    "danzah": MessageLookupByLibrary.simpleMessage("データは保護されています"),
    "dat": MessageLookupByLibrary.simpleMessage("日付: "),
    "day": MessageLookupByLibrary.simpleMessage("昼"),
    "days": MessageLookupByLibrary.simpleMessage("日連続"),
    "db": MessageLookupByLibrary.simpleMessage("追加"),
    "dd": MessageLookupByLibrary.simpleMessage(" 〜 "),
    "dec": MessageLookupByLibrary.simpleMessage("12月"),
    "dec1": MessageLookupByLibrary.simpleMessage("12月"),
    "delete": MessageLookupByLibrary.simpleMessage("タスクを削除しました"),
    "den": MessageLookupByLibrary.simpleMessage("貯金ゴール"),
    "devActive": MessageLookupByLibrary.simpleMessage("アクティブなセッション"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage("非アクティブなセッションを自動終了"),
    "devCountry": MessageLookupByLibrary.simpleMessage("国"),
    "devCreated": MessageLookupByLibrary.simpleMessage("初回サインイン"),
    "devEnd": MessageLookupByLibrary.simpleMessage("セッションを終了"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "このセッションを終了しますか？そのデバイスで再ログインが必要です。",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage("他のセッションをすべて終了"),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "他のセッションをすべて終了しますか？それらのデバイスで再ログインが必要です。",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("最終アクティビティ"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1か月"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3か月"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6か月"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage("他にアクティブなセッションはありません"),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("オフ"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("オン"),
    "devOnline": MessageLookupByLibrary.simpleMessage("オンライン"),
    "devThis": MessageLookupByLibrary.simpleMessage("このデバイス"),
    "devTitle": MessageLookupByLibrary.simpleMessage("デバイス"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage("セッションを読み込めませんでした"),
    "devUnknown": MessageLookupByLibrary.simpleMessage("不明"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1週間"),
    "dkhk": MessageLookupByLibrary.simpleMessage("いつまでに貯めるか"),
    "dlt": MessageLookupByLibrary.simpleMessage("アカウントを削除"),
    "dob": MessageLookupByLibrary.simpleMessage("タスクを追加"),
    "dobpz": MessageLookupByLibrary.simpleMessage("最初のタスクを\nゴールに追加"),
    "done": MessageLookupByLibrary.simpleMessage("完了"),
    "dup": MessageLookupByLibrary.simpleMessage("複製"),
    "duptond": MessageLookupByLibrary.simpleMessage("翌日に複製"),
    "em": MessageLookupByLibrary.simpleMessage("絵文字を選択"),
    "emailBody": MessageLookupByLibrary.simpleMessage("こんにちは、"),
    "eml": MessageLookupByLibrary.simpleMessage("ユーザー名"),
    "en": MessageLookupByLibrary.simpleMessage("英語"),
    "enable": MessageLookupByLibrary.simpleMessage("有効にする"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "パスコードの代わりに Touch ID または Face ID を使えます。",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "生体認証を有効にしますか？",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("PINを入力"),
    "err": MessageLookupByLibrary.simpleMessage("エラーが発生しました。後でもう一度お試しください"),
    "evn": MessageLookupByLibrary.simpleMessage("夕方"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("見る"),
    "feb": MessageLookupByLibrary.simpleMessage("2月"),
    "feb1": MessageLookupByLibrary.simpleMessage("2月"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("API キーを生成"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "ホーム画面でゴールカードが見つかりませんでした。",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage("いつまでに達成するか"),
    "goalLabel": MessageLookupByLibrary.simpleMessage("ゴール"),
    "goalReady": MessageLookupByLibrary.simpleMessage("ゴールの準備完了"),
    "goals": MessageLookupByLibrary.simpleMessage("マイゴール"),
    "hello": MessageLookupByLibrary.simpleMessage("こんにちは！"),
    "high": MessageLookupByLibrary.simpleMessage("高"),
    "history": MessageLookupByLibrary.simpleMessage("履歴"),
    "hlp": MessageLookupByLibrary.simpleMessage("ヘルプ"),
    "hr": MessageLookupByLibrary.simpleMessage("目標はここに表示されます"),
    "ikn": MessageLookupByLibrary.simpleMessage("アプリアイコン"),
    "importance": MessageLookupByLibrary.simpleMessage("優先度"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "インターネットやリクエストに問題がある場合、\nまたはリクエストが非常に多い場合、\n回答まで5〜30日以上かかることがあります。",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("チャット履歴"),
    "istorp": MessageLookupByLibrary.simpleMessage("履歴は空です"),
    "istr": MessageLookupByLibrary.simpleMessage("入金履歴"),
    "izmen": MessageLookupByLibrary.simpleMessage("編集"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("タスクを編集"),
    "izuch": MessageLookupByLibrary.simpleMessage("w+ について詳しく"),
    "jan": MessageLookupByLibrary.simpleMessage("1月"),
    "jan1": MessageLookupByLibrary.simpleMessage("1月"),
    "jir": MessageLookupByLibrary.simpleMessage("太字"),
    "jul": MessageLookupByLibrary.simpleMessage("7月"),
    "jul1": MessageLookupByLibrary.simpleMessage("7月"),
    "jun": MessageLookupByLibrary.simpleMessage("6月"),
    "jun1": MessageLookupByLibrary.simpleMessage("6月"),
    "kbrsn": MessageLookupByLibrary.simpleMessage("名前の横に表示されます"),
    "key": MessageLookupByLibrary.simpleMessage("パスキー"),
    "kod": MessageLookupByLibrary.simpleMessage("パスコード"),
    "lngv": MessageLookupByLibrary.simpleMessage("言語"),
    "low": MessageLookupByLibrary.simpleMessage("低"),
    "mar": MessageLookupByLibrary.simpleMessage("3月"),
    "mar1": MessageLookupByLibrary.simpleMessage("3月"),
    "may": MessageLookupByLibrary.simpleMessage("5月"),
    "may1": MessageLookupByLibrary.simpleMessage("5月"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "WAVE MCP 設定をコピーしました",
    ),
    "md": MessageLookupByLibrary.simpleMessage("ゴールを作成しました！"),
    "medium": MessageLookupByLibrary.simpleMessage("中"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage("いつまでに貯めるか"),
    "moneyReady": MessageLookupByLibrary.simpleMessage("貯金の準備完了"),
    "morn": MessageLookupByLibrary.simpleMessage("朝"),
    "msngr": MessageLookupByLibrary.simpleMessage("お問い合わせ方法を\n選択してください"),
    "nak": MessageLookupByLibrary.simpleMessage("貯める"),
    "nakbols": MessageLookupByLibrary.simpleMessage("必要以上に貯まっています"),
    "name": MessageLookupByLibrary.simpleMessage("名前"),
    "nap": MessageLookupByLibrary.simpleMessage("リマインダー"),
    "napozad": MessageLookupByLibrary.simpleMessage("タスクリマインダー"),
    "naz": MessageLookupByLibrary.simpleMessage("ゴール名を入力"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage("新しいパスワードは古いものと同じにできません"),
    "netpop": MessageLookupByLibrary.simpleMessage("入金なし"),
    "netsoz": MessageLookupByLibrary.simpleMessage("アカウントをお持ちでないですか？\nタップして作成"),
    "nevprl": MessageLookupByLibrary.simpleMessage("パスワードが正しくありません"),
    "newchat": MessageLookupByLibrary.simpleMessage("新しいチャット"),
    "newdial": MessageLookupByLibrary.simpleMessage("新しい会話"),
    "ng": MessageLookupByLibrary.simpleMessage("希望の項目をタップ"),
    "nhv": MessageLookupByLibrary.simpleMessage("タップして選択"),
    "night": MessageLookupByLibrary.simpleMessage("夜"),
    "nml": MessageLookupByLibrary.simpleMessage("ユーザー名なし"),
    "nnm": MessageLookupByLibrary.simpleMessage("名前なし"),
    "no": MessageLookupByLibrary.simpleMessage("いいえ"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("API キーはまだありません"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage("優先度がなければ空のまま"),
    "noTasks": MessageLookupByLibrary.simpleMessage("今週はタスクなし"),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage("未完了のタスクはありません"),
    "notNow": MessageLookupByLibrary.simpleMessage("後で"),
    "nov": MessageLookupByLibrary.simpleMessage("11月"),
    "nov1": MessageLookupByLibrary.simpleMessage("11月"),
    "novprl": MessageLookupByLibrary.simpleMessage("新しいパスワード"),
    "nstrt": MessageLookupByLibrary.simpleMessage("アプリをカスタマイズ"),
    "ntreb": MessageLookupByLibrary.simpleMessage("@ は不要です"),
    "nvzad": MessageLookupByLibrary.simpleMessage("新しいタスク"),
    "nz": MessageLookupByLibrary.simpleMessage("タスクなし"),
    "nzzad": MessageLookupByLibrary.simpleMessage("タスク名"),
    "ob": MessageLookupByLibrary.simpleMessage("通常のゴール"),
    "obzorak": MessageLookupByLibrary.simpleMessage("アクティビティ概要"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("すべて消去"),
    "oct": MessageLookupByLibrary.simpleMessage("10月"),
    "oct1": MessageLookupByLibrary.simpleMessage("10月"),
    "ofrv": MessageLookupByLibrary.simpleMessage("デザイン"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("終了日 - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "すべてのデータは ws1.1 エンドツーエンド暗号化で保護されています。\n\n暗号化はクラウド送信前に端末上で行われます。wave サーバーにはランダムな文字列しか見えません。",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("支払う"),
    "ot": MessageLookupByLibrary.simpleMessage("キャンセル"),
    "otkrp": MessageLookupByLibrary.simpleMessage("ピン留め解除"),
    "otnt": MessageLookupByLibrary.simpleMessage("引出"),
    "pcht": MessageLookupByLibrary.simpleMessage("メール"),
    "pdcb": MessageLookupByLibrary.simpleMessage("自分好みに"),
    "pdrbn": MessageLookupByLibrary.simpleMessage("詳しくはこちらをタップ"),
    "pdtlic": MessageLookupByLibrary.simpleMessage("本人確認"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "正確なリマインダー — 設定した時刻に届けるため。",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "バックグラウンド活動 — 端末によってはこれがないと動かないことがあります。",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "システムが3つの権限を求めます。タスクリマインダーを時間どおりに届けるために必要です。",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "悪用はしません — リマインダーのためだけに使います。",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "通知 — リマインダーを受け取るため。",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("了解"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("ご注意！"),
    "permRead": MessageLookupByLibrary.simpleMessage("読み取り"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("ゴールを読み取り"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage("通常・貯金ゴールを表示"),
    "permReadStats": MessageLookupByLibrary.simpleMessage("統計を読み取り"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage("進捗を表示"),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("タスクを読み取り"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage("タスクとプランナーを表示"),
    "permWrite": MessageLookupByLibrary.simpleMessage("書き込み"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage("ゴールを管理"),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "ゴールの作成・編集・削除・ピン留め",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("タスクを管理"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "タスクの作成・編集・削除・完了",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("個人用 API キー"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "PINが一致しません。もう一度お試しください",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("活動の\nピーク"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1年"),
    "planner": MessageLookupByLibrary.simpleMessage("プランナー"),
    "pltknf": MessageLookupByLibrary.simpleMessage("プライバシーポリシー"),
    "pn": MessageLookupByLibrary.simpleMessage("月曜日"),
    "pn1": MessageLookupByLibrary.simpleMessage("ゴール"),
    "pn2": MessageLookupByLibrary.simpleMessage("月"),
    "pod": MessageLookupByLibrary.simpleMessage("共有"),
    "polnn": MessageLookupByLibrary.simpleMessage("ユーザーが見つかりません"),
    "pop": MessageLookupByLibrary.simpleMessage("追加"),
    "potverudal": MessageLookupByLibrary.simpleMessage("確認すると、すべてのデータが削除されます。"),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "確認すると、このアカウントからログアウトします。アカウントは削除されず、データも失われません。",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "ユーザー名とパスワードを書き留めてください。\n失うとアカウントにアクセスできなくなります。",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage("ユーザー名とパスワードを\n書き留めましたか？"),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "ユーザー名・パスワードを失うと再ログインもデータ復元もできません。書き留めることをおすすめします。ボタンを押すことで、データの管理責任を受け入れたことになります。",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("アプリについて"),
    "prl": MessageLookupByLibrary.simpleMessage("パスワード"),
    "prlot": MessageLookupByLibrary.simpleMessage("パスワードは6文字以上必要です"),
    "pro": MessageLookupByLibrary.simpleMessage("続ける"),
    "prochl": MessageLookupByLibrary.simpleMessage("過去の日"),
    "produc": MessageLookupByLibrary.simpleMessage("生産性"),
    "producday": MessageLookupByLibrary.simpleMessage("生産的な\n日"),
    "producmonth": MessageLookupByLibrary.simpleMessage("生産的な\n月"),
    "profile": MessageLookupByLibrary.simpleMessage("プロフィール"),
    "pt": MessageLookupByLibrary.simpleMessage("金曜日"),
    "pt2": MessageLookupByLibrary.simpleMessage("金"),
    "ptpr": MessageLookupByLibrary.simpleMessage("プロフィール写真"),
    "pushBody": MessageLookupByLibrary.simpleMessage("予定のタスクがあります"),
    "pushTitle": MessageLookupByLibrary.simpleMessage("waveのリマインダー"),
    "razuved": MessageLookupByLibrary.simpleMessage("システム設定で通知を許可してください"),
    "rdkt": MessageLookupByLibrary.simpleMessage("編集"),
    "reg": MessageLookupByLibrary.simpleMessage("登録"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage("API キーを再生成"),
    "repeatPin": MessageLookupByLibrary.simpleMessage("PINを再入力"),
    "rus": MessageLookupByLibrary.simpleMessage("ロシア語"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("文字サイズ"),
    "s": MessageLookupByLibrary.simpleMessage("システム"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "ゴールを保存できませんでした。もう一度お試しください。",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("土曜日"),
    "sb2": MessageLookupByLibrary.simpleMessage("土"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 期限:"),
    "seg": MessageLookupByLibrary.simpleMessage("今日"),
    "selectDate": MessageLookupByLibrary.simpleMessage("日付を選択"),
    "selectImportance": MessageLookupByLibrary.simpleMessage("優先度を選択"),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage("支払い方法を選択"),
    "selectTime": MessageLookupByLibrary.simpleMessage("日時を選択"),
    "sep": MessageLookupByLibrary.simpleMessage("9月"),
    "sep1": MessageLookupByLibrary.simpleMessage("9月"),
    "setPin": MessageLookupByLibrary.simpleMessage("PINを設定"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 ゴール:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Ai と共有"),
    "skip": MessageLookupByLibrary.simpleMessage("スキップ"),
    "skop": MessageLookupByLibrary.simpleMessage("クリップボードにコピーしました"),
    "smen": MessageLookupByLibrary.simpleMessage("変更"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 貯める目標"),
    "sox": MessageLookupByLibrary.simpleMessage("保存"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 進捗:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("支払い方法"),
    "sr": MessageLookupByLibrary.simpleMessage("水曜日"),
    "sr2": MessageLookupByLibrary.simpleMessage("水"),
    "srttkst": MessageLookupByLibrary.simpleMessage("リマインダー"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("統計"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(" - Strike Mode 付き統計"),
    "sttapp": MessageLookupByLibrary.simpleMessage("アプリ設定"),
    "sub": MessageLookupByLibrary.simpleMessage("サブスクリプション"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 すでに貯まった額"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("スワイプして追加"),
    "tdy": MessageLookupByLibrary.simpleMessage("今日"),
    "tekprl": MessageLookupByLibrary.simpleMessage("現在のパスワード"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Telegramチャンネル wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("もう少し"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("自分のペースで"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("ペース遅れ"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("小さく分ける"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "今週の小さなタスクを3つ追加 — ゴールが具体化します。",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("期限超過"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "日付を更新するかペースを上げましょう。短く現実的な期限が無期限より良いです。",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("期限が近い"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("今日が期限"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("初回入金"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "今日は少額から — 金額より習慣が大切です。",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("ゴール達成"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "お疲れさまです。習慣を定着させ、同じペースで似たゴールを始めましょう。",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("リズムを保つ"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("ヒント"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage("次の一歩が必要"),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("期間のヒント"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("今までの計画"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("まだ静か"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "この期間はまだタスクなし。プランナーに2〜3件追加して統計を動かしましょう。",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage("コツコツ入金"),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("連続記録モード"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("好調な時期"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("目標額達成"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "目標に到達しました。祝って、次の貯金マイルストーンを設定しましょう。",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("未完が多い"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("明日"),
    "tmv": MessageLookupByLibrary.simpleMessage("アプリのテーマ"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("明日"),
    "tpcl": MessageLookupByLibrary.simpleMessage("ゴールの種類を選択"),
    "turnOff": MessageLookupByLibrary.simpleMessage("オフにする"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("パスコードをオフ"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "パスコードをオフにすると、アプリのセキュリティが低下します。よろしいですか？",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "パスコードをオフにしますか？",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("パスコードをオン"),
    "tx": MessageLookupByLibrary.simpleMessage("テキストを表示"),
    "udalit": MessageLookupByLibrary.simpleMessage("削除"),
    "udlz": MessageLookupByLibrary.simpleMessage("タスクを削除しますか？"),
    "uject": MessageLookupByLibrary.simpleMessage("すでにアカウントがありますか？\nタップしてログイン"),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage("未完了のタスク"),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("利用規約"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("登録が完了しました！"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*ユーザー名は、メールの代わりに使う、覚えやすい固有の名前です。",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("ユーザー名"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("タスク通知"),
    "uvedv": MessageLookupByLibrary.simpleMessage("通知"),
    "vbdt": MessageLookupByLibrary.simpleMessage("日付を選択"),
    "vbtar": MessageLookupByLibrary.simpleMessage("プランを選択:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("名前を入力"),
    "vdteml": MessageLookupByLibrary.simpleMessage("ユーザー名を入力"),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("名前を入力"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("昨日"),
    "vib": MessageLookupByLibrary.simpleMessage("バイブレーション"),
    "viti": MessageLookupByLibrary.simpleMessage("ログアウト"),
    "voivsv": MessageLookupByLibrary.simpleMessage("アカウントにログイン"),
    "vps": MessageLookupByLibrary.simpleMessage("金額を入力"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "金額を入力し、\'\$\' をタップして\n通貨を選択",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("時間: "),
    "vs": MessageLookupByLibrary.simpleMessage("日曜日"),
    "vs2": MessageLookupByLibrary.simpleMessage("日"),
    "vt": MessageLookupByLibrary.simpleMessage("火曜日"),
    "vt2": MessageLookupByLibrary.simpleMessage("火"),
    "vti": MessageLookupByLibrary.simpleMessage("ログイン"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("金額を入力"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("質問を入力"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("値を入力"),
    "vvnap": MessageLookupByLibrary.simpleMessage("時間を選択"),
    "vvpv": MessageLookupByLibrary.simpleMessage("下の欄に入力"),
    "w": MessageLookupByLibrary.simpleMessage("ライト"),
    "w1": MessageLookupByLibrary.simpleMessage("もっとできること"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "制限なし。統計。wave AI。\nすべて w+ サブスクリプションに含まれます。",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("w+ に切り替え"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage("外部 Ai を wave に接続"),
    "wnt": MessageLookupByLibrary.simpleMessage("もう1つ作成しますか？"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PINが違います"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "これは何？ 私たち独自の ws1.1 暗号化システムで、個人データを他人の目から守ります。",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("はい"),
    "yesido": MessageLookupByLibrary.simpleMessage("はい、書き留めました"),
    "yrnm": MessageLookupByLibrary.simpleMessage("お名前は？"),
    "zad": MessageLookupByLibrary.simpleMessage("タスク"),
    "zadach": MessageLookupByLibrary.simpleMessage("タスク: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "質問を送ってください\nできるだけ早く\nお返事します",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("ピン留め"),
    "zakzad": MessageLookupByLibrary.simpleMessage("完了した\nタスク"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "このユーザー名は既に使われています。別の名前を選んでください！",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("絵文字はここに表示"),
    "zgd": MessageLookupByLibrary.simpleMessage("年間"),
    "zmc": MessageLookupByLibrary.simpleMessage("月間"),
    "znd": MessageLookupByLibrary.simpleMessage("週間"),
    "zv": MessageLookupByLibrary.simpleMessage("サウンド"),
  };
}
