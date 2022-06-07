call run_typescript.bat
call run_dart.bat

@rem \thanks Use OpenApi generator to share your models between Flutter and your backend | Guillaume Bernos https://youtu.be/kPW7ccu9Yvk
call swagger-cli bundle "api/api.yaml" --outfile "_build_api/api_merged.yaml" --type yaml --dereference
