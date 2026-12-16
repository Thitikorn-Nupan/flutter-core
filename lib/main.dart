// imports the flutter package, material. The material is a flutter package to create user interface according to the Material design guidelines specified by Android.
import 'features/profile_developer_using_flutter_core_widgets/profile_developer_using_flutter_core_widgets_page.dart';
import 'package:material_ui/material_ui.dart';
import 'features/structure_main_app/structure_main_app_page.dart';
import 'models/topic.dart';
import 'shared_widgets/topic_button.dart';

// this is the main entry point of the application.
void main() {
  const app = MainApp();
  runApp(app); // เริ่มต้น Flutter Application เปรียบเหมือน createApp(App).mount('#app');
}

/*
  The core concept of the Flutter framework is In Flutter, Everything is a widget.
  Widgets are basically user interface components used to create the user interface of the application.
  เปรียบเหมือน React / Vue / Svelte ที่ทุกอย่างเป็น component
    <script setup>
    </script>
    <template>
    <div>My App</div>
    </template>
*/
// StatelessWidget เหมาะกับกรณี ที่ข้อมูลไม่เปลี่ยนแปลง (immutable) เช่น หน้า HomePage, AboutPage, ContactPage เป็นต้น
class MainApp extends StatelessWidget { // StatelessWidget (บังคับให้มี build method) เป็น Widget ที่ไม่มีข้อมูลเปลี่ยนแปลง (immutable) เปรียบเหมือน React Component ที่ extends React.PureComponent
  // Root Widget
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // สร้าง build : Widget Tree
    var materialApp = MaterialApp(
      // เป็น Widget ระดับ Application ที่จัดการ Configuration เช่น Theme, Navigation และหน้าหลัก
      title: 'Flutter Core',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(), // หน้าจอหลัก
      debugShowCheckedModeBanner: false,
    );
    return materialApp;
  }
}
/// รายการ Topic ทั้งหมด 9 ปุ่ม (เหมือน array ของ object ใน JS)
/// เพิ่มหน้าใหม่ได้โดยใส่ page: (title) => YourPage(title: title)
final List<Topic> topics = [
  Topic(
    title: 'Structure Main App',
    icon: Icons.account_tree,
    page: (title) => StructureMainAppPage(title: title),
  ),
  Topic(
      title: 'Profile Developer Using Flutter Core Widgets',
      icon: Icons.text_fields,
      page: (title) => ProfileDeveloperUsingFlutterCoreWidgetsPage(title: title),
  ),
  const Topic(
      title: 'Dropdown',
      icon: Icons.arrow_drop_down_circle
  ),
  const Topic(
      title: 'Checkbox & Radio',
      icon: Icons.check_box
  ),
  const Topic(
      title: 'Switch & Slider',
      icon: Icons.toggle_on
  ),
  const Topic(
      title: 'Date Picker',
      icon: Icons.calendar_month
  ),
  const Topic(
      title: 'ListView',
      icon: Icons.list
  ),
  const Topic(
      title: 'Dialog & SnackBar',
      icon: Icons.chat_bubble
  ),
  const Topic(
      title: 'Form Validation',
      icon: Icons.fact_check
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // เปิดหน้าใหม่ : Navigator.push เหมือน router.push() ใน frontend framework
  void _openTopic(BuildContext context, Topic topic) {
    final builder = topic.page;
    if (builder == null) {
      return;
    }
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => builder(topic.title)));
  }

  @override
  Widget build(BuildContext context) {
    // สร้าง build : Widget Tree
    return Scaffold(
      // Scaffold เป็นโครงสร้างหน้าจอแบบ Material Design ซึ่งมีพื้นที่สำหรับ AppBar, Body, Drawer และ FloatingActionButton เป็นต้น
      appBar: AppBar(
        // 	AppBar : Navigation / Header Bar
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: const Text('Flutter Core', style: TextStyle(fontSize: 24)),
      ),
      // GridView.builder : loop สร้าง widget จาก list (เหมือน .map() ใน React / v-for ใน Vue)
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: topics.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // แถวละ 3 ปุ่ม
          mainAxisSpacing: 12, // ระยะห่างแนวตั้ง
          crossAxisSpacing: 12, // ระยะห่างแนวนอน
          childAspectRatio: 0.9, // อัตราส่วน กว้าง/สูง ของแต่ละปุ่ม
        ),
        itemBuilder: (context, index) {
          final topic = topics[index];
          return TopicButton(
            number: index + 1,
            title: topic.title,
            icon: topic.icon,
            // ถ้ายังไม่มีหน้า -> onTap เป็น null -> ปุ่มแสดงเป็นสีเทา
            onTap: topic.page == null ? null : () => _openTopic(context, topic),
          );
        },
      ),
    );
  }
}
