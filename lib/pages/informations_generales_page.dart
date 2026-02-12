import 'package:flutter/material.dart';
import 'suivi_page.dart';

class InformationsGeneralesPage extends StatefulWidget {
  final Map<String, dynamic> data;
  const InformationsGeneralesPage({super.key, required this.data});

  @override
  State<InformationsGeneralesPage> createState() =>
      _InformationsGeneralesPageState();
}

class _InformationsGeneralesPageState extends State<InformationsGeneralesPage> {
  late final Map<String, dynamic> data;

  final _idEnqueteurCtrl = TextEditingController();
  final _idObservationCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();
  final _heureCtrl = TextEditingController();
  final _paysCtrl = TextEditingController();
  final _regionCtrl = TextEditingController();
  final _portPecheCtrl = TextEditingController();
  final _zoneCtrl = TextEditingController();
  final _longitudeCtrl = TextEditingController();
  final _latitudeCtrl = TextEditingController();

  int _qcFlag = 0;

  @override
  void initState() {
    super.initState();
    data = widget.data; // ✅ shared map

    _idEnqueteurCtrl.text = (data['gen_idEnqueteur'] ?? '').toString();
    _idObservationCtrl.text = (data['gen_idObservation'] ?? '').toString();
    _dateCtrl.text = (data['gen_date'] ?? '').toString();
    _heureCtrl.text = (data['gen_heure'] ?? '').toString();
    _paysCtrl.text = (data['gen_pays'] ?? '').toString();
    _regionCtrl.text = (data['gen_region'] ?? '').toString();
    _portPecheCtrl.text = (data['gen_portPeche'] ?? '').toString();
    _zoneCtrl.text = (data['gen_zone'] ?? '').toString();
    _longitudeCtrl.text = (data['gen_longitude'] ?? '').toString();
    _latitudeCtrl.text = (data['gen_latitude'] ?? '').toString();

    _qcFlag = (data['gen_qcFlag'] ?? 0) is int ? data['gen_qcFlag'] as int : 0;
  }

  @override
  void dispose() {
    _idEnqueteurCtrl.dispose();
    _idObservationCtrl.dispose();
    _dateCtrl.dispose();
    _heureCtrl.dispose();
    _paysCtrl.dispose();
    _regionCtrl.dispose();
    _portPecheCtrl.dispose();
    _zoneCtrl.dispose();
    _longitudeCtrl.dispose();
    _latitudeCtrl.dispose();
    super.dispose();
  }

  InputDecoration _dec(String label, {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      suffixIcon: suffixIcon,
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      final dd = picked.day.toString().padLeft(2, '0');
      final mm = picked.month.toString().padLeft(2, '0');
      final yyyy = picked.year.toString();
      final txt = "$dd-$mm-$yyyy";
      setState(() => _dateCtrl.text = txt);
      data['gen_date'] = txt;
    }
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
      MaterialPageRoute(builder: (_) => SuiviPage(data: data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Informations générales de l’observation")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _idEnqueteurCtrl,
            decoration: _dec("ID_Enquêteur (Nom & Prénom)"),
            onChanged: (v) => data['gen_idEnqueteur'] = v,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _idObservationCtrl,
            decoration: _dec("ID_Observation"),
            onChanged: (v) => data['gen_idObservation'] = v,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _dateCtrl,
            readOnly: true,
            onTap: _pickDate,
            decoration: _dec(
              "Date",
              suffixIcon: IconButton(
                icon: const Icon(Icons.calendar_month),
                onPressed: _pickDate,
              ),
            ),
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _heureCtrl,
            readOnly: true,
            onTap: () => _pickTime24h(_heureCtrl, 'gen_heure'),
            decoration: _dec(
              "Heure de l’observation (24h)",
              suffixIcon: IconButton(
                icon: const Icon(Icons.access_time),
                onPressed: () => _pickTime24h(_heureCtrl, 'gen_heure'),
              ),
            ),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<int>(
            value: _qcFlag,
            decoration: _dec("QC_Flag (0=OK, 1=à vérifier, 2=manquant)"),
            items: const [
              DropdownMenuItem(value: 0, child: Text("0 - OK")),
              DropdownMenuItem(value: 1, child: Text("1 - À vérifier")),
              DropdownMenuItem(value: 2, child: Text("2 - Manquant")),
            ],
            onChanged: (v) {
              setState(() => _qcFlag = v ?? 0);
              data['gen_qcFlag'] = _qcFlag;
            },
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _paysCtrl,
            decoration: _dec("Pays"),
            onChanged: (v) => data['gen_pays'] = v,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _regionCtrl,
            decoration: _dec("Région"),
            onChanged: (v) => data['gen_region'] = v,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _portPecheCtrl,
            decoration: _dec("Port de Pêche"),
            onChanged: (v) => data['gen_portPeche'] = v,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _zoneCtrl,
            decoration: _dec("Nom de la zone (nom local)"),
            onChanged: (v) => data['gen_zone'] = v,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _longitudeCtrl,
            decoration: _dec("Longitude (décimal)"),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) => data['gen_longitude'] = v,
          ),
          const SizedBox(height: 12),

          TextFormField(
            controller: _latitudeCtrl,
            decoration: _dec("Latitude (décimal)"),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) => data['gen_latitude'] = v,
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
