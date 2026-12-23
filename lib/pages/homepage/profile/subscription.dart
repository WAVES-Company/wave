import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/generated/l10n.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart' as inset;
import 'package:wave/storage/secure.dart';
import 'tg_stub.dart' if (dart.library.js_interop) 'tg_web.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wave/widgets/wave_dialog.dart';

class Subscription extends StatefulWidget {
  const Subscription({super.key});

  @override
  State<Subscription> createState() => _SubscribeState();
}

class _SubscribeState extends State<Subscription> with WidgetsBindingObserver{
  int _selectedTariffIndex = 0;
  bool _isSubscribed = false;
  String _expirationDateText = '';
  String _selectedPaymentMethod = 'Stars';

  List<Map<String, dynamic>> _tariffs = [];

  @override
  void initState() {
    super.initState();
    _checkSubscriptionStatus();
    _loadPlans();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose(){
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state){
    if (state == AppLifecycleState.resumed) _checkSubscriptionStatus();
  }

  Future<void> _loadPlans() async {
    try {
      final rows = await Supabase.instance.client
          .from('plans')
          .select('id, months, stars')
          .eq('active', true)
          .order('months');
      if (!mounted) return;
      setState(() {
        _tariffs = rows.map<Map<String, dynamic>>((r) {
          final m = r['months'] as int;
          final s = r['stars'] as int;
          final sLocal = S.of(context);
          return {
            'id': r['id'],
            'title': m == 12 ? sLocal.planYear : sLocal.planMonths(m),
            'pricePerMonth': sLocal.pricePerMo((s / m).round()),
            'totalPrice': sLocal.starsTotal(s),
            'priceValue': s,
            'months': m,
          };
        }).toList();
        if (_selectedTariffIndex >= _tariffs.length) _selectedTariffIndex = 0;
      });
    } catch (_) {}
  }

  Future<void> _checkSubscriptionStatus() async {
    bool subscribed = await SecureStorageService.isSubscribed();
    DateTime? expiry;
    
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId != null) {
      try {
        final response = await Supabase.instance.client
            .from('profiles')
            .select('is_subscribed, subscription_expiry')
            .eq('id', userId)
            .maybeSingle();

        if (response != null) {
          subscribed = response['is_subscribed'] as bool? ?? false;
          final expiryStr = response['subscription_expiry'] as String?;
          
          if (expiryStr != null) {
            expiry = DateTime.tryParse(expiryStr);
          }
        }
      } catch (e) {
        final localExpiryStr = await SecureStorageService.getExpiryDate();
        if (localExpiryStr != null) {
          expiry = DateTime.tryParse(localExpiryStr);
        }
      }
    } else {
      final localExpiryStr = await SecureStorageService.getExpiryDate();
      if (localExpiryStr != null) {
        expiry = DateTime.tryParse(localExpiryStr);
      }
    }

    final now = DateTime.now();
    if (subscribed && expiry != null && expiry.isBefore(now)) {
      subscribed = false;
      
      if (userId != null) {
        try {
          await Supabase.instance.client
              .from('profiles')
              .update({'is_subscribed': false})
              .eq('id', userId);
        } catch (_) {}
      }
      
      await SecureStorageService.setSubscribed(false);
    }

    expiry ??= now.add(const Duration(days: 30));

    if (!mounted) return;
    setState(() {
      _isSubscribed = subscribed;
      _expirationDateText = _formatDate(expiry!);
    });
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return "$day.$month.$year";
  }

  void _showPaymentMethodBottomSheet() {
    String tempSelectedMethod = _selectedPaymentMethod;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    S.of(context).spsbpolt,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  RadioListTile<String>(
                    title: Text(S.of(context).tgStars, style: const TextStyle(fontSize: 18)),
                    value: 'Stars',
                    groupValue: tempSelectedMethod,
                    activeColor: Theme.of(context).colorScheme.primary,
                    onChanged: (String? value) {
                      setModalState(() {
                        tempSelectedMethod = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: WaveDialogButton(
                      label: S.of(context).selectPaymentMethod,
                      filled: true,
                      onPressed: () {
                        setState(() {
                          _selectedPaymentMethod = tempSelectedMethod;
                        });
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> buy(String plan) async {
    try {
      final res = await Supabase.instance.client.functions.invoke(
        'stars-invoice',
        body: {'plan': plan, 'lang': Localizations.localeOf(context).languageCode},
      );
      final link = res.data['link'] as String;
      if (isMiniApp) {
        openTgInvoice(link, (s) { if (s == 'paid') _checkSubscriptionStatus(); });
      } else {
        await launchUrl(Uri.parse(link), webOnlyWindowName: '_self');
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, size: 28),
          onPressed: () {
            Navigator.maybePop(context);
          },
        ),
        title: Text(
          S.of(context).sub,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 26,
            fontFamily: 'Nunito',
            fontVariations: [
              FontVariation('wdth', 115),
              FontVariation('wght', 750),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              constraints: const BoxConstraints(minHeight: 160),
              padding: const EdgeInsets.only(left: 30, right: 30),
              decoration: inset.BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(34),
                boxShadow: [
                  inset.BoxShadow(
                    color: Theme.of(context).shadowColor,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                    inset: true,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.all(0),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'w',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontVariations: [
                              FontVariation('wdth', 115),
                              FontVariation('wght', 750),
                            ],
                            fontSize: 60,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '+',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontVariations: [
                              FontVariation('wdth', 115),
                              FontVariation('wght', 750),
                            ],
                            fontSize: 40,
                            color: Color.fromARGB(255, 0, 110, 200),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_isSubscribed) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 15,
                          height: 15,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          S.of(context).aktiv,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: _showPaymentMethodBottomSheet,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).spsbpolt,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                _selectedPaymentMethod,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.chevron_right, size: 22),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          '${S.of(context).okonchn}$_expirationDateText',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                  ] else ...[
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              S.of(context).chtvhd,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(
                      color: Colors.grey.withOpacity(0.4),
                      thickness: 1,
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              S.of(context).stsandudr,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              S.of(context).bez,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(0),
                      child: Row(
                        children: [
                          const Text(
                            ' - ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            S.of(context).waveAi,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Nunito',
                              fontVariations: [
                                FontVariation('wdth', 115),
                                FontVariation('wght', 750),
                              ],
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              S.of(context).izuch,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color.fromARGB(255, 110, 110, 110),
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 20),

            Center(
              child: Text(
                S.of(context).vbtar,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _tariffs.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.35,
                ),
                itemBuilder: (context, index) {
                  final isSelected = _selectedTariffIndex == index;
                  final tariff = _tariffs[index];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedTariffIndex = index;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: inset.BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          inset.BoxShadow(
                            color: Theme.of(context).shadowColor,
                            blurRadius: 10,
                            offset: const Offset(0, 8),
                            inset: isSelected,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            tariff['title']!,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            tariff['pricePerMonth']!,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            tariff['totalPrice']!,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),

      bottomNavigationBar: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, bottom: 15, top: 5),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: WaveDialogButton(
                    label:
                        "${S.of(context).oplt} ${_tariffs.isEmpty ? '...' : _tariffs[_selectedTariffIndex]['priceValue']} ⭐",
                    filled: true,
                    onPressed: _tariffs.isEmpty
                        ? null
                        : () => buy(_tariffs[_selectedTariffIndex]['id']),
                  ),
                ),
              ),
            ),
    );
  }
}

// this code was written by WAVES