@echo off
title Instalar Nous para o Ideon IA
where ollama >nul 2>nul
if errorlevel 1 (
  echo Ollama nao encontrado. Instale pelo site oficial: https://ollama.com/download
  pause
  exit /b 1
)
echo Baixando a base Qwen2.5-Coder 7B pelo Ollama...
ollama pull qwen2.5-coder:7b
if errorlevel 1 (
  echo O download falhou. Confira se o Ollama esta aberto e tente novamente.
  pause
  exit /b 1
)
echo Criando o perfil local nous...
ollama create nous -f "%~dp0Modelfile"
if errorlevel 1 (
  echo Nao foi possivel criar o perfil Nous.
  pause
  exit /b 1
)
echo Pronto. Para testar, execute: ollama run nous
pause
