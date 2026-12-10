import 'package:flutter_test/flutter_test.dart';
import 'package:kuliner_medan/main.dart';

void main() {
  testWidgets('Menampilkan identitas UMKM dan informasi kontak', (tester) async {
    await tester.pumpWidget(const KulinerMedanApp());

    expect(find.text('Warung Bakso Mas Budi'), findsWidgets);
    expect(find.text('Jl. STM No. 18, Medan'), findsOneWidget);
  });
}
