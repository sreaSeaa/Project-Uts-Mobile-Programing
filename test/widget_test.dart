import 'package:flutter_test/flutter_test.dart';
import 'package:project_uts_rea/main.dart';

void main() {
  testWidgets('Dashboard UTS smoke test', (WidgetTester tester) async {
    // 1. Membangun aplikasi kita (MyApp) dan memicu frame pertama.
    await tester.pumpWidget(const MyApp());

    // 2. Memastikan teks judul AppBar "DASHBOARD UTS" muncul di layar.
    // Ini membuktikan bahwa BerandaPage berhasil dimuat.
    expect(find.text('DASHBOARD UTS'), findsOneWidget);

    // 3. Memastikan teks "Beranda" ada pada SalomonBottomBar.
    expect(find.text('Beranda'), findsOneWidget);

    // 4. Memastikan teks "Profile" ada pada SalomonBottomBar.
    expect(find.text('Profile'), findsOneWidget);
  });
}