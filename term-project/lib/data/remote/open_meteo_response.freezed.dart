// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_meteo_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenMeteoResponse {

 OpenMeteoCurrent get current; OpenMeteoDaily get daily;
/// Create a copy of OpenMeteoResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenMeteoResponseCopyWith<OpenMeteoResponse> get copyWith => _$OpenMeteoResponseCopyWithImpl<OpenMeteoResponse>(this as OpenMeteoResponse, _$identity);

  /// Serializes this OpenMeteoResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OpenMeteoResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenMeteoResponse&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.daily, _this.daily) || other.daily == _this.daily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OpenMeteoResponse;
  return Object.hash(runtimeType,_this.current,_this.daily);
}

@override
String toString() {
  final _this = this as OpenMeteoResponse;
  return 'OpenMeteoResponse(current: ${_this.current}, daily: ${_this.daily})';
}


}

/// @nodoc
abstract mixin class $OpenMeteoResponseCopyWith<$Res>  {
  factory $OpenMeteoResponseCopyWith(OpenMeteoResponse value, $Res Function(OpenMeteoResponse) _then) = _$OpenMeteoResponseCopyWithImpl;
@useResult
$Res call({
 OpenMeteoCurrent current, OpenMeteoDaily daily
});


$OpenMeteoCurrentCopyWith<$Res> get current;$OpenMeteoDailyCopyWith<$Res> get daily;

}
/// @nodoc
class _$OpenMeteoResponseCopyWithImpl<$Res>
    implements $OpenMeteoResponseCopyWith<$Res> {
  _$OpenMeteoResponseCopyWithImpl(this._self, this._then);

  final OpenMeteoResponse _self;
  final $Res Function(OpenMeteoResponse) _then;

/// Create a copy of OpenMeteoResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = null,Object? daily = null,}) {
  return _then(OpenMeteoResponse(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as OpenMeteoCurrent,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as OpenMeteoDaily,
  ));
}
/// Create a copy of OpenMeteoResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenMeteoCurrentCopyWith<$Res> get current {
  
  return $OpenMeteoCurrentCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of OpenMeteoResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenMeteoDailyCopyWith<$Res> get daily {
  
  return $OpenMeteoDailyCopyWith<$Res>(_self.daily, (value) {
    return _then(_self.copyWith(daily: value));
  });
}
}


/// Adds pattern-matching-related methods to [OpenMeteoResponse].
extension OpenMeteoResponsePatterns on OpenMeteoResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenMeteoResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenMeteoResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenMeteoResponse value)  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenMeteoResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpenMeteoCurrent current,  OpenMeteoDaily daily)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenMeteoResponse() when $default != null:
return $default(_that.current,_that.daily);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpenMeteoCurrent current,  OpenMeteoDaily daily)  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoResponse():
return $default(_that.current,_that.daily);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpenMeteoCurrent current,  OpenMeteoDaily daily)?  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoResponse() when $default != null:
return $default(_that.current,_that.daily);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenMeteoResponse implements OpenMeteoResponse {
  const _OpenMeteoResponse({required this.current, required this.daily});
  factory _OpenMeteoResponse.fromJson(Map<String, dynamic> json) => _$OpenMeteoResponseFromJson(json);

@override final  OpenMeteoCurrent current;
@override final  OpenMeteoDaily daily;

/// Create a copy of OpenMeteoResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenMeteoResponseCopyWith<_OpenMeteoResponse> get copyWith => __$OpenMeteoResponseCopyWithImpl<_OpenMeteoResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenMeteoResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenMeteoResponse&&(identical(other.current, current) || other.current == current)&&(identical(other.daily, daily) || other.daily == daily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,current,daily);
}

@override
String toString() {
    return 'OpenMeteoResponse(current: $current, daily: $daily)';
}


}

