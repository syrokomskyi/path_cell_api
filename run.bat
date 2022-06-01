rmdir /S /Q api

@rem \thanks Use OpenApi generator to share your models between Flutter and your backend | Guillaume Bernos https://youtu.be/kPW7ccu9Yvk
java -jar openapi-generator-cli-6.0.0.jar ^
generate ^
-i api.yaml ^
--enable-post-process-file ^
-g dart-dio ^
-c api_config.yaml ^
-additional-properties=pubName=path_cell_api ^
-o api

dart format . &&^
cd api &&^
flutter pub get &&^
flutter pub run build_runner build &&^
cd ..


@rem TODO @echo Commit and push to bitbucket repository...
@rem See https://support.atlassian.com/bitbucket-cloud/docs/app-passwords/
@rem git push https://signmotion:Ff5etN2P7ZBuQTAdg3b2@bitbucket.org/signmotion/path_cell_api.git
