//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:path_cell_api/src/model/type_layer.dart';
import 'package:json_annotation/json_annotation.dart';

part 'layer.g.dart';

@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Layer {
  /// Returns a new [Layer] instance.
  Layer({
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
  final TypeLayer typeLayer;

  @JsonKey(name: r'area', required: true, includeIfNull: false)
  final List<int> area;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Layer &&
          other.width == width &&
          other.height == height &&
          other.typeLayer == typeLayer &&
          other.area == area;

  @override
  int get hashCode =>
      width.hashCode + height.hashCode + typeLayer.hashCode + area.hashCode;

  factory Layer.fromJson(Map<String, dynamic> json) => _$LayerFromJson(json);

  Map<String, dynamic> toJson() => _$LayerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
