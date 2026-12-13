import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repositories/notice_debug_controls.dart';
import '../../domain/repositories/notice_repository.dart';

part 'notice_providers.g.dart';

/// Provides the domain [NoticeRepository] contract.
///
/// Overridden in `main.dart` via `AppDependencies` (and in tests with fakes)
/// so the presentation layer never imports the data layer directly.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in ProviderScope.',
  );
}

/// Provides optional deterministic debug controls ([NoticeDebugControls])
/// overridden in `main.dart` so UI switches can trigger one-shot failures
/// without importing data-layer classes.
@Riverpod(keepAlive: true)
NoticeDebugControls? noticeDebugControls(Ref ref) => null;

/// Riverpod controller backing the UI Debug Fail Switch.
///
/// When enabled (`true`), the very next `GET` or `POST` request fails once and
/// automatically resets this controller's state back to `false`.
@Riverpod(keepAlive: true)
class DebugFailureController extends _$DebugFailureController {
  @override
  bool build() {
    final controls = ref.watch(noticeDebugControlsProvider);
    controls?.setOnFailNextRequestOnceChanged(_handleExternalFlagChange);
    ref.onDispose(() {
      controls?.setOnFailNextRequestOnceChanged(null);
    });
    return controls?.failNextRequestOnce ?? false;
  }

  void setFailNextRequestOnce(bool enabled) {
    final controls = ref.read(noticeDebugControlsProvider);
    if (controls != null) {
      controls.failNextRequestOnce = enabled;
    }
    state = enabled;
  }

  void toggle() {
    setFailNextRequestOnce(!state);
  }

  void _handleExternalFlagChange(bool isArmed) {
    if (state != isArmed) {
      state = isArmed;
    }
  }
}
