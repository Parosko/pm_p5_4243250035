import 'package:kuliner_medan/widgets/tombol_favorit.dart';
import 'package:material_ui/material_ui.dart';

// komponen kartu menu (Stateless)
class KartuMenu extends StatelessWidget {
  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
    this.trailing,
  });

  final String nama;
  final String harga;
  final String kategori;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: teks.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    harga,
                    style: teks.bodyMedium?.copyWith(
                      color: skema.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(kategori),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ),
            trailing ?? TombolFavorit(namaMenu: nama),
          ],
        ),
      ),
    );
  }
}