/// @nodoc
abstract mixin class _$OpenMeteoResponseCopyWith<$Res> implements $OpenMeteoResponseCopyWith<$Res> {
  factory _$OpenMeteoResponseCopyWith(_OpenMeteoResponse value, $Res Function(_OpenMeteoResponse) _then) = __$OpenMeteoResponseCopyWithImpl;
@override @useResult
$Res call({
 OpenMeteoCurrent current, OpenMeteoDaily daily
});


@override $OpenMeteoCurrentCopyWith<$Res> get current;@override $OpenMeteoDailyCopyWith<$Res> get daily;

}
/// @nodoc
class __$OpenMeteoResponseCopyWithImpl<$Res>
    implements _$OpenMeteoResponseCopyWith<$Res> {
  __$OpenMeteoResponseCopyWithImpl(this._self, this._then);

  final _OpenMeteoResponse _self;
  final $Res Function(_OpenMeteoResponse) _then;

/// Create a copy of OpenMeteoResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = null,Object? daily = null,}) {
  return _then(_OpenMeteoResponse(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as OpenMeteoCurrent,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as OpenMeteoDaily,
  ));
}

/// Create a copy of OpenMeteoResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenMeteoCurrentCopyWith<$Res> get current {
  
  return $OpenMeteoCurrentCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of OpenMeteoResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenMeteoDailyCopyWith<$Res> get daily {
  
  return $OpenMeteoDailyCopyWith<$Res>(_self.daily, (value) {
    return _then(_self.copyWith(daily: value));
  });
}
}


/// @nodoc
mixin _$OpenMeteoCurrent {

@JsonKey(name: 'temperature_2m') double get temperature;@JsonKey(name: 'relative_humidity_2m') double get humidity;@JsonKey(name: 'wind_speed_10m') double get windSpeed;@JsonKey(name: 'weather_code') int get weatherCode;
/// Create a copy of OpenMeteoCurrent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenMeteoCurrentCopyWith<OpenMeteoCurrent> get copyWith => _$OpenMeteoCurrentCopyWithImpl<OpenMeteoCurrent>(this as OpenMeteoCurrent, _$identity);

  /// Serializes this OpenMeteoCurrent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OpenMeteoCurrent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenMeteoCurrent&&(identical(other.temperature, _this.temperature) || other.temperature == _this.temperature)&&(identical(other.humidity, _this.humidity) || other.humidity == _this.humidity)&&(identical(other.windSpeed, _this.windSpeed) || other.windSpeed == _this.windSpeed)&&(identical(other.weatherCode, _this.weatherCode) || other.weatherCode == _this.weatherCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OpenMeteoCurrent;
  return Object.hash(runtimeType,_this.temperature,_this.humidity,_this.windSpeed,_this.weatherCode);
}

@override
String toString() {
  final _this = this as OpenMeteoCurrent;
  return 'OpenMeteoCurrent(temperature: ${_this.temperature}, humidity: ${_this.humidity}, windSpeed: ${_this.windSpeed}, weatherCode: ${_this.weatherCode})';
}


}

