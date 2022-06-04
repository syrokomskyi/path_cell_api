@echo --------------------------
@echo Building Typescript API...
@echo --------------------------

rmdir /S /Q api_typescript

call swagger-cli bundle "api.yaml" --outfile "_build_api/api.yaml" --type yaml --dereference

call npx openapi-typescript "_build_api/api.yaml" --output "api_typescript/api.ts"

echo Spreading `api_typescript` folder to `path_cell_cloud\api_typescript`...
rmdir /S /Q "..\path_cell_cloud\api_typescript"
xcopy /E /I "api_typescript" "..\path_cell_cloud\api_typescript"
