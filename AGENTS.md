# Regras obrigatorias de edicao

Estas regras valem para todo video criado ou editado neste repositorio.

## Objetivo

Entregar videos dinamicos, limpos e profissionais usando FFmpeg, Whisper e HyperFrames, sem alterar o sentido da fala.

## Fluxo obrigatorio

1. Preserve o arquivo bruto. Trabalhe sempre em uma copia dentro de `work/<nome-do-video>/`.
2. Analise o video inteiro antes de editar.
3. Use FFmpeg para remover silencios desnecessarios. Preserve pausas curtas que deixam a fala natural; nao corte respiracoes ou finais de palavras.
4. Use Whisper com timestamps por palavra para transcrever o audio.
5. Revise a transcricao e corte erros de fala, repeticoes acidentais, falsos comecos e trechos em que o apresentador se corrige. Nunca remova uma frase correta apenas para encurtar o video.
6. Corrija manualmente nomes proprios, numeros e termos tecnicos na transcricao.
7. Crie legendas sincronizadas palavra por palavra, no centro da tela, com alto contraste e margem segura. Destaque a palavra falada sem cobrir rosto, produto ou informacao importante.
8. Use HyperFrames para aplicar zooms suaves, textos animados e efeitos sonoros apenas nos momentos importantes: gancho inicial, mudanca de assunto, dado relevante, chamada para acao ou punchline.
9. Evite excesso de efeitos. Cada zoom, texto ou som deve reforcar o conteudo.
10. Normalize o audio, evite clipping e mantenha musica/efeitos abaixo da voz.
11. Revise o render inteiro, conferindo cortes, sincronismo, ortografia, enquadramento e volume antes de entregar.

## Padrao visual inicial

- Formato: manter o original, salvo pedido diferente.
- Legenda: uma palavra ou pequeno grupo por vez, centralizada.
- Texto: grande, legivel, com contorno ou fundo que garanta contraste.
- Zoom: suave e curto; nunca aplicar em todos os cortes.
- Efeitos sonoros: discretos e sincronizados com eventos visuais relevantes.
- Cortes: ritmo agil, mas sem deixar a fala artificial.

## Excecao para o video de teste do HyperFrames

Somente no video curto de teste criado do zero para validar o HyperFrames, coloque a legenda no rodape, centralizada horizontalmente e dentro da margem segura. Sincronize a legenda palavra por palavra e destaque a palavra falada, mantendo as demais legiveis. Esta excecao substitui a posicao central do item 7 apenas nesse teste. Nos demais videos, inclusive nos tutoriais reais, mantenha o padrao visual acima.

## Dados e versionamento

Nunca adicionar ao Git videos brutos, renders, audios, transcricoes geradas, modelos de IA, caches ou credenciais. Versionar somente codigo, configuracoes, templates e documentacao.

