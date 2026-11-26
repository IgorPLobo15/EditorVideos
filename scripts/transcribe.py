"""Transcreve um video/audio e gera palavras com timestamps para o HyperFrames."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from faster_whisper import WhisperModel


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("input", type=Path, help="Video ou audio de entrada")
    parser.add_argument("--output", type=Path, help="JSON de saida")
    parser.add_argument("--model", default="small", help="Modelo Whisper (padrao: small)")
    parser.add_argument("--language", default="pt", help="Idioma (padrao: pt)")
    args = parser.parse_args()

    if not args.input.is_file():
        parser.error(f"Arquivo nao encontrado: {args.input}")

    output = args.output or args.input.with_suffix(".words.json")
    model = WhisperModel(args.model, device="cpu", compute_type="int8")
    segments, info = model.transcribe(
        str(args.input),
        language=args.language,
        vad_filter=True,
        word_timestamps=True,
    )

    words = []
    text = []
    for segment in segments:
        text.append(segment.text.strip())
        for word in segment.words or []:
            value = word.word.strip()
            if value:
                words.append(
                    {
                        "text": value,
                        "start": round(word.start, 3),
                        "end": round(word.end, 3),
                        "probability": round(word.probability, 4),
                    }
                )

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(
        json.dumps(
            {
                "language": info.language,
                "duration": round(info.duration, 3),
                "text": " ".join(text),
                "words": words,
            },
            ensure_ascii=False,
            indent=2,
        ),
        encoding="utf-8",
    )
    print(f"Transcricao salva em {output}")


if __name__ == "__main__":
    main()

