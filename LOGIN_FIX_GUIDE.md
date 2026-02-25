# ORIFIORシステム ログイン問題修正ガイド

## 🚨 問題の原因

ORIFIORシステムが誤って「麺家弍色」のバックエンド (`menya-nishiki-backend`) を使用していました。

**結果**: ORIFIORの認証情報でログインできない

## ✅ 解決方法

### 方法1: ORIFIOR専用バックエンドをデプロイ（推奨）

1. **Renderにログイン**
   - https://dashboard.render.com/

2. **新しいWeb Serviceを作成**
   - 「New +」→「Web Service」をクリック
   - GitHubリポジトリを接続: `orifior-system`
   - 設定:
     ```
     Name: orifior-backend
     Region: Singapore (またはOregon)
     Branch: main
     Root Directory: (空白)
     Runtime: Node
     Build Command: cd server && npm install
     Start Command: cd server && node index.js
     Instance Type: Starter ($7/月) または Free
     ```

3. **環境変数を設定**
   ```
   NODE_ENV=production
   PORT=10000
   ```

4. **永続ディスクを追加**（Starterプランの場合）
   - Settings → Disks
   - Name: `orifior-database`
   - Mount Path: `/data`
   - Size: 1GB

5. **デプロイ完了を待つ**
   - デプロイURL: `https://orifior-backend.onrender.com`

6. **Vercelの環境変数を更新**
   - https://vercel.com/ → orifior-system プロジェクト
   - Settings → Environment Variables
   - `VITE_API_URL` を更新:
     ```
     https://orifior-backend.onrender.com/api
     ```
   - 保存後、Deployments → Redeploy

### 方法2: 既存のバックエンドにORIFIORユーザーを追加（応急処置）

この方法は推奨しません。異なるシステムが同じデータベースを共有するためです。

## 🔐 ログイン情報

バックエンドが正しくデプロイされた後:

- **URL**: https://orifior-system.vercel.app/login
- **ユーザー名**: `一般社団法人ORIFIOR`
- **パスワード**: `admin123`

## 🔍 ログイン確認手順

1. バックエンドが稼働しているか確認:
   ```
   curl https://orifior-backend.onrender.com/api/health
   ```

2. ログインテスト:
   ```bash
   cd /home/user/webapp/orifior-system
   ./test-login.sh
   ```

3. フロントエンドでログイン:
   - https://orifior-system.vercel.app/login
   - ユーザー名: `一般社団法人ORIFIOR`
   - パスワード: `admin123`

## 📝 現在の状態

- ✅ `.env.production` を正しいURLに更新済み
- ⏳ Renderにバックエンドをデプロイ必要
- ⏳ Vercelを再デプロイ必要

## 🚀 次のステップ

1. Renderでorifior-backendをデプロイ
2. デプロイ完了後、Vercelを再デプロイ
3. ログイン確認

---

**重要**: 現在のバックエンドURL (`menya-nishiki-backend`) は麺家弍色システム専用です。
ORIFIORシステムは専用のバックエンドが必要です。
