import 'package:flutter/material.dart';
import 'package:plover/config.dart';
import 'package:plover/money.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> rows = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!supabaseConfigured) { setState(() => loading = false); return; }
    final data = await Supabase.instance.client.from('trips').select().order('starts_on');
    setState(() { rows = List<Map<String, dynamic>>.from(data); loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trips')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(children: [
              for (var i = 0; i < rows.length; i++)
                ListTile(
                  leading: Text('${i + 1}'.padLeft(2, '0')),
                  title: Text(rows[i]['title'] as String),
                  subtitle: Text('${rows[i]['region']} · ${formatCents(rows[i]['price_cents'] as int)}'),
                ),
            ]),
    );
  }
}
