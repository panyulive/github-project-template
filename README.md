# GitHub プロジェクト管理テンプレート

GitHub Issues と GitHub Projects を使用したプロジェクト管理システムのテンプレートです。
新しいプロジェクトを開始する際に、このテンプレートをコピーして使用することで、すぐに整理されたプロジェクト管理環境を構築できます。

## 特徴

- **📝 Issue テンプレート**: バグ報告、機能追加、タスク管理の3種類
- **🏷️ ラベルシステム**: タイプ、優先度、ステータス、カテゴリ、機能領域の体系的なラベル
- **📋 Pull Request テンプレート**: チェックリスト形式で漏れのないレビューを実現
- **🎯 GitHub Projects ガイド**: カンバンボード形式のプロジェクト管理設定手順
- **🤖 自動セットアップスクリプト**: プロジェクト名を入力するだけで自動設定

## クイックスタート

### 方法1: このテンプレートを新しいプロジェクトにコピー

```bash
# 新しいプロジェクトに .github ディレクトリをコピー
cp -r /path/to/github-project-template/.github /path/to/your-project/

# setup.sh もコピー
cp /path/to/github-project-template/setup.sh /path/to/your-project/

# プロジェクトディレクトリに移動
cd /path/to/your-project

# セットアップスクリプトを実行
./setup.sh
```

### 方法2: GitHub Template Repository として使用

1. このリポジトリをGitHubにプッシュ
2. リポジトリの **Settings** → **Template repository** にチェック
3. 新しいプロジェクト作成時に **Use this template** を選択

## セットアップ手順

### 1. セットアップスクリプトの実行

```bash
./setup.sh
```

スクリプトが以下を対話的に設定します：
- プロジェクト名
- GitHubリポジトリ名
- GitHubユーザー名/組織名

すべてのプレースホルダー（`{{PROJECT_NAME}}` など）が自動的に置換されます。

### 2. 機能領域ラベルのカスタマイズ

プロジェクトの特性に合わせて機能領域ラベルをカスタマイズしてください：

**編集するファイル:**
- `.github/scripts/setup-labels.sh` (46-58行目)
- `.github/labels.md` (機能領域セクション)

**カスタマイズ例:**

```bash
# 在庫管理アプリの場合
gh label create "area: 在庫管理" --color "c5def5" --description "在庫管理機能" --force
gh label create "area: マップ表示" --color "c5def5" --description "フロアマップ表示機能" --force
gh label create "area: 認証・権限" --color "c5def5" --description "認証・権限管理" --force

# ECサイトの場合
gh label create "area: 商品管理" --color "c5def5" --description "商品管理機能" --force
gh label create "area: 注文処理" --color "c5def5" --description "注文処理機能" --force
gh label create "area: 決済" --color "c5def5" --description "決済機能" --force
gh label create "area: 配送管理" --color "c5def5" --description "配送管理機能" --force
```

### 3. ラベルの一括作成

```bash
# GitHub CLIで認証（初回のみ）
gh auth login

# ラベルを一括作成
.github/scripts/setup-labels.sh
```

### 4. GitHub Projects の作成

詳細は `.github/GITHUB_PROJECTS_SETUP.md` を参照してください。

**簡易手順:**
1. GitHubリポジトリの **Projects** タブに移動
2. **New project** → **Board** テンプレートを選択
3. カラムを設定: Backlog / Ready / In Progress / In Review / Done
4. ワークフローを自動化

### 5. 変更をコミット

```bash
git add .github/ setup.sh
git commit -m "docs: GitHub プロジェクト管理システムをセットアップ"
git push
```

## 含まれているテンプレート

### Issue テンプレート

#### 1. バグ報告 (bug_report.yml)
- バグの説明と再現手順
- 期待される動作 vs 実際の動作
- 重要度の選択
- 環境情報
- 自動ラベル: `bug`, `要調査`

#### 2. 機能追加 (feature_request.yml)
- 解決したい課題
- 提案する解決策
- 優先度とカテゴリ
- 期待される効果
- 自動ラベル: `enhancement`, `要検討`

#### 3. タスク (task.yml)
- タスクの目的と詳細
- チェックリスト
- タスクタイプと見積もり時間
- 依存関係
- 自動ラベル: `task`

### Pull Request テンプレート

