// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_board_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get eventId;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeFeedbackEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId));
}


@override
int get hashCode {
  final _this = this as NoticeFeedbackEvent;
  return Object.hash(runtimeType,_this.eventId);
}

@override
String toString() {
  final _this = this as NoticeFeedbackEvent;
  return 'NoticeFeedbackEvent(eventId: ${_this.eventId})';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkReadFailedEvent value)?  markReadFailed,TResult Function( MarkUnreadFailedEvent value)?  markUnreadFailed,TResult Function( MarkAllReadFailedEvent value)?  markAllReadFailed,TResult Function( SwipeReadChangedEvent value)?  swipeReadChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that);case MarkUnreadFailedEvent() when markUnreadFailed != null:
return markUnreadFailed(_that);case MarkAllReadFailedEvent() when markAllReadFailed != null:
return markAllReadFailed(_that);case SwipeReadChangedEvent() when swipeReadChanged != null:
return swipeReadChanged(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkReadFailedEvent value)  markReadFailed,required TResult Function( MarkUnreadFailedEvent value)  markUnreadFailed,required TResult Function( MarkAllReadFailedEvent value)  markAllReadFailed,required TResult Function( SwipeReadChangedEvent value)  swipeReadChanged,}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent():
return markReadFailed(_that);case MarkUnreadFailedEvent():
return markUnreadFailed(_that);case MarkAllReadFailedEvent():
return markAllReadFailed(_that);case SwipeReadChangedEvent():
return swipeReadChanged(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkReadFailedEvent value)?  markReadFailed,TResult? Function( MarkUnreadFailedEvent value)?  markUnreadFailed,TResult? Function( MarkAllReadFailedEvent value)?  markAllReadFailed,TResult? Function( SwipeReadChangedEvent value)?  swipeReadChanged,}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that);case MarkUnreadFailedEvent() when markUnreadFailed != null:
return markUnreadFailed(_that);case MarkAllReadFailedEvent() when markAllReadFailed != null:
return markAllReadFailed(_that);case SwipeReadChangedEvent() when swipeReadChanged != null:
return swipeReadChanged(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int eventId,  String noticeId,  NoticeErrorType errorType)?  markReadFailed,TResult Function( int eventId,  String noticeId,  NoticeErrorType errorType)?  markUnreadFailed,TResult Function( int eventId,  NoticeErrorType errorType)?  markAllReadFailed,TResult Function( int eventId,  String noticeId,  bool markedAsRead)?  swipeReadChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that.eventId,_that.noticeId,_that.errorType);case MarkUnreadFailedEvent() when markUnreadFailed != null:
return markUnreadFailed(_that.eventId,_that.noticeId,_that.errorType);case MarkAllReadFailedEvent() when markAllReadFailed != null:
return markAllReadFailed(_that.eventId,_that.errorType);case SwipeReadChangedEvent() when swipeReadChanged != null:
return swipeReadChanged(_that.eventId,_that.noticeId,_that.markedAsRead);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int eventId,  String noticeId,  NoticeErrorType errorType)  markReadFailed,required TResult Function( int eventId,  String noticeId,  NoticeErrorType errorType)  markUnreadFailed,required TResult Function( int eventId,  NoticeErrorType errorType)  markAllReadFailed,required TResult Function( int eventId,  String noticeId,  bool markedAsRead)  swipeReadChanged,}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent():
return markReadFailed(_that.eventId,_that.noticeId,_that.errorType);case MarkUnreadFailedEvent():
return markUnreadFailed(_that.eventId,_that.noticeId,_that.errorType);case MarkAllReadFailedEvent():
return markAllReadFailed(_that.eventId,_that.errorType);case SwipeReadChangedEvent():
return swipeReadChanged(_that.eventId,_that.noticeId,_that.markedAsRead);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int eventId,  String noticeId,  NoticeErrorType errorType)?  markReadFailed,TResult? Function( int eventId,  String noticeId,  NoticeErrorType errorType)?  markUnreadFailed,TResult? Function( int eventId,  NoticeErrorType errorType)?  markAllReadFailed,TResult? Function( int eventId,  String noticeId,  bool markedAsRead)?  swipeReadChanged,}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that.eventId,_that.noticeId,_that.errorType);case MarkUnreadFailedEvent() when markUnreadFailed != null:
return markUnreadFailed(_that.eventId,_that.noticeId,_that.errorType);case MarkAllReadFailedEvent() when markAllReadFailed != null:
return markAllReadFailed(_that.eventId,_that.errorType);case SwipeReadChangedEvent() when swipeReadChanged != null:
return swipeReadChanged(_that.eventId,_that.noticeId,_that.markedAsRead);case _:
  return null;

}
}

}

/// @nodoc


