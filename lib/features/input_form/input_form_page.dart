import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

final _log = Logger('InputFormPage');

class InputFormPage extends StatelessWidget {
  const InputFormPage({super.key, required this.title});

  final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(title),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NameInputDemo(),
            BookingForm(),
            AssignmentForm()
          ],
        ),
      ),
    );
  }
}

class NameInputDemo extends StatefulWidget {
  const NameInputDemo({super.key});
  @override
  State<NameInputDemo> createState() => _NameInputDemoState();
}

class _NameInputDemoState extends State<NameInputDemo> {
  var _nameController = TextEditingController(); // TextEditingController คือ Controller ของ TextField เพื่อให้สามารถเข้าถึงค่าที่ผู้ใช้กรอกได้
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(
            labelText: 'ชื่อเล่น',
            hintText: 'เช่น เบียร์',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) { // onChanged คือ callback function ที่จะถูกเรียกเมื่อค่าของ TextField เปลี่ยนแปลง
            _log.info('Name changed: $value');
            setState(() {
            }); // เมื่อค่าของ TextField เปลี่ยนแปลง จะเรียก setState() เพื่อให้ Widget Tree ถูกสร้างใหม่และแสดงค่าที่เปลี่ยนแปลง
          }
        ),
        const SizedBox(height: 16),
        Text('สวัสดี ${_nameController.text}'), // name.value
        ElevatedButton(
          onPressed: () => {
            _log.info('Name saved: ${_nameController.text}')
          },
          child: const Text('บันทึก'),
        ),
        ElevatedButton(
          onPressed: () => setState(() => _nameController.clear()),
          child: const Text('ล้าง'),
        ),
      ],
    );
  }
}

class BookingForm extends StatefulWidget {
  const BookingForm({super.key});
  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final _formKey = GlobalKey<FormState>(); // GlobalKey<FormState> คือ key ที่ใช้ในการอ้างอิง Form เพื่อให้สามารถเข้าถึง state ของ Form ได้
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _needParking = false;
  bool _acceptTerms = false;
  DateTime? _date;
  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกชื่อ';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (!RegExp(r'^0\d{9}$').hasMatch(value ?? '')) {
      return 'เบอร์โทรต้องขึ้นต้นด้วย 0 และมี 10 หลัก';
    }
    return null;
  }
  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked == null || !mounted) return;
    setState(() => _date = picked);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _log.info('${_formKey.currentState?.context}');
    _log.info(
      'จอง: ${_nameController.text}, ${_phoneController.text}, '
          'วันที่: $_date, ที่จอดรถ: $_needParking',
    );
  }

  @override
  Widget build(BuildContext context) {
    /*
    validator คืน null แปลว่าผ่าน จุดนี้สลับกันบ่อย
    _formKey คือตัวอ้างถึง Form คล้าย template ref ของ Vue
    String? คือเป็น null ได้, value ?? '' คือถ้า null ให้ใช้ '', ! คือยืนยันว่าไม่ null (ถ้าผิดแอปจะ error)
    */
    final date = _date;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _nameController,
            validator: _validateName, // validator คือ callback function ที่จะถูกเรียกเมื่อผู้ใช้กด submit เพื่อทำการตรวจสอบค่าที่กรอก
            decoration: const InputDecoration(
              labelText: 'ชื่อผู้จอง',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _phoneController,
            validator: _validatePhone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'เบอร์โทร',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_month),
            label: Text(
              date == null ? 'เลือกวันที่' : '${date.day}/${date.month}/${date.year}',
            ),
          ),
          SwitchListTile(
            title: const Text('ต้องการที่จอดรถ'),
            value: _needParking,
            onChanged: (value) => setState(() => _needParking = value),
          ),
          CheckboxListTile(
            title: const Text('ยอมรับเงื่อนไข'),
            value: _acceptTerms,
            onChanged: (value) => setState(() => _acceptTerms = value ?? false),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _acceptTerms ? _submit : null,
            child: const Text('จองโต๊ะ'),
          ),
        ],
      ),
    );
  }
}

class AssignmentFormEntity {
  TextEditingController email;
  TextEditingController password;
  DateTime date;
  bool acceptTerms;
  AssignmentFormEntity({
    required this.email,
    required this.password,
    required this.date,
    required this.acceptTerms,
  });
}
class AssignmentForm extends StatefulWidget {
  const AssignmentForm({super.key});
  @override
  State<AssignmentForm> createState() => _AssignmentFormState();
}
class _AssignmentFormState extends State<AssignmentForm> {
  // ① ข้อมูล
  final _formKey = GlobalKey<FormState>();
  final AssignmentFormEntity _assignmentFormEntity = AssignmentFormEntity(
    email: TextEditingController(),
    password: TextEditingController(),
    date: DateTime.now(),
    acceptTerms: false,
  );
  bool _hidePassword = true;
  bool isSubmitClick = false;
  @override
  void dispose() {
    _assignmentFormEntity.email.dispose();
    _assignmentFormEntity.password.dispose();
    super.dispose();
  }
  // ③ validators : คืน null = ผ่าน
  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'กรุณากรอกอีเมล';
    if (!email.contains('@')) return 'อีเมลต้องมี @';
    return null;
  }

  String? _validatePassword(String? value) {
    if ((value ?? '').length < 8) return 'รหัสผ่านต้องมีอย่างน้อย 8 ตัว';
    return null;
  }

  String? _validateConfirm(String? value) {
    if (value == null || value.isEmpty) return 'กรุณายืนยันรหัสผ่าน';
    if (value != _assignmentFormEntity.password.text) return 'รหัสผ่านไม่ตรงกัน';
    return null;
  }

  // ④ actions
  void _togglePassword() {
   setState(() => _hidePassword = !_hidePassword);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _log.info('สมัครสมาชิก: ${_assignmentFormEntity.email.text.trim()} ${_assignmentFormEntity.password.text.trim()}');
    isSubmitClick = !isSubmitClick;
  }
  // ⑤ หน้าตา
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _assignmentFormEntity.email,
            validator: _validateEmail,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'อีเมล',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) => setState(() {}), // เพื่อให้ปุ่ม toggle password icon เปลี่ยนตามค่าที่กรอก
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _assignmentFormEntity.password,
            validator: _validatePassword,
            obscureText: _hidePassword,
            decoration: InputDecoration(
              labelText: 'รหัสผ่าน',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: _togglePassword,
                icon: Icon(_hidePassword ? Icons.visibility : Icons.visibility_off),
              ),
            ),
           //  onChanged: (value) => setState(() {}), // เพื่อให้ปุ่ม toggle password icon เปลี่ยนตามค่าที่กรอก
          ),
          const SizedBox(height: 16),
          /*
          onPressed: () => _log.info('...'),    // บรรทัดเดียว
          onPressed: () { _log.info('...'); },  // หลายบรรทัด ไม่มี =>
          */
          TextFormField(
            validator: _validateConfirm,
            obscureText: _hidePassword,
            decoration: const InputDecoration(
              labelText: 'ยืนยันรหัสผ่าน',
              border: OutlineInputBorder(),
            ),
          ),
          CheckboxListTile(
            title: const Text('ยอมรับเงื่อนไข'),
            value: _assignmentFormEntity.acceptTerms,
            onChanged: (value) => setState(() => _assignmentFormEntity.acceptTerms = value ?? false),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => {
              if (_assignmentFormEntity.acceptTerms) _submit()
            }, // if true enable button, else disable button
            child: const Text('สมัครสมาชิก'),
          ),
        ],
      ),
    );
  }
}