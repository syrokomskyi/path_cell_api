//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:path_cell_api/src/model/layer.dart';
import 'package:path_cell_api/src/model/point_content.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'layer_with_legend.g.dart';

/// LayerWithLegend
///
/// Properties:
/// * [layer]
/// * [legend]
abstract class LayerWithLegend
    implements Built<LayerWithLegend, LayerWithLegendBuilder> {
  @BuiltValueField(wireName: r'layer')
  Layer get layer;

  @BuiltValueField(wireName: r'legend')
  BuiltList<PointContent> get legend;

  LayerWithLegend._();

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LayerWithLegendBuilder b) => b;

  factory LayerWithLegend([void updates(LayerWithLegendBuilder b)]) =
      _$LayerWithLegend;

  @BuiltValueSerializer(custom: true)
  static Serializer<LayerWithLegend> get serializer =>
      _$LayerWithLegendSerializer();
}

class _$LayerWithLegendSerializer
    implements StructuredSerializer<LayerWithLegend> {
  @override
  final Iterable<Type> types = const [LayerWithLegend, _$LayerWithLegend];

  @override
  final String wireName = r'LayerWithLegend';

  @override
  Iterable<Object?> serialize(Serializers serializers, LayerWithLegend object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    result
      ..add(r'layer')
      ..add(serializers.serialize(object.layer,
          specifiedType: const FullType(Layer)));
    result
      ..add(r'legend')
      ..add(serializers.serialize(object.legend,
          specifiedType: const FullType(BuiltList, [FullType(PointContent)])));
    return result;
  }

  @override
  LayerWithLegend deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = LayerWithLegendBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current as String;
      iterator.moveNext();
      final Object? value = iterator.current;

      switch (key) {
        case r'layer':
          final valueDes = serializers.deserialize(value,
              specifiedType: const FullType(Layer)) as Layer;
          result.layer.replace(valueDes);
          break;
        case r'legend':
          final valueDes = serializers.deserialize(value,
                  specifiedType:
                      const FullType(BuiltList, [FullType(PointContent)]))
              as BuiltList<PointContent>;
          result.legend.replace(valueDes);
          break;
      }
    }
    return result.build();
  }
}