class MarkReadFailedEvent extends NoticeFeedbackEvent {
  const MarkReadFailedEvent({required this.eventId, required this.noticeId, required this.errorType}): super._();
  

@override final  int eventId;
 final  String noticeId;
 final  NoticeErrorType errorType;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkReadFailedEventCopyWith<MarkReadFailedEvent> get copyWith => _$MarkReadFailedEventCopyWithImpl<MarkReadFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkReadFailedEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.errorType, errorType) || other.errorType == errorType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,noticeId,errorType);
}

@override
String toString() {
    return 'NoticeFeedbackEvent.markReadFailed(eventId: $eventId, noticeId: $noticeId, errorType: $errorType)';
}


}

/// @nodoc
abstract mixin class $MarkReadFailedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkReadFailedEventCopyWith(MarkReadFailedEvent value, $Res Function(MarkReadFailedEvent) _then) = _$MarkReadFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId, NoticeErrorType errorType
});




}
/// @nodoc
class _$MarkReadFailedEventCopyWithImpl<$Res>
    implements $MarkReadFailedEventCopyWith<$Res> {
  _$MarkReadFailedEventCopyWithImpl(this._self, this._then);

  final MarkReadFailedEvent _self;
  final $Res Function(MarkReadFailedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,Object? errorType = null,}) {
  return _then(MarkReadFailedEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,errorType: null == errorType ? _self.errorType : errorType // ignore: cast_nullable_to_non_nullable
as NoticeErrorType,
  ));
}


}

/// @nodoc


class MarkUnreadFailedEvent extends NoticeFeedbackEvent {
  const MarkUnreadFailedEvent({required this.eventId, required this.noticeId, required this.errorType}): super._();
  

@override final  int eventId;
 final  String noticeId;
 final  NoticeErrorType errorType;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkUnreadFailedEventCopyWith<MarkUnreadFailedEvent> get copyWith => _$MarkUnreadFailedEventCopyWithImpl<MarkUnreadFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkUnreadFailedEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.errorType, errorType) || other.errorType == errorType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,noticeId,errorType);
}

@override
String toString() {
    return 'NoticeFeedbackEvent.markUnreadFailed(eventId: $eventId, noticeId: $noticeId, errorType: $errorType)';
}


}

/// @nodoc
abstract mixin class $MarkUnreadFailedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkUnreadFailedEventCopyWith(MarkUnreadFailedEvent value, $Res Function(MarkUnreadFailedEvent) _then) = _$MarkUnreadFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId, NoticeErrorType errorType
});




}
/// @nodoc
class _$MarkUnreadFailedEventCopyWithImpl<$Res>
    implements $MarkUnreadFailedEventCopyWith<$Res> {
  _$MarkUnreadFailedEventCopyWithImpl(this._self, this._then);

  final MarkUnreadFailedEvent _self;
  final $Res Function(MarkUnreadFailedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,Object? errorType = null,}) {
  return _then(MarkUnreadFailedEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,errorType: null == errorType ? _self.errorType : errorType // ignore: cast_nullable_to_non_nullable
as NoticeErrorType,
  ));
}


}

/// @nodoc


class MarkAllReadFailedEvent extends NoticeFeedbackEvent {
  const MarkAllReadFailedEvent({required this.eventId, required this.errorType}): super._();
  

@override final  int eventId;
 final  NoticeErrorType errorType;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllReadFailedEventCopyWith<MarkAllReadFailedEvent> get copyWith => _$MarkAllReadFailedEventCopyWithImpl<MarkAllReadFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllReadFailedEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.errorType, errorType) || other.errorType == errorType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,errorType);
}

@override
String toString() {
    return 'NoticeFeedbackEvent.markAllReadFailed(eventId: $eventId, errorType: $errorType)';
}


}

/// @nodoc
abstract mixin class $MarkAllReadFailedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkAllReadFailedEventCopyWith(MarkAllReadFailedEvent value, $Res Function(MarkAllReadFailedEvent) _then) = _$MarkAllReadFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int eventId, NoticeErrorType errorType
});




}
/// @nodoc
class _$MarkAllReadFailedEventCopyWithImpl<$Res>
    implements $MarkAllReadFailedEventCopyWith<$Res> {
  _$MarkAllReadFailedEventCopyWithImpl(this._self, this._then);

  final MarkAllReadFailedEvent _self;
  final $Res Function(MarkAllReadFailedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? errorType = null,}) {
  return _then(MarkAllReadFailedEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,errorType: null == errorType ? _self.errorType : errorType // ignore: cast_nullable_to_non_nullable
as NoticeErrorType,
  ));
}


}

/// @nodoc


