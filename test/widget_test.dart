import 'package:flutter_test/flutter_test.dart';
import 'package:medicazone_app/data/repository.dart';

void main() {
  const repo = MockRepository();

  test('الفلترة حسب التخصص', () {
    final list = repo.doctors(specialty: 'ذكورة وعقم');
    expect(list.isNotEmpty, true);
    expect(list.every((d) => d.specialty == 'ذكورة وعقم'), true);
  });

  test('البحث النصي في الفيديوهات', () {
    expect(repo.search('القلب').isNotEmpty, true);
    expect(repo.search('').isEmpty, true);
  });
}
