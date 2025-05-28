import 'package:flutter/material.dart';
import 'package:plover/config.dart';
import 'package:plover/money.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HoldScreen extends StatefulWidget {
  const HoldScreen({super.key});
  @override
  State<HoldScreen> createState() => _HoldScreenState();
}

class _HoldScreenState extends State<HoldScreen> {
  List<Map<String, dynamic>> trips = [];
  String? trip;
  String? message;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!supabaseConfigured) return;
    final d = await Supabase.instance.client.from('trips').select();
    setState(() {
      trips = List<Map<String, dynamic>>.from(d);
      trip = trips.isNotEmpty ? trips.first['id'] as String : null;
    });
  }

  Future<void> submit() async {
    if (trip == null) return;
    try {
      await Supabase.instance.client.rpc('hold_trip', params: {'trip': trip, 'seats': 1});
      setState(() => message = 'Held. We email the rest.');
    } catch (e) {
      setState(() => message = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hold')),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        DropdownButtonFormField<String>(
          value: trip,
          items: trips.map((d) => DropdownMenuItem(value: d['id'] as String, child: Text('${d['title']} · ${formatCents(d['price_cents'] as int)}'))).toList(),
          onChanged: (v) => setState(() => trip = v),
          decoration: const InputDecoration(labelText: 'Trip'),
        ),
        const SizedBox(height: 16),
        FilledButton(onPressed: submit, child: const Text('Hold one seat')),
        if (message != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(message!)),
      ]),
    );
  }
}
