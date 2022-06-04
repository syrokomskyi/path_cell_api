@echo --------------------
@echo Building Dart API...
@echo --------------------

rmdir /S /Q api_dart

@rem \thanks Use OpenApi generator to share your models between Flutter and your backend | Guillaume Bernos https://youtu.be/kPW7ccu9Yvk
call swagger-cli bundle "api.yaml" --outfile "_build_api/api.yaml" --type yaml --dereference

call java -jar openapi-generator-cli-6.0.0.jar ^
generate ^
-i "_build_api/api.yaml" ^
--enable-post-process-file ^
-g dart-dio ^
-c "api_dart_config.yaml" ^
--additional-properties=pubName=path_cell_api,generateAliasAsModel=false ^
-o api_dart

cd api_dart
call dart format .
call flutter pub get
call flutter pub run build_runner build
cd ..

echo Spreading `api_dart` folder to `path_cell_server\api_dart`...
rmdir /S /Q "..\path_cell_server\api_dart"
xcopy /E /I "api_dart\lib" "..\path_cell_server\api_dart\lib"
copy "api_dart\pubspec.*" "..\path_cell_server\api_dart\"

echo Spreading `api_dart` folder to `path_cell\api_dart`...
rmdir /S /Q "..\path_cell\api_dart"
xcopy /E /I "api_dart\lib" "..\path_cell\api_dart\lib"
copy "api_dart\pubspec.*" "..\path_cell\api_dart\"


@rem TODO @echo Commit and push to bitbucket repository...
@rem See https://support.atlassian.com/bitbucket-cloud/docs/app-passwords/
@rem git push https://signmotion:Ff5etN2P7ZBuQTAdg3b2@bitbucket.org/signmotion/path_cell_api.git
