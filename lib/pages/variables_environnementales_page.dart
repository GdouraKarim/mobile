import 'package:flutter/material.dart';
import 'remarques_page.dart';

class VariablesEnvironnementalesPage extends StatefulWidget {
  final Map<String, dynamic> data;
  const VariablesEnvironnementalesPage({super.key, required this.data});

  @override
  State<VariablesEnvironnementalesPage> createState() =>
      _VariablesEnvironnementalesPageState();
}

class _VariablesEnvironnementalesPageState
    extends State<VariablesEnvironnementalesPage> {
  late final Map<String, dynamic> data;

  final _substratCtrl = TextEditingController();
  final _profondeurCtrl = TextEditingController();
  final _temperatureCtrl = TextEditingController();
  final _oxygeneCtrl = TextEditingController();
  final _saliniteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    data = widget.data;

    _substratCtrl.text = (data['env_substrat'] ?? '').toString();
    _profondeurCtrl.text = (data['env_profondeur'] ?? '').toString();
    _temperatureCtrl.text = (data['env_temperature'] ?? '').toString();
    _oxygeneCtrl.text = (data['env_oxygene'] ?? '').toString();
    _saliniteCtrl.text = (data['env_salinite'] ?? '').toString();
  }

  @override
  void dispose() {
    _substratCtrl.dispose();
    _profondeurCtrl.dispose();
    _temperatureCtrl.dispose();
    _oxygeneCtrl.dispose();
    _saliniteCtrl.dispose();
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
      MaterialPageRoute(builder: (_) => RemarquesPage(data: data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Variables Environnementales")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _substratCtrl,
            decoration: _dec("Type de substrat"),
            onChanged: (v) => data['env_substrat'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _profondeurCtrl,
            decoration: _dec("Profondeur (cm)"),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) => data['env_profondeur'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _temperatureCtrl,
            decoration: _dec("Température (°C)"),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) => data['env_temperature'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _oxygeneCtrl,
            decoration: _dec("Oxygène"),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) => data['env_oxygene'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _saliniteCtrl,
            decoration: _dec("Salinité (psu)"),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) => data['env_salinite'] = v,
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
