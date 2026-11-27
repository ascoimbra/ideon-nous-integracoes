# Nous para código no Ideon IA

## Baixar o pacote completo

[⬇️ **Baixar ZIP completo**](https://github.com/ascoimbra/ideon-nous-integracoes/raw/refs/heads/main/Ideon-Nous-Integracoes-GitHub.zip?download=1)

O ZIP é extraído dentro da pasta **`Ideon Nous Integrações/`**. As pastas numeradas e os arquivos também ficam visíveis diretamente nesta página do GitHub.

Este pacote prepara o perfil local **Nous**, voltado a programação, e reúne guias das integrações relacionadas. Não contém pesos de modelos nem cópias de projetos de terceiros. O Ollama baixa os pesos da fonte oficial quando você executa o instalador.

## Modelo recomendado

O Nous usa como base o **Qwen2.5-Coder 7B Instruct** (`qwen2.5-coder:7b` no Ollama), um modelo aberto especializado em código, sob licença Apache 2.0. O Modelfile define o nome e as instruções do Nous; ele não treina nem altera os pesos originais.

Em computadores com 4 GB de VRAM, o modelo pode precisar dividir a execução entre a placa de vídeo e a memória RAM, então a velocidade depende da máquina. Se ficar lento, o pacote oferece a opção menor `qwen2.5-coder:3b`.

## Escopo dos modos

- **Chat:** continua usando o perfil Verso. O Nous não substitui nem aparece como modelo do Chat.
- **Work:** perfil de código opcional para tarefas técnicas e programação.
- **IDEON Code:** modelo voltado a desenvolvimento. O pacote documenta o Nous como alternativa; selecionar `nous:latest` no aplicativo depende da configuração disponível na versão instalada.

Instalar o modelo no Ollama não altera automaticamente o aplicativo. A conexão do perfil aos seletores de Work e IDEON Code é uma etapa de integração do app, separada deste pacote.

## Pastas

1. `00-nous-modelo/` — Modelfiles e instaladores para as variantes 7B e 3B.
2. `01-ideon-work/` — orientação para usar o Nous em tarefas de Work.
3. `02-ideon-code/` — orientação para desenvolvimento no IDEON Code.
4. `03-openhands/` — referência opcional a um agente de programação.
5. `04-langgraph/` — referência de orquestração para fluxos de agentes.
6. `05-mcp-servers/` — referência para conectar ferramentas por MCP.
7. `06-browser-use/` — referência opcional de automação do navegador.
8. `exemplos/` — exemplo de variáveis locais, sem credenciais.

## Instalar no Windows

1. Instale e abra o Ollama pelo site oficial.
2. Extraia o pacote e abra `00-nous-modelo/`.
3. Execute `Instalar Nous.bat` para baixar a base 7B e criar o perfil Nous. Se estiver lento, use `Instalar Nous 3B.bat`.
4. Teste com `ollama run nous`.

Os pesos ficam no armazenamento gerenciado pelo Ollama, não no ZIP. Não coloque credenciais em arquivos versionados. Leia `ARQUITETURA.md` e `LICENCAS-E-ORIGENS.md` antes de habilitar ferramentas externas.


