#!/bin/bash

# GitHub プロジェクト管理テンプレート - セットアップスクリプト
# このスクリプトは、テンプレートをあなたのプロジェクト用にカスタマイズします

set -e

# 色定義
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}GitHub プロジェクト管理テンプレート${NC}"
echo -e "${BLUE}セットアップウィザード${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# プロジェクト名の入力
echo -e "${YELLOW}プロジェクト名を入力してください（日本語可）:${NC}"
read -p "> " PROJECT_NAME

if [ -z "$PROJECT_NAME" ]; then
  echo -e "${RED}エラー: プロジェクト名は必須です${NC}"
  exit 1
fi

# リポジトリ名の入力
echo -e "${YELLOW}GitHubリポジトリ名を入力してください（英数字とハイフン）:${NC}"
read -p "> " REPO_NAME

if [ -z "$REPO_NAME" ]; then
  echo -e "${RED}エラー: リポジトリ名は必須です${NC}"
  exit 1
fi

# GitHubユーザー名の入力
echo -e "${YELLOW}GitHubユーザー名/組織名を入力してください:${NC}"
read -p "> " GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
  echo -e "${RED}エラー: GitHubユーザー名は必須です${NC}"
  exit 1
fi

echo ""
echo -e "${BLUE}以下の設定でセットアップを開始します:${NC}"
echo -e "  プロジェクト名: ${GREEN}${PROJECT_NAME}${NC}"
echo -e "  リポジトリ名:   ${GREEN}${REPO_NAME}${NC}"
echo -e "  GitHubユーザー: ${GREEN}${GITHUB_USERNAME}${NC}"
echo ""
read -p "この内容でよろしいですか？ (y/N): " confirm

if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
  echo -e "${RED}セットアップをキャンセルしました${NC}"
  exit 0
fi

echo ""
echo -e "${BLUE}セットアップを開始します...${NC}"

# プレースホルダーを置換
echo -e "${GREEN}✓${NC} プレースホルダーを置換中..."

# .github ディレクトリ内のすべてのファイルを置換
find .github -type f \( -name "*.md" -o -name "*.yml" -o -name "*.sh" \) -exec sed -i '' "s/{{PROJECT_NAME}}/${PROJECT_NAME}/g" {} \;
find .github -type f \( -name "*.md" -o -name "*.yml" -o -name "*.sh" \) -exec sed -i '' "s/{{REPO_NAME}}/${REPO_NAME}/g" {} \;
find .github -type f \( -name "*.md" -o -name "*.yml" -o -name "*.sh" \) -exec sed -i '' "s/{{GITHUB_USERNAME}}/${GITHUB_USERNAME}/g" {} \;

echo -e "${GREEN}✓${NC} プレースホルダーの置換が完了しました"

# 機能領域ラベルのカスタマイズを促す
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}次のステップ: 機能領域ラベルのカスタマイズ${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "プロジェクト固有の機能領域ラベルをカスタマイズしてください:"
echo ""
echo "1. ${BLUE}.github/scripts/setup-labels.sh${NC} を編集"
echo "   - 46-50行目の「機能領域」セクションをカスタマイズ"
echo ""
echo "2. ${BLUE}.github/labels.md${NC} を編集"
echo "   - 「機能領域（Feature Area）」セクションをカスタマイズ"
echo ""
echo "例:"
echo "  在庫管理アプリ → area: 在庫管理, area: マップ表示, etc."
echo "  ECサイト → area: 商品管理, area: 注文処理, area: 決済, etc."
echo "  SaaS → area: ユーザー管理, area: 課金, area: 分析, etc."
echo ""

# ラベル設定の確認
echo -e "${YELLOW}すぐにラベルを設定しますか？ (y/N):${NC}"
read -p "> " setup_labels

if [[ "$setup_labels" =~ ^[Yy]$ ]]; then
  echo ""
  echo -e "${BLUE}GitHubラベルを設定中...${NC}"

  # GitHub CLIがインストールされているか確認
  if ! command -v gh &> /dev/null; then
    echo -e "${RED}エラー: GitHub CLI (gh) がインストールされていません${NC}"
    echo "以下のコマンドでインストールしてください:"
    echo "  brew install gh"
    exit 1
  fi

  # GitHub認証を確認
  if ! gh auth status &> /dev/null; then
    echo -e "${YELLOW}GitHub認証が必要です${NC}"
    gh auth login
  fi

  # ラベル設定スクリプトを実行
  chmod +x .github/scripts/setup-labels.sh
  .github/scripts/setup-labels.sh

  echo -e "${GREEN}✓${NC} ラベルの設定が完了しました"
else
  echo ""
  echo "後でラベルを設定する場合は、以下のコマンドを実行してください:"
  echo -e "  ${BLUE}.github/scripts/setup-labels.sh${NC}"
fi

# セットアップ完了
echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✅ セットアップが完了しました！${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "次のステップ:"
echo ""
echo "1. ${BLUE}機能領域ラベルをカスタマイズ${NC}"
echo "   → .github/scripts/setup-labels.sh を編集"
echo ""
echo "2. ${BLUE}GitHub Projectsを作成${NC}"
echo "   → .github/GITHUB_PROJECTS_SETUP.md を参照"
echo ""
echo "3. ${BLUE}Issueテンプレートを確認${NC}"
echo "   → .github/ISSUE_TEMPLATE/ を確認"
echo ""
echo "4. ${BLUE}変更をコミット${NC}"
echo "   → git add .github/ && git commit -m 'docs: GitHub管理システムをセットアップ'"
echo ""
echo "詳細は ${BLUE}.github/README.md${NC} を参照してください。"
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"
