//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'point_content.g.dart';

/// PointContent
///
/// Properties:
/// * [color]
/// * [nick]
abstract class PointContent
    implements Built<PointContent, PointContentBuilder> {
  @BuiltValueField(wireName: r'color')
  int get color;

  @BuiltValueField(wireName: r'nick')
  String get nick;

  PointContent._();

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PointContentBuilder b) => b;

  factory PointContent([void updates(PointContentBuilder b)]) = _$PointContent;

  @BuiltValueSerializer(custom: true)
  static Serializer<PointContent> get serializer => _$PointContentSerializer();
}

class _$PointContentSerializer implements StructuredSerializer<PointContent> {
  @override
  final Iterable<Type> types = const [PointContent, _$PointContent];

  @override
  final String wireName = r'PointContent';

  @override
  Iterable<Object?> serialize(Serializers serializers, PointContent object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    result
      ..add(r'color')
      ..add(serializers.serialize(object.color,
          specifiedType: const FullType(int)));
    result
      ..add(r'nick')
      ..add(serializers.serialize(object.nick,
          specifiedType: const FullType(String)));
    return result;
  }

  @override
  PointContent deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = PointContentBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current as String;
      iterator.moveNext();
      final Object? value = iterator.current;

      switch (key) {
        case r'color':
          final valueDes = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int;
          result.color = valueDes;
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