class SwipeReadChangedEvent extends NoticeFeedbackEvent {
  const SwipeReadChangedEvent({required this.eventId, required this.noticeId, required this.markedAsRead}): super._();
  

@override final  int eventId;
 final  String noticeId;
 final  bool markedAsRead;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwipeReadChangedEventCopyWith<SwipeReadChangedEvent> get copyWith => _$SwipeReadChangedEventCopyWithImpl<SwipeReadChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SwipeReadChangedEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.markedAsRead, markedAsRead) || other.markedAsRead == markedAsRead));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,noticeId,markedAsRead);
}

@override
String toString() {
    return 'NoticeFeedbackEvent.swipeReadChanged(eventId: $eventId, noticeId: $noticeId, markedAsRead: $markedAsRead)';
}


}

/// @nodoc
abstract mixin class $SwipeReadChangedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $SwipeReadChangedEventCopyWith(SwipeReadChangedEvent value, $Res Function(SwipeReadChangedEvent) _then) = _$SwipeReadChangedEventCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId, bool markedAsRead
});




}
/// @nodoc
class _$SwipeReadChangedEventCopyWithImpl<$Res>
    implements $SwipeReadChangedEventCopyWith<$Res> {
  _$SwipeReadChangedEventCopyWithImpl(this._self, this._then);

  final SwipeReadChangedEvent _self;
  final $Res Function(SwipeReadChangedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,Object? markedAsRead = null,}) {
  return _then(SwipeReadChangedEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,markedAsRead: null == markedAsRead ? _self.markedAsRead : markedAsRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticeBoardState {

 List<Notice> get allNotices; NoticeFilter get selectedFilter; Set<String> get expandedNoticeIds; Set<String> get inFlightNoticeIds; bool get isMarkingAllRead; bool get isRefreshing; NoticeFeedbackEvent? get feedbackEvent;
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardStateCopyWith<NoticeBoardState> get copyWith => _$NoticeBoardStateCopyWithImpl<NoticeBoardState>(this as NoticeBoardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeBoardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoardState&&const DeepCollectionEquality().equals(other.allNotices, _this.allNotices)&&(identical(other.selectedFilter, _this.selectedFilter) || other.selectedFilter == _this.selectedFilter)&&const DeepCollectionEquality().equals(other.expandedNoticeIds, _this.expandedNoticeIds)&&const DeepCollectionEquality().equals(other.inFlightNoticeIds, _this.inFlightNoticeIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.feedbackEvent, _this.feedbackEvent) || other.feedbackEvent == _this.feedbackEvent));
}


@override
int get hashCode {
  final _this = this as NoticeBoardState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.allNotices),_this.selectedFilter,const DeepCollectionEquality().hash(_this.expandedNoticeIds),const DeepCollectionEquality().hash(_this.inFlightNoticeIds),_this.isMarkingAllRead,_this.isRefreshing,_this.feedbackEvent);
}

@override
String toString() {
  final _this = this as NoticeBoardState;
  return 'NoticeBoardState(allNotices: ${_this.allNotices}, selectedFilter: ${_this.selectedFilter}, expandedNoticeIds: ${_this.expandedNoticeIds}, inFlightNoticeIds: ${_this.inFlightNoticeIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, isRefreshing: ${_this.isRefreshing}, feedbackEvent: ${_this.feedbackEvent})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardStateCopyWith<$Res>  {
  factory $NoticeBoardStateCopyWith(NoticeBoardState value, $Res Function(NoticeBoardState) _then) = _$NoticeBoardStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> allNotices, NoticeFilter selectedFilter, Set<String> expandedNoticeIds, Set<String> inFlightNoticeIds, bool isMarkingAllRead, bool isRefreshing, NoticeFeedbackEvent? feedbackEvent
});


