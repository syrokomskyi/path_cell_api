//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:json_annotation/json_annotation.dart';

part 'get_layers200_response_inner_legend_inner.g.dart';

@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GetLayers200ResponseInnerLegendInner {
  /// Returns a new [GetLayers200ResponseInnerLegendInner] instance.
  GetLayers200ResponseInnerLegendInner({
    required this.color,
    required this.nick,
  });

  @JsonKey(name: r'color', required: true, includeIfNull: false)
  final int color;

  @JsonKey(name: r'nick', required: true, includeIfNull: false)
  final String nick;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetLayers200ResponseInnerLegendInner &&
          other.color == color &&
          other.nick == nick;

  @override
  int get hashCode => color.hashCode + nick.hashCode;

  factory GetLayers200ResponseInnerLegendInner.fromJson(
          Map<String, dynamic> json) =>
      _$GetLayers200ResponseInnerLegendInnerFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetLayers200ResponseInnerLegendInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
