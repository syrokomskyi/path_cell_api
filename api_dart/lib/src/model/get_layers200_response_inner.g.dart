// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_layers200_response_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetLayers200ResponseInner _$GetLayers200ResponseInnerFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      'GetLayers200ResponseInner',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['layer', 'legend'],
        );
        final val = GetLayers200ResponseInner(
          layer: $checkedConvert(
              'layer',
              (v) => GetLayers200ResponseInnerLayer.fromJson(
                  v as Map<String, dynamic>)),
          legend: $checkedConvert(
              'legend',
              (v) => (v as List<dynamic>)
                  .map((e) => GetLayers200ResponseInnerLegendInner.fromJson(
                      e as Map<String, dynamic>))
                  .toList()),
        );
        return val;
      },
    );

Map<String, dynamic> _$GetLayers200ResponseInnerToJson(
        GetLayers200ResponseInner instance) =>
    <String, dynamic>{
      'layer': instance.layer.toJson(),
      'legend': instance.legend.map((e) => e.toJson()).toList(),
    };
