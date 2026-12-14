Future<List<String>> fetchName() async {
  await Future.delayed(const Duration(seconds: 2));
  return ['Mouse', 'Laptop', 'Keyboard'];
}

Future<String> safeFetch({required bool shouldFail}) async {
  try {
    if (shouldFail) {
      throw Exception('เครือข่ายขัดข้อง');
    }
    final items = await fetchName();
    return 'โหลดเสร็จ: ${items.length} รายการ';
  } catch (e) {
    return 'โหลดไม่เสร็จ: $e';
  }

}

void main() async {
  print('Loading...');
  final names = await fetchName();
  print(names);
  print('Done');

  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
}