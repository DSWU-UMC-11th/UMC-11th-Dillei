import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/data/services/app_info_service.dart';
import 'package:movielog/view_models/about_view_model.dart';

class _FakeAppInfoService extends AppInfoService {
  @override
  Future<String> getVersionLabel() async => '1.0.0 (1)';
}

class _FailAppInfoService extends AppInfoService {
  @override
  Future<String> getVersionLabel() async => throw Exception('fail');
}

void main() {
  test('load()를 하면 버전 문구가 채워진다', () async {
    final vm = AboutViewModel(_FakeAppInfoService());
    expect(vm.versionLabel, '확인 중...');

    await vm.load();

    expect(vm.versionLabel, '1.0.0 (1)');
  });

  test('버전을 읽지 못하면 안내 문구로 바뀐다', () async {
    final vm = AboutViewModel(_FailAppInfoService());

    await vm.load();

    expect(vm.versionLabel, '확인할 수 없음');
  });
}