// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_layers200_response_inner_layer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetLayers200ResponseInnerLayer _$GetLayers200ResponseInnerLayerFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      'GetLayers200ResponseInnerLayer',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['width', 'height', 'typeLayer', 'area'],
        );
        final val = GetLayers200ResponseInnerLayer(
          width: $checkedConvert('width', (v) => v as int),
          height: $checkedConvert('height', (v) => v as int),
          typeLayer: $checkedConvert(
              'typeLayer',
              (v) => $enumDecode(
                  _$GetLayers200ResponseInnerLayerTypeLayerEnumEnumMap, v)),
          area: $checkedConvert('area',
              (v) => (v as List<dynamic>).map((e) => e as int).toList()),
        );
        return val;
      },
    );

Map<String, dynamic> _$GetLayers200ResponseInnerLayerToJson(
        GetLayers200ResponseInnerLayer instance) =>
    <String, dynamic>{
      'width': instance.width,
      'height': instance.height,
      'typeLayer': _$GetLayers200ResponseInnerLayerTypeLayerEnumEnumMap[
          instance.typeLayer],
      'area': instance.area,
    };

const _$GetLayers200ResponseInnerLayerTypeLayerEnumEnumMap = {
  GetLayers200ResponseInnerLayerTypeLayerEnum.place: 'place',
  GetLayers200ResponseInnerLayerTypeLayerEnum.ceil: 'ceil',
  GetLayers200ResponseInnerLayerTypeLayerEnum.player: 'player',
  GetLayers200ResponseInnerLayerTypeLayerEnum.beast: 'beast',
  GetLayers200ResponseInnerLayerTypeLayerEnum.plant: 'plant',
  GetLayers200ResponseInnerLayerTypeLayerEnum.center: 'center',
  GetLayers200ResponseInnerLayerTypeLayerEnum.floor: 'floor',
  GetLayers200ResponseInnerLayerTypeLayerEnum.temperature: 'temperature',
};
