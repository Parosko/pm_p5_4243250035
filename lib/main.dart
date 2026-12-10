import 'package:kuliner_medan/widgets/kartu_menu.dart';
import 'package:material_ui/material_ui.dart';

// akar aplikasi
void main() => runApp(const KulinerMedanApp());

class KulinerMedanApp extends StatelessWidget {
  const KulinerMedanApp({super.key});

  @override
  Widget build(BuildContext context) {
    // tema terang & gelap standar Material 3
    const seed = Colors.blue;

    return MaterialApp(
      title: 'Warung Bakso Mas Budi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
      ),
      home: const HalamanMenuUmkm(),
    );
  }
}

class HalamanMenuUmkm extends StatelessWidget {
  const HalamanMenuUmkm({super.key});

  static final _kunciKontak = GlobalKey();
  static final _kunciMenu = GlobalKey();

  // logic pesan singkat
  void _tampilkanPesan(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  // logic shortcut gulir
  void _gulirKe(GlobalKey kunci) {
    final konteks = kunci.currentContext;
    if (konteks != null) {
      Scrollable.ensureVisible(
        konteks,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Warung Bakso Mas Budi'),
        actions: [
          IconButton(
            onPressed: () => _tampilkanPesan(
              context,
              'Buka setiap hari pukul 10.00 – 22.00 WIB',
            ),
            icon: const Icon(Icons.info_outline),
            tooltip: 'Info Jam Buka',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _tampilkanPesan(
          context,
          'Pesan antar via WhatsApp: +62 812-6000-1234',
        ),
        tooltip: 'Pesan Sekarang',
        child: const Icon(Icons.shopping_bag_outlined),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // identitas UMKM
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: skema.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Icons.ramen_dining,
                size: 64,
                color: skema.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Warung Bakso Mas Budi',
              style: teks.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Menyajikan bakso sapi pilihan, mie ayam, dan hidangan berkuah '
              'hangat khas Medan dengan racikan bumbu rumahan.',
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
            ),
            const SizedBox(height: 14),

            // aksi shortcut (Material 3 buttons)
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _gulirKe(_kunciMenu),
                    icon: const Icon(Icons.restaurant_menu),
                    label: const Text('Menu'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _gulirKe(_kunciKontak),
                    icon: const Icon(Icons.contact_phone_outlined),
                    label: const Text('Info Kontak'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // informasi kontak
            Text(
              'Informasi Kontak',
              key: _kunciKontak,
              style: teks.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.location_on_outlined),
                    title: Text('Jl. STM No. 18, Medan'),
                    subtitle: Text('Medan Johor, Sumatera Utara'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone_outlined),
                    title: Text('+62 812-6000-1234'),
                    subtitle: Text('Telepon & WhatsApp'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.access_time_outlined),
                    title: Text('Setiap Hari, 10.00 – 22.00 WIB'),
                    subtitle: Text('Makan di tempat & bawa pulang'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // daftar menu
            Text(
              'Daftar Menu',
              key: _kunciMenu,
              style: teks.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const KartuMenu(
              nama: 'Bakso Urat Spesial',
              harga: 'Rp 22.000',
              kategori: 'Makanan',
            ),
            const KartuMenu(
              nama: 'Bakso Mercon Pedas',
              harga: 'Rp 25.000',
              kategori: 'Makanan',
            ),
            const KartuMenu(
              nama: 'Mie Ayam Bakso',
              harga: 'Rp 20.000',
              kategori: 'Makanan',
            ),
            const KartuMenu(
              nama: 'Es Teh Manis Dingin',
              harga: 'Rp 6.000',
              kategori: 'Minuman',
            ),
            const KartuMenu(
              nama: 'Es Jeruk Peras',
              harga: 'Rp 8.000',
              kategori: 'Minuman',
            ),
          ],
        ),
      ),
    );
  }
}
