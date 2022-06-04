@echo --------------------------
@echo Building Typescript API...
@echo --------------------------

rmdir /S /Q api_typescript

@rem call swagger-cli bundle "api.yaml" --outfile "_build_api/api.yaml" --type yaml --dereference

call java -jar openapi-generator-cli-6.0.0.jar ^
generate ^
-i "api.yaml" ^
--enable-post-process-file ^
-g typescript-node ^
-c "api_typescript_config.yaml" ^
--additional-properties=supportsES6=true,generateAliasAsModel=false ^
-o api_typescript

echo Spreading `api_typescript` folder to `path_cell_cloud\api_typescript`...
rmdir /S /Q "..\path_cell_cloud\api_typescript"
xcopy /E /I "api_typescript" "..\path_cell_cloud\api_typescript"