$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class _$NoticeBoardStateCopyWithImpl<$Res>
    implements $NoticeBoardStateCopyWith<$Res> {
  _$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final NoticeBoardState _self;
  final $Res Function(NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allNotices = null,Object? selectedFilter = null,Object? expandedNoticeIds = null,Object? inFlightNoticeIds = null,Object? isMarkingAllRead = null,Object? isRefreshing = null,Object? feedbackEvent = freezed,}) {
  return _then(NoticeBoardState(
allNotices: null == allNotices ? _self.allNotices : allNotices // ignore: cast_nullable_to_non_nullable
as List<Notice>,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeIds: null == expandedNoticeIds ? _self.expandedNoticeIds : expandedNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightNoticeIds: null == inFlightNoticeIds ? _self.inFlightNoticeIds : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeBoardState].
extension NoticeBoardStatePatterns on NoticeBoardState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoardState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoardState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> allNotices,  NoticeFilter selectedFilter,  Set<String> expandedNoticeIds,  Set<String> inFlightNoticeIds,  bool isMarkingAllRead,  bool isRefreshing,  NoticeFeedbackEvent? feedbackEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.allNotices,_that.selectedFilter,_that.expandedNoticeIds,_that.inFlightNoticeIds,_that.isMarkingAllRead,_that.isRefreshing,_that.feedbackEvent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> allNotices,  NoticeFilter selectedFilter,  Set<String> expandedNoticeIds,  Set<String> inFlightNoticeIds,  bool isMarkingAllRead,  bool isRefreshing,  NoticeFeedbackEvent? feedbackEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState():
return $default(_that.allNotices,_that.selectedFilter,_that.expandedNoticeIds,_that.inFlightNoticeIds,_that.isMarkingAllRead,_that.isRefreshing,_that.feedbackEvent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> allNotices,  NoticeFilter selectedFilter,  Set<String> expandedNoticeIds,  Set<String> inFlightNoticeIds,  bool isMarkingAllRead,  bool isRefreshing,  NoticeFeedbackEvent? feedbackEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.allNotices,_that.selectedFilter,_that.expandedNoticeIds,_that.inFlightNoticeIds,_that.isMarkingAllRead,_that.isRefreshing,_that.feedbackEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoardState extends NoticeBoardState {
  const _NoticeBoardState({required  List<Notice> allNotices, this.selectedFilter = NoticeFilter.all,  Set<String> expandedNoticeIds = const <String>{},  Set<String> inFlightNoticeIds = const <String>{}, this.isMarkingAllRead = false, this.isRefreshing = false, this.feedbackEvent}): _allNotices = allNotices,_expandedNoticeIds = expandedNoticeIds,_inFlightNoticeIds = inFlightNoticeIds,super._();
  

 final  List<Notice> _allNotices;
@override List<Notice> get allNotices {
  if (_allNotices is EqualUnmodifiableListView) return _allNotices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allNotices);
}

@override@JsonKey() final  NoticeFilter selectedFilter;
 final  Set<String> _expandedNoticeIds;
@override@JsonKey() Set<String> get expandedNoticeIds {
  if (_expandedNoticeIds is EqualUnmodifiableSetView) return _expandedNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedNoticeIds);
}

 final  Set<String> _inFlightNoticeIds;
@override@JsonKey() Set<String> get inFlightNoticeIds {
  if (_inFlightNoticeIds is EqualUnmodifiableSetView) return _inFlightNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightNoticeIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override@JsonKey() final  bool isRefreshing;
@override final  NoticeFeedbackEvent? feedbackEvent;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardStateCopyWith<_NoticeBoardState> get copyWith => __$NoticeBoardStateCopyWithImpl<_NoticeBoardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoardState&&const DeepCollectionEquality().equals(other.allNotices, _allNotices)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&const DeepCollectionEquality().equals(other.expandedNoticeIds, _expandedNoticeIds)&&const DeepCollectionEquality().equals(other.inFlightNoticeIds, _inFlightNoticeIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.feedbackEvent, feedbackEvent) || other.feedbackEvent == feedbackEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_allNotices),selectedFilter,const DeepCollectionEquality().hash(_expandedNoticeIds),const DeepCollectionEquality().hash(_inFlightNoticeIds),isMarkingAllRead,isRefreshing,feedbackEvent);
}

@override
String toString() {
    return 'NoticeBoardState(allNotices: $allNotices, selectedFilter: $selectedFilter, expandedNoticeIds: $expandedNoticeIds, inFlightNoticeIds: $inFlightNoticeIds, isMarkingAllRead: $isMarkingAllRead, isRefreshing: $isRefreshing, feedbackEvent: $feedbackEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardStateCopyWith<$Res> implements $NoticeBoardStateCopyWith<$Res> {
  factory _$NoticeBoardStateCopyWith(_NoticeBoardState value, $Res Function(_NoticeBoardState) _then) = __$NoticeBoardStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> allNotices, NoticeFilter selectedFilter, Set<String> expandedNoticeIds, Set<String> inFlightNoticeIds, bool isMarkingAllRead, bool isRefreshing, NoticeFeedbackEvent? feedbackEvent
});


@override $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class __$NoticeBoardStateCopyWithImpl<$Res>
    implements _$NoticeBoardStateCopyWith<$Res> {
  __$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final _NoticeBoardState _self;
  final $Res Function(_NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allNotices = null,Object? selectedFilter = null,Object? expandedNoticeIds = null,Object? inFlightNoticeIds = null,Object? isMarkingAllRead = null,Object? isRefreshing = null,Object? feedbackEvent = freezed,}) {
  return _then(_NoticeBoardState(
allNotices: null == allNotices ? _self._allNotices : allNotices // ignore: cast_nullable_to_non_nullable
as List<Notice>,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeIds: null == expandedNoticeIds ? _self._expandedNoticeIds : expandedNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightNoticeIds: null == inFlightNoticeIds ? _self._inFlightNoticeIds : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}

// dart format on
