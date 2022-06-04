// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'about200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

About200Response _$About200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'About200Response',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['nick'],
        );
        final val = About200Response(
          id: $checkedConvert('id', (v) => v as String?),
          nick: $checkedConvert('nick', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$About200ResponseToJson(About200Response instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  val['nick'] = instance.nick;
  return val;
}
