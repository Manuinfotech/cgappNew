import 'package:flutter_test/flutter_test.dart';
import 'package:cgapp_new/models/college_model.dart';
import 'package:cgapp_new/models/mock_data.dart';

void main() {
  test('Mock Data should have 5 colleges', () {
    expect(MockData.colleges.length, 5);
  });

  test('First college should have correct name', () {
    expect(MockData.colleges[0].name, 'GHJK Engineering College');
  });
}
