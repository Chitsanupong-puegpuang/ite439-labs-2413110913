void main() {
  final items = [
    {'name' : 'Mouse', 'price' : 590},
    {'name' : 'Keyboard', 'price' : 2490},
    {'name' : 'Monitor', 'price' : 6900},
  ];
  print(items[1]['name']);

  final names = items
  .where((it)=> (it['price'] as int) >= 1000).toList();
  print(names);
}