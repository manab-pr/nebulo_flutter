// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeviceModel _$DeviceModelFromJson(Map<String, dynamic> json) {
  return _DeviceModel.fromJson(json);
}

/// @nodoc
mixin _$DeviceModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'ip_address')
  String get ipAddress => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_storage')
  int get totalStorage => throw _privateConstructorUsedError;
  @JsonKey(name: 'used_storage')
  int get usedStorage => throw _privateConstructorUsedError;
  @JsonKey(name: 'available_storage')
  int get availableStorage => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_heartbeat')
  DateTime get lastHeartbeat => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this DeviceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceModelCopyWith<DeviceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceModelCopyWith<$Res> {
  factory $DeviceModelCopyWith(
          DeviceModel value, $Res Function(DeviceModel) then) =
      _$DeviceModelCopyWithImpl<$Res, DeviceModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      String name,
      @JsonKey(name: 'ip_address') String ipAddress,
      String type,
      @JsonKey(name: 'total_storage') int totalStorage,
      @JsonKey(name: 'used_storage') int usedStorage,
      @JsonKey(name: 'available_storage') int availableStorage,
      String status,
      @JsonKey(name: 'last_heartbeat') DateTime lastHeartbeat,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$DeviceModelCopyWithImpl<$Res, $Val extends DeviceModel>
    implements $DeviceModelCopyWith<$Res> {
  _$DeviceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? ipAddress = null,
    Object? type = null,
    Object? totalStorage = null,
    Object? usedStorage = null,
    Object? availableStorage = null,
    Object? status = null,
    Object? lastHeartbeat = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      ipAddress: null == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      totalStorage: null == totalStorage
          ? _value.totalStorage
          : totalStorage // ignore: cast_nullable_to_non_nullable
              as int,
      usedStorage: null == usedStorage
          ? _value.usedStorage
          : usedStorage // ignore: cast_nullable_to_non_nullable
              as int,
      availableStorage: null == availableStorage
          ? _value.availableStorage
          : availableStorage // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastHeartbeat: null == lastHeartbeat
          ? _value.lastHeartbeat
          : lastHeartbeat // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceModelImplCopyWith<$Res>
    implements $DeviceModelCopyWith<$Res> {
  factory _$$DeviceModelImplCopyWith(
          _$DeviceModelImpl value, $Res Function(_$DeviceModelImpl) then) =
      __$$DeviceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      String name,
      @JsonKey(name: 'ip_address') String ipAddress,
      String type,
      @JsonKey(name: 'total_storage') int totalStorage,
      @JsonKey(name: 'used_storage') int usedStorage,
      @JsonKey(name: 'available_storage') int availableStorage,
      String status,
      @JsonKey(name: 'last_heartbeat') DateTime lastHeartbeat,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$DeviceModelImplCopyWithImpl<$Res>
    extends _$DeviceModelCopyWithImpl<$Res, _$DeviceModelImpl>
    implements _$$DeviceModelImplCopyWith<$Res> {
  __$$DeviceModelImplCopyWithImpl(
      _$DeviceModelImpl _value, $Res Function(_$DeviceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? ipAddress = null,
    Object? type = null,
    Object? totalStorage = null,
    Object? usedStorage = null,
    Object? availableStorage = null,
    Object? status = null,
    Object? lastHeartbeat = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$DeviceModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      ipAddress: null == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      totalStorage: null == totalStorage
          ? _value.totalStorage
          : totalStorage // ignore: cast_nullable_to_non_nullable
              as int,
      usedStorage: null == usedStorage
          ? _value.usedStorage
          : usedStorage // ignore: cast_nullable_to_non_nullable
              as int,
      availableStorage: null == availableStorage
          ? _value.availableStorage
          : availableStorage // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastHeartbeat: null == lastHeartbeat
          ? _value.lastHeartbeat
          : lastHeartbeat // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceModelImpl implements _DeviceModel {
  const _$DeviceModelImpl(
      {required this.id,
      @JsonKey(name: 'user_id') required this.userId,
      required this.name,
      @JsonKey(name: 'ip_address') required this.ipAddress,
      required this.type,
      @JsonKey(name: 'total_storage') required this.totalStorage,
      @JsonKey(name: 'used_storage') required this.usedStorage,
      @JsonKey(name: 'available_storage') required this.availableStorage,
      required this.status,
      @JsonKey(name: 'last_heartbeat') required this.lastHeartbeat,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$DeviceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  final String name;
  @override
  @JsonKey(name: 'ip_address')
  final String ipAddress;
  @override
  final String type;
  @override
  @JsonKey(name: 'total_storage')
  final int totalStorage;
  @override
  @JsonKey(name: 'used_storage')
  final int usedStorage;
  @override
  @JsonKey(name: 'available_storage')
  final int availableStorage;
  @override
  final String status;
  @override
  @JsonKey(name: 'last_heartbeat')
  final DateTime lastHeartbeat;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'DeviceModel(id: $id, userId: $userId, name: $name, ipAddress: $ipAddress, type: $type, totalStorage: $totalStorage, usedStorage: $usedStorage, availableStorage: $availableStorage, status: $status, lastHeartbeat: $lastHeartbeat, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.totalStorage, totalStorage) ||
                other.totalStorage == totalStorage) &&
            (identical(other.usedStorage, usedStorage) ||
                other.usedStorage == usedStorage) &&
            (identical(other.availableStorage, availableStorage) ||
                other.availableStorage == availableStorage) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastHeartbeat, lastHeartbeat) ||
                other.lastHeartbeat == lastHeartbeat) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      name,
      ipAddress,
      type,
      totalStorage,
      usedStorage,
      availableStorage,
      status,
      lastHeartbeat,
      createdAt,
      updatedAt);

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceModelImplCopyWith<_$DeviceModelImpl> get copyWith =>
      __$$DeviceModelImplCopyWithImpl<_$DeviceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceModelImplToJson(
      this,
    );
  }
}

abstract class _DeviceModel implements DeviceModel {
  const factory _DeviceModel(
      {required final String id,
      @JsonKey(name: 'user_id') required final String userId,
      required final String name,
      @JsonKey(name: 'ip_address') required final String ipAddress,
      required final String type,
      @JsonKey(name: 'total_storage') required final int totalStorage,
      @JsonKey(name: 'used_storage') required final int usedStorage,
      @JsonKey(name: 'available_storage') required final int availableStorage,
      required final String status,
      @JsonKey(name: 'last_heartbeat') required final DateTime lastHeartbeat,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at')
      required final DateTime updatedAt}) = _$DeviceModelImpl;

  factory _DeviceModel.fromJson(Map<String, dynamic> json) =
      _$DeviceModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  String get name;
  @override
  @JsonKey(name: 'ip_address')
  String get ipAddress;
  @override
  String get type;
  @override
  @JsonKey(name: 'total_storage')
  int get totalStorage;
  @override
  @JsonKey(name: 'used_storage')
  int get usedStorage;
  @override
  @JsonKey(name: 'available_storage')
  int get availableStorage;
  @override
  String get status;
  @override
  @JsonKey(name: 'last_heartbeat')
  DateTime get lastHeartbeat;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceModelImplCopyWith<_$DeviceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RegisterDeviceRequest _$RegisterDeviceRequestFromJson(
    Map<String, dynamic> json) {
  return _RegisterDeviceRequest.fromJson(json);
}

/// @nodoc
mixin _$RegisterDeviceRequest {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'ip_address')
  String get ipAddress => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_storage')
  int get totalStorage => throw _privateConstructorUsedError;

  /// Serializes this RegisterDeviceRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RegisterDeviceRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RegisterDeviceRequestCopyWith<RegisterDeviceRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegisterDeviceRequestCopyWith<$Res> {
  factory $RegisterDeviceRequestCopyWith(RegisterDeviceRequest value,
          $Res Function(RegisterDeviceRequest) then) =
      _$RegisterDeviceRequestCopyWithImpl<$Res, RegisterDeviceRequest>;
  @useResult
  $Res call(
      {String name,
      @JsonKey(name: 'ip_address') String ipAddress,
      String type,
      @JsonKey(name: 'total_storage') int totalStorage});
}

/// @nodoc
class _$RegisterDeviceRequestCopyWithImpl<$Res,
        $Val extends RegisterDeviceRequest>
    implements $RegisterDeviceRequestCopyWith<$Res> {
  _$RegisterDeviceRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RegisterDeviceRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? ipAddress = null,
    Object? type = null,
    Object? totalStorage = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      ipAddress: null == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      totalStorage: null == totalStorage
          ? _value.totalStorage
          : totalStorage // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RegisterDeviceRequestImplCopyWith<$Res>
    implements $RegisterDeviceRequestCopyWith<$Res> {
  factory _$$RegisterDeviceRequestImplCopyWith(
          _$RegisterDeviceRequestImpl value,
          $Res Function(_$RegisterDeviceRequestImpl) then) =
      __$$RegisterDeviceRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      @JsonKey(name: 'ip_address') String ipAddress,
      String type,
      @JsonKey(name: 'total_storage') int totalStorage});
}

/// @nodoc
class __$$RegisterDeviceRequestImplCopyWithImpl<$Res>
    extends _$RegisterDeviceRequestCopyWithImpl<$Res,
        _$RegisterDeviceRequestImpl>
    implements _$$RegisterDeviceRequestImplCopyWith<$Res> {
  __$$RegisterDeviceRequestImplCopyWithImpl(_$RegisterDeviceRequestImpl _value,
      $Res Function(_$RegisterDeviceRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of RegisterDeviceRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? ipAddress = null,
    Object? type = null,
    Object? totalStorage = null,
  }) {
    return _then(_$RegisterDeviceRequestImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      ipAddress: null == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      totalStorage: null == totalStorage
          ? _value.totalStorage
          : totalStorage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RegisterDeviceRequestImpl implements _RegisterDeviceRequest {
  const _$RegisterDeviceRequestImpl(
      {required this.name,
      @JsonKey(name: 'ip_address') required this.ipAddress,
      required this.type,
      @JsonKey(name: 'total_storage') required this.totalStorage});

  factory _$RegisterDeviceRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$RegisterDeviceRequestImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'ip_address')
  final String ipAddress;
  @override
  final String type;
  @override
  @JsonKey(name: 'total_storage')
  final int totalStorage;

  @override
  String toString() {
    return 'RegisterDeviceRequest(name: $name, ipAddress: $ipAddress, type: $type, totalStorage: $totalStorage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterDeviceRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.totalStorage, totalStorage) ||
                other.totalStorage == totalStorage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, ipAddress, type, totalStorage);

  /// Create a copy of RegisterDeviceRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisterDeviceRequestImplCopyWith<_$RegisterDeviceRequestImpl>
      get copyWith => __$$RegisterDeviceRequestImplCopyWithImpl<
          _$RegisterDeviceRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RegisterDeviceRequestImplToJson(
      this,
    );
  }
}

abstract class _RegisterDeviceRequest implements RegisterDeviceRequest {
  const factory _RegisterDeviceRequest(
          {required final String name,
          @JsonKey(name: 'ip_address') required final String ipAddress,
          required final String type,
          @JsonKey(name: 'total_storage') required final int totalStorage}) =
      _$RegisterDeviceRequestImpl;

  factory _RegisterDeviceRequest.fromJson(Map<String, dynamic> json) =
      _$RegisterDeviceRequestImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'ip_address')
  String get ipAddress;
  @override
  String get type;
  @override
  @JsonKey(name: 'total_storage')
  int get totalStorage;

  /// Create a copy of RegisterDeviceRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RegisterDeviceRequestImplCopyWith<_$RegisterDeviceRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HeartbeatRequest _$HeartbeatRequestFromJson(Map<String, dynamic> json) {
  return _HeartbeatRequest.fromJson(json);
}

/// @nodoc
mixin _$HeartbeatRequest {
  @JsonKey(name: 'device_id')
  String get deviceId => throw _privateConstructorUsedError;
  @JsonKey(name: 'available_storage')
  int get availableStorage => throw _privateConstructorUsedError;
  @JsonKey(name: 'used_storage')
  int get usedStorage => throw _privateConstructorUsedError;

  /// Serializes this HeartbeatRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HeartbeatRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HeartbeatRequestCopyWith<HeartbeatRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HeartbeatRequestCopyWith<$Res> {
  factory $HeartbeatRequestCopyWith(
          HeartbeatRequest value, $Res Function(HeartbeatRequest) then) =
      _$HeartbeatRequestCopyWithImpl<$Res, HeartbeatRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'device_id') String deviceId,
      @JsonKey(name: 'available_storage') int availableStorage,
      @JsonKey(name: 'used_storage') int usedStorage});
}

