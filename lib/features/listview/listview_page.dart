import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

final _log = Logger('ListviewPage');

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

class ListviewPage extends StatelessWidget {
  const ListviewPage({super.key, required this.title});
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
          children: [ShoppingList(), ShoppingList2()],
        ),
      ),
    );
  }
}

class ShoppingList extends StatefulWidget {
  const ShoppingList({super.key});

  @override
  State<ShoppingList> createState() => _ShoppingListState();
}

class _ShoppingListState extends State<ShoppingList> {
  final List<ShoppingItem> _items = [
    ShoppingItem(id: 1, name: 'กาแฟ'),
    ShoppingItem(id: 2, name: 'นม', quantity: 2),
    ShoppingItem(id: 3, name: 'ขนมปัง'),
  ];
  @override
  Widget build(BuildContext context) {
    _log.fine('build: ${_items.length} รายการ');
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        // loop สร้าง widget จาก list (เหมือน .map() ใน React / v-for ใน Vue)
        final item =
            _items[index]; // item = ShoppingItem(id: 1, name: 'กาแฟ') ...
        return ListTile(
          title: Text(item.name),
          trailing: Text('x${item.quantity}'),
        );
      },
    );
  }
}

class ShoppingList2 extends StatefulWidget {
  const ShoppingList2({super.key});
  @override
  State<ShoppingList2> createState() => _ShoppingListState2();
}

class _ShoppingListState2 extends State<ShoppingList2> {
  // ① ข้อมูล
  final List<ShoppingItem> _items = [
    ShoppingItem(id: 1, name: 'กาแฟ'),
    ShoppingItem(id: 2, name: 'นม', quantity: 2),
    ShoppingItem(id: 3, name: 'ขนมปัง'),
    ShoppingItem(id: 4, name: 'โอวัลติน'),
  ];
  final _nameController = TextEditingController();
  int _nextId = 5;
  int get _doneCount => _items.where((item) => item.done).length;

  // ② lifecycle
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  // ③ actions : ทุกตัวแก้ข้อมูลใน setState
  void _add() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    setState(() {
      _items.add(ShoppingItem(id: _nextId, name: name));
      _nextId++;
      _nameController.clear();
    });
  }

  void _toggle(ShoppingItem item) {
    setState(() => item.done = !item.done);
  }

  void _changeQuantity(ShoppingItem item, int amount) {
    final next = item.quantity + amount;
    if (next < 1) return;
    setState(() => item.quantity = next);
  }

  void _remove(ShoppingItem item) {
    setState(() => _items.remove(item));
    // _items.remove(item);
    _log.info('ลบ ${item.name} เหลือ ${_items.length} รายการ');
  }

  Future<void> _rename(ShoppingItem item) async {
    var newName = item.name;

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('แก้ไขชื่อ'),
        content: TextFormField(
          initialValue: item.name,
          autofocus: true,
          onChanged: (value) => newName = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(newName.trim()),
            child: const Text('บันทึก'),
          ),
        ],
      ),
    );

    if (result == null || result.isEmpty || !mounted) return;
    setState(() => item.name = result);
  }

  // ④ หน้าตา
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('ซื้อแล้ว $_doneCount/${_items.length}'),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _nameController,
                  onSubmitted: (_) => _add(),
                  decoration: const InputDecoration(labelText: 'เพิ่มสินค้า'),
                ),
              ),
              IconButton(onPressed: _add, icon: const Icon(Icons.add_circle)),
            ],
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _items.length,
          itemBuilder: (context, index) {
            final item = _items[index];
            return ShoppingRow( // loop สร้าง widget จาก list (เหมือน .map() ใน React / v-for ใน Vue)
              key: ValueKey(item.id),
              item: item,
              onToggle: () => _toggle(item),
              onDecrease: () => _changeQuantity(item, -1),
              onIncrease: () => _changeQuantity(item, 1),
              onRename: () => _rename(item),
              onRemove: () => _remove(item),
            );
          },
        ),
      ],
    );
  }
}

class ShoppingRow extends StatelessWidget {
  const ShoppingRow({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDecrease,
    required this.onIncrease,
    required this.onRename,
    required this.onRemove,
  });

  final ShoppingItem item;
  // callback functions
  final VoidCallback onToggle;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;
  final VoidCallback onRename;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onRename,
      leading: Checkbox(value: item.done, onChanged: (_) => onToggle()),
      title: Text(
        item.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          decoration: item.done ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(onPressed: onDecrease, icon: const Icon(Icons.remove)),
          Text('${item.quantity}'),
          IconButton(onPressed: onIncrease, icon: const Icon(Icons.add)),
          IconButton(onPressed: onRemove, icon: const Icon(Icons.delete)),
        ],
      ),
    );
  }
}
