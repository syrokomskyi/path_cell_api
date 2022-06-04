//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:json_annotation/json_annotation.dart';

part 'get_layers200_response_inner_layer.g.dart';

@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GetLayers200ResponseInnerLayer {
  /// Returns a new [GetLayers200ResponseInnerLayer] instance.
  GetLayers200ResponseInnerLayer({
    required this.width,
    required this.height,
    required this.typeLayer,
    required this.area,
  });

  // minimum: 1
  @JsonKey(name: r'width', required: true, includeIfNull: false)
  final int width;

  // minimum: 1
  @JsonKey(name: r'height', required: true, includeIfNull: false)
  final int height;

  @JsonKey(name: r'typeLayer', required: true, includeIfNull: false)
  final GetLayers200ResponseInnerLayerTypeLayerEnum typeLayer;

  @JsonKey(name: r'area', required: true, includeIfNull: false)
  final List<int> area;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetLayers200ResponseInnerLayer &&
          other.width == width &&
          other.height == height &&
          other.typeLayer == typeLayer &&
          other.area == area;

  @override
  int get hashCode =>
      width.hashCode + height.hashCode + typeLayer.hashCode + area.hashCode;

  factory GetLayers200ResponseInnerLayer.fromJson(Map<String, dynamic> json) =>
      _$GetLayers200ResponseInnerLayerFromJson(json);

  Map<String, dynamic> toJson() => _$GetLayers200ResponseInnerLayerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum GetLayers200ResponseInnerLayerTypeLayerEnum {
  @JsonValue(r'place')
  place,
  @JsonValue(r'ceil')
  ceil,
  @JsonValue(r'player')
  player,
  @JsonValue(r'beast')
  beast,
  @JsonValue(r'plant')
  plant,
  @JsonValue(r'center')
  center,
  @JsonValue(r'floor')
  floor,
  @JsonValue(r'temperature')
  temperature,
}
