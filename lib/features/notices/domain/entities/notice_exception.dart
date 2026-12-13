/// Categorized domain error types so UI never displays raw exception messages.
enum NoticeErrorType { offline, server, notFound, unknown }

/// Typed exception thrown by [NoticeRepository] implementations.
class NoticeException implements Exception {
  const NoticeException({required this.type, this.debugMessage});

  const NoticeException.offline([String? debugMessage])
    : this(type: NoticeErrorType.offline, debugMessage: debugMessage);

  const NoticeException.server([String? debugMessage])
    : this(type: NoticeErrorType.server, debugMessage: debugMessage);

  const NoticeException.notFound([String? debugMessage])
    : this(type: NoticeErrorType.notFound, debugMessage: debugMessage);

  const NoticeException.unknown([String? debugMessage])
    : this(type: NoticeErrorType.unknown, debugMessage: debugMessage);

  final NoticeErrorType type;
  final String? debugMessage;

  bool get isOffline => type == NoticeErrorType.offline;

  @override
  String toString() =>
      'NoticeException(type: $type, debugMessage: $debugMessage)';
}
