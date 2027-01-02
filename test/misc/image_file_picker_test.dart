import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/misc/image_file_picker.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Android 走系统照片选择器，取消时返回 null', () async {
    const channel = MethodChannel('com.qingnovel.masiro/files');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    String? picked = '/cache/image_1.jpg';
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return picked;
    });

    Future<String?> pick() async => (await pickImageFile(
          extensions: const ['png', 'jpg'],
          usePhotoPicker: true,
        ))
            ?.path;
    expect(await pick(), '/cache/image_1.jpg');
    picked = null;
    expect(await pick(), isNull);
    expect(calls.map((call) => call.method), ['pickImage', 'pickImage']);
    expect(calls.first.arguments, {
      'extensions': ['png', 'jpg'],
    });
  });

  test('网页只接受图片时才用照片选择器', () {
    expect(acceptsOnlyImages(['image/*']), isTrue);
    expect(acceptsOnlyImages(['image/png,.jpg', '.webp']), isTrue);
    expect(acceptsOnlyImages(['']), isFalse);
    expect(acceptsOnlyImages([]), isFalse);
    expect(acceptsOnlyImages(['image/*', '.pdf']), isFalse);
  });
}
