#!/usr/bin/env bash
set -o errexit

echo "Installing gems..."
bundle install --without development test

echo "Precompiling assets..."
bundle exec rails assets:precompile

echo "Cleaning old assets..."
bundle exec rails assets:clean

echo "Build finished!"
