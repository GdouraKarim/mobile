// lib/pages/matrice1_home.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'informations_generales_page.dart';
import 'suivi_page.dart';
import 'capture_page.dart';
import 'variables_environnementales_page.dart';
import 'remarques_page.dart';

class Matrice1Home extends StatefulWidget {
  const Matrice1Home({super.key});

  @override
  State<Matrice1Home> createState() => _Matrice1HomeState();
}

class _Matrice1HomeState extends State<Matrice1Home> {
  // ✅ Map partagée => auto-save entre pages
  final Map<String, dynamic> data = <String, dynamic>{};

  void _open(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Future<void> _quit() async {
    await SystemNavigator.pop();
  }

  Widget _card({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black12),
          color: Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Matrice 1")),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.all(16),
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.2,
                children: [
                  _card(
                    title: "Informations\ngénérales",
                    icon: Icons.info_outline,
                    onTap: () => _open(InformationsGeneralesPage(data: data)),
                  ),
                  _card(
                    title: "Suivi",
                    icon: Icons.assignment_outlined,
                    onTap: () => _open(SuiviPage(data: data)),
                  ),
                  _card(
                    title: "Capture",
                    icon: Icons.inventory_2_outlined,
                    onTap: () => _open(CapturePage(data: data)),
                  ),
                  _card(
                    title: "Variables\nenvironnementales",
                    icon: Icons.eco_outlined,
                    onTap: () => _open(VariablesEnvironnementalesPage(data: data)),
                  ),
                  _card(
                    title: "Remarques",
                    icon: Icons.note_alt_outlined,
                    onTap: () => _open(RemarquesPage(data: data)),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: _quit,
                  icon: const Icon(Icons.exit_to_app),
                  label: const Text("Quitter"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
