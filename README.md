# EditorVideos

Base reutilizavel para editar videos localmente com:

- **FFmpeg**: cortes, conversao, audio e renderizacao;
- **Faster Whisper**: transcricao local com timestamps por palavra;
- **HyperFrames**: zooms, textos animados, legendas, efeitos sonoros e render final.

O GitHub guarda somente ferramentas e instrucoes. Videos brutos, renders, audios e transcricoes geradas sao bloqueados pelo `.gitignore`.

## Requisitos

- Windows 10/11 com PowerShell e `winget`;
- Node.js 22 ou superior;
- aproximadamente 3 GB livres para dependencias, navegador e o primeiro modelo do Whisper.

## Instalacao no Windows

```powershell
git clone https://github.com/IgorPLobo15/EditorVideos.git
cd EditorVideos
npm run setup
npm run doctor
```

O setup instala FFmpeg (quando necessario), Python 3.12, Faster Whisper, HyperFrames, o navegador de renderizacao e as skills do HyperFrames.

No macOS ou Linux, instale antes `ffmpeg`, Node.js 22+ e Python 3.9 a 3.13. Depois execute:

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
npm install
npx hyperframes browser ensure
npx hyperframes skills update
npx hyperframes doctor
```

## Criar uma edicao

```powershell
npm run new -- meu-video
```

Coloque o material dentro de `work/meu-video/`. Essa pasta e todo conteudo de video/audio ficam fora do Git.

Gere a transcricao palavra por palavra:

```powershell
.\.venv\Scripts\python.exe scripts\transcribe.py "work\meu-video\entrada.mp4"
```

O arquivo `entrada.words.json` pode ser usado pelo HyperFrames para construir a legenda sincronizada. O modelo `small` e baixado automaticamente na primeira execucao. Para um computador mais potente, use `--model medium`.

Depois, abra o projeto criado:

```powershell
cd work\meu-video
npx hyperframes preview
```

Para renderizar:

```powershell
npx hyperframes render -o output.mp4
```

As regras que qualquer agente deve seguir estao em [AGENTS.md](AGENTS.md): remover silencios desnecessarios e erros de fala, revisar a transcricao, usar legenda central palavra por palavra e aplicar zoom/texto/som somente em momentos importantes.

## Atualizacoes

As versoes estao fixadas em `package.json` e `requirements.txt`. Antes de atualizar, confira a compatibilidade:

```powershell
npm run hyperframes:update
```


