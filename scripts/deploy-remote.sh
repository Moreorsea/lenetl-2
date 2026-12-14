#!/usr/bin/env bash
# Распаковка deploy.tar.gz и перезапуск PM2. Вызывается из GitHub Actions по SSH.

set -euo pipefail

APP_DIR="${1:-.}"
PM2_APP_NAME="${PM2_APP_NAME:-lenetl}"

load_node_env() {
  export PATH="/usr/local/bin:/usr/bin:/bin:$HOME/.local/bin:$PATH"
  export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
  [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
  [ -s "$HOME/.bashrc" ] && . "$HOME/.bashrc" 2>/dev/null || true
}

load_node_env

cd "$APP_DIR"
APP_DIR="$(pwd)"
echo "==> Деплой артефакта в $APP_DIR"
ls -la deploy.tar.gz .env ecosystem.config.cjs 2>/dev/null || true

if [[ ! -f deploy.tar.gz ]]; then
  echo "ОШИБКА: deploy.tar.gz не найден в $APP_DIR"
  ls -la
  exit 1
fi

if [[ ! -f .env ]]; then
  echo "ОШИБКА: нет файла .env"
  exit 1
fi

if [[ ! -f ecosystem.config.cjs ]]; then
  echo "ОШИБКА: нет ecosystem.config.cjs"
  exit 1
fi

if ! command -v pm2 >/dev/null 2>&1; then
  echo "ОШИБКА: pm2 не найден в PATH=$PATH"
  exit 1
fi

echo "==> node $(node -v 2>/dev/null || echo '?'), pm2 $(pm2 -v 2>/dev/null || echo '?')"

echo "==> остановка PM2"
pm2 stop "$PM2_APP_NAME" 2>/dev/null || true
# На всякий случай убиваем процесс, чтобы не блокировал замену .output
pm2 delete "$PM2_APP_NAME" 2>/dev/null || true

echo "==> распаковка .output"
rm -rf .output
tar -xzf deploy.tar.gz
rm -f deploy.tar.gz

if [[ ! -f .output/server/index.mjs ]]; then
  echo "ОШИБКА: после распаковки нет .output/server/index.mjs"
  ls -la .output .output/server 2>/dev/null || true
  exit 1
fi

if [[ ! -f .output/public/images/hero-forest-pylons.jpg ]]; then
  echo "ОШИБКА: в артефакте нет .output/public/images/hero-forest-pylons.jpg"
  ls -la .output/public/images 2>/dev/null || true
  exit 1
fi

echo "==> артефакт ok:"
ls -la .output/public/images/hero-forest-pylons.jpg
echo "==> файлов в _nuxt: $(find .output/public/_nuxt -type f 2>/dev/null | wc -l)"

echo "==> запуск PM2 из $APP_DIR"
pm2 start ecosystem.config.cjs --update-env
pm2 save

# Даём процессу подняться и проверяем, что отдаётся новый билд
sleep 2
PORT="$(node -e "const fs=require('fs');const t=fs.readFileSync('.env','utf8');const m=t.match(/^PORT=(.*)$/m);console.log((m?m[1]:'3000').trim().replace(/^[\"']|[\"']$/g,''))" 2>/dev/null || echo 3000)"
echo "==> проверка localhost:${PORT}"
HTML="$(curl -fsS "http://127.0.0.1:${PORT}/" || true)"
if ! printf '%s' "$HTML" | grep -q '/images/hero-forest-pylons.jpg'; then
  echo "ОШИБКА: локальный ответ не содержит /images/hero-forest-pylons.jpg"
  echo "cwd PM2:"; pm2 info "$PM2_APP_NAME" | sed -n '1,40p' || true
  printf '%s' "$HTML" | tr '"' '\n' | grep -E 'hero|_nuxt/|buildId' | head -20 || true
  exit 1
fi

if ! curl -fsSI "http://127.0.0.1:${PORT}/images/hero-forest-pylons.jpg" | head -1 | grep -q '200'; then
  echo "ОШИБКА: /images/hero-forest-pylons.jpg не отдаётся с 200"
  curl -sI "http://127.0.0.1:${PORT}/images/hero-forest-pylons.jpg" || true
  exit 1
fi

pm2 status "$PM2_APP_NAME"
echo "==> Деплой завершён (hero jpg ok на :${PORT})"
