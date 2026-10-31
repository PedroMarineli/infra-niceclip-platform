# infra-niceclip-platform 🛠️

Repositório de infraestrutura e orquestração da **NiceClip v4.0**, gerenciando a topologia de microsserviços (`<linguagem>-niceclip-<funcao>`), banco de dados PostgreSQL, broker Redis (Filas KEDA + Pub/Sub) e volumes compartilhados de mídia.

## Repositórios Orquestrados

1. **`go-niceclip-pkg`**: Pacote compartilhado em Go (Modelos, Persistência, Broker Redis RESP/PubSub, Streaming HTTP 206 e WebSocket RFC 6455).
2. **`go-niceclip-gateway`**: API Gateway REST, Streaming de vídeo HTTP 206 (`Range`), Hub WebSocket e Observabilidade.
3. **`go-niceclip-render`**: Motor de renderização vertical 9:16 com FFmpeg GPU e gerador de legendas `.ass` karaokê.
4. **`go-niceclip-ingest`**: Download `yt-dlp` com cache SHA-256, extração de áudio WAV 16kHz e análise acústica RMS (PCM 16-bit).
5. **`go-niceclip-curator`**: Algoritmo `ViralScorer` multimodal, Boundary Snapping, NMS e clientes concorrentes de LLM.
6. **`py-niceclip-ai`**: Worker neural isolado em Python para transcrição (**Faster-Whisper** + Silero VAD) e visão computacional (**OpenCV** Facecam + Motion Map).
7. **`flutter-niceclip-studio`**: Aplicativo NLE multiplataforma (Desktop / Web / Mobile) em Flutter.

## Como Executar

### 1. Subir apenas Infra Base + Gateway (Passo 1)
```bash
docker compose up --build -d postgres redis go-niceclip-gateway
```

### 2. Subir Stack Completa com Todos os Workers
```bash
docker compose --profile full up --build -d
```

