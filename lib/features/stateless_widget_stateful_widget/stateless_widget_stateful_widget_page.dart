import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

final _log = Logger('StatelessWidgetStatefulWidgetPage');

class StatelessWidgetStatefulWidgetPage extends StatelessWidget {
  const StatelessWidgetStatefulWidgetPage({
    super.key,
    required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    Greeting greeting1 = const Greeting(name: 'Beer');
    Greeting greeting2 = const Greeting(name: 'Flutter');
    List<Greeting> greetings = [greeting1, greeting2];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (Greeting greeting in greetings) greeting, // result it's like = [Greeting(name: 'Beer'), Greeting(name: 'Flutter')]
            ButtonCounter(),
            ButtonCounter(start: 10),
            ButtonCounter(start: 100),
          ],
        ),
      ),
    );
  }

}

class Greeting extends StatelessWidget {
  // required คือต้องส่งค่ามา ถ้าลืมจะ error ตั้งแต่ตอนเขียน
  const Greeting({super.key, required this.name});
  // final คือกำหนดค่าแล้วเปลี่ยนไม่ได้ Greeting จึงแสดงค่าที่ได้รับมาเท่านั้น
  final String name;
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(16.0),
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0), // ระยะห่างนอกกรอบ
        decoration: BoxDecoration(
          color: Colors.grey.shade200, // สีพื้นหลัง
          borderRadius: BorderRadius.circular(30), // มุมโค้ง
          border: Border.all(
            color: Colors.white38, // สีเส้นขอบ
            width: 1.0, // ความหนาเส้นขอบ
          ),
        ),
        child: Text('สวัสดี $name', style: const TextStyle(fontSize: 24) , ),

      );
  }
}


class ButtonCounter extends StatefulWidget {
  const ButtonCounter({super.key, this.start = 0});
  final int start; // prop ที่มีค่าเริ่มต้น
  @override
  State<ButtonCounter> createState() => _ButtonCounterState();
}
/** กดปุ่ม → _increment() → setState() เปลี่ยนค่าและแจ้ง Flutter → Flutter เรียก build() ใหม่ → Text ได้เลขใหม่*/
class _ButtonCounterState extends State<ButtonCounter> {
  late int _count;

  @override
  void initState() { // it's like => setup / onMounted
    super.initState();
    _count = widget.start;
    _log.info('initState start=${widget.start}');
  }

  @override
  void dispose() { // onUnmounted
    _log.info('dispose start=${widget.start}');
    super.dispose();
  }

  void _increment() {
    setState(() {
      _count++;
    });
  }

  @override
  Widget build(BuildContext context) { // render
    _log.info('build start=${widget.start}');
    return ElevatedButton(
      onPressed: _increment,
      child: Text('กดแล้ว $_count ครั้ง'),
    );
  }
}