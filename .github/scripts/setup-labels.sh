#!/bin/bash

# このスクリプトは、GitHubリポジトリにラベルを一括設定します
# 使用方法: ./setup-labels.sh

set -e

echo "🏷️  ラベルを作成中..."

# タイプ
echo "📝 タイプラベルを作成中..."
gh label create "bug" --color "d73a4a" --description "バグや不具合" --force || true
gh label create "enhancement" --color "a2eeef" --description "新機能や機能改善" --force || true
gh label create "task" --color "0075ca" --description "開発タスクや作業項目" --force || true
gh label create "documentation" --color "0075ca" --description "ドキュメントの追加・更新" --force || true
gh label create "refactoring" --color "d4c5f9" --description "コードのリファクタリング" --force || true
gh label create "testing" --color "c5def5" --description "テストの追加・改善" --force || true

# 優先度
echo "⚡ 優先度ラベルを作成中..."
gh label create "priority: low" --color "d4edda" --description "優先度: 低" --force || true
gh label create "priority: medium" --color "fff3cd" --description "優先度: 中" --force || true
gh label create "priority: high" --color "f8d7da" --description "優先度: 高" --force || true
gh label create "priority: critical" --color "d73a4a" --description "優先度: 緊急" --force || true

# ステータス
echo "📊 ステータスラベルを作成中..."
gh label create "要調査" --color "fbca04" --description "調査が必要" --force || true
gh label create "要検討" --color "fbca04" --description "検討が必要" --force || true
gh label create "作業中" --color "0e8a16" --description "現在作業中" --force || true
gh label create "レビュー待ち" --color "d876e3" --description "レビュー待ち" --force || true
gh label create "保留" --color "ffffff" --description "保留中" --force || true
gh label create "duplicate" --color "cfd3d7" --description "重複" --force || true
gh label create "wontfix" --color "ffffff" --description "修正しない" --force || true

# カテゴリ
echo "🗂️  カテゴリラベルを作成中..."
gh label create "category: frontend" --color "1d76db" --description "フロントエンド関連" --force || true
gh label create "category: backend" --color "5319e7" --description "バックエンド関連" --force || true
gh label create "category: database" --color "c2e0c6" --description "データベース関連" --force || true
gh label create "category: ui/ux" --color "e99695" --description "UI/UX関連" --force || true
gh label create "category: security" --color "d73a4a" --description "セキュリティ関連" --force || true
gh label create "category: performance" --color "f9d0c4" --description "パフォーマンス関連" --force || true
gh label create "category: mobile" --color "bfdadc" --description "モバイル対応関連" --force || true

# 機能領域（プロジェクトに合わせてカスタマイズしてください）
echo "🎯 機能領域ラベルを作成中..."
gh label create "area: 機能A" --color "c5def5" --description "機能Aの説明" --force || true
gh label create "area: 機能B" --color "c5def5" --description "機能Bの説明" --force || true
gh label create "area: 機能C" --color "c5def5" --description "機能Cの説明" --force || true

# プロジェクト例:
# 在庫管理アプリの場合:
# gh label create "area: 在庫管理" --color "c5def5" --description "在庫管理機能" --force || true
# gh label create "area: マップ表示" --color "c5def5" --description "フロアマップ表示機能" --force || true
# gh label create "area: 認証・権限" --color "c5def5" --description "認証・権限管理" --force || true
# gh label create "area: データ管理" --color "c5def5" --description "データ管理機能" --force || true
# gh label create "area: 位置確認" --color "c5def5" --description "位置確認機能" --force || true

# その他
echo "🌟 その他のラベルを作成中..."
gh label create "good first issue" --color "7057ff" --description "初めての貢献に適した課題" --force || true
gh label create "help wanted" --color "008672" --description "外部からの協力を求める" --force || true
gh label create "dependencies" --color "0366d6" --description "依存関係の更新" --force || true

echo "✅ ラベルの作成が完了しました！"
