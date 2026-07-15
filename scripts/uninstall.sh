#!/usr/bin/env bash

set -e

echo "🗑️  Desinstalando tmux-vscode..."

# Perguntar se deseja desinstalar
read -p "Tem certeza que deseja desinstalar? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Desinstalação cancelada."
    exit 0
fi

# Fechar todas as sessões tmux
if tmux list-sessions &> /dev/null; then
    echo "⚠️  Fechando todas as sessões tmux..."
    tmux kill-server 2>/dev/null || true
fi

# Remover arquivos de configuração
echo "📁 Removendo arquivos de configuração..."
rm -rf ~/.config/tmux-vscode
rm -f ~/.tmux.conf

# Remover TPM
echo "🔌 Removendo TPM..."
rm -rf ~/.config/tmux-tmux

# Remover cache do tmux
echo "🧹 Limpando cache..."
rm -rf /tmp/tmux-*
rm -rf ~/.tmux/

echo ""
echo "✅ Desinstalação concluída!"
echo ""
echo "Para reinstalar, execute:"
echo "  ./scripts/install.sh"
