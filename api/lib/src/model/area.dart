//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'area.g.dart';

/// Area
abstract class Area implements Built<Area, AreaBuilder> {
  Area._();

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AreaBuilder b) => b;

  factory Area([void updates(AreaBuilder b)]) = _$Area;

  @BuiltValueSerializer(custom: true)
  static Serializer<Area> get serializer => _$AreaSerializer();
}

class _$AreaSerializer implements StructuredSerializer<Area> {
  @override
  final Iterable<Type> types = const [Area, _$Area];

  @override
  final String wireName = r'Area';

  @override
  Iterable<Object?> serialize(Serializers serializers, Area object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    return result;
  }

  @override
  Area deserialize(Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = AreaBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current as String;
      iterator.moveNext();
      final Object? value = iterator.current;

      switch (key) {
      }
    }
    return result.build();
  }
}
