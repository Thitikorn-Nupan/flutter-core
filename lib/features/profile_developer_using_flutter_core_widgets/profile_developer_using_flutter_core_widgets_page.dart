import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

// ประกาศ Logger ไว้นอก class (top-level) เพราะ class นี้มี const constructor
// จึงสร้าง field ที่ไม่ใช่ const ใน class ไม่ได้
final _log = Logger('ProfilePage');

class ProfileDeveloperUsingFlutterCoreWidgetsPage extends StatelessWidget {
  const ProfileDeveloperUsingFlutterCoreWidgetsPage({
    super.key,
    required this.title,
  });

  final String title;
  /*
  องค์ประกอบของหน้าจอ:
    Component	รายละเอียด
    AppBar	My Profile
    CircleAvatar	รูปประจำตัว
    Text	Thitikorn Nupan
    Text	Software Developer
    Text	About Me
    Text	Description
    ElevatedButton	Contact Me
    2. Widget ที่เราจะใช้
    ก่อนเขียน Code มาทำความรู้จัก Widget กันก่อน
    Widget	หน้าที่
    Scaffold	โครงสร้างหน้าจอ
    AppBar	Header ด้านบน
    SafeArea	ป้องกัน UI ทับพื้นที่ System
    Center	จัดตำแหน่งตรงกลาง
    SingleChildScrollView	รองรับการ Scroll
    Padding	กำหนดระยะห่าง
    Column	เรียง Widget แนวตั้ง
    CircleAvatar	แสดงรูปโปรไฟล์วงกลม
    Text	แสดงข้อความ
    SizedBox	กำหนดระยะห่าง
    ElevatedButton	ปุ่มกด
  */

  void _handleContact() {
    _log.info('Contact Me Clicked! (info)'); // แทน print() : มี time, level, file:line ให้อัตโนมัติ
    _log.fine('Contact Me Clicked! (debug)');          // ≈ logger.debug
    _log.warning('Contact Me Clicked! (warning)'); // แทน print() : มี time, level, file:line ให้อัตโนมัติ
    _log.severe('Contact Me Clicked! (error)',null,null); // แทน print() : มี time, level, file:line ให้อัตโนมัติ
    // _log.severe('โหลดไม่สำเร็จ', e, st);
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold( // Scaffold เปรียบเสมือนโครงสร้างหลักของหน้า Mobile Application
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(title),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              // Column ใช้เรียง Child Widgets ในแนวตั้ง เช่น 1 2 3 4 5 (บนลงล่าง)
              // ส่วน Row ใช้เรียง Child Widgets ในแนวนอน เช่น 1 2 3 4 5 (ซ้ายไปขวา)
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // คุณจะเห็นว่า Code ของเรามี const อยู่เยอะมาก
                // const ใช้สร้าง Compile-time Constant เมื่อค่าที่กำหนดสามารถรู้ได้ตั้งแต่ Compile Time
                // ข้อดีคือช่วยให้ Code มีความชัดเจน และ Flutter สามารถใช้ประโยชน์จาก Immutable Widget Configuration ได้
                // - ใช้ const เมื่อ Widget และค่าที่ส่งเข้าไปเป็นค่าคงที่ได้
                // - ไม่จำเป็นต้องใส่ const ทุกจุด
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/profile.png'),
                  // child: Icon( // add icon inside CircleAvatar
                  //   Icons.person,
                  //   size: 70,
                  //   color: Colors.white,
                  // ),
                ),

                const SizedBox(height: 16),
                // ใช้กำหนดพื้นที่ว่างระหว่าง Widget ; margin-bottom: 20px;
                // แต่ใน Flutter เรานิยมใช้ SizedBox เพื่อเว้นระยะระหว่าง Child ภายใน Layout
                const Text(
                  'Thitikorn Nupan',
                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),
                const Text(
                  'Software Developer',
                  style: TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 30),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'About Me',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 8),
                const Text(
                  'I am a Software Developer with experience '
                      'in Node.js, Vue.js, Angular and Dart. '
                      'Currently learning Flutter to develop '
                      'cross-platform mobile applications.',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.justify,
                ),

                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    // onPressed
                    // นี่คือ Callback Function ที่จะทำงานเมื่อผู้ใช้กดปุ่ม
                    // เปรียบเทียบกับ Vue: <button @click="handleContact">
                    /*onPressed: () {
                      _handleContact();
                    },*/
                    // or
                    onPressed: _handleContact,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Contact Me'),
                  )
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
