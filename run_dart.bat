rmdir /S /Q api_dart

@rem \thanks Use OpenApi generator to share your models between Flutter and your backend | Guillaume Bernos https://youtu.be/kPW7ccu9Yvk
java -jar openapi-generator-cli-6.0.0.jar ^
generate ^
-i api.yaml ^
--enable-post-process-file ^
-g dart-dio ^
-c api_dart_config.yaml ^
--additional-properties=pubName=path_cell_api,generateAliasAsModel=false ^
-o api_dart

dart format . &^
cd api_dart &^
flutter pub get &^
flutter pub run build_runner build &^
cd .. &^
echo Spreading `api_dart` folder to `path_cell_server\api_dart`... &^
rmdir /S /Q "..\path_cell_server\api_dart" &^
xcopy /E /I "api_dart\lib" "..\path_cell_server\api_dart\lib" &^
copy "api_dart\pubspec.*" "..\path_cell_server\api_dart\" &^
echo Spreading `api_dart` folder to `path_cell\api_dart`... &^
rmdir /S /Q "..\path_cell\api_dart" &^
xcopy /E /I "api_dart\lib" "..\path_cell\api_dart\lib" &^
copy "api_dart\pubspec.*" "..\path_cell\api_dart\"


@rem TODO @echo Commit and push to bitbucket repository...
@rem See https://support.atlassian.com/bitbucket-cloud/docs/app-passwords/
@rem git push https://signmotion:Ff5etN2P7ZBuQTAdg3b2@bitbucket.org/signmotion/path_cell_api.git
