import 'package:flutter/material.dart';

class RemarquesPage extends StatefulWidget {
  final Map<String, dynamic> data;
  const RemarquesPage({super.key, required this.data});

  @override
  State<RemarquesPage> createState() => _RemarquesPageState();
}

class _RemarquesPageState extends State<RemarquesPage> {
  late final Map<String, dynamic> data;
  final _remarquesCtrl = TextEditingController();

  bool _pecheurReticent = false;
  bool _infoPartielle = false;
  bool _gpsEstime = false;

  @override
  void initState() {
    super.initState();
    data = widget.data;

    _remarquesCtrl.text = (data['rem_text'] ?? '').toString();
    _pecheurReticent = (data['rem_pecheurReticent'] ?? false) as bool;
    _infoPartielle = (data['rem_infoPartielle'] ?? false) as bool;
    _gpsEstime = (data['rem_gpsEstime'] ?? false) as bool;
  }

  @override
  void dispose() {
    _remarquesCtrl.dispose();
    super.dispose();
  }

  void _finish() {
    // auto-save final
    data['rem_text'] = _remarquesCtrl.text;
    data['rem_pecheurReticent'] = _pecheurReticent;
    data['rem_infoPartielle'] = _infoPartielle;
    data['rem_gpsEstime'] = _gpsEstime;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Terminé ✅"),
        content: SingleChildScrollView(child: Text(data.toString())),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Remarques")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                CheckboxListTile(
                  value: _pecheurReticent,
                  onChanged: (v) {
                    setState(() => _pecheurReticent = v ?? false);
                    data['rem_pecheurReticent'] = _pecheurReticent;
                  },
                  title: const Text("Pêcheur réticent"),
                ),
                CheckboxListTile(
                  value: _infoPartielle,
                  onChanged: (v) {
                    setState(() => _infoPartielle = v ?? false);
                    data['rem_infoPartielle'] = _infoPartielle;
                  },
                  title: const Text("Information partielle"),
                ),
                CheckboxListTile(
                  value: _gpsEstime,
                  onChanged: (v) {
                    setState(() => _gpsEstime = v ?? false);
                    data['rem_gpsEstime'] = _gpsEstime;
                  },
                  title: const Text("GPS estimé (pas mesuré)"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _remarquesCtrl,
            maxLines: 12,
            minLines: 6,
            decoration: const InputDecoration(
              labelText: "Remarques",
              hintText: "Ex: Pêcheur réticent, information partielle, GPS estimé (pas mesuré)...",
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            onChanged: (v) => data['rem_text'] = v,
          ),
          const SizedBox(height: 20),

          FilledButton.icon(
            onPressed: _finish,
            icon: const Icon(Icons.check),
            label: const Text("Terminer"),
          ),
        ],
      ),
    );
  }
}
