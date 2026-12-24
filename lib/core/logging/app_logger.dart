import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

// =============================================================================
// AppLogger : ตั้งค่า package:logging ให้แสดงผลละเอียด (คล้าย winston format ใน Node)
//
// ตัวอย่างผลลัพธ์ :
// 2026-12-17 10:23:45.123 | INFO    | HomePage | main.dart:98 HomePage._openTopic | Open topic: Profile
//
// วิธีใช้ :
//   1) เรียก AppLogger.init() ครั้งเดียวใน main()
//   2) สร้าง Logger ในแต่ละไฟล์  : final _log = Logger('HomePage');
//   3) เรียกใช้                   : _log.info('message');
// =============================================================================

/// ข้อมูลตำแหน่งในโค้ดที่เรียก log (file / line / column / function)
class LogCaller {
  const LogCaller({
    required this.path,
    required this.line,
    required this.column,
    required this.function,
  });

  final String path; // เช่น package:core/main.dart
  final int line;
  final int column;
  final String function; // เช่น HomePage._openTopic

  /// ชื่อไฟล์อย่างเดียว เช่น main.dart
  String get fileName => path.split('/').last;
}

/// ข้อมูลทั้งหมดที่ส่งให้ formatter (เหมือน info object ใน winston.format.printf)
class LogEntry {
  const LogEntry({required this.record, required this.caller});

  final LogRecord record; // level, message, time, loggerName, error, stackTrace
  final LogCaller? caller; // null ถ้าหาตำแหน่งไม่เจอ
}

/// function ที่แปลง LogEntry -> ข้อความ 1 log (กำหนด pattern เองได้)
typedef LogFormatter = String Function(LogEntry entry);

class AppLogger {
  AppLogger._(); // private constructor : ไม่ให้สร้าง object (ใช้แค่ static)

  /// ใส่สี ANSI ให้ level (ปิดได้ถ้า console แสดงเป็นตัวอักษรแปลก ๆ เช่น \x1B[32m)
  static bool useColors = true;

  /// true = แสดง path เต็ม (package:core/features/x/x_page.dart), false = แค่ชื่อไฟล์
  static bool showFullPath = false;

  /// pattern ของ log : เปลี่ยนเป็น function ของตัวเองได้
  static LogFormatter formatter = defaultFormatter;

  static StreamSubscription<LogRecord>? _subscription;

  /// ตั้งค่า logger (เรียกครั้งเดียวใน main())
  ///
  /// [level] : แสดงเฉพาะ log ที่ระดับ >= level นี้
  ///           ค่าเริ่มต้น : debug/profile = ALL (แสดงทั้งหมด), release = WARNING
  static void init({
    Level? level,
    bool? useColors,
    bool? showFullPath,
    LogFormatter? formatter,
  }) {
    Logger.root.level = level ?? (kReleaseMode ? Level.WARNING : Level.ALL);
    if (useColors != null) AppLogger.useColors = useColors;
    if (showFullPath != null) AppLogger.showFullPath = showFullPath;
    if (formatter != null) AppLogger.formatter = formatter;

    // ยกเลิก listener เดิมก่อน (กันไม่ให้ log ซ้ำถ้าเรียก init หลายครั้ง)
    _subscription?.cancel();
    _subscription = Logger.root.onRecord.listen(_onRecord);
  }

  static void _onRecord(LogRecord record) {
    // package:logging ส่ง record แบบ synchronous จึงใช้ StackTrace.current
    // ย้อนกลับไปหาบรรทัดที่เรียก _log.info(...) ได้
    final caller = _findCaller(StackTrace.current);
    debugPrint(formatter(LogEntry(record: record, caller: caller)));
  }

  // ---------------------------------------------------------------------------
  // Default pattern
  // ---------------------------------------------------------------------------

