@echo --------------------
@echo Building Dart API...
@echo --------------------

rmdir /S /Q "_build_api\api_dart"

call java -jar openapi-generator-cli-6.0.0.jar ^
generate ^
-i "api\api.yaml" ^
--enable-post-process-file ^
-g dart-dio ^
-c "api_dart_config.yaml" ^
--additional-properties=pubName=path_cell_api,generateAliasAsModel=false ^
-o "_build_api\api_dart"

cd "_build_api\api_dart"
call dart format .
call flutter pub get
call flutter pub run build_runner build
cd ..\..

@rem TODO
@rem echo Spreading `api_dart` folder to `path_cell_server\api_dart`...
@rem rmdir /S /Q "..\path_cell_server\api_dart"
@rem xcopy /E /I "api_dart\lib" "..\path_cell_server\api_dart\lib"
@rem copy "api_dart\pubspec.*" "..\path_cell_server\api_dart\"

@rem echo Spreading `api_dart` folder to `path_cell\api_dart`...
@rem rmdir /S /Q "..\path_cell\api_dart"
@rem xcopy /E /I "api_dart\lib" "..\path_cell\api_dart\lib"
@rem copy "api_dart\pubspec.*" "..\path_cell\api_dart\"


@rem TODO @echo Commit and push to bitbucket repository...
@rem See https://support.atlassian.com/bitbucket-cloud/docs/app-passwords/
@rem git push https://signmotion:Ff5etN2P7ZBuQTAdg3b2@bitbucket.org/signmotion/path_cell_api.git
