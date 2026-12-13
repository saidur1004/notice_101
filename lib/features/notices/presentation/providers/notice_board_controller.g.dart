// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Main Riverpod `AsyncNotifier` orchestrating Notice 101 state:
/// - Initial fetch (`5s` delay for skeleton loading verification)
/// - Pull-to-refresh (`800ms` delay, keeping previous data visible while refreshing)
/// - Filter switching (`all`, `unread`, `exams`, `classes`, `general`)
/// - Expand-in-place + optimistic mark-as-read with double-tap protection and rollback
/// - Optimistic mark-all-read with partial rollback on failure
/// - Bonus swipe toggle read/unread with Undo snackbar event

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Main Riverpod `AsyncNotifier` orchestrating Notice 101 state:
/// - Initial fetch (`5s` delay for skeleton loading verification)
/// - Pull-to-refresh (`800ms` delay, keeping previous data visible while refreshing)
/// - Filter switching (`all`, `unread`, `exams`, `classes`, `general`)
/// - Expand-in-place + optimistic mark-as-read with double-tap protection and rollback
/// - Optimistic mark-all-read with partial rollback on failure
/// - Bonus swipe toggle read/unread with Undo snackbar event
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticeBoardState> {
  /// Main Riverpod `AsyncNotifier` orchestrating Notice 101 state:
  /// - Initial fetch (`5s` delay for skeleton loading verification)
  /// - Pull-to-refresh (`800ms` delay, keeping previous data visible while refreshing)
  /// - Filter switching (`all`, `unread`, `exams`, `classes`, `general`)
  /// - Expand-in-place + optimistic mark-as-read with double-tap protection and rollback
  /// - Optimistic mark-all-read with partial rollback on failure
  /// - Bonus swipe toggle read/unread with Undo snackbar event
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'af14668a9fa284c60eac7bcb923e1a4fbd57cb8e';

/// Main Riverpod `AsyncNotifier` orchestrating Notice 101 state:
/// - Initial fetch (`5s` delay for skeleton loading verification)
/// - Pull-to-refresh (`800ms` delay, keeping previous data visible while refreshing)
/// - Filter switching (`all`, `unread`, `exams`, `classes`, `general`)
/// - Expand-in-place + optimistic mark-as-read with double-tap protection and rollback
/// - Optimistic mark-all-read with partial rollback on failure
/// - Bonus swipe toggle read/unread with Undo snackbar event

abstract class _$NoticesController extends $AsyncNotifier<NoticeBoardState> {
  FutureOr<NoticeBoardState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticeBoardState>, NoticeBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeBoardState>, NoticeBoardState>,
              AsyncValue<NoticeBoardState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
