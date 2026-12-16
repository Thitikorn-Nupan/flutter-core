import 'package:material_ui/material_ui.dart';

/// TopicButton : ปุ่มกลาง (Reusable Widget) ที่ใช้ซ้ำได้ทั้งแอป
///
/// เทียบกับ frontend framework : เหมือนสร้าง component `<TopicButton />`
/// แล้วส่ง props เข้าไป -> ใน Flutter "props" คือ field ที่รับผ่าน constructor
///
/// ใช้ StatelessWidget เพราะปุ่มนี้ไม่มี state ของตัวเอง
/// (ข้อมูลทั้งหมดถูกส่งมาจาก parent)
class TopicButton extends StatelessWidget {
  const TopicButton({
    super.key,
    required this.number,
    required this.title,
    required this.icon,
    this.onTap, // ไม่ required : ถ้าเป็น null ปุ่มจะแสดงเป็นสถานะ "ยังไม่พร้อม"
  });

  // field ของ widget ควรเป็น final เสมอ (widget เป็น immutable)
  final int number;
  final String title;
  final IconData icon;
  final VoidCallback? onTap; // VoidCallback = function ที่ไม่รับ/ไม่คืนค่า : () {}

  bool get _enabled => onTap != null; // getter : คำนวณค่าจาก field อื่น

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // เลือกสีตามสถานะ enabled / disabled
    final background = _enabled ? colors.primaryContainer : colors.surfaceContainerHighest;
    final foreground = _enabled ? colors.onPrimaryContainer : colors.outline;

    // Material + InkWell : ทำให้มี ripple effect ตอนกด (คล้าย :active ใน CSS)
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias, // ตัด ripple ให้อยู่ในขอบโค้ง
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // เลขลำดับ Topic
              CircleAvatar(
                radius: 12,
                backgroundColor: foreground,
                child: Text(
                  '$number',
                  style: TextStyle(fontSize: 12, color: background, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8), // SizedBox : ใช้เว้นระยะ (เหมือน margin/gap)
              Icon(icon, size: 32, color: foreground),
              const SizedBox(height: 6),
              // Flexible : ให้ข้อความใช้พื้นที่ที่เหลือ ไม่ล้นปุ่มบนจอเล็ก
              Flexible(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
