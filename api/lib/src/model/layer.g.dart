// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'layer.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Layer extends Layer {
  @override
  final int width;
  @override
  final int height;
  @override
  final TypeLayer typeLayer;
  @override
  final BuiltList<int> area;

  factory _$Layer([void Function(LayerBuilder)? updates]) =>
      (new LayerBuilder()..update(updates))._build();

  _$Layer._(
      {required this.width,
      required this.height,
      required this.typeLayer,
      required this.area})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(width, r'Layer', 'width');
    BuiltValueNullFieldError.checkNotNull(height, r'Layer', 'height');
    BuiltValueNullFieldError.checkNotNull(typeLayer, r'Layer', 'typeLayer');
    BuiltValueNullFieldError.checkNotNull(area, r'Layer', 'area');
  }

  @override
  Layer rebuild(void Function(LayerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LayerBuilder toBuilder() => new LayerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Layer &&
        width == other.width &&
        height == other.height &&
        typeLayer == other.typeLayer &&
        area == other.area;
  }

  @override
  int get hashCode {
    return $jf($jc(
        $jc($jc($jc(0, width.hashCode), height.hashCode), typeLayer.hashCode),
        area.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Layer')
          ..add('width', width)
          ..add('height', height)
          ..add('typeLayer', typeLayer)
          ..add('area', area))
        .toString();
  }
}

class LayerBuilder implements Builder<Layer, LayerBuilder> {
  _$Layer? _$v;

  int? _width;
  int? get width => _$this._width;
  set width(int? width) => _$this._width = width;

  int? _height;
  int? get height => _$this._height;
  set height(int? height) => _$this._height = height;

  TypeLayer? _typeLayer;
  TypeLayer? get typeLayer => _$this._typeLayer;
  set typeLayer(TypeLayer? typeLayer) => _$this._typeLayer = typeLayer;

  ListBuilder<int>? _area;
  ListBuilder<int> get area => _$this._area ??= new ListBuilder<int>();
  set area(ListBuilder<int>? area) => _$this._area = area;

  LayerBuilder() {
    Layer._defaults(this);
  }

  LayerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _width = $v.width;
      _height = $v.height;
      _typeLayer = $v.typeLayer;
      _area = $v.area.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Layer other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$Layer;
  }

  @override
  void update(void Function(LayerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Layer build() => _build();

  _$Layer _build() {
    _$Layer _$result;
    try {
      _$result = _$v ??
          new _$Layer._(
              width: BuiltValueNullFieldError.checkNotNull(
                  width, r'Layer', 'width'),
              height: BuiltValueNullFieldError.checkNotNull(
                  height, r'Layer', 'height'),
              typeLayer: BuiltValueNullFieldError.checkNotNull(
                  typeLayer, r'Layer', 'typeLayer'),
              area: area.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'area';
        area.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'Layer', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,no_leading_underscores_for_local_identifiers,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new,unnecessary_lambdas
