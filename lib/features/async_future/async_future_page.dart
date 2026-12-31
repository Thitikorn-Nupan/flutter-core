import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

final _log = Logger('AsyncFuturePage');

class ShoppingItem {
  ShoppingItem({
    required this.id,
    required this.name,
    this.quantity = 1,
    this.done = false,
  });
  final int id; // ไม่เปลี่ยน
  String name; // ที่เหลือเปลี่ยนได้
  int quantity;
  bool done;
}

// ---------------- API จำลอง ----------------
Future<List<ShoppingItem>> fetchShoppingItems({bool fail = false}) async {
  await Future.delayed(const Duration(seconds: 2));
  if (fail) throw Exception('เชื่อมต่อเซิร์ฟเวอร์ไม่ได้');
  return [
    ShoppingItem(id: 1, name: 'กาแฟ'),
    ShoppingItem(id: 2, name: 'นม', quantity: 2),
    ShoppingItem(id: 3, name: 'ขนมปัง'),
  ];
}

class AsyncFuturePage extends StatelessWidget {
  const AsyncFuturePage({super.key, required this.title});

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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OrderDemo(),
            Divider(height: 32),
            ManualLoadDemo(),
            Divider(height: 32),
            FutureBuilderDemo(),
          ],
        ),
      ),
    );
  }
}

// ---------------- 1. ลำดับการทำงาน ----------------
class OrderDemo extends StatelessWidget {
  const OrderDemo({super.key});

  Future<void> _run() async {
    _log.info('2. เริ่มโหลด');
    final items = await fetchShoppingItems();
    _log.info('4. ได้ ${items.length} รายการ');
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        _log.info('1. กดปุ่ม');
        _run(); // ไม่มี await
        _log.info('3. จบ onPressed');
      },
      child: const Text('ดูลำดับใน console'),
    );
  }
}

// ---------------- 2. จัดการสถานะเอง ----------------
class ManualLoadDemo extends StatefulWidget {
  const ManualLoadDemo({super.key});

  @override
  State<ManualLoadDemo> createState() => _ManualLoadDemoState();
}

class _ManualLoadDemoState extends State<ManualLoadDemo> {
  bool _loading = false;
  String? _error;
  List<ShoppingItem> _items = [];

  Future<void> _load({bool fail = false}) async {
    setState(() {
      _loading = true;
      _error = null;
    });
  /*โหลดสำเร็จ	try → finally
  โหลดแล้วพัง	try (หยุดที่ await) → catch → finally*/
    try {
      final items = await fetchShoppingItems(fail: fail);
      if (!mounted) return;
      setState(() => _items = items);
    } catch (e, st) {
      _log.severe('โหลดไม่สำเร็จ', e, st);
      if (!mounted) return;
      setState(() => _error = 'โหลดไม่สำเร็จ กรุณาลองใหม่');
    }
    finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _buildContent() {
    final error = _error;
    // if (_loading) return const Center(child: CircularProgressIndicator()); // false → ผ่าน
    // if (error != null) return Text(error, style: const TextStyle(color: Colors.red)); // true  → แสดงข้อความแดง แล้วจบตรงนี้
    // if (_items.isEmpty) return const Text('ยังไม่มีข้อมูล'); // ไปไม่ถึง
    if (_loading) return const Center(child: CircularProgressIndicator());
    return Column(
      children: [
        if (error != null) Text(error, style: const TextStyle(color: Colors.red)),
        if (_items.isEmpty && error == null) const Text('ยังไม่มีข้อมูล'),
        for (final item in _items) ListTile(title: Text(item.name)),
      ],
    );  // ไปไม่ถึง
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: _loading ? null : _load,
          child: const Text('โหลดสำเร็จ'),
        ),
        ElevatedButton(
          onPressed: _loading ? null : () => _load(fail: true),
          child: const Text('โหลดแล้วพัง'),
        ),
        const SizedBox(height: 8),
        _buildContent(), // แสดงผลลัพธ์
      ],
    );
  }
}

// ---------------- 3. FutureBuilder ----------------
class FutureBuilderDemo extends StatefulWidget {
  const FutureBuilderDemo({super.key});

  @override
  State<FutureBuilderDemo> createState() => _FutureBuilderDemoState();
}

class _FutureBuilderDemoState extends State<FutureBuilderDemo> {
  late Future<List<ShoppingItem>> _future;

  @override
  void initState() {
    super.initState();
    _future = fetchShoppingItems(); // เริ่มโหลดครั้งเดียวตอนเปิดหน้า
  }

  void _reload() {
    setState(() {
      _future = fetchShoppingItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton(onPressed: _reload, child: const Text('โหลดใหม่')),
        FutureBuilder<List<ShoppingItem>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) return const Text('โหลดไม่สำเร็จ');

            final items = snapshot.data ?? [];
            return Column(
              children: [
                for (final item in items)
                  ListTile(
                    title: Text(item.name),
                    trailing: Text('x${item.quantity}'),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
