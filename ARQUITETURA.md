# Arquitetura do pacote Nous

## Fluxo do modelo

```text
IDEON Code / Work (quando configurado para usar Nous)
  └─ servidor local do Ideon
      └─ API local do Ollama
          └─ perfil nous:latest (Modelfile sobre qwen2.5-coder:7b)
```

O perfil `nous` é uma configuração Ollama com instruções de sistema, temperatura baixa e contexto ajustado para programação. Ele não é um novo treinamento nem uma cópia dos pesos. O Ollama baixa a base oficial na primeira instalação.

## Limites e segurança

- Chat permanece com o modelo Verso e não deve ser direcionado ao Nous.
- Este pacote não altera `app.js`, `servidor.js`, configurações locais ou seletores do aplicativo.
- Para usar Nous dentro do IDEON Code ou Work, configure o seletor e o nome `nous:latest` no app. A instalação local do Ollama, por si só, não faz essa ligação.
- OpenHands, LangGraph, servidores MCP e Browser Use são referências opcionais; não são instalados nem iniciados pelos BATs deste pacote.
- Ações externas, comandos e acesso a arquivos precisam das permissões e salvaguardas próprias do aplicativo.
- O instalador usa `ollama pull` e `ollama create`; confira se o Ollama está instalado e em execução.
- O modelo 7B pode não caber integralmente nos 4 GB de VRAM citados para este computador. O Ollama pode usar memória RAM, com impacto variável na velocidade. A variante 3B é uma alternativa menor.

## Instalação manual

```powershell
ollama pull qwen2.5-coder:7b
ollama create nous -f Modelfile
ollama run nous
```

Para a variante menor, use `Modelfile-3B` e o nome `nous:3b`:

```powershell
ollama pull qwen2.5-coder:3b
ollama create nous:3b -f Modelfile-3B
ollama run nous:3b
```

