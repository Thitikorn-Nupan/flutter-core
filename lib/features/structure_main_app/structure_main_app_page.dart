import 'package:material_ui/material_ui.dart';

// =============================================================================
// Topic 1 : Learn Structure Main App
// อธิบายโครงสร้างพื้นฐานของแอป Flutter (main.dart) ทีละบรรทัด
// =============================================================================

/// โค้ดตัวอย่างทั้งไฟล์ที่หน้านี้จะอธิบาย
const String _fullCode = '''
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Core Training',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Core Training'),
      ),
      body: const Center(
        child: Text('Hello Flutter!'),
      ),
    );
  }
}''';

/// ข้อมูลของแต่ละหัวข้อ (แยกข้อมูลออกจาก UI เหมือนเก็บ data ไว้ใน array แล้ว .map())
class _Section {
  const _Section({
    required this.title,
    required this.code,
    required this.description,
    this.frontend,
  });

  final String title;
  final String code;
  final String description;
  final String? frontend; // เทียบกับ frontend framework (มีหรือไม่มีก็ได้)
}

const List<_Section> _sections = [
  _Section(
    title: '1. import',
    code: "import 'package:flutter/material.dart';",
    description: 'นำเข้า library Material ของ Flutter ซึ่งมี Widget สำเร็จรูป '
        'เช่น MaterialApp, Scaffold, AppBar, Text, Colors, Icons\n'
        '(โปรเจ็คนี้ใช้ package:material_ui/material_ui.dart ซึ่งเป็น package Material ที่แยกออกมา ใช้งานเหมือนกัน)',
    frontend: "import { ref } from 'vue'  /  import React from 'react'",
  ),
  _Section(
    title: '2. void main()',
    code: 'void main() {\n  runApp(const MyApp());\n}',
    description: 'main() คือจุดเริ่มต้น (Entry Point) ของทุกโปรแกรม Dart\n'
        '• void = function นี้ไม่คืนค่า\n'
        '• runApp() = รับ Widget ตัวแรก (Root Widget) มาแสดงเต็มหน้าจอ',
    frontend: "createApp(App).mount('#app')  /  ReactDOM.createRoot(el).render(<App />)",
  ),
  _Section(
    title: '3. class MyApp extends StatelessWidget',
    code: 'class MyApp extends StatelessWidget {\n  ...\n}',
    description: 'ใน Flutter "ทุกอย่างคือ Widget" และ Widget ก็คือ class\n'
        '• class MyApp = สร้าง Widget ชื่อ MyApp (ชื่อ class ขึ้นต้นด้วยตัวใหญ่)\n'
        '• extends = สืบทอดความสามารถจาก class แม่\n'
        '• StatelessWidget = Widget ที่ไม่มี state ภายใน (แสดงผลอย่างเดียว)\n'
        '• ถ้าต้องการข้อมูลที่เปลี่ยนแปลงได้ จะใช้ StatefulWidget แทน',
    frontend: 'Stateless ≈ component ที่มีแค่ props / Stateful ≈ component ที่มี useState / ref()',
  ),
  _Section(
    title: '4. Constructor : const MyApp({super.key})',
    code: 'const MyApp({super.key});',
    description: 'Constructor คือ function ที่ใช้สร้าง object ของ class (ชื่อเดียวกับ class)\n'
        '• const = สร้างครั้งเดียวตอน compile ทำให้ Flutter ไม่ต้องสร้างใหม่ทุกครั้งที่ rebuild (เร็วขึ้น)\n'
        '• { } = named parameter ตอนเรียกต้องระบุชื่อ เช่น MyApp(key: ...)\n'
        '• super.key = ส่ง key ต่อให้ class แม่ (key ใช้ให้ Flutter แยกแยะ Widget เวลา rebuild)',
    frontend: 'key ≈ :key ใน Vue / key prop ใน React',
  ),
  _Section(
    title: '5. @override + build()',
    code: '@override\nWidget build(BuildContext context) {\n  return ...;\n}',
    description: 'build() คือ method ที่บอกว่า Widget นี้หน้าตาเป็นอย่างไร\n'
        '• @override = เขียนทับ method build() ของ class แม่ (StatelessWidget บังคับให้มี)\n'
        '• Widget = ชนิดของค่าที่ return (ต้องคืน Widget เสมอ)\n'
        '• BuildContext context = ตำแหน่งของ Widget นี้ใน Widget Tree '
        'ใช้ดึงข้อมูลจากด้านบน เช่น Theme.of(context), Navigator.of(context)',
    frontend: 'build() ≈ <template> ใน Vue / return JSX ใน React',
  ),
  _Section(
    title: '6. MaterialApp',
    code: "return MaterialApp(\n"
        "  title: 'Flutter Core Training',\n"
        "  debugShowCheckedModeBanner: false,\n"
        "  home: const HomePage(),\n"
        ");",
    description: 'Widget ระดับ Application ใช้ตั้งค่าทั้งแอป (ปกติมีแค่ตัวเดียว อยู่บนสุดของ Tree)\n'
        '• title = ชื่อแอป (แสดงใน task switcher / tab ของ browser)\n'
        '• debugShowCheckedModeBanner: false = ซ่อนแถบ "DEBUG" มุมขวาบน\n'
        '• home = หน้าแรกที่จะแสดง\n'
        '• theme = กำหนดสี/ฟอนต์ของทั้งแอป (ไม่ใส่ก็ได้)',
    frontend: 'คล้ายไฟล์ App.vue + router + global CSS รวมกัน',
  ),
  _Section(
    title: '7. class HomePage',
    code: 'class HomePage extends StatelessWidget {\n'
        '  const HomePage({super.key});\n'
        '  ...\n'
        '}',
    description: 'หน้าจอหนึ่งหน้าก็คือ Widget หนึ่งตัว โครงสร้างเหมือน MyApp ทุกอย่าง '
        '(class + constructor + build) ต่างกันแค่สิ่งที่ return ออกมา\n'
        'การแยกแต่ละหน้าเป็น class ทำให้โค้ดอ่านง่ายและนำไปใช้ซ้ำได้',
    frontend: 'เหมือนไฟล์ pages/Home.vue หรือ HomePage.tsx',
  ),
  _Section(
    title: '8. Scaffold',
    code: 'return Scaffold(\n  appBar: ...,\n  body: ...,\n);',
    description: 'โครงหน้าจอมาตรฐานของ Material Design มีช่องให้วางส่วนต่าง ๆ\n'
        '• appBar = แถบด้านบน\n'
        '• body = เนื้อหาหลัก\n'
        '• อื่น ๆ เช่น floatingActionButton, drawer, bottomNavigationBar',
    frontend: 'คล้าย layout <header> + <main> + <footer>',
  ),
  _Section(
    title: '9. AppBar',
    code: "appBar: AppBar(\n  title: const Text('Flutter Core Training'),\n),",
    description: 'แถบหัวด้านบนของหน้า แสดงชื่อหน้า และปุ่มย้อนกลับอัตโนมัติเมื่อเปิดมาจากหน้าอื่น\n'
        '• title ต้องเป็น Widget จึงต้องห่อข้อความด้วย Text()',
  ),
  _Section(
    title: '10. body : Center + Text',
    code: "body: const Center(\n  child: Text('Hello Flutter!'),\n),",
    description: '• Center = จัด Widget ลูกให้อยู่กึ่งกลางพื้นที่\n'
        '• child = Widget ลูกตัวเดียว (ถ้ามีหลายตัวจะใช้ children: [ ] เช่นใน Column / Row)\n'
        '• Text = แสดงข้อความ\n'
        'การซ้อน Widget แบบนี้เรียกว่า Widget Tree',
    frontend: 'คล้าย <div style="display:flex; justify-content:center; align-items:center">',
  ),
];

