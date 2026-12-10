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

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Warung Bakso Mas Budi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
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
            const SizedBox(height: 20),

            // informasi kontak
            Text(
              'Informasi Kontak',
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
          ],
        ),
      ),
    );
  }
}
