// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'layer_with_legend.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LayerWithLegend extends LayerWithLegend {
  @override
  final Layer layer;
  @override
  final BuiltList<PointContent> legend;

  factory _$LayerWithLegend([void Function(LayerWithLegendBuilder)? updates]) =>
      (new LayerWithLegendBuilder()..update(updates))._build();

  _$LayerWithLegend._({required this.layer, required this.legend}) : super._() {
    BuiltValueNullFieldError.checkNotNull(layer, r'LayerWithLegend', 'layer');
    BuiltValueNullFieldError.checkNotNull(legend, r'LayerWithLegend', 'legend');
  }

  @override
  LayerWithLegend rebuild(void Function(LayerWithLegendBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LayerWithLegendBuilder toBuilder() =>
      new LayerWithLegendBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LayerWithLegend &&
        layer == other.layer &&
        legend == other.legend;
  }

  @override
  int get hashCode {
    return $jf($jc($jc(0, layer.hashCode), legend.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LayerWithLegend')
          ..add('layer', layer)
          ..add('legend', legend))
        .toString();
  }
}

class LayerWithLegendBuilder
    implements Builder<LayerWithLegend, LayerWithLegendBuilder> {
  _$LayerWithLegend? _$v;

  LayerBuilder? _layer;
  LayerBuilder get layer => _$this._layer ??= new LayerBuilder();
  set layer(LayerBuilder? layer) => _$this._layer = layer;

  ListBuilder<PointContent>? _legend;
  ListBuilder<PointContent> get legend =>
      _$this._legend ??= new ListBuilder<PointContent>();
  set legend(ListBuilder<PointContent>? legend) => _$this._legend = legend;

  LayerWithLegendBuilder() {
    LayerWithLegend._defaults(this);
  }

  LayerWithLegendBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _layer = $v.layer.toBuilder();
      _legend = $v.legend.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LayerWithLegend other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$LayerWithLegend;
  }

  @override
  void update(void Function(LayerWithLegendBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LayerWithLegend build() => _build();

  _$LayerWithLegend _build() {
    _$LayerWithLegend _$result;
    try {
      _$result = _$v ??
          new _$LayerWithLegend._(layer: layer.build(), legend: legend.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'layer';
        layer.build();
        _$failedField = 'legend';
        legend.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'LayerWithLegend', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,no_leading_underscores_for_local_identifiers,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new,unnecessary_lambdas
