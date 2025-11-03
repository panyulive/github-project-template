# GitHub ラベル設定

このファイルには、{{PROJECT_NAME}} プロジェクトで使用するGitHub Issuesのラベル定義が記載されています。

## ラベル一覧

### タイプ（Type）

| ラベル名 | 色 | 説明 |
|---------|-----|------|
| `bug` | `#d73a4a` | バグや不具合 |
| `enhancement` | `#a2eeef` | 新機能や機能改善 |
| `task` | `#0075ca` | 開発タスクや作業項目 |
| `documentation` | `#0075ca` | ドキュメントの追加・更新 |
| `refactoring` | `#d4c5f9` | コードのリファクタリング |
| `testing` | `#c5def5` | テストの追加・改善 |

### 優先度（Priority）

| ラベル名 | 色 | 説明 |
|---------|-----|------|
| `priority: low` | `#d4edda` | 優先度: 低 |
| `priority: medium` | `#fff3cd` | 優先度: 中 |
| `priority: high` | `#f8d7da` | 優先度: 高 |
| `priority: critical` | `#d73a4a` | 優先度: 緊急 |

### ステータス（Status）

| ラベル名 | 色 | 説明 |
|---------|-----|------|
| `要調査` | `#fbca04` | 調査が必要 |
| `要検討` | `#fbca04` | 検討が必要 |
| `作業中` | `#0e8a16` | 現在作業中 |
| `レビュー待ち` | `#d876e3` | レビュー待ち |
| `保留` | `#ffffff` | 保留中 |
| `duplicate` | `#cfd3d7` | 重複 |
| `wontfix` | `#ffffff` | 修正しない |

### カテゴリ（Category）

| ラベル名 | 色 | 説明 |
|---------|-----|------|
| `category: frontend` | `#1d76db` | フロントエンド関連 |
| `category: backend` | `#5319e7` | バックエンド関連 |
| `category: database` | `#c2e0c6` | データベース関連 |
| `category: ui/ux` | `#e99695` | UI/UX関連 |
| `category: security` | `#d73a4a` | セキュリティ関連 |
| `category: performance` | `#f9d0c4` | パフォーマンス関連 |
| `category: mobile` | `#bfdadc` | モバイル対応関連 |

### 機能領域（Feature Area）

**注意**: このセクションはプロジェクトに合わせてカスタマイズしてください。

| ラベル名 | 色 | 説明 |
|---------|-----|------|
| `area: 機能A` | `#c5def5` | 機能Aの説明 |
| `area: 機能B` | `#c5def5` | 機能Bの説明 |
| `area: 機能C` | `#c5def5` | 機能Cの説明 |

<!-- プロジェクト例:
在庫管理アプリの場合:
- area: 在庫管理
- area: マップ表示
- area: 認証・権限
- area: データ管理
- area: 位置確認

ECサイトの場合:
- area: 商品管理
- area: 注文処理
- area: 決済
- area: 配送管理
- area: 顧客管理
-->

### その他

| ラベル名 | 色 | 説明 |
|---------|-----|------|
| `good first issue` | `#7057ff` | 初めての貢献に適した課題 |
| `help wanted` | `#008672` | 外部からの協力を求める |
| `dependencies` | `#0366d6` | 依存関係の更新 |

## ラベルの設定方法

### 方法1: GitHub UIから手動設定

1. GitHubリポジトリの **Issues** タブに移動
2. **Labels** をクリック
3. 上記の表に従って、各ラベルを作成
   - **New label** をクリック
   - ラベル名、色、説明を入力
   - **Create label** をクリック

### 方法2: GitHub CLIを使用（推奨）

以下のコマンドでラベルを一括作成できます：

