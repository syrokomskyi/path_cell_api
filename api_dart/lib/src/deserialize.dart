import 'package:path_cell_api/src/model/about200_response.dart';
import 'package:path_cell_api/src/model/get_layers200_response_inner.dart';
import 'package:path_cell_api/src/model/get_layers200_response_inner_layer.dart';
import 'package:path_cell_api/src/model/get_layers200_response_inner_legend_inner.dart';

final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

ReturnType deserialize<ReturnType, BaseType>(dynamic value, String targetType,
    {bool growable = true}) {
  switch (targetType) {
    case 'String':
      return '$value' as ReturnType;
    case 'int':
      return (value is int ? value : int.parse('$value')) as ReturnType;
    case 'bool':
      if (value is bool) {
        return value as ReturnType;
      }
      final valueString = '$value'.toLowerCase();
      return (valueString == 'true' || valueString == '1') as ReturnType;
    case 'double':
      return (value is double ? value : double.parse('$value')) as ReturnType;
    case 'About200Response':
      return About200Response.fromJson(value as Map<String, dynamic>)
          as ReturnType;
    case 'GetLayers200ResponseInner':
      return GetLayers200ResponseInner.fromJson(value as Map<String, dynamic>)
          as ReturnType;
    case 'GetLayers200ResponseInnerLayer':
      return GetLayers200ResponseInnerLayer.fromJson(
          value as Map<String, dynamic>) as ReturnType;
    case 'GetLayers200ResponseInnerLegendInner':
      return GetLayers200ResponseInnerLegendInner.fromJson(
          value as Map<String, dynamic>) as ReturnType;
    default:
      RegExpMatch? match;

      if (value is List && (match = _regList.firstMatch(targetType)) != null) {
        targetType = match![1]!; // ignore: parameter_assignments
        return value
            .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(
                v, targetType,
                growable: growable))
            .toList(growable: growable) as ReturnType;
      }
      if (value is Set && (match = _regSet.firstMatch(targetType)) != null) {
        targetType = match![1]!; // ignore: parameter_assignments
        return value
            .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(
                v, targetType,
                growable: growable))
            .toSet() as ReturnType;
      }
      if (value is Map && (match = _regMap.firstMatch(targetType)) != null) {
        targetType = match![1]!; // ignore: parameter_assignments
        return Map<dynamic, BaseType>.fromIterables(
          value.keys,
          value.values.map((dynamic v) => deserialize<BaseType, BaseType>(
              v, targetType,
              growable: growable)),
        ) as ReturnType;
      }
      break;
  }
  throw Exception('Cannot deserialize');
}
