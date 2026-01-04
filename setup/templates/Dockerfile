# マルチステージビルド
# ステージ1：composer:2 イメージをベースにした「作業用の箱」
# ステージ2：php:7.2-apache イメージをベースにした「本番用の箱」
# ビルド時には 両方のステージが一時的に作られますが、最終的な成果物（build の結果）として残るのは“最後のステージだけ” です。

# 1st stage: composer だけ持ってくる
FROM composer:2 AS composer

# 2nd stage: PHP + Apache
FROM php:7.2-apache

# 必要なライブラリと PHP 拡張をインストール（CakePHP 3 系でよく使うもの）
RUN sed -i 's|deb.debian.org|archive.debian.org|g' /etc/apt/sources.list \
  && sed -i '/security.debian.org/d' /etc/apt/sources.list \
  && apt-get update \
  && apt-get install -y \
    libicu-dev \
    libzip-dev \
    unzip \
    git \
  && docker-php-ext-install intl pdo_mysql mbstring zip \
  && a2enmod rewrite

# Apache の DocumentRoot を CakePHP の webroot に変更
RUN sed -ri 's#DocumentRoot /var/www/html#DocumentRoot /var/www/html/webroot#' /etc/apache2/sites-available/000-default.conf

# Composer バイナリをコピー
COPY --from=composer /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html