// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Player _$PlayerFromJson(Map<String, dynamic> json) => $checkedCreate(
      'Player',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['nick'],
        );
        final val = Player(
          id: $checkedConvert('id', (v) => v as String?),
          nick: $checkedConvert('nick', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$PlayerToJson(Player instance) {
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
