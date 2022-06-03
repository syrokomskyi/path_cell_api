//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:path_cell_api/src/model/point_content.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'legend.g.dart';

/// Legend
abstract class Legend implements Built<Legend, LegendBuilder> {
  Legend._();

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LegendBuilder b) => b;

  factory Legend([void updates(LegendBuilder b)]) = _$Legend;

  @BuiltValueSerializer(custom: true)
  static Serializer<Legend> get serializer => _$LegendSerializer();
}

class _$LegendSerializer implements StructuredSerializer<Legend> {
  @override
  final Iterable<Type> types = const [Legend, _$Legend];

  @override
  final String wireName = r'Legend';

  @override
  Iterable<Object?> serialize(Serializers serializers, Legend object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    return result;
  }

  @override
  Legend deserialize(Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = LegendBuilder();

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
