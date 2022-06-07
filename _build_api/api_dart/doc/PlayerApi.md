# path_cell_api.api.PlayerApi

## Load the API package
```dart
import 'package:path_cell_api/api.dart';
```

All URIs are relative to *http://localhost:8080/api/1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**about**](PlayerApi.md#about) | **GET** /player/about/{playerNick} | Get Player info by nick.


# **about**
> Player about(playerNick)

Get Player info by nick.

### Example
```dart
import 'package:path_cell_api/api.dart';

final api = PathCellApi().getPlayerApi();
final String playerNick = playerNick_example; // String | 

try {
    final response = api.about(playerNick);
    print(response);
} catch on DioError (e) {
    print('Exception when calling PlayerApi->about: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **playerNick** | **String**|  | 

### Return type

[**Player**](Player.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

