import 'package:material_ui/material_ui.dart';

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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(title),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/profile.png'),
                  // child: Icon( // add icon inside CircleAvatar
                  //   Icons.person,
                  //   size: 70,
                  //   color: Colors.white,
                  // ),
                ),

                const SizedBox(height: 16),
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
                    onPressed: () {
                      print('Contact Me Clicked!');
                    },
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
