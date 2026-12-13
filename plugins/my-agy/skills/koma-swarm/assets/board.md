# Swarm Board: <!-- タイトル -->

- **Goal**: <!-- 全体のゴール・完了条件 -->
- **Repository**: `<!-- repo path -->`
- **Coordinator**: <!-- 親ハーネス名 -->

## Workers

| Name | Harness / Model | Koma ID | Workdir | Brief | Output |
|---|---|---|---|---|---|
| worker-1 | | | | `brief-worker-1.md` | `out-worker-1.md` |

## Notes

- ワーカーの稼働状態は `koma status list --koma <id> --json` で確認する。
- 各ワーカーは競合を避けるため、自分の `Output` ファイルに結果・要点を書き出す。
