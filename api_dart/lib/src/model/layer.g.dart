// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'layer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Layer _$LayerFromJson(Map<String, dynamic> json) => $checkedCreate(
      'Layer',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['width', 'height', 'typeLayer', 'area'],
        );
        final val = Layer(
          width: $checkedConvert('width', (v) => v as int),
          height: $checkedConvert('height', (v) => v as int),
          typeLayer: $checkedConvert(
              'typeLayer', (v) => $enumDecode(_$TypeLayerEnumMap, v)),
          area: $checkedConvert('area',
              (v) => (v as List<dynamic>).map((e) => e as int).toList()),
        );
        return val;
      },
    );

Map<String, dynamic> _$LayerToJson(Layer instance) => <String, dynamic>{
      'width': instance.width,
      'height': instance.height,
      'typeLayer': _$TypeLayerEnumMap[instance.typeLayer],
      'area': instance.area,
    };

const _$TypeLayerEnumMap = {
  TypeLayer.place: 'place',
  TypeLayer.ceil: 'ceil',
  TypeLayer.player: 'player',
  TypeLayer.beast: 'beast',
  TypeLayer.plant: 'plant',
  TypeLayer.center: 'center',
  TypeLayer.floor: 'floor',
  TypeLayer.temperature: 'temperature',
};
