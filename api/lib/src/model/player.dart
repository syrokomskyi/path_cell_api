//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'player.g.dart';

/// Player
///
/// Properties:
/// * [id]
/// * [nick]
abstract class Player implements Built<Player, PlayerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'nick')
  String get nick;

  Player._();

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PlayerBuilder b) => b;

  factory Player([void updates(PlayerBuilder b)]) = _$Player;

  @BuiltValueSerializer(custom: true)
  static Serializer<Player> get serializer => _$PlayerSerializer();
}

class _$PlayerSerializer implements StructuredSerializer<Player> {
  @override
  final Iterable<Type> types = const [Player, _$Player];

  @override
  final String wireName = r'Player';

  @override
  Iterable<Object?> serialize(Serializers serializers, Player object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    if (object.id != null) {
      result
        ..add(r'id')
        ..add(serializers.serialize(object.id,
            specifiedType: const FullType(String)));
    }
    result
      ..add(r'nick')
      ..add(serializers.serialize(object.nick,
          specifiedType: const FullType(String)));
    return result;
  }

  @override
  Player deserialize(Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = PlayerBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current as String;
      iterator.moveNext();
      final Object? value = iterator.current;

      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String;
          result.id = valueDes;
          break;
        case r'nick':
          final valueDes = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String;
          result.nick = valueDes;
          break;
      }
    }
    return result.build();
  }
}
