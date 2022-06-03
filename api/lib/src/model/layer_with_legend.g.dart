// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'layer_with_legend.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LayerWithLegend _$LayerWithLegendFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'LayerWithLegend',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['layer', 'legend'],
        );
        final val = LayerWithLegend(
          layer: $checkedConvert(
              'layer', (v) => Layer.fromJson(v as Map<String, dynamic>)),
          legend: $checkedConvert(
              'legend',
              (v) => (v as List<dynamic>)
                  .map((e) => PointContent.fromJson(e as Map<String, dynamic>))
                  .toList()),
        );
        return val;
      },
    );

Map<String, dynamic> _$LayerWithLegendToJson(LayerWithLegend instance) =>
    <String, dynamic>{
      'layer': instance.layer.toJson(),
      'legend': instance.legend.map((e) => e.toJson()).toList(),
    };
