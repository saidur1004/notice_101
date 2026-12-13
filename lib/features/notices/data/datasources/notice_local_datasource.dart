import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

/// Persists notice read/unread status overrides locally so state survives
/// full app restarts (including both mark-as-read and swipe-to-unread).
abstract interface class NoticeLocalDataSource {
  /// Returns a map of `noticeId -> isRead` overrides saved locally.
  Map<String, bool> getReadOverrides();

  /// Persists the read status override for a single notice [id].
  Future<void> setReadStatus(String id, {required bool isRead});

  /// Persists all provided notice [ids] as read and clears unread overrides.
  Future<void> setAllRead(Iterable<String> ids);

  /// Clears all persisted read/unread overrides.
  Future<void> clearOverrides();
}

/// [SharedPreferences]-backed implementation of [NoticeLocalDataSource].
class SharedPreferencesNoticeLocalDataSource implements NoticeLocalDataSource {
  const SharedPreferencesNoticeLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Map<String, bool> getReadOverrides() {
    final readIds =
        _prefs.getStringList(AppConstants.readNoticeIdsStorageKey) ??
        const <String>[];
    final unreadIds =
        _prefs.getStringList(AppConstants.unreadOverrideIdsStorageKey) ??
        const <String>[];

    final overrides = <String, bool>{};
    for (final id in readIds) {
      overrides[id] = true;
    }
    for (final id in unreadIds) {
      overrides[id] = false;
    }
    return overrides;
  }

  @override
  Future<void> setReadStatus(String id, {required bool isRead}) async {
    final readIds =
        (_prefs.getStringList(AppConstants.readNoticeIdsStorageKey) ??
                const <String>[])
            .toSet();
    final unreadIds =
        (_prefs.getStringList(AppConstants.unreadOverrideIdsStorageKey) ??
                const <String>[])
            .toSet();

    if (isRead) {
      readIds.add(id);
      unreadIds.remove(id);
    } else {
      unreadIds.add(id);
      readIds.remove(id);
    }

    await _prefs.setStringList(
      AppConstants.readNoticeIdsStorageKey,
      readIds.toList(growable: false),
    );
    await _prefs.setStringList(
      AppConstants.unreadOverrideIdsStorageKey,
      unreadIds.toList(growable: false),
    );
  }

  @override
  Future<void> setAllRead(Iterable<String> ids) async {
    final readIds =
        (_prefs.getStringList(AppConstants.readNoticeIdsStorageKey) ??
                const <String>[])
            .toSet()
          ..addAll(ids);

    await _prefs.setStringList(
      AppConstants.readNoticeIdsStorageKey,
      readIds.toList(growable: false),
    );
    await _prefs.setStringList(
      AppConstants.unreadOverrideIdsStorageKey,
      const <String>[],
    );
  }

  @override
  Future<void> clearOverrides() async {
    await _prefs.remove(AppConstants.readNoticeIdsStorageKey);
    await _prefs.remove(AppConstants.unreadOverrideIdsStorageKey);
  }
}
