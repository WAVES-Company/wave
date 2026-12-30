import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/l10n/supported_locales.dart';
import 'package:wave/pages/homepage/profile/devices.dart';
import 'package:wave/services/device_service.dart';
import 'package:wave/storage/secure.dart';
enum _BannerKind { login, subSoon, subEnded, announcement }

class _BannerData {
  final _BannerKind kind;
  final DeviceInfo? device;
  final int days;
  final Map<String, dynamic>? announcement;
  const _BannerData(this.kind, {this.device, this.days = 0, this.announcement});
}

class HomeBanner extends StatefulWidget {
  final bool isSubscribed;
  final DateTime? subscriptionExpiry;
  final VoidCallback onOpenSubscription;

  const HomeBanner({
    super.key,
    required this.isSubscribed,
    required this.subscriptionExpiry,
    required this.onOpenSubscription,
  });

  @override
  State<HomeBanner> createState() => HomeBannerState();
}

class HomeBannerState extends State<HomeBanner> {
  static const _subDismissPrefix = 'wave_banner_sub_';
  static const _annDismissPrefix = 'wave_banner_ann_';

  _BannerData? _data;
  bool _loading = false;
  bool _again = false;
  String _lang = '';
  String _deviceLang = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _deviceLang = Localizations.localeOf(context).languageCode;
    reload();
  }

  Future<String> _currentLang() async {
    String? saved;
    try {
      saved = await SecureStorageService.getLanguage();
    } catch (_) {}
    final fromSaved = WaveLocales.normalize(saved);
    final fromDevice = WaveLocales.normalize(_deviceLang);
    final lang = fromSaved ?? fromDevice ?? 'en';
    debugPrint('[BANNER] saved: $saved, in use: $lang');
    return lang;
  }

  @override
  void didUpdateWidget(HomeBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isSubscribed != widget.isSubscribed ||
        oldWidget.subscriptionExpiry != widget.subscriptionExpiry) {
      reload();
    }
  }

  String get _uid => Supabase.instance.client.auth.currentUser?.id ?? '';

  String _subKey(_BannerKind kind) {
    final exp = widget.subscriptionExpiry?.toUtc().toIso8601String() ?? '';
    return '$_subDismissPrefix${_uid}_${kind.name}_$exp';
  }

  Future<_BannerData?> _loginBanner() async {
    final currentId = await DeviceService.currentId();
    if (currentId == null) return null;
    final list = await DeviceService.list();
    if (list == null) return null;
    final ack = await DeviceService.acknowledged();
    for (final d in list) {
      if (d.id != currentId && !ack.contains(d.id)) {
        return _BannerData(_BannerKind.login, device: d);
      }
    }
    return null;
  }

  Future<_BannerData?> _subscriptionBanner(SharedPreferences prefs) async {
    final exp = widget.subscriptionExpiry;
    if (exp == null) return null;
    final now = DateTime.now();
    final left = exp.difference(now);
    if (left.isNegative) {
      if (prefs.getBool(_subKey(_BannerKind.subEnded)) == true) return null;
      return const _BannerData(_BannerKind.subEnded);
    }
    if (!widget.isSubscribed || left > const Duration(days: 3)) return null;
    if (prefs.getBool(_subKey(_BannerKind.subSoon)) == true) return null;
    final today = DateTime(now.year, now.month, now.day);
    final expDay = DateTime(exp.year, exp.month, exp.day);
    return _BannerData(_BannerKind.subSoon, days: expDay.difference(today).inDays);
  }

  Future<_BannerData?> _announcementBanner(SharedPreferences prefs) async {
    if (_uid.isEmpty) return null;
    try {
      final rows = await Supabase.instance.client
          .from('announcements')
          .select()
          .eq('active', true)
          .order('priority', ascending: false)
          .order('created_at', ascending: false);
      Set<String> dismissed = {};
      try {
        final d = await Supabase.instance.client
            .from('announcement_dismissals')
            .select('announcement_id')
            .eq('user_id', _uid);
        dismissed = d.map<String>((r) => r['announcement_id'].toString()).toSet();
      } catch (_) {}
      final now = DateTime.now().toUtc();
      for (final r in rows) {
        final id = r['id'].toString();
        if (dismissed.contains(id)) continue;
        if (prefs.getBool('$_annDismissPrefix${_uid}_$id') == true) continue;
        if (r['audience'] == 'plus' && !widget.isSubscribed) continue;
        final starts = DateTime.tryParse((r['starts_at'] as String?) ?? '');
        final ends = DateTime.tryParse((r['ends_at'] as String?) ?? '');
        if (starts != null && starts.isAfter(now)) continue;
        if (ends != null && !ends.isAfter(now)) continue;
        if (_localized(r, 'title').isEmpty && _localized(r, 'body').isEmpty) continue;
        return _BannerData(_BannerKind.announcement, announcement: Map<String, dynamic>.from(r));
      }
    } catch (_) {}
    return null;
  }

  Future<void> reload() async {
    if (_loading) {
      _again = true;
      return;
    }
    _loading = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      _lang = await _currentLang();
      final data = await _loginBanner() ??
          await _subscriptionBanner(prefs) ??
          await _announcementBanner(prefs);
      if (mounted) setState(() => _data = data);
    } catch (_) {
      if (mounted) setState(() => _data = null);
    } finally {
      _loading = false;
      if (_again && mounted) {
        _again = false;
        reload();
      }
    }
  }

  Future<void> _dismiss() async {
    final data = _data;
    if (data == null) return;
    setState(() => _data = null);
    final prefs = await SharedPreferences.getInstance();
    switch (data.kind) {
      case _BannerKind.login:
        await DeviceService.acknowledge(data.device!.id);
        break;
      case _BannerKind.subSoon:
      case _BannerKind.subEnded:
        await prefs.setBool(_subKey(data.kind), true);
        break;
      case _BannerKind.announcement:
        final id = data.announcement!['id'].toString();
        await prefs.setBool('$_annDismissPrefix${_uid}_$id', true);
        try {
          await Supabase.instance.client.from('announcement_dismissals').upsert({
            'user_id': _uid,
            'announcement_id': data.announcement!['id'],
          });
        } catch (_) {}
        break;
    }
    await reload();
  }

  Future<void> _terminateLogin() async {
    final d = _data?.device;
    if (d == null) return;
    setState(() => _data = null);
    await DeviceService.terminate(d.id);
    await DeviceService.acknowledge(d.id);
    await reload();
  }

  String _localized(Map<String, dynamic> a, String field) {
    String? pick(String code) {
      final value = a['${field}_$code'];
      if (value is! String) return null;
      final trimmed = value.trim();
      return trimmed.isEmpty ? null : trimmed;
    }

    final primary = pick(_lang);
    if (primary != null) return primary;

    if (_lang != 'en') {
      final en = pick('en');
      if (en != null) return en;
    }

    for (final code in WaveLocales.codes) {
      if (code == _lang || code == 'en') continue;
      final fallback = pick(code);
      if (fallback != null) return fallback;
    }
    return '';
  }

  Widget _button(String text, VoidCallback onTap, {Color? color}) =>
      TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: color ?? const Color.fromARGB(255, 0, 110, 200),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: color ?? const Color.fromARGB(255, 0, 110, 200),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final data = _data;
    if (data == null) return const SizedBox.shrink();
    final s = S.of(context);

    IconData icon;
    String? title;
    String text;
    List<Widget> actions;
    VoidCallback? openLink;

    switch (data.kind) {
      case _BannerKind.login:
        final d = data.device!;
        icon = deviceIcon(d);
        text = d.countryLabel.isEmpty
            ? s.bnNewLoginNoCountry(d.name)
            : s.bnNewLogin(d.name, d.countryLabel);
        actions = [
          _button(s.yes, _dismiss),
          _button(s.bnNo, _terminateLogin, color: Colors.red),
        ];
        break;
      case _BannerKind.subSoon:
        icon = Icons.workspace_premium_rounded;
        text = data.days <= 0 ? s.bnSubToday : s.bnSubSoon(data.days);
        actions = [_button(s.bnRenew, widget.onOpenSubscription)];
        break;
      case _BannerKind.subEnded:
        icon = Icons.workspace_premium_rounded;
        text = s.bnSubEnded;
        actions = [_button(s.bnRenew, widget.onOpenSubscription)];
        break;
      case _BannerKind.announcement:
        final a = data.announcement!;
        icon = Icons.campaign_rounded;
        final t = _localized(a, 'title');
        title = t.isEmpty ? null : t;
        text = _localized(a, 'body');
        if (t.isEmpty && text.isEmpty) return const SizedBox.shrink();
        final link = a['link'] as String?;
        actions = const [];
        if (link != null && link.trim().isNotEmpty) {
          openLink = () {
            final uri = Uri.tryParse(link.trim());
            if (uri != null) {
              launchUrl(uri, mode: LaunchMode.externalApplication)
                  .catchError((_) => false);
            }
          };
        }
        break;
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      padding: const EdgeInsets.fromLTRB(15, 12, 6, 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color.fromARGB(255, 0, 110, 200).withOpacity(0.12),
            ),
            child: Icon(icon, color: const Color.fromARGB(255, 0, 110, 200), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                if (text.isNotEmpty) Text(text, style: const TextStyle(fontSize: 15, height: 1.3)),
                if (actions.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Wrap(spacing: 4, children: actions),
                  ),
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: _dismiss,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.close_rounded, size: 20, color: Color.fromARGB(255, 110, 110, 110)),
              ),
              if (openLink != null)
                IconButton(
                  onPressed: openLink,
                  tooltip: s.bnOpen,
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(width: 40, height: 28),
                  icon: const Icon(Icons.chevron_right_rounded, size: 26, color: const Color.fromARGB(255, 0, 110, 200)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// this code was written by WAVES