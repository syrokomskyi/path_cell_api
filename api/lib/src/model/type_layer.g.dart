// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_layer.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TypeLayer _$place = const TypeLayer._('place');
const TypeLayer _$ceil = const TypeLayer._('ceil');
const TypeLayer _$player = const TypeLayer._('player');
const TypeLayer _$beast = const TypeLayer._('beast');
const TypeLayer _$plant = const TypeLayer._('plant');
const TypeLayer _$center = const TypeLayer._('center');
const TypeLayer _$floor = const TypeLayer._('floor');
const TypeLayer _$temperature = const TypeLayer._('temperature');

TypeLayer _$valueOf(String name) {
  switch (name) {
    case 'place':
      return _$place;
    case 'ceil':
      return _$ceil;
    case 'player':
      return _$player;
    case 'beast':
      return _$beast;
    case 'plant':
      return _$plant;
    case 'center':
      return _$center;
    case 'floor':
      return _$floor;
    case 'temperature':
      return _$temperature;
    default:
      throw new ArgumentError(name);
  }
}

final BuiltSet<TypeLayer> _$values = new BuiltSet<TypeLayer>(const <TypeLayer>[
  _$place,
  _$ceil,
  _$player,
  _$beast,
  _$plant,
  _$center,
  _$floor,
  _$temperature,
]);

class _$TypeLayerMeta {
  const _$TypeLayerMeta();
  TypeLayer get place => _$place;
  TypeLayer get ceil => _$ceil;
  TypeLayer get player => _$player;
  TypeLayer get beast => _$beast;
  TypeLayer get plant => _$plant;
  TypeLayer get center => _$center;
  TypeLayer get floor => _$floor;
  TypeLayer get temperature => _$temperature;
  TypeLayer valueOf(String name) => _$valueOf(name);
  BuiltSet<TypeLayer> get values => _$values;
}

abstract class _$TypeLayerMixin {
  // ignore: non_constant_identifier_names
  _$TypeLayerMeta get TypeLayer => const _$TypeLayerMeta();
}

Serializer<TypeLayer> _$typeLayerSerializer = new _$TypeLayerSerializer();

class _$TypeLayerSerializer implements PrimitiveSerializer<TypeLayer> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'place': 'place',
    'ceil': 'ceil',
    'player': 'player',
    'beast': 'beast',
    'plant': 'plant',
    'center': 'center',
    'floor': 'floor',
    'temperature': 'temperature',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'place': 'place',
    'ceil': 'ceil',
    'player': 'player',
    'beast': 'beast',
    'plant': 'plant',
    'center': 'center',
    'floor': 'floor',
    'temperature': 'temperature',
  };

  @override
  final Iterable<Type> types = const <Type>[TypeLayer];
  @override
  final String wireName = 'TypeLayer';

  @override
  Object serialize(Serializers serializers, TypeLayer object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TypeLayer deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TypeLayer.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,no_leading_underscores_for_local_identifiers,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new,unnecessary_lambdas
