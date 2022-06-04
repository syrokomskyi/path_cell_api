//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:path_cell_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:path_cell_api/src/model/get_layers200_response_inner.dart';

class WorldApi {
  final Dio _dio;

  const WorldApi(this._dio);

  /// Returns generated layers by AABB.
  ///
  ///
  /// Parameters:
  /// * [playerNick]
  /// * [worldNick]
  /// * [minX]
  /// * [minY]
  /// * [maxX]
  /// * [maxY]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [List<GetLayers200ResponseInner>] as data
  /// Throws [DioError] if API call or serialization fails
  Future<Response<List<GetLayers200ResponseInner>>> getLayers({
    required String playerNick,
    required String worldNick,
    required int minX,
    required int minY,
    required int maxX,
    required int maxY,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path =
        r'/world/{playerNick}/{worldNick}/getLayers/{minX}/{minY}/{maxX}/{maxY}'
            .replaceAll('{' r'playerNick' '}', playerNick.toString())
            .replaceAll('{' r'worldNick' '}', worldNick.toString())
            .replaceAll('{' r'minX' '}', minX.toString())
            .replaceAll('{' r'minY' '}', minY.toString())
            .replaceAll('{' r'maxX' '}', maxX.toString())
            .replaceAll('{' r'maxY' '}', maxY.toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    List<GetLayers200ResponseInner> _responseData;

    try {
      _responseData = deserialize<List<GetLayers200ResponseInner>,
              GetLayers200ResponseInner>(
          _response.data!, 'List<GetLayers200ResponseInner>',
          growable: true);
    } catch (error, stackTrace) {
      throw DioError(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioErrorType.other,
        error: error,
      )..stackTrace = stackTrace;
    }

    return Response<List<GetLayers200ResponseInner>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Add a new World to the store.
  /// Format: zip. All other world for this Player will destroyed.
  ///
  /// Parameters:
  /// * [playerNick]
  /// * [body]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioError] if API call or serialization fails
  Future<Response<void>> uploadWorld({
    required String playerNick,
    MultipartFile? body,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/world/{playerNick}/upload'
        .replaceAll('{' r'playerNick' '}', playerNick.toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/octet-stream',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      _bodyData = jsonEncode(body);
    } catch (error, stackTrace) {
      throw DioError(
        requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioErrorType.other,
        error: error,
      )..stackTrace = stackTrace;
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }
}
