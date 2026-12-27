import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

final _log = Logger('LayoutConstraintsPage');

class LayoutConstraintsPage extends StatelessWidget {
  const LayoutConstraintsPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(title),
      ),
      body: SingleChildScrollView( // Container ไม่สามารถเลื่อน Scroll ได้เพราะไม่มี ScrollView ครอบ หรือแก้โดยใช้ SingleChildScrollView ครอบ Column
        /*
          Widget	ความหมาย	ใช้เมื่อ
          Expanded	ต้องเต็มพื้นที่ที่เหลือ (คล้าย flex: 1)	ข้อความข้างรูป, แบ่งคอลัมน์
          Flexible	ไม่เกินส่วนที่ได้รับ เล็กกว่าได้	ข้อความสั้นบ้างยาวบ้าง
          Spacer	ช่องว่างที่ยืดได้	ดันของไปคนละฝั่ง
         */
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            // Column : เรียง widget แนวตั้ง
            Text('Row Demo'),
            SizedBox(height: 8),
            RowDemo(),
            SizedBox(height: 16),
            Text('Constraints Demo'),
            SizedBox(height: 8),
            ConstraintsDemo(),
            Text('Overflow Demo'),
            SizedBox(height: 8),
            // Row ถามขนาดลูกธรรมดาโดยไม่จำกัดความกว้าง Text จึงยาวบรรทัดเดียวจนล้น
            // ถ้าอยากให้ Text ขึ้นบรรทัดใหม่เมื่อความกว้างไม่พอ ให้ใส่ Expanded หรือ Flexible ครอบ Row
            // OverflowDemo(),
            BadgeDemo(),
            SizedBox(height: 16),
            Text('Flex Demo'),
            SizedBox(height: 8),
            FlexDemo(),

            Text('Product Card Demo'),
            SizedBox(height: 8),
            ProductCard(title: 'กาแฟ', price: 60),
            ProductCard(
              title: 'กาแฟคั่วบดอาราบิก้าแท้จากดอยช้าง คั่วกลาง หอมกรุ่น บรรจุถุงซิปล็อกขนาด 500 กรัม',
              price: 19.99,
            ),
            Text('Product Card 2 Demo'),
            SizedBox(height: 8),
            ProductCard2(),
          ],
        ),
      ),
    );
  }
}

class Box extends StatelessWidget {
  const Box(
    this.label, {
    super.key,
    this.color = Colors.blue,
    this.width,
    this.height = 50,
  });

  final String label;
  final Color color;
  final double? width; // ? = เป็น null ได้ (ไม่กำหนดความกว้าง)
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: color,
      padding: const EdgeInsets.all(8),
      child: Text(label, style: const TextStyle(color: Colors.white)),
    );
  }
}

class RowDemo extends StatelessWidget {
  const RowDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      color: Colors.grey.shade300,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Box('A'),
          Box('B', color: Colors.green),
          Box('C', color: Colors.orange, height: 80),
        ],
      ),
    );
  }
}

class ConstraintsDemo extends StatelessWidget {
  const ConstraintsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 200, height: 60, child: Box('A', width: 50)),
        const SizedBox(height: 8),
        const SizedBox(
          width: 200,
          height: 60,
          child: Center(child: Box('B', width: 50, color: Colors.green)),
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            return Text(
              'กว้าง ${constraints.minWidth} ถึง ${constraints.maxWidth}\n'
              'สูง ${constraints.minHeight} ถึง ${constraints.maxHeight}',
            );
          },
        ),
      ],
    );
  }
}

class OverflowDemo extends StatelessWidget {
  const OverflowDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      // warning : Row ถามขนาดลูกโดยไม่จำกัดความกว้าง Text จึงยาวบรรทัดเดียวจนล้น
      children: [
        Icon(Icons.person, size: 40),
        SizedBox(width: 8),
        Text(
          'ข้อความนี้ยาวมาก ยาวจนเกินความกว้างของหน้าจอมือถืออย่างแน่นอน ลองดูว่าจะเกิดอะไรขึ้น',
        ),
      ],
    );
  }
}