/// @nodoc
abstract mixin class $OpenMeteoCurrentCopyWith<$Res>  {
  factory $OpenMeteoCurrentCopyWith(OpenMeteoCurrent value, $Res Function(OpenMeteoCurrent) _then) = _$OpenMeteoCurrentCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'temperature_2m') double temperature,@JsonKey(name: 'relative_humidity_2m') double humidity,@JsonKey(name: 'wind_speed_10m') double windSpeed,@JsonKey(name: 'weather_code') int weatherCode
});




}
/// @nodoc
class _$OpenMeteoCurrentCopyWithImpl<$Res>
    implements $OpenMeteoCurrentCopyWith<$Res> {
  _$OpenMeteoCurrentCopyWithImpl(this._self, this._then);

  final OpenMeteoCurrent _self;
  final $Res Function(OpenMeteoCurrent) _then;

/// Create a copy of OpenMeteoCurrent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperature = null,Object? humidity = null,Object? windSpeed = null,Object? weatherCode = null,}) {
  return _then(OpenMeteoCurrent(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenMeteoCurrent].
extension OpenMeteoCurrentPatterns on OpenMeteoCurrent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenMeteoCurrent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenMeteoCurrent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenMeteoCurrent value)  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoCurrent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenMeteoCurrent value)?  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoCurrent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'temperature_2m')  double temperature, @JsonKey(name: 'relative_humidity_2m')  double humidity, @JsonKey(name: 'wind_speed_10m')  double windSpeed, @JsonKey(name: 'weather_code')  int weatherCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenMeteoCurrent() when $default != null:
return $default(_that.temperature,_that.humidity,_that.windSpeed,_that.weatherCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'temperature_2m')  double temperature, @JsonKey(name: 'relative_humidity_2m')  double humidity, @JsonKey(name: 'wind_speed_10m')  double windSpeed, @JsonKey(name: 'weather_code')  int weatherCode)  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoCurrent():
return $default(_that.temperature,_that.humidity,_that.windSpeed,_that.weatherCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'temperature_2m')  double temperature, @JsonKey(name: 'relative_humidity_2m')  double humidity, @JsonKey(name: 'wind_speed_10m')  double windSpeed, @JsonKey(name: 'weather_code')  int weatherCode)?  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoCurrent() when $default != null:
return $default(_that.temperature,_that.humidity,_that.windSpeed,_that.weatherCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenMeteoCurrent implements OpenMeteoCurrent {
  const _OpenMeteoCurrent({@JsonKey(name: 'temperature_2m') required this.temperature, @JsonKey(name: 'relative_humidity_2m') required this.humidity, @JsonKey(name: 'wind_speed_10m') required this.windSpeed, @JsonKey(name: 'weather_code') required this.weatherCode});
  factory _OpenMeteoCurrent.fromJson(Map<String, dynamic> json) => _$OpenMeteoCurrentFromJson(json);

@override@JsonKey(name: 'temperature_2m') final  double temperature;
@override@JsonKey(name: 'relative_humidity_2m') final  double humidity;
@override@JsonKey(name: 'wind_speed_10m') final  double windSpeed;
@override@JsonKey(name: 'weather_code') final  int weatherCode;

/// Create a copy of OpenMeteoCurrent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenMeteoCurrentCopyWith<_OpenMeteoCurrent> get copyWith => __$OpenMeteoCurrentCopyWithImpl<_OpenMeteoCurrent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenMeteoCurrentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenMeteoCurrent&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,temperature,humidity,windSpeed,weatherCode);
}

@override
String toString() {
    return 'OpenMeteoCurrent(temperature: $temperature, humidity: $humidity, windSpeed: $windSpeed, weatherCode: $weatherCode)';
}


}

