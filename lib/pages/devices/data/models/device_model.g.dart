// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceModelImpl _$$DeviceModelImplFromJson(Map<String, dynamic> json) =>
    _$DeviceModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      ipAddress: json['ip_address'] as String,
      type: json['type'] as String,
      totalStorage: (json['total_storage'] as num).toInt(),
      usedStorage: (json['used_storage'] as num).toInt(),
      availableStorage: (json['available_storage'] as num).toInt(),
      status: json['status'] as String,
      lastHeartbeat: DateTime.parse(json['last_heartbeat'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$DeviceModelImplToJson(_$DeviceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'ip_address': instance.ipAddress,
      'type': instance.type,
      'total_storage': instance.totalStorage,
      'used_storage': instance.usedStorage,
      'available_storage': instance.availableStorage,
      'status': instance.status,
      'last_heartbeat': instance.lastHeartbeat.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_$RegisterDeviceRequestImpl _$$RegisterDeviceRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$RegisterDeviceRequestImpl(
      name: json['name'] as String,
      ipAddress: json['ip_address'] as String,
      type: json['type'] as String,
      totalStorage: (json['total_storage'] as num).toInt(),
    );

Map<String, dynamic> _$$RegisterDeviceRequestImplToJson(
        _$RegisterDeviceRequestImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'ip_address': instance.ipAddress,
      'type': instance.type,
      'total_storage': instance.totalStorage,
    };

_$HeartbeatRequestImpl _$$HeartbeatRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$HeartbeatRequestImpl(
      deviceId: json['device_id'] as String,
      availableStorage: (json['available_storage'] as num).toInt(),
      usedStorage: (json['used_storage'] as num).toInt(),
    );

Map<String, dynamic> _$$HeartbeatRequestImplToJson(
        _$HeartbeatRequestImpl instance) =>
    <String, dynamic>{
      'device_id': instance.deviceId,
      'available_storage': instance.availableStorage,
      'used_storage': instance.usedStorage,
    };

_$DeviceListResponseImpl _$$DeviceListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DeviceListResponseImpl(
      devices: (json['devices'] as List<dynamic>)
          .map((e) => DeviceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DeviceListResponseImplToJson(
        _$DeviceListResponseImpl instance) =>
    <String, dynamic>{
      'devices': instance.devices,
    };
