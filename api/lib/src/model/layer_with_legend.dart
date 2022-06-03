//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:path_cell_api/src/model/layer.dart';
import 'package:path_cell_api/src/model/point_content.dart';
import 'package:json_annotation/json_annotation.dart';

part 'layer_with_legend.g.dart';

@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LayerWithLegend {
  /// Returns a new [LayerWithLegend] instance.
  LayerWithLegend({
    required this.layer,
    required this.legend,
  });

  @JsonKey(name: r'layer', required: true, includeIfNull: false)
  final Layer layer;

  @JsonKey(name: r'legend', required: true, includeIfNull: false)
  final List<PointContent> legend;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LayerWithLegend &&
          other.layer == layer &&
          other.legend == legend;

  @override
  int get hashCode => layer.hashCode + legend.hashCode;

  factory LayerWithLegend.fromJson(Map<String, dynamic> json) =>
      _$LayerWithLegendFromJson(json);

  Map<String, dynamic> toJson() => _$LayerWithLegendToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
