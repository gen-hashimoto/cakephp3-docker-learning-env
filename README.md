# cakephp3-docker-learning-env

CakePHP 3 系を対象とした、学習・検証目的の Docker 環境です。
業務プロジェクトで利用されている CakePHP を理解するためのローカル学習用環境として構築しています。

---

## ⚠️ 注意事項（重要）

- **CakePHP 3.x 系はすでに公式サポートが終了しています**
- 本環境は **学習・検証目的専用** であり、**本番環境での利用は想定していません**
- セキュリティアップデートは提供されないため、  
  **実運用・新規開発では CakePHP 4.x / 5.x の利用を推奨**します

本リポジトリは、以下の理由から **あえて CakePHP 3 系を使用**しています。

- フレームワークの構造・思想を理解する学習用途であるため。
- 参考書籍・既存資料が CakePHP 3　系 を前提としたものが多いため。

---

## 前提

- 作業用ディレクトリ：`cakephp3-docker`
- Docker / Docker Compose が利用可能な環境
- 本環境はローカル学習用途のみ

---

## 1. テンプレート配置

```bash
cd setup
chmod +x create_cakephp3_docker.sh
./create_cakephp3_docker.sh
cp templates/docker-compose.yml ../cakephp3-docker/
cp templates/Dockerfile ../cakephp3-docker/docker/
```

想定ディレクトリ構成（リポジトリ直下）:

```text
.
├── README.md
├── cakephp3-docker
│   ├── app
│   ├── docker
│   │   └── Dockerfile
│   └── docker-compose.yml
└── setup
    ├── create_cakephp3_docker.sh
    └── templates
        ├── Dockerfile
        └── docker-compose.yml
```

## 2. コンテナ起動

```bash
cd cakephp3-docker
docker compose up -d --build
```

## 3. Web コンテナに入る

```bash
docker compose exec web bash
cd /var/www/html
```

## 4. CakePHP 3.8 プロジェクト作成

```bash
composer create-project --prefer-dist "cakephp/app:3.8.*" .
# cakephpのバージョンは状況に合わせて指定
# 「.」はカレントディレクトリにインストールする指定
```

## 5. Composer のブロックを回避

脆弱性アラートでインストールが止まる場合（例: `PKSA-8jvz-y796-qyx9`）、`composer.json` の `config` を以下のように調整。

```json
"config": {
  "sort-packages": true,
  "audit": {
    "block-insecure": false,
    "ignore": ["PKSA-8jvz-y796-qyx9"]
  },
  "allow-plugins": {
    "cakephp/plugin-installer": true
  }
}
```

`composer.json` を修正した場合、依存関係の取得が途中で止まっていたら `composer install` を再実行してください。

## 6. app.php の作成と Security.salt 設定

```bash
cd /var/www/html/config
cp app.default.php app.php
```

`config/app.php` の `Security.salt` を任意の文字列に置き換える（`__SALT__` を差し替え）。

```php
'Security' => [
    'salt' => env('SECURITY_SALT', '任意の長めのランダム文字列'),
],
```

## 7. Docker 用の DB 設定に変更

`config/app.php` の `Datasources` セクションを docker-compose の値に合わせる。

```php
'Datasources' => [
    'default' => [
        'className' => 'Cake\Database\Connection',
        'driver' => 'Cake\Database\Driver\Mysql',
        'persistent' => false,
        'host' => 'db',          // docker-compose のサービス名
        'username' => 'cakeuser',// docker-compose.yml の値
        'password' => 'cakepass',// 同上
        'database' => 'cakephp', // 同上
        'encoding' => 'utf8mb4',
        'timezone' => 'UTC',
        'flags' => [],
        'cacheMetadata' => true,
    ],
],
```

## 8. 動作確認

ブラウザで `http://localhost:8080/` にアクセスし、CakePHP のウェルカム画面が表示されるか確認する。

## 9. 学習用参考書籍

- [CakePHP 超入門](https://amzn.asia/d/1wnKVNG)
- [PHPフレームワーク CakePHP 3入門](https://amzn.asia/d/aMEu7zY)
- [PHPエンジニアにおくるCakePHP3予習入門: バージョン 3.8 対応](https://amzn.asia/d/4jnYiZ3)
