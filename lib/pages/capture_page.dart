import 'package:flutter/material.dart';
import 'variables_environnementales_page.dart';

class CapturePage extends StatefulWidget {
  final Map<String, dynamic> data;
  const CapturePage({super.key, required this.data});

  @override
  State<CapturePage> createState() => _CapturePageState();
}

class _CapturePageState extends State<CapturePage> {
  late final Map<String, dynamic> data;

  final _especeCtrl = TextEditingController();
  final _abondanceCtrl = TextEditingController();
  final _poidsCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    data = widget.data;

    _especeCtrl.text = (data['cap_espece'] ?? '').toString();
    _abondanceCtrl.text = (data['cap_abondance'] ?? '').toString();
    _poidsCtrl.text = (data['cap_poidsTotal'] ?? '').toString();
  }

  @override
  void dispose() {
    _especeCtrl.dispose();
    _abondanceCtrl.dispose();
    _poidsCtrl.dispose();
    super.dispose();
  }

  InputDecoration _dec(String label) {
    return const InputDecoration(
      border: OutlineInputBorder(),
    ).copyWith(labelText: label);
  }

  void _goNext() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => VariablesEnvironnementalesPage(data: data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Capture")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _especeCtrl,
            decoration: _dec("Espèce (nom scientifique)"),
            onChanged: (v) => data['cap_espece'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _abondanceCtrl,
            decoration: _dec("Abondance (n)"),
            keyboardType: TextInputType.number,
            onChanged: (v) => data['cap_abondance'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _poidsCtrl,
            decoration: _dec("Poids total (g)"),
            keyboardType: TextInputType.number,
            onChanged: (v) => data['cap_poidsTotal'] = v,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _goNext,
            icon: const Icon(Icons.arrow_forward),
            label: const Text("Suivant"),
          ),
        ],
      ),
    );
  }
}
