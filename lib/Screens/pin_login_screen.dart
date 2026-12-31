
import 'package:flutter/material.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class PinGateState {
  static bool loggedIn = false;
  static bool owner = false;
}

class PinLoginScreen extends StatefulWidget {
  final VoidCallback onOpenQueueDisplay;
  final VoidCallback onLoginSuccess;
  const PinLoginScreen({super.key, required this.onOpenQueueDisplay, required this.onLoginSuccess});
  @override
  State<PinLoginScreen> createState() => _PinLoginScreenState();
}

class _PinLoginScreenState extends State<PinLoginScreen> {
  final SettingsService _settings = SettingsService();
  String _pin = '';
  String? _error;
  void _tap(String key) {
    if (key == '⌫') {
      setState(() { if (_pin.isNotEmpty) _pin = _pin.substring(0, _pin.length - 1); _error = null; });
      return;
    }
    if (_pin.length >= 6) return;
    setState(() { _pin += key; _error = null; });
    if (_pin.length >= 4) {
      final owner = _pin == _settings.ownerPin;
      if (owner || _pin == _settings.cashierPin) {
        PinGateState.loggedIn = true;
        PinGateState.owner = owner;
        widget.onLoginSuccess();
      } else {
        setState(() { _pin = ''; _error = 'PIN tidak sesuai. Coba lagi.'; });
      }
    }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF171310),
    body: SafeArea(child: Center(child: SingleChildScrollView(child: Container(
      constraints: const BoxConstraints(maxWidth: 390),
      margin: const EdgeInsets.all(22), padding: const EdgeInsets.fromLTRB(26,28,26,24),
      decoration: BoxDecoration(color: const Color(0xFFFFF8EC), borderRadius: BorderRadius.circular(26), border: Border.all(color: AppTheme.goldenAmber, width: 1.5), boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 24)]),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ClipOval(child: Image.asset('assets/images/saung_awan_logo.jpg', width: 116, height: 116, fit: BoxFit.cover)),
        const SizedBox(height: 14),
        const Text('SAUNG AWAN TERRACE', textAlign: TextAlign.center, style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, letterSpacing: 1.1, color: Color(0xFF201914))),
        const SizedBox(height: 4),
        const Text('CAFE • RESTO • VIEW TERAS', style: TextStyle(fontSize: 10, letterSpacing: 1.3, color: Color(0xFF96702B), fontWeight: FontWeight.w700)),
        const SizedBox(height: 24),
        const Text('MASUK DENGAN PIN', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF4A3825))),
        const SizedBox(height: 14),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(4, (i) => Container(margin: const EdgeInsets.symmetric(horizontal: 8), width: 13, height: 13, decoration: BoxDecoration(shape: BoxShape.circle, color: i < _pin.length ? AppTheme.goldenAmber : Colors.transparent, border: Border.all(color: AppTheme.goldenAmber, width: 1.5))))),
        if (_error != null) Padding(padding: const EdgeInsets.only(top: 10), child: Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 12))),
        const SizedBox(height: 20),
        GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.55, children: ['1','2','3','4','5','6','7','8','9','⌫','0','C'].map((k) => InkWell(
          borderRadius: BorderRadius.circular(12), onTap: () { if (k == 'C') { setState(() { _pin=''; _error=null; }); } else { _tap(k); } },
          child: Container(decoration: BoxDecoration(color: const Color(0xFF211B18), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFD6A63A))), child: Center(child: Text(k, style: const TextStyle(color: Color(0xFFE9C46A), fontSize: 21, fontWeight: FontWeight.bold)))),
        )).toList()),
        const SizedBox(height: 18),
        TextButton.icon(onPressed: widget.onOpenQueueDisplay, icon: const Icon(Icons.tv), label: const Text('Buka Antrian TV')),
        const SizedBox(height: 4),
        const Text('WhatsApp: 0851-6116-2662', style: TextStyle(fontSize: 11, color: Color(0xFF766A5B))),
      ]),
    )))),
  );
}
