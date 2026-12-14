class product {
  final String id;
  final String name;
  final double price;
  final int stock;
  // constructor ใช้ named parameter ทั้งหมด
  product({
    required this.id, 
    required this.name, 
    required this.price, 
    this.stock = 0
  });

  String shippingLable() {
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  //getter method
  bool get isInStock => stock > 0;
  String get priceWithVat => (price * 1.07).toStringAsFixed(2);
}

class Book extends product {
  final String author;
  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author
  });
  @override
  String shippingLable() => 'ส่งฟรีทุกกรณี (หนังสือ)';
}//end of Class Book
void main() {
  // กำหนด object เพื่อเรียกใช้ fields จาก class product
  final mouse = product(id: 'p1', name: 'Lenovo Mouse', price: 590);
  final laptop = product(id: 'p2', name: 'Laptop Asus', price: 32900, stock: 5);

  //แสดงผลข้อมูลประจำ object
  print(mouse.name);
  print(laptop.price);
  print(mouse.stock);

  //เรียกใช้ method toString()
  print(mouse);
  print(laptop.shippingLable());

  //เรียกใช้ getter method
  print(mouse.isInStock);
  print(laptop.priceWithVat);

  //กำหนด object ของ class Book
  final book = Book(
    id: 'b1',
    name: 'เรียน Flutter',
    price: 450,
    stock: 10,
    author: 'John Doe'
  );
  print(book.isInStock);

  final cart = <product>[mouse, laptop, book];
  for (final item in cart) {
    print('${item.name} -> ${item.shippingLable()}');
  }
}