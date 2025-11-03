# GitHub Projects 設定ガイド

このドキュメントでは、{{REPO_NAME}} プロジェクトのタスク管理にGitHub Projectsを設定する手順を説明します。

## 概要

GitHub Projectsを使用することで、Issueとプルリクエストをカンバンボード形式で視覚的に管理できます。

## プロジェクトボードの作成

### 1. 新しいプロジェクトを作成

1. GitHubリポジトリのページに移動
2. 上部メニューの **Projects** タブをクリック
3. **New project** ボタンをクリック
4. テンプレートを選択:
   - **Board** を選択（カンバンボード形式）
   - または **Table** を選択（テーブル形式）
   - 推奨: **Board** テンプレート

### 2. プロジェクト情報を入力

- **Project name**: `{{PROJECT_NAME}}開発`
- **Description**: `{{PROJECT_NAME}}の機能開発とバグ修正を管理するプロジェクトボード`
- **Visibility**: `Private`（チーム内のみ）または `Public`（公開）

### 3. プロジェクトボードの列を設定

デフォルトで以下の列が作成されますが、カスタマイズ可能です：

#### 推奨カラム構成

| カラム名 | 説明 | 自動化設定 |
|---------|------|-----------|
| 📋 Backlog | まだ着手していないタスク | 新規Issueは自動的にここへ |
| 🎯 Ready | 着手準備が整ったタスク | - |
| 🚧 In Progress | 現在作業中のタスク | PR作成時に自動移動 |
| 👀 In Review | レビュー待ちのタスク | レビュー依頼時に自動移動 |
| ✅ Done | 完了したタスク | Issue/PRクローズ時に自動移動 |

#### カラムの追加・編集方法

1. プロジェクトボードの右上の **⋮** をクリック
2. **Settings** を選択
3. **Fields** セクションで列を追加・編集

### 4. フィールドのカスタマイズ

プロジェクトには追加のフィールドを設定できます：

#### 推奨フィールド

1. **Status**（デフォルト）
   - Backlog / Ready / In Progress / In Review / Done

2. **Priority**（追加推奨）
   - Type: Single select
   - Options: 低 / 中 / 高 / 緊急

3. **Size/Estimate**（追加推奨）
   - Type: Single select
   - Options: XS（< 1h）/ S（1-2h）/ M（半日）/ L（1日）/ XL（2-3日）/ XXL（1週間以上）

4. **Sprint**（追加推奨）
   - Type: Iteration
   - Duration: 2週間
   - Start date: プロジェクト開始日

5. **Category**（追加推奨）
   - Type: Single select
   - Options: Frontend / Backend / Database / UI/UX / Mobile / Infrastructure

## 自動化の設定

### 1. ワークフロー自動化

1. プロジェクトボードで **⋮** → **Workflows** をクリック
2. 以下の自動化を有効にする：

#### Item added to project
```
When: Issue or PR is added to project
Then: Set status to "Backlog"
```

#### Item closed
```
When: Issue or PR is closed
Then: Set status to "Done"
```

#### Item reopened
```
When: Issue or PR is reopened
Then: Set status to "Backlog"
```

#### Pull request merged
```
When: PR is merged
Then: Set status to "Done"
```

### 2. GitHub Actionsによる自動化（オプション）

より高度な自動化が必要な場合は、`.github/workflows/project-automation.yml` を作成：

```yaml
name: Project Automation

on:
  issues:
    types: [opened, reopened, closed]
  pull_request:
    types: [opened, review_requested, closed]

jobs:
  add-to-project:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/add-to-project@v0.5.0
        with:
          project-url: https://github.com/users/YOUR_USERNAME/projects/PROJECT_NUMBER
          github-token: ${{ secrets.GITHUB_TOKEN }}
```

## Issueとプロジェクトの連携

### 手動でIssueをプロジェクトに追加

1. Issueのページを開く
2. 右サイドバーの **Projects** セクションを見つける
3. プロジェクト名を選択
4. ステータスを選択（任意）