/// หน้าจอของ Topic นี้ (ไม่มีข้อมูลเปลี่ยนแปลง จึงใช้ StatelessWidget)
class StructureMainAppPage extends StatelessWidget { // ใช้เรียกในหน้า Main StructureMainAppPage
  const StructureMainAppPage({super.key, required this.title});

  final String title; // ข้อมูลที่ส่งมาจากหน้าหลัก

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(title),
      ),
      // ListView : เลื่อนได้ (เหมือน overflow: auto)
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ---------------- ภาพรวม ----------------
          Text('โครงสร้างพื้นฐานของ main.dart', style: textTheme.titleLarge),
          const SizedBox(height: 4),
          const Text('แอป Flutter ทุกแอปเริ่มจากโครงสร้างนี้ เราจะอธิบายทีละส่วนด้านล่าง'),
          const SizedBox(height: 12),
          const _CodeBox(code: _fullCode),
          const SizedBox(height: 16),

          // ---------------- Widget Tree ----------------
          const _SectionCard(
            section: _Section(
              title: 'Widget Tree ของโค้ดนี้',
              code: 'MyApp\n'
                  ' └─ MaterialApp\n'
                  '     └─ HomePage\n'
                  '         └─ Scaffold\n'
                  '             ├─ AppBar\n'
                  '             │   └─ Text\n'
                  '             └─ Center\n'
                  '                 └─ Text',
              description: 'Widget ซ้อนกันเป็นต้นไม้ แต่ละตัวมีหน้าที่ของตัวเอง',
              frontend: 'คล้าย DOM tree / component tree',
            ),
          ),

          // ---------------- อธิบายทีละส่วน ----------------
          // วน loop สร้าง card จาก list (... = spread operator เหมือนใน JS)
          ..._sections.map((s) => _SectionCard(section: s)),

          // ---------------- Live Preview ----------------
          const SizedBox(height: 8),
          Text('ผลลัพธ์ (Live Preview)', style: textTheme.titleLarge),
          const SizedBox(height: 8),
          const _HomePagePreview(),
        ],
      ),
    );
  }
}

/// Card แสดงหัวข้อ + โค้ด + คำอธิบาย + การเทียบกับ frontend
class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.section});

  final _Section section;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final frontend = section.frontend;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(section.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _CodeBox(code: section.code),
            const SizedBox(height: 8),
            Text(section.description),
            // if ใน list : แสดงเฉพาะเมื่อมีค่า (เหมือน v-if / && ใน JSX)
            if (frontend != null) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colors.tertiaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'เทียบ Frontend : $frontend',
                  style: TextStyle(fontSize: 12, color: colors.onTertiaryContainer),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// กล่องแสดงโค้ด (เลื่อนแนวนอนได้ถ้าบรรทัดยาว)
class _CodeBox extends StatelessWidget {
  const _CodeBox({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Text(code, style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
      ),
    );
  }
}

/// แสดงผลจริงของ HomePage ในโค้ดตัวอย่าง ย่อลงในกรอบเล็ก ๆ
class _HomePagePreview extends StatelessWidget {
  const _HomePagePreview();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 240,
        height: 320,
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.outline, width: 4),
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
        // Scaffold ซ้อนอยู่ในหน้านี้ได้ เพราะ Scaffold ก็เป็นแค่ Widget ตัวหนึ่ง
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Flutter Core Training', style: TextStyle(fontSize: 16)),
            automaticallyImplyLeading: false, // ไม่แสดงปุ่มย้อนกลับใน preview
          ),
          body: const Center(
            child: Text('Hello Flutter!'),
          ),
        ),
      ),
    );
  }
}