/// @nodoc
abstract mixin class _$OpenMeteoCurrentCopyWith<$Res> implements $OpenMeteoCurrentCopyWith<$Res> {
  factory _$OpenMeteoCurrentCopyWith(_OpenMeteoCurrent value, $Res Function(_OpenMeteoCurrent) _then) = __$OpenMeteoCurrentCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'temperature_2m') double temperature,@JsonKey(name: 'relative_humidity_2m') double humidity,@JsonKey(name: 'wind_speed_10m') double windSpeed,@JsonKey(name: 'weather_code') int weatherCode
});




}
/// @nodoc
class __$OpenMeteoCurrentCopyWithImpl<$Res>
    implements _$OpenMeteoCurrentCopyWith<$Res> {
  __$OpenMeteoCurrentCopyWithImpl(this._self, this._then);

  final _OpenMeteoCurrent _self;
  final $Res Function(_OpenMeteoCurrent) _then;

/// Create a copy of OpenMeteoCurrent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperature = null,Object? humidity = null,Object? windSpeed = null,Object? weatherCode = null,}) {
  return _then(_OpenMeteoCurrent(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OpenMeteoDaily {

 List<DateTime> get time;@JsonKey(name: 'weather_code') List<int?> get weatherCode;@JsonKey(name: 'temperature_2m_max') List<double?> get maxTemperature;@JsonKey(name: 'temperature_2m_min') List<double?> get minTemperature;@JsonKey(name: 'precipitation_sum') List<double?> get precipitation;@JsonKey(name: 'precipitation_probability_max') List<double?> get precipitationProbability;@JsonKey(name: 'wind_speed_10m_max') List<double?> get maxWindSpeed;
/// Create a copy of OpenMeteoDaily
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenMeteoDailyCopyWith<OpenMeteoDaily> get copyWith => _$OpenMeteoDailyCopyWithImpl<OpenMeteoDaily>(this as OpenMeteoDaily, _$identity);

  /// Serializes this OpenMeteoDaily to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OpenMeteoDaily;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenMeteoDaily&&const DeepCollectionEquality().equals(other.time, _this.time)&&const DeepCollectionEquality().equals(other.weatherCode, _this.weatherCode)&&const DeepCollectionEquality().equals(other.maxTemperature, _this.maxTemperature)&&const DeepCollectionEquality().equals(other.minTemperature, _this.minTemperature)&&const DeepCollectionEquality().equals(other.precipitation, _this.precipitation)&&const DeepCollectionEquality().equals(other.precipitationProbability, _this.precipitationProbability)&&const DeepCollectionEquality().equals(other.maxWindSpeed, _this.maxWindSpeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OpenMeteoDaily;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.time),const DeepCollectionEquality().hash(_this.weatherCode),const DeepCollectionEquality().hash(_this.maxTemperature),const DeepCollectionEquality().hash(_this.minTemperature),const DeepCollectionEquality().hash(_this.precipitation),const DeepCollectionEquality().hash(_this.precipitationProbability),const DeepCollectionEquality().hash(_this.maxWindSpeed));
}

@override
String toString() {
  final _this = this as OpenMeteoDaily;
  return 'OpenMeteoDaily(time: ${_this.time}, weatherCode: ${_this.weatherCode}, maxTemperature: ${_this.maxTemperature}, minTemperature: ${_this.minTemperature}, precipitation: ${_this.precipitation}, precipitationProbability: ${_this.precipitationProbability}, maxWindSpeed: ${_this.maxWindSpeed})';
}


}

/// @nodoc
abstract mixin class $OpenMeteoDailyCopyWith<$Res>  {
  factory $OpenMeteoDailyCopyWith(OpenMeteoDaily value, $Res Function(OpenMeteoDaily) _then) = _$OpenMeteoDailyCopyWithImpl;
@useResult
$Res call({
 List<DateTime> time,@JsonKey(name: 'weather_code') List<int?> weatherCode,@JsonKey(name: 'temperature_2m_max') List<double?> maxTemperature,@JsonKey(name: 'temperature_2m_min') List<double?> minTemperature,@JsonKey(name: 'precipitation_sum') List<double?> precipitation,@JsonKey(name: 'precipitation_probability_max') List<double?> precipitationProbability,@JsonKey(name: 'wind_speed_10m_max') List<double?> maxWindSpeed
});




}
/// @nodoc
class _$OpenMeteoDailyCopyWithImpl<$Res>
    implements $OpenMeteoDailyCopyWith<$Res> {
  _$OpenMeteoDailyCopyWithImpl(this._self, this._then);

  final OpenMeteoDaily _self;
  final $Res Function(OpenMeteoDaily) _then;

/// Create a copy of OpenMeteoDaily
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? weatherCode = null,Object? maxTemperature = null,Object? minTemperature = null,Object? precipitation = null,Object? precipitationProbability = null,Object? maxWindSpeed = null,}) {
  return _then(OpenMeteoDaily(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as List<DateTime>,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as List<int?>,maxTemperature: null == maxTemperature ? _self.maxTemperature : maxTemperature // ignore: cast_nullable_to_non_nullable
as List<double?>,minTemperature: null == minTemperature ? _self.minTemperature : minTemperature // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitation: null == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationProbability: null == precipitationProbability ? _self.precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as List<double?>,maxWindSpeed: null == maxWindSpeed ? _self.maxWindSpeed : maxWindSpeed // ignore: cast_nullable_to_non_nullable
as List<double?>,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenMeteoDaily].
extension OpenMeteoDailyPatterns on OpenMeteoDaily {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenMeteoDaily value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenMeteoDaily() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenMeteoDaily value)  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoDaily():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenMeteoDaily value)?  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoDaily() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DateTime> time, @JsonKey(name: 'weather_code')  List<int?> weatherCode, @JsonKey(name: 'temperature_2m_max')  List<double?> maxTemperature, @JsonKey(name: 'temperature_2m_min')  List<double?> minTemperature, @JsonKey(name: 'precipitation_sum')  List<double?> precipitation, @JsonKey(name: 'precipitation_probability_max')  List<double?> precipitationProbability, @JsonKey(name: 'wind_speed_10m_max')  List<double?> maxWindSpeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenMeteoDaily() when $default != null:
return $default(_that.time,_that.weatherCode,_that.maxTemperature,_that.minTemperature,_that.precipitation,_that.precipitationProbability,_that.maxWindSpeed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DateTime> time, @JsonKey(name: 'weather_code')  List<int?> weatherCode, @JsonKey(name: 'temperature_2m_max')  List<double?> maxTemperature, @JsonKey(name: 'temperature_2m_min')  List<double?> minTemperature, @JsonKey(name: 'precipitation_sum')  List<double?> precipitation, @JsonKey(name: 'precipitation_probability_max')  List<double?> precipitationProbability, @JsonKey(name: 'wind_speed_10m_max')  List<double?> maxWindSpeed)  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoDaily():
return $default(_that.time,_that.weatherCode,_that.maxTemperature,_that.minTemperature,_that.precipitation,_that.precipitationProbability,_that.maxWindSpeed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DateTime> time, @JsonKey(name: 'weather_code')  List<int?> weatherCode, @JsonKey(name: 'temperature_2m_max')  List<double?> maxTemperature, @JsonKey(name: 'temperature_2m_min')  List<double?> minTemperature, @JsonKey(name: 'precipitation_sum')  List<double?> precipitation, @JsonKey(name: 'precipitation_probability_max')  List<double?> precipitationProbability, @JsonKey(name: 'wind_speed_10m_max')  List<double?> maxWindSpeed)?  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoDaily() when $default != null:
return $default(_that.time,_that.weatherCode,_that.maxTemperature,_that.minTemperature,_that.precipitation,_that.precipitationProbability,_that.maxWindSpeed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenMeteoDaily implements OpenMeteoDaily {
  const _OpenMeteoDaily({required  List<DateTime> time, @JsonKey(name: 'weather_code') required  List<int?> weatherCode, @JsonKey(name: 'temperature_2m_max') required  List<double?> maxTemperature, @JsonKey(name: 'temperature_2m_min') required  List<double?> minTemperature, @JsonKey(name: 'precipitation_sum') required  List<double?> precipitation, @JsonKey(name: 'precipitation_probability_max') required  List<double?> precipitationProbability, @JsonKey(name: 'wind_speed_10m_max') required  List<double?> maxWindSpeed}): _time = time,_weatherCode = weatherCode,_maxTemperature = maxTemperature,_minTemperature = minTemperature,_precipitation = precipitation,_precipitationProbability = precipitationProbability,_maxWindSpeed = maxWindSpeed;
  factory _OpenMeteoDaily.fromJson(Map<String, dynamic> json) => _$OpenMeteoDailyFromJson(json);

 final  List<DateTime> _time;
@override List<DateTime> get time {
  if (_time is EqualUnmodifiableListView) return _time;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_time);
}

 final  List<int?> _weatherCode;
@override@JsonKey(name: 'weather_code') List<int?> get weatherCode {
  if (_weatherCode is EqualUnmodifiableListView) return _weatherCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weatherCode);
}

 final  List<double?> _maxTemperature;
@override@JsonKey(name: 'temperature_2m_max') List<double?> get maxTemperature {
  if (_maxTemperature is EqualUnmodifiableListView) return _maxTemperature;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_maxTemperature);
}

 final  List<double?> _minTemperature;
@override@JsonKey(name: 'temperature_2m_min') List<double?> get minTemperature {
  if (_minTemperature is EqualUnmodifiableListView) return _minTemperature;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_minTemperature);
}

 final  List<double?> _precipitation;