### 自動でIssueをプロジェクトに追加

Issue テンプレートに以下を追加することで、新規Issueを自動的にプロジェクトに追加できます：

```yaml
# .github/ISSUE_TEMPLATE/bug_report.yml
projects: ["YOUR_USERNAME/PROJECT_NUMBER"]
```

ただし、現在は手動設定の方が確実です。

## プロジェクトボードの使い方

### 日々の運用フロー

1. **朝のスタンドアップ**
   - Backlogから今日着手するタスクをReadyへ移動
   - In Progressのタスクを確認
   - ブロッカーがないか確認

2. **タスク着手時**
   - BacklogまたはReadyからIn Progressへ移動
   - 自分をアサイン

3. **レビュー依頼時**
   - In ProgressからIn Reviewへ移動
   - レビュアーをアサイン

4. **タスク完了時**
   - Issueをクローズ（自動的にDoneへ移動）

### ビューのカスタマイズ

プロジェクトでは複数のビューを作成できます：

1. **Board View（カンバン）**
   - デフォルトのビュー
   - ステータス別に視覚化

2. **Table View（テーブル）**
   - すべてのフィールドを一覧表示
   - 並び替え・フィルタリングが容易

3. **カスタムビューの例**
   - **今週のタスク**: Sprint = 現在 でフィルタ
   - **優先度高**: Priority = 高 または 緊急 でフィルタ
   - **バグ一覧**: Label = bug でフィルタ
   - **自分のタスク**: Assignee = @me でフィルタ

#### ビューの作成方法

1. プロジェクトボードの左上の **+ New view** をクリック
2. ビュー名を入力
3. Layout を選択（Board / Table / Roadmap）
4. **Filter** を設定してカスタマイズ

## マイルストーンとの連携

プロジェクトの大きな目標はマイルストーンで管理することを推奨します：

### マイルストーンの作成

1. GitHubリポジトリの **Issues** タブに移動
2. **Milestones** をクリック
3. **New milestone** をクリック
4. 例：
   - `v1.0 - MVP リリース`
   - `v1.1 - モバイル最適化`
   - `v2.0 - マルチテナント対応`

### Issueとマイルストーンのリンク

各Issueに適切なマイルストーンを設定することで、リリースごとの進捗を追跡できます。

## プロジェクト管理のベストプラクティス

### 1. Issueの粒度

- **1つのIssue = 1つの明確なタスク**
- 大きすぎるタスクは複数のIssueに分割
- 見積もり: 理想的には1日以内で完了できるサイズ

### 2. ラベルの活用

- Issueには必ず適切なラベルを付与
- プロジェクトボードでラベルによるフィルタリングが可能

### 3. 定期的なレビュー

- **週次レビュー**: Backlogの整理とプライオリティ付け
- **スプリントレビュー**: 完了したタスクの確認と次のスプリント計画

### 4. コミュニケーション

- Issue内でのコメントで進捗を共有
- ブロッカーがある場合は早めに報告
- 完了時にはクローズ前に簡単なサマリーを記載

### 5. 進捗の可視化

- Insights機能で進捗を可視化
- バーンダウンチャートでスプリントの進捗を追跡

## トラブルシューティング

### Issueが自動的にプロジェクトに追加されない

- ワークフロー自動化が有効になっているか確認
- リポジトリの設定でGitHub Actionsが有効か確認

### プロジェクトボードが表示されない

- プロジェクトの可視性設定を確認
- リポジトリへのアクセス権限を確認

### カラムの移動が反映されない

- ブラウザのキャッシュをクリア
- ページをリロード

## 参考リンク

- [GitHub Projects Documentation](https://docs.github.com/en/issues/planning-and-tracking-with-projects)
- [GitHub Projects Best Practices](https://docs.github.com/en/issues/planning-and-tracking-with-projects/learning-about-projects/best-practices-for-projects)
- [GitHub Actions for Projects](https://github.com/actions/add-to-project)
