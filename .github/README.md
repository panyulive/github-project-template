# GitHub プロジェクト管理システム

このディレクトリには、{{REPO_NAME}} プロジェクトのGitHub Issues と GitHub Projects を使用したプロジェクト管理システムの設定ファイルが含まれています。

## 📁 ディレクトリ構成

```
.github/
├── ISSUE_TEMPLATE/              # Issueテンプレート
│   ├── bug_report.yml          # バグ報告テンプレート
│   ├── feature_request.yml     # 機能追加テンプレート
│   ├── task.yml                # タスク管理テンプレート
│   └── config.yml              # テンプレート設定
├── scripts/                     # 自動化スクリプト
│   └── setup-labels.sh         # ラベル一括設定スクリプト
├── GITHUB_PROJECTS_SETUP.md    # GitHub Projects設定ガイド
├── labels.md                    # ラベル定義と設定方法
├── pull_request_template.md    # Pull Requestテンプレート
└── README.md                    # このファイル
```

## 🚀 クイックスタート

### 1. ラベルの設定

プロジェクト管理に必要なラベルを一括で設定します。

```bash
# GitHub CLIがインストールされていることを確認
gh --version

# リポジトリのディレクトリに移動
cd /path/to/{{REPO_NAME}}

# ラベル設定スクリプトを実行
.github/scripts/setup-labels.sh
```

または、手動で設定する場合は [labels.md](.github/labels.md) を参照してください。

### 2. GitHub Projectsの設定

プロジェクトボードを作成してタスクを視覚的に管理します。

詳細な手順は [GITHUB_PROJECTS_SETUP.md](.github/GITHUB_PROJECTS_SETUP.md) を参照してください。

#### 簡易手順:

1. GitHubリポジトリの **Projects** タブに移動
2. **New project** をクリック
3. **Board** テンプレートを選択
4. プロジェクト名: `{{PROJECT_NAME}}開発`
5. カラムを設定: Backlog → Ready → In Progress → In Review → Done

### 3. Issueの作成

新しいIssueを作成する際は、適切なテンプレートを使用してください。

1. GitHubリポジトリの **Issues** タブに移動
2. **New issue** をクリック
3. 適切なテンプレートを選択:
   - **バグ報告**: システムに問題がある場合
   - **機能追加**: 新しい機能を提案する場合
   - **タスク**: 開発作業を管理する場合

### 4. Pull Requestの作成

Pull Requestを作成すると、自動的にテンプレートが適用されます。

```bash
# 変更をコミット
git add .
git commit -m "feat: 新機能の実装"

# ブランチをプッシュ
git push origin feature/your-feature

# PRを作成（GitHub CLIを使用）
gh pr create --fill
```

テンプレートに従って必要な情報を記入してください。

## 📋 Issue テンプレート

### バグ報告 (bug_report.yml)

バグや不具合を報告する際に使用します。

**含まれる情報:**
- バグの説明
- 再現手順
- 期待される動作 vs 実際の動作
- 重要度
- 環境情報
- スクリーンショット

### 機能追加 (feature_request.yml)

新しい機能や改善を提案する際に使用します。

**含まれる情報:**
- 解決したい課題
- 提案する解決策
- 代替案
- 優先度
- カテゴリ
- 期待される効果

### タスク (task.yml)

開発タスクや作業項目を管理する際に使用します。

**含まれる情報:**
- タスクの目的
- 詳細説明
- チェックリスト
- タスクタイプ
- 見積もり時間
- 依存関係

## 🏷️ ラベルシステム

プロジェクトでは以下のカテゴリのラベルを使用します：

### タイプラベル
- `bug` - バグや不具合
- `enhancement` - 新機能や機能改善
- `task` - 開発タスク
- `documentation` - ドキュメント
- `refactoring` - リファクタリング
- `testing` - テスト

### 優先度ラベル
- `priority: low` - 優先度: 低
- `priority: medium` - 優先度: 中
- `priority: high` - 優先度: 高
- `priority: critical` - 優先度: 緊急

### ステータスラベル
- `要調査` - 調査が必要
- `要検討` - 検討が必要
- `作業中` - 現在作業中
- `レビュー待ち` - レビュー待ち
- `保留` - 保留中

### カテゴリラベル
- `category: frontend` - フロントエンド
- `category: backend` - バックエンド
- `category: database` - データベース
- `category: ui/ux` - UI/UX
- `category: security` - セキュリティ
- `category: performance` - パフォーマンス
- `category: mobile` - モバイル

