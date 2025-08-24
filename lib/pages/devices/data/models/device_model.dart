import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_model.freezed.dart';
part 'device_model.g.dart';

@freezed
class DeviceModel with _$DeviceModel {
  const factory DeviceModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String name,
    @JsonKey(name: 'ip_address') required String ipAddress,
    required String type,
    @JsonKey(name: 'total_storage') required int totalStorage,
    @JsonKey(name: 'used_storage') required int usedStorage,
    @JsonKey(name: 'available_storage') required int availableStorage,
    required String status,
    @JsonKey(name: 'last_heartbeat') required DateTime lastHeartbeat,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _DeviceModel;

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);
}

@freezed
class RegisterDeviceRequest with _$RegisterDeviceRequest {
  const factory RegisterDeviceRequest({
    required String name,
    @JsonKey(name: 'ip_address') required String ipAddress,
    required String type,
    @JsonKey(name: 'total_storage') required int totalStorage,
  }) = _RegisterDeviceRequest;

  factory RegisterDeviceRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterDeviceRequestFromJson(json);
}

@freezed
class HeartbeatRequest with _$HeartbeatRequest {
  const factory HeartbeatRequest({
    @JsonKey(name: 'device_id') required String deviceId,
    @JsonKey(name: 'available_storage') required int availableStorage,
    @JsonKey(name: 'used_storage') required int usedStorage,
  }) = _HeartbeatRequest;

  factory HeartbeatRequest.fromJson(Map<String, dynamic> json) =>
      _$HeartbeatRequestFromJson(json);
}

@freezed
class DeviceListResponse with _$DeviceListResponse {
  const factory DeviceListResponse({
    required List<DeviceModel> devices,
  }) = _DeviceListResponse;

  factory DeviceListResponse.fromJson(Map<String, dynamic> json) =>
      _$DeviceListResponseFromJson(json);
}