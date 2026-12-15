---
name: koma-swarm
description: Koma 上で複数エージェントを並列・協調実行（worktree 分離・ワーカー起動・統合）するときに使う。
---

# Koma Swarm

Coordinator は計画・指示・監視・統合に専念し、個別の調査や実装はワーカーへ委譲する。
コンテキストとトークンの効率を意識し、親の文脈を保ったまま性能向上とコスト削減を図る。

- Koma 操作は `koma`、worktree 操作は `worktree-switch` / `worktree-finish`、結果共有は `surface` スキルを使う。
- ワーカーにはタスクの重さに応じた軽量・適切なモデルを選ぶ。
- 指示書には対象パス・要点・完了条件だけを書く。

## 手順

1. **台帳を用意する**
   `/tmp/koma-swarm-<id>/` に [board.md](assets/board.md) をコピーし、ゴールと担当を定義する。

2. **必要に応じて作業ディレクトリを分ける**
   複数ワーカーが同じリポジトリで並列編集するときや、現在の作業ツリーから分離したいときは `worktree-switch` 等で worktree を分ける。
   単独編集や読み取り専用の調査・レビューは対象に応じた適切なディレクトリを使う。

3. **指示書経由でワーカーを起動する**
   各ワーカーの指示書（`brief-<name>.md`）に専用出力先（`out-<name>.md`）を書き、`koma terminal new` で対話モードのまま起動する。
   取得した `koma_id` を `board.md` に記録する。
   同じ作業の続行・追加依頼では、`board.md` の既存 Koma を `koma terminal send` / `press` で再利用する。

4. **全ワーカーの完了まで監視・介入する**
   `koma status wait` で完了または要介入まで待機する（`idle` に戻る CLI は `--state idle,done,blocked,error` を指定する）。
   詳細確認や介入が必要なときだけ `koma terminal text --lines 20` を見て、`koma terminal send` / `press` を送る。
   全ワーカーの完了と出力を確認してから次へ進む。

5. **統合して結果を共有する**
   `out-<name>.md` や worktree の変更を統合し、`surface` で全体結果と各 `koma_id` を共有する。
   ワーカーの Koma は観測用に開いたまま残し、ユーザの確認後に `koma close` で片付ける。
