//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:path_cell_api/src/model/area.dart';
import 'package:path_cell_api/src/model/type_layer.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'layer.g.dart';

/// Layer
///
/// Properties:
/// * [width]
/// * [height]
/// * [typeLayer]
/// * [area]
abstract class Layer implements Built<Layer, LayerBuilder> {
  @BuiltValueField(wireName: r'width')
  int get width;

  @BuiltValueField(wireName: r'height')
  int get height;

  @BuiltValueField(wireName: r'typeLayer')
  TypeLayer get typeLayer;
  // enum typeLayerEnum {  place,  ceil,  player,  beast,  plant,  center,  floor,  temperature,  };

  @BuiltValueField(wireName: r'area')
  Area get area;

  Layer._();

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LayerBuilder b) => b;

  factory Layer([void updates(LayerBuilder b)]) = _$Layer;

  @BuiltValueSerializer(custom: true)
  static Serializer<Layer> get serializer => _$LayerSerializer();
}

class _$LayerSerializer implements StructuredSerializer<Layer> {
  @override
  final Iterable<Type> types = const [Layer, _$Layer];

  @override
  final String wireName = r'Layer';

  @override
  Iterable<Object?> serialize(Serializers serializers, Layer object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    result
      ..add(r'width')
      ..add(serializers.serialize(object.width,
          specifiedType: const FullType(int)));
    result
      ..add(r'height')
      ..add(serializers.serialize(object.height,
          specifiedType: const FullType(int)));
    result
      ..add(r'typeLayer')
      ..add(serializers.serialize(object.typeLayer,
          specifiedType: const FullType(TypeLayer)));
    result
      ..add(r'area')
      ..add(serializers.serialize(object.area,
          specifiedType: const FullType(Area)));
    return result;
  }

  @override
  Layer deserialize(Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = LayerBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current as String;
      iterator.moveNext();
      final Object? value = iterator.current;

      switch (key) {
        case r'width':
          final valueDes = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int;
          result.width = valueDes;
          break;
        case r'height':
          final valueDes = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int;
          result.height = valueDes;
          break;
        case r'typeLayer':
          final valueDes = serializers.deserialize(value,
              specifiedType: const FullType(TypeLayer)) as TypeLayer;
          result.typeLayer = valueDes;
          break;
        case r'area':
          final valueDes = serializers.deserialize(value,
              specifiedType: const FullType(Area)) as Area;
          result.area = valueDes;
          break;
      }
    }
    return result.build();
  }
}
