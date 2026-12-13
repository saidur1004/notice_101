/// Domain-level debug control contract allowing the presentation layer to
/// toggle deterministic one-shot API failures without importing the data layer.
abstract interface class NoticeDebugControls {
  /// Whether the very next API request (`GET` or `POST`) is armed to fail once.
  bool get failNextRequestOnce;

  /// Arms or disarms the deterministic one-shot failure flag.
  set failNextRequestOnce(bool value);

  /// Registers a listener notified whenever [failNextRequestOnce] changes
  /// (including when it automatically resets to `false` after firing).
  void setOnFailNextRequestOnceChanged(void Function(bool isArmed)? listener);
}