```bash
# バグ報告
gh label create "bug" --color "d73a4a" --description "バグや不具合"
gh label create "enhancement" --color "a2eeef" --description "新機能や機能改善"
gh label create "task" --color "0075ca" --description "開発タスクや作業項目"
gh label create "documentation" --color "0075ca" --description "ドキュメントの追加・更新"
gh label create "refactoring" --color "d4c5f9" --description "コードのリファクタリング"
gh label create "testing" --color "c5def5" --description "テストの追加・改善"

# 優先度
gh label create "priority: low" --color "d4edda" --description "優先度: 低"
gh label create "priority: medium" --color "fff3cd" --description "優先度: 中"
gh label create "priority: high" --color "f8d7da" --description "優先度: 高"
gh label create "priority: critical" --color "d73a4a" --description "優先度: 緊急"

# ステータス
gh label create "要調査" --color "fbca04" --description "調査が必要"
gh label create "要検討" --color "fbca04" --description "検討が必要"
gh label create "作業中" --color "0e8a16" --description "現在作業中"
gh label create "レビュー待ち" --color "d876e3" --description "レビュー待ち"
gh label create "保留" --color "ffffff" --description "保留中"
gh label create "duplicate" --color "cfd3d7" --description "重複"
gh label create "wontfix" --color "ffffff" --description "修正しない"

# カテゴリ
gh label create "category: frontend" --color "1d76db" --description "フロントエンド関連"
gh label create "category: backend" --color "5319e7" --description "バックエンド関連"
gh label create "category: database" --color "c2e0c6" --description "データベース関連"
gh label create "category: ui/ux" --color "e99695" --description "UI/UX関連"
gh label create "category: security" --color "d73a4a" --description "セキュリティ関連"
gh label create "category: performance" --color "f9d0c4" --description "パフォーマンス関連"
gh label create "category: mobile" --color "bfdadc" --description "モバイル対応関連"

# 機能領域（プロジェクトに合わせてカスタマイズ）
gh label create "area: 機能A" --color "c5def5" --description "機能Aの説明"
gh label create "area: 機能B" --color "c5def5" --description "機能Bの説明"
gh label create "area: 機能C" --color "c5def5" --description "機能Cの説明"

# その他
gh label create "good first issue" --color "7057ff" --description "初めての貢献に適した課題"
gh label create "help wanted" --color "008672" --description "外部からの協力を求める"
gh label create "dependencies" --color "0366d6" --description "依存関係の更新"
```

### 方法3: スクリプトを使用

以下のスクリプトを`.github/scripts/setup-labels.sh`として保存し、実行することもできます：

```bash
#!/bin/bash

# このスクリプトは、GitHubリポジトリにラベルを一括設定します
# 使用方法: ./setup-labels.sh

echo "ラベルを作成中..."

# タイプ
gh label create "bug" --color "d73a4a" --description "バグや不具合" --force
gh label create "enhancement" --color "a2eeef" --description "新機能や機能改善" --force
gh label create "task" --color "0075ca" --description "開発タスクや作業項目" --force
gh label create "documentation" --color "0075ca" --description "ドキュメントの追加・更新" --force
gh label create "refactoring" --color "d4c5f9" --description "コードのリファクタリング" --force
gh label create "testing" --color "c5def5" --description "テストの追加・改善" --force

# 優先度
gh label create "priority: low" --color "d4edda" --description "優先度: 低" --force
gh label create "priority: medium" --color "fff3cd" --description "優先度: 中" --force
gh label create "priority: high" --color "f8d7da" --description "優先度: 高" --force
gh label create "priority: critical" --color "d73a4a" --description "優先度: 緊急" --force

# ステータス
gh label create "要調査" --color "fbca04" --description "調査が必要" --force
gh label create "要検討" --color "fbca04" --description "検討が必要" --force
gh label create "作業中" --color "0e8a16" --description "現在作業中" --force
gh label create "レビュー待ち" --color "d876e3" --description "レビュー待ち" --force
gh label create "保留" --color "ffffff" --description "保留中" --force
gh label create "duplicate" --color "cfd3d7" --description "重複" --force
gh label create "wontfix" --color "ffffff" --description "修正しない" --force

# カテゴリ
gh label create "category: frontend" --color "1d76db" --description "フロントエンド関連" --force
gh label create "category: backend" --color "5319e7" --description "バックエンド関連" --force
gh label create "category: database" --color "c2e0c6" --description "データベース関連" --force
gh label create "category: ui/ux" --color "e99695" --description "UI/UX関連" --force
gh label create "category: security" --color "d73a4a" --description "セキュリティ関連" --force
gh label create "category: performance" --color "f9d0c4" --description "パフォーマンス関連" --force
gh label create "category: mobile" --color "bfdadc" --description "モバイル対応関連" --force

# 機能領域（プロジェクトに合わせてカスタマイズ）
gh label create "area: 機能A" --color "c5def5" --description "機能Aの説明" --force
gh label create "area: 機能B" --color "c5def5" --description "機能Bの説明" --force
gh label create "area: 機能C" --color "c5def5" --description "機能Cの説明" --force

# その他
gh label create "good first issue" --color "7057ff" --description "初めての貢献に適した課題" --force
gh label create "help wanted" --color "008672" --description "外部からの協力を求める" --force
gh label create "dependencies" --color "0366d6" --description "依存関係の更新" --force

echo "ラベルの作成が完了しました！"
```

## ラベルの使用ガイドライン

1. **必須ラベル**: 各Issueには少なくとも以下のラベルを付与してください
   - タイプラベル（bug, enhancement, taskなど）のいずれか1つ
   - 優先度ラベル（priority: *）のいずれか1つ

2. **推奨ラベル**:
   - カテゴリラベル: 該当する場合は技術領域を示す
   - 機能領域ラベル: 関連する機能を示す

3. **ステータスラベル**: Issue の進行状況に応じて適宜更新

4. **自動付与**: Issue テンプレートから作成すると、適切なラベルが自動的に付与されます