/// @nodoc
class _$HeartbeatRequestCopyWithImpl<$Res, $Val extends HeartbeatRequest>
    implements $HeartbeatRequestCopyWith<$Res> {
  _$HeartbeatRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HeartbeatRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? availableStorage = null,
    Object? usedStorage = null,
  }) {
    return _then(_value.copyWith(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      availableStorage: null == availableStorage
          ? _value.availableStorage
          : availableStorage // ignore: cast_nullable_to_non_nullable
              as int,
      usedStorage: null == usedStorage
          ? _value.usedStorage
          : usedStorage // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HeartbeatRequestImplCopyWith<$Res>
    implements $HeartbeatRequestCopyWith<$Res> {
  factory _$$HeartbeatRequestImplCopyWith(_$HeartbeatRequestImpl value,
          $Res Function(_$HeartbeatRequestImpl) then) =
      __$$HeartbeatRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'device_id') String deviceId,
      @JsonKey(name: 'available_storage') int availableStorage,
      @JsonKey(name: 'used_storage') int usedStorage});
}

/// @nodoc
class __$$HeartbeatRequestImplCopyWithImpl<$Res>
    extends _$HeartbeatRequestCopyWithImpl<$Res, _$HeartbeatRequestImpl>
    implements _$$HeartbeatRequestImplCopyWith<$Res> {
  __$$HeartbeatRequestImplCopyWithImpl(_$HeartbeatRequestImpl _value,
      $Res Function(_$HeartbeatRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of HeartbeatRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? availableStorage = null,
    Object? usedStorage = null,
  }) {
    return _then(_$HeartbeatRequestImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      availableStorage: null == availableStorage
          ? _value.availableStorage
          : availableStorage // ignore: cast_nullable_to_non_nullable
              as int,
      usedStorage: null == usedStorage
          ? _value.usedStorage
          : usedStorage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HeartbeatRequestImpl implements _HeartbeatRequest {
  const _$HeartbeatRequestImpl(
      {@JsonKey(name: 'device_id') required this.deviceId,
      @JsonKey(name: 'available_storage') required this.availableStorage,
      @JsonKey(name: 'used_storage') required this.usedStorage});

  factory _$HeartbeatRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$HeartbeatRequestImplFromJson(json);

  @override
  @JsonKey(name: 'device_id')
  final String deviceId;
  @override
  @JsonKey(name: 'available_storage')
  final int availableStorage;
  @override
  @JsonKey(name: 'used_storage')
  final int usedStorage;

  @override
  String toString() {
    return 'HeartbeatRequest(deviceId: $deviceId, availableStorage: $availableStorage, usedStorage: $usedStorage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HeartbeatRequestImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.availableStorage, availableStorage) ||
                other.availableStorage == availableStorage) &&
            (identical(other.usedStorage, usedStorage) ||
                other.usedStorage == usedStorage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, deviceId, availableStorage, usedStorage);

  /// Create a copy of HeartbeatRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HeartbeatRequestImplCopyWith<_$HeartbeatRequestImpl> get copyWith =>
      __$$HeartbeatRequestImplCopyWithImpl<_$HeartbeatRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HeartbeatRequestImplToJson(
      this,
    );
  }
}

abstract class _HeartbeatRequest implements HeartbeatRequest {
  const factory _HeartbeatRequest(
      {@JsonKey(name: 'device_id') required final String deviceId,
      @JsonKey(name: 'available_storage') required final int availableStorage,
      @JsonKey(name: 'used_storage')
      required final int usedStorage}) = _$HeartbeatRequestImpl;

  factory _HeartbeatRequest.fromJson(Map<String, dynamic> json) =
      _$HeartbeatRequestImpl.fromJson;

  @override
  @JsonKey(name: 'device_id')
  String get deviceId;
  @override
  @JsonKey(name: 'available_storage')
  int get availableStorage;
  @override
  @JsonKey(name: 'used_storage')
  int get usedStorage;

  /// Create a copy of HeartbeatRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HeartbeatRequestImplCopyWith<_$HeartbeatRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeviceListResponse _$DeviceListResponseFromJson(Map<String, dynamic> json) {
  return _DeviceListResponse.fromJson(json);
}

/// @nodoc
mixin _$DeviceListResponse {
  List<DeviceModel> get devices => throw _privateConstructorUsedError;

  /// Serializes this DeviceListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceListResponseCopyWith<DeviceListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceListResponseCopyWith<$Res> {
  factory $DeviceListResponseCopyWith(
          DeviceListResponse value, $Res Function(DeviceListResponse) then) =
      _$DeviceListResponseCopyWithImpl<$Res, DeviceListResponse>;
  @useResult
  $Res call({List<DeviceModel> devices});
}

/// @nodoc
class _$DeviceListResponseCopyWithImpl<$Res, $Val extends DeviceListResponse>
    implements $DeviceListResponseCopyWith<$Res> {
  _$DeviceListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? devices = null,
  }) {
    return _then(_value.copyWith(
      devices: null == devices
          ? _value.devices
          : devices // ignore: cast_nullable_to_non_nullable
              as List<DeviceModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceListResponseImplCopyWith<$Res>
    implements $DeviceListResponseCopyWith<$Res> {
  factory _$$DeviceListResponseImplCopyWith(_$DeviceListResponseImpl value,
          $Res Function(_$DeviceListResponseImpl) then) =
      __$$DeviceListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<DeviceModel> devices});
}

/// @nodoc
class __$$DeviceListResponseImplCopyWithImpl<$Res>
    extends _$DeviceListResponseCopyWithImpl<$Res, _$DeviceListResponseImpl>
    implements _$$DeviceListResponseImplCopyWith<$Res> {
  __$$DeviceListResponseImplCopyWithImpl(_$DeviceListResponseImpl _value,
      $Res Function(_$DeviceListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeviceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? devices = null,
  }) {
    return _then(_$DeviceListResponseImpl(
      devices: null == devices
          ? _value._devices
          : devices // ignore: cast_nullable_to_non_nullable
              as List<DeviceModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceListResponseImpl implements _DeviceListResponse {
  const _$DeviceListResponseImpl({required final List<DeviceModel> devices})
      : _devices = devices;

  factory _$DeviceListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceListResponseImplFromJson(json);

  final List<DeviceModel> _devices;
  @override
  List<DeviceModel> get devices {
    if (_devices is EqualUnmodifiableListView) return _devices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_devices);
  }

  @override
  String toString() {
    return 'DeviceListResponse(devices: $devices)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceListResponseImpl &&
            const DeepCollectionEquality().equals(other._devices, _devices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_devices));

  /// Create a copy of DeviceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceListResponseImplCopyWith<_$DeviceListResponseImpl> get copyWith =>
      __$$DeviceListResponseImplCopyWithImpl<_$DeviceListResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceListResponseImplToJson(
      this,
    );
  }
}

abstract class _DeviceListResponse implements DeviceListResponse {
  const factory _DeviceListResponse(
      {required final List<DeviceModel> devices}) = _$DeviceListResponseImpl;

  factory _DeviceListResponse.fromJson(Map<String, dynamic> json) =
      _$DeviceListResponseImpl.fromJson;

  @override
  List<DeviceModel> get devices;

  /// Create a copy of DeviceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceListResponseImplCopyWith<_$DeviceListResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
