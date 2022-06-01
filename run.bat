@rem \thanks Use OpenApi generator to share your models between Flutter and your backend | Guillaume Bernos https://youtu.be/kPW7ccu9Yvk
java -jar openapi-generator-cli-6.0.0.jar ^
generate ^
-i api.yaml ^
--enable-post-process-file ^
-g dart ^
-c api_config.yaml ^
-additional-properties=pubName=path_cell_api ^
-o api

dart format .
flutter pub get

@rem flutter pub run build_runner build


@rem \thanks https://irinasouthwell-220.medium.com/accelerate-flutter-development-with-openapi-and-dart-code-generation-1f16f8329a6a
@rem java -cp openapi-generator-cli-6.0.0.jar:openapi-dart-generator-5.13.jar cd.connect.openapi.DartV3ApiGenerator generate -i ../../api.yaml -additional-properties pubName=path_cell_api -g dart2-api -enable-post-process-file
