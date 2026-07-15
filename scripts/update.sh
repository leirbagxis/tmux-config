#!/usr/bin/env bash

set -e

echo "🔄 Atualizando tmux-vscode..."

# Verificar se é um repositório git
if [ ! -d ".git" ]; then
    echo "❌ Erro: Não é um repositório git"
    echo "   Execute este script na pasta do tmux-vscode"
    exit 1
fi

# Pull das alterações
echo "📥 Baixando atualizações..."
git pull

# Copiar arquivos de configuração
echo "📁 Copiando configurações..."
cp -r config ~/.config/tmux-vscode/
cp tmux.conf ~/.config/tmux-vscode/

echo ""
echo "✅ Atualização concluída!"
echo ""
echo "Para aplicar as mudanças:"
echo "  1. Feche o tmux: tmux kill-server"
echo "  2. Abra novamente: tmux"
echo ""
echo "Ou recarregue: Ctrl+a + r"
