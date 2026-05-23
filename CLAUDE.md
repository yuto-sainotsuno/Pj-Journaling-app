# Pj-Journaling-app（プロジェクト固有コンテキスト）

## このファイルの役割
Claude Codeが自動で読み込むプロジェクト固有のコンテキスト。
グローバル設定（~/.claude/CLAUDE.md）の上に重ねて使う。

---

## プロジェクト概要
→ `.cdlc/stack.md` を参照
→ 詳細な方向性は `context/generate/project-vision.md` を参照

現在フェーズ: **BOOTSTRAPPING**（技術スタック・方向性未決定）

---

## プロジェクト固有のルール

（技術スタック確定後に記入する）

---

## CDLCワークフロー（このプロジェクトでの運用）

### セッション開始時
1. `context/generate/project-vision.md` で最新の方向性を確認
2. `context/generate/decision-log.md` で過去の意思決定を確認
3. 大きなタスク前は `bin/cdlc` を使うか、`context/evaluate/pre-task-eval.md` を参照

### セッション終了時
- `.cdlc/log.md` にObserve記録を追記（または `bin/cdlc` が自動でプロンプト）
- 意思決定は `context/generate/decision-log.md` に追記

---

## コンテキストファイル

| ファイル | 用途 |
|---|---|
| `.cdlc/stack.md` | 技術スタック |
| `.cdlc/log.md` | Observeログ（プロジェクト固有） |
| `context/generate/project-vision.md` | アプリの目的・ゴール |
| `context/generate/decision-log.md` | 意思決定記録 |
