import 'package:flutter/material.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/services/device_service.dart';
import 'package:wave/widgets/wave_dialog.dart';

IconData deviceIcon(DeviceInfo d) {
  if (d.client == 'telegram') return Icons.send_rounded;
  switch (d.platform) {
    case 'ios':
      return Icons.phone_iphone_rounded;
    case 'android':
      return Icons.phone_android_rounded;
    case 'macos':
      return Icons.laptop_mac_rounded;
    case 'windows':
    case 'linux':
      return d.client == 'web' ? Icons.language_rounded : Icons.computer_rounded;
  }
  return d.client == 'web' ? Icons.language_rounded : Icons.devices_other_rounded;
}

String _two(int v) => v.toString().padLeft(2, '0');

String formatDeviceTime(DateTime? t, {bool full = false}) {
  if (t == null) return '';
  final now = DateTime.now();
  final time = '${_two(t.hour)}:${_two(t.minute)}';
  final sameDay = t.year == now.year && t.month == now.month && t.day == now.day;
  if (sameDay && !full) return time;
  final date = '${_two(t.day)}.${_two(t.month)}.${t.year}';
  return full ? '$date $time' : date;
}

class DevicesPage extends StatefulWidget {
  const DevicesPage({super.key});

  @override
  State<DevicesPage> createState() => _DevicesPageState();
}

class _DevicesPageState extends State<DevicesPage> {
  bool _loading = true;
  List<DeviceInfo>? _devices;
  String? _currentId;
  int _days = DeviceService.defaultAutoTerminateDays;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await DeviceService.sync(force: true);
    final id = await DeviceService.currentId();
    final list = await DeviceService.list();
    final days = await DeviceService.getAutoTerminateDays();
    if (!mounted) return;
    setState(() {
      _currentId = id;
      _devices = list;
      _days = days;
      _loading = false;
    });
  }

  BoxDecoration _card(BuildContext context) => BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      );

  Widget _header(String text) => Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 18, bottom: 4),
        child: Text(
          text,
          style: const TextStyle(fontSize: 15, color: Color.fromARGB(255, 110, 110, 110)),
        ),
      );

  String _subtitle(DeviceInfo d, bool current) {
    final parts = <String>[];
    if (d.countryLabel.isNotEmpty) parts.add(d.countryLabel);
    parts.add(current ? S.of(context).devOnline : formatDeviceTime(d.lastSeen));
    return parts.where((p) => p.isNotEmpty).join(' · ');
  }

  Widget _tile(DeviceInfo d, bool current) {
    return InkWell(
      borderRadius: BorderRadius.circular(34),
      onTap: () => _openDetails(d, current),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color.fromARGB(255, 0, 110, 200).withOpacity(0.12),
              ),
              child: Icon(deviceIcon(d), color: const Color.fromARGB(255, 0, 110, 200)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 17),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _subtitle(d, current),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      color: current
                          ? const Color.fromARGB(255, 0, 110, 200)
                          : const Color.fromARGB(255, 110, 110, 110),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirm(String text) {
    return showWaveConfirmDialog(
      context: context,
      message: text,
      cancelLabel: S.of(context).ot,
      confirmLabel: S.of(context).yes,
      destructive: true,
    );
  }

  Future<void> _terminate(DeviceInfo d) async {
    if (!await _confirm(S.of(context).devEndConfirm)) return;
    await DeviceService.terminate(d.id);
    await _load();
  }

  Future<void> _terminateOthers() async {
    if (!await _confirm(S.of(context).devEndOthersConfirm)) return;
    await DeviceService.terminateOthers();
    await _load();
  }

  Future<void> _setDays(int days) async {
    setState(() => _days = days);
    await DeviceService.setAutoTerminateDays(days);
    final id = _currentId;
    if (id != null) {
      await DeviceService.sync(force: true);
      await _load();
    }
  }

  String _daysLabel(int days) {
    final s = S.of(context);
    switch (days) {
      case 7:
        return s.devWeek1;
      case 30:
        return s.devMonth1;
      case 90:
        return s.devMonth3;
      default:
        return s.devMonth6;
    }
  }

  Widget _detailRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 110, 110, 110)),
              ),
            ),
            const SizedBox(width: 12),
            Flexible(child: Text(value, textAlign: TextAlign.end, style: const TextStyle(fontSize: 16))),
          ],
        ),
      );

  void _openDetails(DeviceInfo d, bool current) {
    final s = S.of(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color.fromARGB(255, 0, 110, 200).withOpacity(0.12),
                ),
                child: Icon(deviceIcon(d), size: 32, color: const Color.fromARGB(255, 0, 110, 200)),
              ),
              const SizedBox(height: 12),
              Text(
                d.name,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _detailRow(s.devCountry, d.countryLabel.isEmpty ? s.devUnknown : d.countryLabel),
              _detailRow(s.devCreated, formatDeviceTime(d.createdAt, full: true)),
              _detailRow(s.devLastSeen, current ? s.devOnline : formatDeviceTime(d.lastSeen, full: true)),
              if (d.notifications != null)
                _detailRow(s.uvedv, d.notifications! ? s.devNotifOn : s.devNotifOff),
              if (!current) ...[
                const SizedBox(height: 16),
                WaveDialogButton(
                  label: s.devEnd,
                  filled: true,
                  color: Colors.red,
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _terminate(d);
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final devices = _devices;
    Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (devices == null) {
      body = Center(
        child: Text(
          s.devUnavailable,
          style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 110, 110, 110)),
        ),
      );
    } else {
      final current = devices.where((d) => d.id == _currentId).toList();
      final others = devices.where((d) => d.id != _currentId).toList();
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          children: [
            if (current.isNotEmpty) ...[
              _header(s.devThis),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                decoration: _card(context),
                child: _tile(current.first, true),
              ),
            ],
            if (others.isNotEmpty)
              GestureDetector(
                onTap: _terminateOthers,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 50),
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: _card(context),
                  child: Row(
                    children: [
                      const Icon(Icons.back_hand_outlined, color: Colors.red),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          s.devEndOthers,
                          style: const TextStyle(fontSize: 17, color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            _header(s.devActive),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: _card(context),
              child: others.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(18),
                      child: Center(
                        child: Text(
                          s.devNoOthers,
                          style: const TextStyle(fontSize: 16, color: Color.fromARGB(255, 110, 110, 110)),
                        ),
                      ),
                    )
                  : Column(children: others.map((d) => _tile(d, false)).toList()),
            ),
            _header(s.devAutoEnd),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: _card(context),
              child: Column(
                children: DeviceService.autoTerminateOptions
                    .map(
                      (days) => InkWell(
                        borderRadius: BorderRadius.circular(34),
                        onTap: () => _setDays(days),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                          child: Row(
                            children: [
                              Expanded(child: Text(_daysLabel(days), style: const TextStyle(fontSize: 17))),
                              if (_days == days)
                                const Icon(Icons.check_rounded, color: Color.fromARGB(255, 0, 110, 200)),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Text(
              s.devTitle,
              style: const TextStyle(
                fontSize: 26,
                fontFamily: 'Nunito',
                fontVariations: [
                  FontVariation('wdth', 115),
                  FontVariation('wght', 750),
                ],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}

// this code was written by WAVES