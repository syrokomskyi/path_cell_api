// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_layers200_response_inner_legend_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetLayers200ResponseInnerLegendInner
    _$GetLayers200ResponseInnerLegendInnerFromJson(Map<String, dynamic> json) =>
        $checkedCreate(
          'GetLayers200ResponseInnerLegendInner',
          json,
          ($checkedConvert) {
            $checkKeys(
              json,
              requiredKeys: const ['color', 'nick'],
            );
            final val = GetLayers200ResponseInnerLegendInner(
              color: $checkedConvert('color', (v) => v as int),
              nick: $checkedConvert('nick', (v) => v as String),
            );
            return val;
          },
        );

Map<String, dynamic> _$GetLayers200ResponseInnerLegendInnerToJson(
        GetLayers200ResponseInnerLegendInner instance) =>
    <String, dynamic>{
      'color': instance.color,
      'nick': instance.nick,
    };
