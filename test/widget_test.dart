import 'package:flutter_test/flutter_test.dart';
import 'package:kuliner_medan/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Menampilkan identitas UMKM dan informasi kontak', (tester) async {
    await tester.pumpWidget(const KulinerMedanApp());

    expect(find.text('Warung Bakso Mas Budi'), findsWidgets);
    expect(find.text('Jl. STM No. 18, Medan'), findsOneWidget);
  });

  testWidgets('Tombol favorit mengubah ikon hati dan menampilkan SnackBar', (
    tester,
  ) async {
    await tester.pumpWidget(const KulinerMedanApp());

    // pastikan awalnya belum ada ikon favorit terisi
    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(find.byIcon(Icons.favorite_border), findsWidgets);

    // gulir ke tombol favorit pertama lalu tekan
    final tombolPertama = find.byIcon(Icons.favorite_border).first;
    await tester.ensureVisible(tombolPertama);
    await tester.pumpAndSettle();
    await tester.tap(tombolPertama);
    await tester.pump();

    // ikon berubah menjadi favorit dan SnackBar muncul
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(
      find.text('Bakso Urat Spesial ditambahkan ke favorit'),
      findsOneWidget,
    );
  });
}