class FlexDemo extends StatelessWidget {
  const FlexDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(child: Box('1 ส่วน')),
            Expanded(flex: 2, child: Box('2 ส่วน', color: Colors.green)),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Flexible(child: Box('Flexible')),
            Box('B', color: Colors.green),
            Expanded(
              child: Text(
                'ข้อความนี้ยาวมาก ยาวจนเกินความกว้างของหน้าจอมือถืออย่างแน่นอน ลองดูว่าจะเกิดอะไรขึ้น',
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Box('ซ้าย'),
            Spacer(),
            Box('ขวา', color: Colors.green),
          ],
        ),
      ],
    );
  }
}

class BadgeDemo extends StatelessWidget {
  const BadgeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    // Stack คือ position: relative และ Positioned คือ position: absolute ตัวที่อยู่ท้าย list จะอยู่บนสุด
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.all(8),
          child: Icon(Icons.shopping_cart, size: 48),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: CircleAvatar(
            radius: 11,
            backgroundColor: Colors.red,
            child: Text(
              '3',
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),
          ),
        ),
        Positioned(
          child: Container(
            margin: EdgeInsets.only(top: 55.0), // ใส่ margin top ที่นี่
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'ข้อความนี้ยาวมาก ยาวจนเกินความกว้างของหน้าจอมือถืออย่างแน่นอน ลองดูว่าจะเกิดอะไรขึ้น',
            ),
          ),
        ),
      ],
    );
  }
}

/*
    หัวข้อ	              StatelessWidget	StatefulWidget
    Mutable State ภายใน	  ไม่มี	              มี State Object
    build()             	มี                  	มี
    createState()	        ไม่มี	                มี
    setState()	          ไม่มี	                ใช้ผ่าน State
    Lifecycle ของ State	  ไม่มี	                  มี
    เหมาะกับ	          Static UI	              Dynamic UI
    รับ Constructor Parameters	ได้	                ได้
*/

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.title, required this.price});

  final String title;
  final double price;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ① ซ้าย : รูป + ป้ายส่วนลด
            Stack(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.image, size: 40),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    color: Colors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    child: const Text(
                      '-20%',
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),

            // ② ขวา : ใช้ความกว้างที่เหลือทั้งหมด
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  // ③ ราคา + ปุ่ม
                  Row(
                    children: [
                      Expanded(
                        child: Text('฿$price', style: const TextStyle(fontSize: 18)),
                      ),
                      ElevatedButton(
                        onPressed: () => debugPrint('เพิ่ม $title'),
                        child: const Text('เพิ่ม'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class ProductCard2 extends StatefulWidget {
  const ProductCard2({super.key});

  @override
  State<ProductCard2> createState() => _ProductCard2State();
}

class _ProductCard2State extends State<ProductCard2> {

  // Local State
  bool isFavorite = false;
  int quantity = 1;

  // Product Information
  final String productName = 'Wireless Headphones';
  final double productPrice = 2490;

  // Toggle Favorite
  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  // Increase Quantity
  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  // Decrease Quantity
  void decrementQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  // Calculate Total Price
  double get totalPrice {
    return productPrice * quantity;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Product Name
            Text(
              productName,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // Product Price
            Text(
              '฿${productPrice.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 20),

            // Favorite Button
            IconButton(
              onPressed: toggleFavorite,
              icon: Icon(
                isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: isFavorite
                    ? Colors.red
                    : Colors.grey,
              ),
            ),

            const SizedBox(height: 16),

            // Quantity Controls
            Row(
              children: [

                IconButton(
                  onPressed: decrementQuantity,
                  icon: const Icon(Icons.remove),
                ),

                Text(
                  '$quantity',
                  style: const TextStyle(fontSize: 18),
                ),

                IconButton(
                  onPressed: incrementQuantity,
                  icon: const Icon(Icons.add),
                ),

              ],
            ),

            const Divider(),

            // Total Price
            Text(
              'Total: ฿${totalPrice.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

