@echo off
rem Iniciador do servidor MCP "atos" (plugin Atos-Claude-MCP).
rem Abre o Atos.Mcp.Servidor.exe da VERSAO INSTALADA do add-in
rem (%LOCALAPPDATA%\AtosProjetos\Addin\<versao.txt>\mcp-servidor\), e nao a copia
rem da pasta fixa Addin\mcp-servidor\, que so era atualizada com o Claude fechado
rem e ficava presa numa versao antiga (07/12/2026).
rem Sem versao.txt ou sem o exe da versao: cai na pasta fixa (comportamento antigo).
rem NADA pode ir para a saida padrao: ela e o canal JSON-RPC do MCP.
setlocal EnableExtensions
set "BASE=%LOCALAPPDATA%\AtosProjetos\Addin"
set "VERSAO="
if exist "%BASE%\versao.txt" set /p VERSAO=<"%BASE%\versao.txt"
set "EXE=%BASE%\mcp-servidor\Atos.Mcp.Servidor.exe"
if defined VERSAO if exist "%BASE%\%VERSAO%\mcp-servidor\Atos.Mcp.Servidor.exe" set "EXE=%BASE%\%VERSAO%\mcp-servidor\Atos.Mcp.Servidor.exe"
"%EXE%" %*
exit /b %errorlevel%
