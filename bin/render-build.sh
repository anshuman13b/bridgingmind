#!/usr/bin/env bash
set -e

echo "Installing gems..."
bundle install --without development test

echo "Installing JS dependencies..."
if [ -f package.json ]; then
  yarn install --check-files
else
  echo "No JS dependencies found, skipping"
fi

echo "Precompiling assets..."
RAILS_ENV=production bundle exec rails assets:precompile

echo "Build finished!"
