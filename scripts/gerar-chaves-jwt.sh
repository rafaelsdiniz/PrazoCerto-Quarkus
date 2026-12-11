#!/usr/bin/env sh
# Gera o par de chaves do JWT para desenvolvimento e testes, em keys/.
# As chaves nunca vão para o git (estão no .gitignore). Em produção o
# Dockerfile gera um par novo dentro da imagem.
set -e
cd "$(dirname "$0")/.."
mkdir -p keys
if [ -f keys/privateKey.pem ]; then
  echo "keys/privateKey.pem já existe; nada a fazer."
  exit 0
fi
openssl genrsa -out keys/privateKey.pem 2048
openssl rsa -in keys/privateKey.pem -pubout -out keys/publicKey.pem
echo "Chaves criadas em keys/."