包括的なチェックリストを含む：
- コード品質
- テスト
- ドキュメント
- データベース
- セキュリティ
- パフォーマンス

## ラベル体系

### タイプ
`bug` | `enhancement` | `task` | `documentation` | `refactoring` | `testing`

### 優先度
`priority: low` | `priority: medium` | `priority: high` | `priority: critical`

### ステータス
`要調査` | `要検討` | `作業中` | `レビュー待ち` | `保留` | `duplicate` | `wontfix`

### カテゴリ
`category: frontend` | `category: backend` | `category: database` | `category: ui/ux` | `category: security` | `category: performance` | `category: mobile`

### 機能領域
プロジェクト固有（カスタマイズ必須）

詳細は `.github/labels.md` を参照してください。

## ファイル構成

```
.
├── README.md                        # このファイル
├── setup.sh                         # セットアップスクリプト
└── .github/
    ├── ISSUE_TEMPLATE/
    │   ├── bug_report.yml          # バグ報告テンプレート
    │   ├── feature_request.yml     # 機能追加テンプレート
    │   ├── task.yml                # タスクテンプレート
    │   └── config.yml              # テンプレート設定
    ├── scripts/
    │   └── setup-labels.sh         # ラベル一括設定スクリプト
    ├── GITHUB_PROJECTS_SETUP.md    # GitHub Projects設定ガイド
    ├── labels.md                    # ラベル定義とドキュメント
    ├── pull_request_template.md    # PRテンプレート
    └── README.md                    # .githubディレクトリのガイド
```

## カスタマイズガイド

### プロジェクトタイプ別の推奨設定

#### Webアプリケーション
```
機能領域: ユーザー管理, 認証, ダッシュボード, 設定, API
カテゴリ: frontend, backend, database, ui/ux
```

#### モバイルアプリ
```
機能領域: ホーム画面, プロフィール, 通知, 設定, オフライン機能
カテゴリ: mobile, backend, ui/ux, performance
```

#### API/バックエンド
```
機能領域: エンドポイント, 認証, データ処理, 外部連携
カテゴリ: backend, database, security, performance
```

#### SaaS
```
機能領域: ユーザー管理, 課金, 分析, 組織管理, API
カテゴリ: frontend, backend, database, security, performance
```

### Issue テンプレートのカスタマイズ

`.github/ISSUE_TEMPLATE/` 内のファイルを編集：

```yaml
# カテゴリの選択肢を変更
- type: dropdown
  id: category
  attributes:
    label: カテゴリ
    options:
      - あなたのカテゴリ1
      - あなたのカテゴリ2
      - あなたのカテゴリ3
```

### PR テンプレートのカスタマイズ

`.github/pull_request_template.md` を編集して、プロジェクト固有のチェックリストを追加：

```markdown
### あなたのプロジェクト固有のチェック
- [ ] カスタムチェック項目1
- [ ] カスタムチェック項目2
```

## 便利なコマンド

```bash
# Issue一覧
gh issue list

# ラベルでフィルタ
gh issue list --label "bug,priority: high"

# 自分のIssue
gh issue list --assignee @me

# Issue作成
gh issue create --title "タイトル" --body "内容" --label "bug,priority: high"

# PR作成
gh pr create --fill

# PRレビュー
gh pr review 123 --approve
```

## トラブルシューティング

### セットアップスクリプトが動かない

```bash
# 実行権限を確認
chmod +x setup.sh

# シェルを確認（bash推奨）
bash setup.sh
```

### ラベルが作成できない

```bash
# GitHub CLI認証を確認
gh auth status

# 再認証
gh auth login
```

### テンプレートが表示されない

1. `.github/ISSUE_TEMPLATE/` の配置を確認
2. YAMLファイルの構文エラーを確認
3. GitHubにプッシュ後、ブラウザでアクセス

## ライセンス

MIT License - 自由に使用、改変、配布できます。

## コントリビューション

改善提案やバグ報告は Issue でお願いします。

## 参考リンク

- [GitHub Issues Documentation](https://docs.github.com/en/issues)
- [GitHub Projects Documentation](https://docs.github.com/en/issues/planning-and-tracking-with-projects)
- [GitHub CLI Documentation](https://cli.github.com/manual/)
- [Issue Form Schema](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms)

---

**Happy Project Management! 🚀**