@override@JsonKey(name: 'precipitation_sum') List<double?> get precipitation {
  if (_precipitation is EqualUnmodifiableListView) return _precipitation;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_precipitation);
}

 final  List<double?> _precipitationProbability;
@override@JsonKey(name: 'precipitation_probability_max') List<double?> get precipitationProbability {
  if (_precipitationProbability is EqualUnmodifiableListView) return _precipitationProbability;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_precipitationProbability);
}

 final  List<double?> _maxWindSpeed;
@override@JsonKey(name: 'wind_speed_10m_max') List<double?> get maxWindSpeed {
  if (_maxWindSpeed is EqualUnmodifiableListView) return _maxWindSpeed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_maxWindSpeed);
}


/// Create a copy of OpenMeteoDaily
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenMeteoDailyCopyWith<_OpenMeteoDaily> get copyWith => __$OpenMeteoDailyCopyWithImpl<_OpenMeteoDaily>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenMeteoDailyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenMeteoDaily&&const DeepCollectionEquality().equals(other.time, _time)&&const DeepCollectionEquality().equals(other.weatherCode, _weatherCode)&&const DeepCollectionEquality().equals(other.maxTemperature, _maxTemperature)&&const DeepCollectionEquality().equals(other.minTemperature, _minTemperature)&&const DeepCollectionEquality().equals(other.precipitation, _precipitation)&&const DeepCollectionEquality().equals(other.precipitationProbability, _precipitationProbability)&&const DeepCollectionEquality().equals(other.maxWindSpeed, _maxWindSpeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_time),const DeepCollectionEquality().hash(_weatherCode),const DeepCollectionEquality().hash(_maxTemperature),const DeepCollectionEquality().hash(_minTemperature),const DeepCollectionEquality().hash(_precipitation),const DeepCollectionEquality().hash(_precipitationProbability),const DeepCollectionEquality().hash(_maxWindSpeed));
}

