//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:json_annotation/json_annotation.dart';

part 'player.g.dart';

@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Player {
  /// Returns a new [Player] instance.
  Player({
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
      other is Player && other.id == id && other.nick == nick;

  @override
  int get hashCode => id.hashCode + nick.hashCode;

  factory Player.fromJson(Map<String, dynamic> json) => _$PlayerFromJson(json);

  Map<String, dynamic> toJson() => _$PlayerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
