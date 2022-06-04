// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PointContent _$PointContentFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PointContent',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['color', 'nick'],
        );
        final val = PointContent(
          color: $checkedConvert('color', (v) => v as int),
          nick: $checkedConvert('nick', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$PointContentToJson(PointContent instance) =>
    <String, dynamic>{
      'color': instance.color,
      'nick': instance.nick,
    };
