import 'package:core/core/logging/app_logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';

void main() {
  late List<String> output;
  late DebugPrintCallback originalDebugPrint;

  setUp(() {
    output = [];
    originalDebugPrint = debugPrint;
    // ดักข้อความที่ AppLogger พิมพ์ออกมา
    debugPrint = (String? message, {int? wrapWidth}) => output.add(message ?? '');
    AppLogger.init(level: Level.ALL, useColors: false);
  });

  tearDown(() => debugPrint = originalDebugPrint);

  void logFromHere(Logger log) => log.info('hello'); // <- บรรทัดที่ต้องถูกจับได้

  test('log line contains time, level, logger name, file:line and function', () {
    logFromHere(Logger('TestLogger'));

    expect(output, hasLength(1));
    final line = output.single;
    expect(line, matches(RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3} \| INFO    \| TestLogger \| ')));
    expect(line, contains('app_logger_test.dart:20'));
    expect(line, contains('logFromHere'));
    expect(line, endsWith('| hello'));
  });

  test('error and stack trace are printed below the message', () {
    try {
      throw StateError('boom');
    } catch (e, st) {
      Logger('TestLogger').severe('failed', e, st);
    }
    expect(output.single, contains('SEVERE'));
    expect(output.single, contains('Error: Bad state: boom'));
    expect(output.single, contains('app_logger_test.dart'));
  });

  test('messages below the configured level are hidden', () {
    AppLogger.init(level: Level.WARNING, useColors: false);
    Logger('TestLogger').info('hidden');
    Logger('TestLogger').warning('shown');
    expect(output, hasLength(1));
    expect(output.single, contains('shown'));
  });
}