### 機能領域ラベル
- `area: 在庫管理` - 在庫管理機能
- `area: マップ表示` - フロアマップ表示
- `area: 認証・権限` - 認証・権限管理
- `area: データ管理` - データ管理
- `area: 位置確認` - 位置確認

詳細は [labels.md](.github/labels.md) を参照してください。

## 🔄 ワークフロー

### Issue → 開発 → PR → マージのフロー

```mermaid
graph LR
    A[Issue作成] --> B[Backlogに追加]
    B --> C[着手準備]
    C --> D[In Progress]
    D --> E[実装 & コミット]
    E --> F[PR作成]
    F --> G[In Review]
    G --> H{レビュー}
    H -->|承認| I[マージ]
    H -->|修正依頼| E
    I --> J[Done]
    J --> K[Issueクローズ]
```

### 日々の運用

1. **朝**: Backlogから今日のタスクをReadyへ
2. **着手時**: ReadyからIn Progressへ移動、自分をアサイン
3. **実装**: ブランチを作成して実装
4. **PR作成**: テンプレートに従ってPR作成
5. **レビュー**: In Reviewへ移動、レビュアーをアサイン
6. **マージ**: 承認後にマージ、自動的にDoneへ
7. **クローズ**: 関連Issueをクローズ

## 🛠️ 便利なコマンド

### GitHub CLI を使用したコマンド

```bash
# Issue一覧を表示
gh issue list

# 特定のラベルでフィルタ
gh issue list --label "bug"

# Issueを作成
gh issue create --title "バグ: ログインできない" --body "詳細..." --label "bug,priority: high"

# PR一覧を表示
gh pr list

# PRを作成
gh pr create --title "feat: 新機能追加" --body "詳細..."

# PRをレビュー
gh pr review 123 --approve
gh pr review 123 --request-changes --body "修正が必要です"

# PRをマージ
gh pr merge 123 --squash
```

### プロジェクト管理

```bash
# プロジェクト一覧
gh project list

# IssueをProjectに追加
gh project item-add PROJECT_NUMBER --owner OWNER --url ISSUE_URL
```

## 📊 進捗管理

### GitHub Projects のInsights機能

プロジェクトボードの **Insights** タブで以下を確認できます：

- **バーンダウンチャート**: スプリントの進捗
- **速度チャート**: チームの生産性
- **累積フローダイアグラム**: ボトルネックの特定

### レポート作成

定期的に以下を確認・報告：

1. **完了したタスク数** (Done カラム)
2. **進行中のタスク** (In Progress)
3. **ブロッカー** (保留中のIssue)
4. **次のスプリントの計画** (Backlog)

## 🔧 トラブルシューティング

### よくある問題と解決方法

#### 1. ラベルが作成できない

```bash
# GitHub CLIで認証を確認
gh auth status

# 再認証
gh auth login
```

#### 2. Issueが自動的にプロジェクトに追加されない

- プロジェクトのワークフロー自動化を確認
- リポジトリの設定でGitHub Actionsが有効か確認

#### 3. テンプレートが表示されない

- `.github/ISSUE_TEMPLATE/` の配置を確認
- YAMLファイルの構文エラーを確認
- ブラウザのキャッシュをクリア

## 📚 参考資料

- [GitHub Issues Documentation](https://docs.github.com/en/issues)
- [GitHub Projects Documentation](https://docs.github.com/en/issues/planning-and-tracking-with-projects)
- [GitHub CLI Documentation](https://cli.github.com/manual/)
- [Issue Templates Syntax](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms)

## 💡 Tips

### Issue作成時のベストプラクティス

1. **明確なタイトル**: 何の問題/タスクかすぐわかるように
2. **適切なラベル**: 必ず type と priority は設定
3. **関連Issueのリンク**: 依存関係を明確に
4. **スクリーンショット**: UI関連は必ず添付
5. **期待される結果**: 何ができれば完了か明確に

### PR作成時のベストプラクティス

1. **小さく分ける**: 1PRは1機能に
2. **テストを含める**: 新規コードは必ずテスト
3. **セルフレビュー**: 提出前に自分で確認
4. **わかりやすい説明**: なぜこの変更が必要か
5. **スクリーンショット**: UI変更は Before/After を

## 🤝 コントリビューション

プロジェクト管理システムの改善提案は歓迎します！

1. このドキュメントやテンプレートの改善案があれば Issue を作成
2. 新しいラベルやテンプレートの追加提案も歓迎
3. ワークフロー自動化のアイデアも募集中

---

**最終更新**: 2025-01-03
**バージョン**: 1.0.0
