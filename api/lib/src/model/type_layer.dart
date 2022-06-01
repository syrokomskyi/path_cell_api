//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'type_layer.g.dart';

class TypeLayer extends EnumClass {
  @BuiltValueEnumConst(wireName: r'place')
  static const TypeLayer place = _$place;
  @BuiltValueEnumConst(wireName: r'ceil')
  static const TypeLayer ceil = _$ceil;
  @BuiltValueEnumConst(wireName: r'player')
  static const TypeLayer player = _$player;
  @BuiltValueEnumConst(wireName: r'beast')
  static const TypeLayer beast = _$beast;
  @BuiltValueEnumConst(wireName: r'plant')
  static const TypeLayer plant = _$plant;
  @BuiltValueEnumConst(wireName: r'center')
  static const TypeLayer center = _$center;
  @BuiltValueEnumConst(wireName: r'floor')
  static const TypeLayer floor = _$floor;
  @BuiltValueEnumConst(wireName: r'temperature')
  static const TypeLayer temperature = _$temperature;

  static Serializer<TypeLayer> get serializer => _$typeLayerSerializer;

  const TypeLayer._(String name) : super(name);

  static BuiltSet<TypeLayer> get values => _$values;
  static TypeLayer valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TypeLayerMixin = Object with _$TypeLayerMixin;