  /// pattern เริ่มต้น : time | LEVEL | loggerName | file:line function | message
  static String defaultFormatter(LogEntry entry) {
    final r = entry.record;
    final caller = entry.caller;

    final time = formatTime(r.time);
    final level = colorize(r.level.name.padRight(7), r.level);
    final location = caller == null
        ? '?'
        : '${showFullPath ? caller.path : caller.fileName}:${caller.line} ${caller.function}';

    final buffer = StringBuffer('$time | $level | ${r.loggerName} | $location | ${r.message}');

    // error / stackTrace : ส่งเป็น argument ที่ 2, 3 เช่น _log.severe('msg', e, st)
    if (r.error != null) {
      buffer.write('\n  ${colorize('Error: ${r.error}', r.level)}');
    }
    if (r.stackTrace != null) {
      final lines = r.stackTrace.toString().trimRight().split('\n');
      buffer.write('\n${lines.map((l) => '    $l').join('\n')}');
    }
    return buffer.toString();
  }

  /// yyyy-MM-dd HH:mm:ss.SSS
  static String formatTime(DateTime t) {
    String two(int n) => n.toString().padLeft(2, '0');
    final ms = t.millisecond.toString().padLeft(3, '0');
    return '${t.year}-${two(t.month)}-${two(t.day)} '
        '${two(t.hour)}:${two(t.minute)}:${two(t.second)}.$ms';
  }

  /// ใส่สีตาม level (ANSI escape code)
  static String colorize(String text, Level level) {
    if (!useColors) return text;
    final String code;
    if (level >= Level.SEVERE) {
      code = '31'; // แดง   : SEVERE, SHOUT
    } else if (level >= Level.WARNING) {
      code = '33'; // เหลือง : WARNING
    } else if (level >= Level.INFO) {
      code = '32'; // เขียว  : INFO
    } else if (level >= Level.CONFIG) {
      code = '36'; // ฟ้า    : CONFIG
    } else {
      code = '90'; // เทา    : FINE, FINER, FINEST
    }
    return '\x1B[${code}m$text\x1B[0m';
  }

  // ---------------------------------------------------------------------------
  // หาไฟล์ / บรรทัดที่เรียก log จาก stack trace
  // ---------------------------------------------------------------------------

  // Dart VM (Android / iOS / Desktop / test) :
  //   #5      HomePage._openTopic (package:core/main.dart:98:7)
  static final _vmFrame = RegExp(r'^#\d+\s+(.+?) \((.+?):(\d+)(?::(\d+))?\)$');

  // Web (Chrome) :
  //   packages/core/main.dart 98:7    _openTopic
  static final _webFrame = RegExp(r'^(\S+\.dart) (\d+):(\d+)\s+(.*)$');

  static LogCaller? _findCaller(StackTrace trace) {
    for (final raw in trace.toString().split('\n')) {
      final line = raw.trim();
      final LogCaller? frame = _parseFrame(line);
      if (frame == null) continue;
      if (_isInternal(frame.path)) continue; // ข้ามเฟรมของ dart:, logging และไฟล์นี้
      return frame;
    }
    return null;
  }

  static LogCaller? _parseFrame(String line) {
    final vm = _vmFrame.firstMatch(line);
    if (vm != null) {
      return LogCaller(
        function: vm.group(1)!,
        path: vm.group(2)!,
        line: int.parse(vm.group(3)!),
        column: int.tryParse(vm.group(4) ?? '') ?? 0,
      );
    }
    final web = _webFrame.firstMatch(line);
    if (web != null) {
      return LogCaller(
        path: web.group(1)!,
        line: int.parse(web.group(2)!),
        column: int.parse(web.group(3)!),
        function: web.group(4)!.trim(),
      );
    }
    return null;
  }

  static bool _isInternal(String path) =>
      path.startsWith('dart:') ||
      path.contains('dart-sdk') ||
      path.startsWith('package:logging/') || // VM
      path.contains('packages/logging/') || // Web
      path.startsWith('package:stack_trace/') || // zone ที่ flutter test ห่อไว้

      path.endsWith('app_logger.dart');
}
