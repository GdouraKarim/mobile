import 'package:flutter/material.dart';
import 'capture_page.dart';

class SuiviPage extends StatefulWidget {
  final Map<String, dynamic> data;
  const SuiviPage({super.key, required this.data});

  @override
  State<SuiviPage> createState() => _SuiviPageState();
}

class _SuiviPageState extends State<SuiviPage> {
  late final Map<String, dynamic> data;

  final _typeObservationCtrl = TextEditingController();
  final _typeEnginCtrl = TextEditingController();
  final _nbPiecesCtrl = TextEditingController();
  final _idNavireCtrl = TextEditingController();
  final _idNasseCtrl = TextEditingController();
  final _debutCtrl = TextEditingController();
  final _finCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    data = widget.data;

    _typeObservationCtrl.text = (data['suivi_typeObservation'] ?? '').toString();
    _typeEnginCtrl.text = (data['suivi_typeEngin'] ?? '').toString();
    _nbPiecesCtrl.text = (data['suivi_nbPieces'] ?? '').toString();
    _idNavireCtrl.text = (data['suivi_idNavire'] ?? '').toString();
    _idNasseCtrl.text = (data['suivi_idNasse'] ?? '').toString();
    _debutCtrl.text = (data['suivi_debut'] ?? '').toString();
    _finCtrl.text = (data['suivi_fin'] ?? '').toString();
  }

  @override
  void dispose() {
    _typeObservationCtrl.dispose();
    _typeEnginCtrl.dispose();
    _nbPiecesCtrl.dispose();
    _idNavireCtrl.dispose();
    _idNasseCtrl.dispose();
    _debutCtrl.dispose();
    _finCtrl.dispose();
    super.dispose();
  }

  InputDecoration _dec(String label, {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      suffixIcon: suffixIcon,
    );
  }

  Future<void> _pickTime24h(TextEditingController ctrl, String key) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
    if (picked != null) {
      final hh = picked.hour.toString().padLeft(2, '0');
      final mm = picked.minute.toString().padLeft(2, '0');
      final txt = "$hh:$mm";
      setState(() => ctrl.text = txt);
      data[key] = txt;
    }
  }

  void _goNext() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CapturePage(data: data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Suivi")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _typeObservationCtrl,
            decoration: _dec("Type d'observation (à bord / au port / expérimental)"),
            onChanged: (v) => data['suivi_typeObservation'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _typeEnginCtrl,
            decoration: _dec("Type d'engin (chalut, nasse, filet, ...)"),
            onChanged: (v) => data['suivi_typeEngin'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _nbPiecesCtrl,
            decoration: _dec("Nombre de pièce (nasse/filet)"),
            keyboardType: TextInputType.number,
            onChanged: (v) => data['suivi_nbPieces'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _idNavireCtrl,
            decoration: _dec("ID du navire (Nom & Immatriculation)"),
            onChanged: (v) => data['suivi_idNavire'] = v,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _idNasseCtrl,
            decoration: _dec("ID de la nasse"),
            keyboardType: TextInputType.number,
            onChanged: (v) => data['suivi_idNasse'] = v,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _debutCtrl,
            readOnly: true,
            onTap: () => _pickTime24h(_debutCtrl, 'suivi_debut'),
            decoration: _dec(
              "Opération de pêche - Début (24h)",
              suffixIcon: IconButton(
                icon: const Icon(Icons.access_time),
                onPressed: () => _pickTime24h(_debutCtrl, 'suivi_debut'),
              ),
            ),
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _finCtrl,
            readOnly: true,
            onTap: () => _pickTime24h(_finCtrl, 'suivi_fin'),
            decoration: _dec(
              "Opération de pêche - Fin (24h)",
              suffixIcon: IconButton(
                icon: const Icon(Icons.access_time),
                onPressed: () => _pickTime24h(_finCtrl, 'suivi_fin'),
              ),
            ),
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
