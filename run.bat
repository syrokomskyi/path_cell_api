rmdir /S /Q api

@rem \thanks Use OpenApi generator to share your models between Flutter and your backend | Guillaume Bernos https://youtu.be/kPW7ccu9Yvk
java -jar openapi-generator-cli-6.0.0.jar ^
generate ^
-i api.yaml ^
--enable-post-process-file ^
-g dart-dio ^
-c api_config.yaml ^
--additional-properties=pubName=path_cell_api,generateAliasAsModel=false ^
-o api

dart format . &^
cd api &^
flutter pub get &^
flutter pub run build_runner build &^
cd .. &^
echo Spreading `api` folder to `path_cell_server\api`... &^
rmdir /S /Q "..\path_cell_server\api" &^
xcopy /E /I "api\lib" "..\path_cell_server\api\lib" &^
copy "api\pubspec.*" "..\path_cell_server\api\" &^
echo Spreading `api` folder to `path_cell\api`... &^
rmdir /S /Q "..\path_cell\api" &^
xcopy /E /I "api\lib" "..\path_cell\api\lib" &^
copy "api\pubspec.*" "..\path_cell\api\"


@rem TODO @echo Commit and push to bitbucket repository...
@rem See https://support.atlassian.com/bitbucket-cloud/docs/app-passwords/
@rem git push https://signmotion:Ff5etN2P7ZBuQTAdg3b2@bitbucket.org/signmotion/path_cell_api.git
