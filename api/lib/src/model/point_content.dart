//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:json_annotation/json_annotation.dart';

part 'point_content.g.dart';

@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PointContent {
  /// Returns a new [PointContent] instance.
  PointContent({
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
      other is PointContent && other.color == color && other.nick == nick;

  @override
  int get hashCode => color.hashCode + nick.hashCode;

  factory PointContent.fromJson(Map<String, dynamic> json) =>
      _$PointContentFromJson(json);

  Map<String, dynamic> toJson() => _$PointContentToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
