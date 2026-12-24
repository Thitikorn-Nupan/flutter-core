import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:core/main.dart';
import 'package:core/shared_widgets/topic_button.dart';

void main() {
  testWidgets('Home shows 12 topic buttons and opens Structure Main App', (WidgetTester tester) async {
    // จำลองขนาดจอมือถือ (GridView สร้างเฉพาะปุ่มที่มองเห็นบนจอ)
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MainApp());

    // หน้าหลักต้องมีปุ่ม 12 ปุ่ม
    expect(find.byType(TopicButton), findsNWidgets(12));

    // กดปุ่ม 1 -> ไปหน้า Structure Main App
    await tester.tap(find.text('Structure Main App'));
    await tester.pumpAndSettle();
    expect(find.text('โครงสร้างพื้นฐานของ main.dart'), findsOneWidget);

    // เลื่อนลงจนเห็น Live Preview (เช็กว่าทุก card render ได้ไม่ error)
    // หน้านี้มีหลาย Scrollable (กล่องโค้ดเลื่อนแนวนอนได้) จึงต้องระบุตัวที่เลื่อนแนวตั้ง
    final verticalList = find.byWidgetPredicate(
      (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
    ).first;
    await tester.scrollUntilVisible(find.text('Hello Flutter!'), 300, scrollable: verticalList);
    expect(find.text('Hello Flutter!'), findsOneWidget);
  });
}
