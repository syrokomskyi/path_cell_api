//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:path_cell_api/src/model/get_layers200_response_inner_layer.dart';
import 'package:path_cell_api/src/model/get_layers200_response_inner_legend_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_layers200_response_inner.g.dart';

@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GetLayers200ResponseInner {
  /// Returns a new [GetLayers200ResponseInner] instance.
  GetLayers200ResponseInner({
    required this.layer,
    required this.legend,
  });

  @JsonKey(name: r'layer', required: true, includeIfNull: false)
  final GetLayers200ResponseInnerLayer layer;

  @JsonKey(name: r'legend', required: true, includeIfNull: false)
  final List<GetLayers200ResponseInnerLegendInner> legend;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetLayers200ResponseInner &&
          other.layer == layer &&
          other.legend == legend;

  @override
  int get hashCode => layer.hashCode + legend.hashCode;

  factory GetLayers200ResponseInner.fromJson(Map<String, dynamic> json) =>
      _$GetLayers200ResponseInnerFromJson(json);

  Map<String, dynamic> toJson() => _$GetLayers200ResponseInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
