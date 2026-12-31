import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

import '../listview/listview_page.dart' show ShoppingItem;

final _log = Logger('NavigationPage');

// ---------------- หน้า A : รายการ ----------------
class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key, required this.title});

  final String title;

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

/*
push(...)	router.push()
pop()	router.back()
ItemDetailPage(item: item)	ส่ง params (แต่ส่ง object ได้เลย)
pop(ค่า)	ไม่มีโดยตรง ปกติต้องใช้ store
*/
class _NavigationPageState extends State<NavigationPage> {
  // ① ข้อมูล
  final List<ShoppingItem> _items = [
    ShoppingItem(id: 1, name: 'กาแฟ'),
    ShoppingItem(id: 2, name: 'นม', quantity: 2),
    ShoppingItem(id: 3, name: 'ขนมปัง'),
  ];

  // ② Navigation : เปิดหน้า B แล้วรอค่ากลับ
  Future<void> _openDetail(ShoppingItem item) async {
    final newQuantity = await Navigator.of(context).push<int>( // push<int> บอกชนิดของค่าที่รอรับ
      MaterialPageRoute(builder: (_) => ItemDetailPage(item: item)),
    );
    _log.info('ค่าที่ได้กลับมา: $newQuantity');

    // initState() ───── mounted = true ───── dispose() ── mounted = false
    if (newQuantity == null || !mounted) {
      return;
    }
    setState(() => item.quantity = newQuantity);
  }

  // ③ Dialog : ถามก่อนลบ
  Future<void> _confirmRemove(ShoppingItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('ยืนยันการลบ'),
        content: Text('ต้องการลบ "${item.name}" ใช่ไหม?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false), // ปิด dialog + ส่งค่ากลับ false
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true), // ปิด dialog + ส่งค่ากลับ true
            child: const Text('ลบ'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      return;
    }
    _remove(item);
  }

  // ④ SnackBar : แจ้งผล + เลิกทำ
  void _remove(ShoppingItem item) {
    final index = _items.indexOf(item);
    setState(() => _items.removeAt(index));

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('ลบ ${item.name} แล้ว'),
          duration: const Duration(seconds: 4),
          persist: false,
          action: SnackBarAction(
            label: 'เลิกทำ',
            onPressed: () {
              if (!mounted) return;
              setState(() => _items.insert(index, item));
            },
          ),
        ),
      );
  }

  // ⑤ หน้าตา
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final item = _items[index];
          return ListTile(
            key: ValueKey(item.id),
            title: Text(item.name),
            subtitle: Text('จำนวน ${item.quantity}'),
            onTap: () => _openDetail(item),
            trailing: IconButton(
              onPressed: () => _confirmRemove(item),
              icon: const Icon(Icons.delete),
            ),
          );
        },
      ),
    );
  }
}

// ---------------- หน้า B : รายละเอียด ----------------
class ItemDetailPage extends StatefulWidget {
  const ItemDetailPage({super.key, required this.item});

  final ShoppingItem item;

  @override
  State<ItemDetailPage> createState() => _ItemDetailPageState();
}

class _ItemDetailPageState extends State<ItemDetailPage> {
  late int _quantity;

  @override
  void initState() {
    super.initState();
    _quantity = widget.item.quantity;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(widget.item.name),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('จำนวน $_quantity', style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                  icon: const Icon(Icons.remove),
                ),
                IconButton(
                  onPressed: () => setState(() => _quantity++),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              // หากผู้ใช้กดปุ่ม "บันทึก" จะปิดหน้าและส่งค่ากลับไปยังหน้า A โดยใช้ Navigator.of(context).pop(_quantity)
              // หากผู้ใช้กดยปุ่ม "ย้อนกลับ" หรือปิดหน้าโดยไม่กดปุ่ม "บันทึก" จะไม่ส่งค่ากลับไปยังหน้า A
              onPressed: () => Navigator.of(context).pop(_quantity), // ปิดหน้า + ส่งค่ากลับ
              child: const Text('บันทึก'),
            ),
            ElevatedButton(
              onPressed: () async {
                await Future.delayed(const Duration(seconds: 3));
                setState(() => _quantity = 99);
              },
              child: const Text('ทดสอบ mounted'),
            ),
          ],
        ),
      ),
    );
  }
}
