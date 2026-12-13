// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the domain [NoticeRepository] contract.
///
/// Overridden in `main.dart` via `AppDependencies` (and in tests with fakes)
/// so the presentation layer never imports the data layer directly.

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

/// Provides the domain [NoticeRepository] contract.
///
/// Overridden in `main.dart` via `AppDependencies` (and in tests with fakes)
/// so the presentation layer never imports the data layer directly.

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// Provides the domain [NoticeRepository] contract.
  ///
  /// Overridden in `main.dart` via `AppDependencies` (and in tests with fakes)
  /// so the presentation layer never imports the data layer directly.
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'1f1e8cf65c1823d54e10b5e0978d1803043f587c';

/// Provides optional deterministic debug controls ([NoticeDebugControls])
/// overridden in `main.dart` so UI switches can trigger one-shot failures
/// without importing data-layer classes.

@ProviderFor(noticeDebugControls)
final noticeDebugControlsProvider = NoticeDebugControlsProvider._();

/// Provides optional deterministic debug controls ([NoticeDebugControls])
/// overridden in `main.dart` so UI switches can trigger one-shot failures
/// without importing data-layer classes.

final class NoticeDebugControlsProvider
    extends
        $FunctionalProvider<
          NoticeDebugControls?,
          NoticeDebugControls?,
          NoticeDebugControls?
        >
    with $Provider<NoticeDebugControls?> {
  /// Provides optional deterministic debug controls ([NoticeDebugControls])
  /// overridden in `main.dart` so UI switches can trigger one-shot failures
  /// without importing data-layer classes.
  NoticeDebugControlsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDebugControlsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDebugControlsHash();

  @$internal
  @override
  $ProviderElement<NoticeDebugControls?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeDebugControls? create(Ref ref) {
    return noticeDebugControls(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDebugControls? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeDebugControls?>(value),
    );
  }
}

String _$noticeDebugControlsHash() =>
    r'393fb7935fde7b750a90989dba66b2448e0a35b0';

/// Riverpod controller backing the UI Debug Fail Switch.
///
/// When enabled (`true`), the very next `GET` or `POST` request fails once and
/// automatically resets this controller's state back to `false`.

@ProviderFor(DebugFailureController)
final debugFailureControllerProvider = DebugFailureControllerProvider._();

/// Riverpod controller backing the UI Debug Fail Switch.
///
/// When enabled (`true`), the very next `GET` or `POST` request fails once and
/// automatically resets this controller's state back to `false`.
final class DebugFailureControllerProvider
    extends $NotifierProvider<DebugFailureController, bool> {
  /// Riverpod controller backing the UI Debug Fail Switch.
  ///
  /// When enabled (`true`), the very next `GET` or `POST` request fails once and
  /// automatically resets this controller's state back to `false`.
  DebugFailureControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFailureControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFailureControllerHash();

  @$internal
  @override
  DebugFailureController create() => DebugFailureController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$debugFailureControllerHash() =>
    r'01443adcc85e97a9162996e89fd1c65080b8a04a';

/// Riverpod controller backing the UI Debug Fail Switch.
///
/// When enabled (`true`), the very next `GET` or `POST` request fails once and
/// automatically resets this controller's state back to `false`.

abstract class _$DebugFailureController extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
