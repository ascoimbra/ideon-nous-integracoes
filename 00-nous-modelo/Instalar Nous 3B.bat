@echo off
title Instalar Nous 3B para o Ideon IA
where ollama >nul 2>nul
if errorlevel 1 (
  echo Ollama nao encontrado. Instale pelo site oficial: https://ollama.com/download
  pause
  exit /b 1
)
echo Baixando a base Qwen2.5-Coder 3B pelo Ollama...
ollama pull qwen2.5-coder:3b
if errorlevel 1 (
  echo O download falhou. Confira se o Ollama esta aberto e tente novamente.
  pause
  exit /b 1
)
echo Criando o perfil local nous:3b...
ollama create nous:3b -f "%~dp0Modelfile-3B"
if errorlevel 1 (
  echo Nao foi possivel criar o perfil Nous 3B.
  pause
  exit /b 1
)
echo Pronto. Para testar, execute: ollama run nous:3b
pause