@override
String toString() {
    return 'OpenMeteoDaily(time: $time, weatherCode: $weatherCode, maxTemperature: $maxTemperature, minTemperature: $minTemperature, precipitation: $precipitation, precipitationProbability: $precipitationProbability, maxWindSpeed: $maxWindSpeed)';
}


}

/// @nodoc
abstract mixin class _$OpenMeteoDailyCopyWith<$Res> implements $OpenMeteoDailyCopyWith<$Res> {
  factory _$OpenMeteoDailyCopyWith(_OpenMeteoDaily value, $Res Function(_OpenMeteoDaily) _then) = __$OpenMeteoDailyCopyWithImpl;
@override @useResult
$Res call({
 List<DateTime> time,@JsonKey(name: 'weather_code') List<int?> weatherCode,@JsonKey(name: 'temperature_2m_max') List<double?> maxTemperature,@JsonKey(name: 'temperature_2m_min') List<double?> minTemperature,@JsonKey(name: 'precipitation_sum') List<double?> precipitation,@JsonKey(name: 'precipitation_probability_max') List<double?> precipitationProbability,@JsonKey(name: 'wind_speed_10m_max') List<double?> maxWindSpeed
});




}
/// @nodoc
class __$OpenMeteoDailyCopyWithImpl<$Res>
    implements _$OpenMeteoDailyCopyWith<$Res> {
  __$OpenMeteoDailyCopyWithImpl(this._self, this._then);

  final _OpenMeteoDaily _self;
  final $Res Function(_OpenMeteoDaily) _then;

/// Create a copy of OpenMeteoDaily
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? weatherCode = null,Object? maxTemperature = null,Object? minTemperature = null,Object? precipitation = null,Object? precipitationProbability = null,Object? maxWindSpeed = null,}) {
  return _then(_OpenMeteoDaily(
time: null == time ? _self._time : time // ignore: cast_nullable_to_non_nullable
as List<DateTime>,weatherCode: null == weatherCode ? _self._weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as List<int?>,maxTemperature: null == maxTemperature ? _self._maxTemperature : maxTemperature // ignore: cast_nullable_to_non_nullable
as List<double?>,minTemperature: null == minTemperature ? _self._minTemperature : minTemperature // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitation: null == precipitation ? _self._precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationProbability: null == precipitationProbability ? _self._precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as List<double?>,maxWindSpeed: null == maxWindSpeed ? _self._maxWindSpeed : maxWindSpeed // ignore: cast_nullable_to_non_nullable
as List<double?>,
  ));
}


}

// dart format on
