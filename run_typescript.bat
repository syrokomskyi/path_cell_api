@echo --------------------------
@echo Building Typescript API...
@echo --------------------------

rmdir /S /Q "_build_api\api_typescript"

call java -jar openapi-generator-cli-6.0.0.jar ^
generate ^
-i "api\api.yaml" ^
--enable-post-process-file ^
-g typescript-node ^
-c "api_typescript_config.yaml" ^
--additional-properties=supportsES6=true,generateAliasAsModel=false ^
-o "_build_api\api_typescript"

echo Spreading `_build_api\api_typescript` folder to `path_cell_cloud\functions\src\api`...
rmdir /S /Q "..\path_cell_cloud\functions\src\api"
xcopy /E /I "_build_api\api_typescript" "..\path_cell_cloud\functions\src\api"
