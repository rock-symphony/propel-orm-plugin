#!/usr/bin/env bash

set -e

if [ -z $SYMFONY_REPOSITORY ] ; then
    SYMFONY_REPOSITORY="https://github.com/rock-symphony/rock-symphony.git"
fi

if [ -z $SYMFONY_BRANCH ] ; then
    SYMFONY_BRANCH="master"
fi

PROJECT_NAME=mockproject

if [ -d "$PROJECT_NAME" ] ; then
    rm -rf "$PROJECT_NAME"
fi

git submodule sync --recursive
git submodule update --init --recursive

mkdir "$PROJECT_NAME"
cd "$PROJECT_NAME"

mkdir -p lib/vendor/
git clone --branch=$SYMFONY_BRANCH $SYMFONY_REPOSITORY lib/vendor/symfony
cd lib/vendor/symfony
git submodule update --init --recursive
composer install --no-interaction --prefer-dist --no-progress --no-security-blocking
cd ../../../

php ./lib/vendor/symfony/data/bin/symfony generate:project --installer=../test/bin/installer.php "$PROJECT_NAME"
php ./lib/vendor/symfony/data/bin/symfony propel:install
