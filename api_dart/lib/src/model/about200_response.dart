//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:json_annotation/json_annotation.dart';

part 'about200_response.g.dart';

@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class About200Response {
  /// Returns a new [About200Response] instance.
  About200Response({
    this.id,
    required this.nick,
  });

  @JsonKey(name: r'id', required: false, includeIfNull: false)
  final String? id;

  @JsonKey(name: r'nick', required: true, includeIfNull: false)
  final String nick;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is About200Response && other.id == id && other.nick == nick;

  @override
  int get hashCode => id.hashCode + nick.hashCode;

  factory About200Response.fromJson(Map<String, dynamic> json) =>
      _$About200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$About200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
