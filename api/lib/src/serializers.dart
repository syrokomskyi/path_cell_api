//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:path_cell_api/src/date_serializer.dart';
import 'package:path_cell_api/src/model/date.dart';

import 'package:path_cell_api/src/model/area.dart';
import 'package:path_cell_api/src/model/layer.dart';
import 'package:path_cell_api/src/model/layer_with_legend.dart';
import 'package:path_cell_api/src/model/legend.dart';
import 'package:path_cell_api/src/model/player.dart';
import 'package:path_cell_api/src/model/point_content.dart';
import 'package:path_cell_api/src/model/type_layer.dart';

part 'serializers.g.dart';

@SerializersFor([
  Area,
  Layer,
  LayerWithLegend,
  Legend,
  Player,
  PointContent,
  TypeLayer,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LayerWithLegend)]),
        () => ListBuilder<LayerWithLegend>(),
      )
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
