// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_content.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PointContent extends PointContent {
  @override
  final int color;
  @override
  final String nick;

  factory _$PointContent([void Function(PointContentBuilder)? updates]) =>
      (new PointContentBuilder()..update(updates))._build();

  _$PointContent._({required this.color, required this.nick}) : super._() {
    BuiltValueNullFieldError.checkNotNull(color, r'PointContent', 'color');
    BuiltValueNullFieldError.checkNotNull(nick, r'PointContent', 'nick');
  }

  @override
  PointContent rebuild(void Function(PointContentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PointContentBuilder toBuilder() => new PointContentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PointContent && color == other.color && nick == other.nick;
  }

  @override
  int get hashCode {
    return $jf($jc($jc(0, color.hashCode), nick.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PointContent')
          ..add('color', color)
          ..add('nick', nick))
        .toString();
  }
}

class PointContentBuilder
    implements Builder<PointContent, PointContentBuilder> {
  _$PointContent? _$v;

  int? _color;
  int? get color => _$this._color;
  set color(int? color) => _$this._color = color;

  String? _nick;
  String? get nick => _$this._nick;
  set nick(String? nick) => _$this._nick = nick;

  PointContentBuilder() {
    PointContent._defaults(this);
  }

  PointContentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _color = $v.color;
      _nick = $v.nick;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PointContent other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$PointContent;
  }

  @override
  void update(void Function(PointContentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PointContent build() => _build();

  _$PointContent _build() {
    final _$result = _$v ??
        new _$PointContent._(
            color: BuiltValueNullFieldError.checkNotNull(
                color, r'PointContent', 'color'),
            nick: BuiltValueNullFieldError.checkNotNull(
                nick, r'PointContent', 'nick'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,no_leading_underscores_for_local_identifiers,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new,unnecessary_lambdas
