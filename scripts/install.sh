#!/usr/bin/env bash

set -e

echo "📦 Instalando tmux-vscode..."

# Criar diretório de configuração
mkdir -p ~/.config/tmux-vscode

# Copiar arquivos de configuração
cp -r config ~/.config/tmux-vscode/
cp tmux.conf ~/.config/tmux-vscode/

# Criar symlink para tmux.conf
ln -sf ~/.config/tmux-vscode/tmux.conf ~/.tmux.conf

echo "✅ Arquivos de configuração instalados!"

# Instalar TPM (Tmux Plugin Manager)
echo "🔌 Instalando TPM (Tmux Plugin Manager)..."
if [ ! -d "$HOME/.config/tmux-tmux/plugins/tpm" ]; then
    git clone https://github.com/tmux-plugins/tpm ~/.config/tmux-tmux/plugins/tpm
    echo "✅ TPM instalado!"
else
    echo "ℹ️  TPM já está instalado"
fi

# Instalar dependências do sistema (se disponível)
echo "📦 Verificando dependências..."

# Função para instalar pacotes
install_packages() {
    local packages="tree htop fzf bat xclip"
    
    # PRIMEIRO: Detectar proot-distro (Linux real via Termux)
    if test -f /etc/os-release && grep -qi 'proot\|debian\|ubuntu\|arch' /etc/os-release 2>/dev/null; then
        echo "🐧 Detectado proot-distro (Linux real)..."
        if [ "$EUID" -eq 0 ]; then
            apt update && apt install -y $packages 2>/dev/null || true
        elif command -v sudo &> /dev/null; then
            sudo apt update && sudo apt install -y $packages 2>/dev/null || {
                echo "⚠️  Não foi possível instalar pacotes via apt"
                echo "   Execute manualmente: sudo apt install tree htop fzf bat xclip"
            }
        else
            echo "⚠️  Precisa de permissões de superusuário para instalar pacotes"
            echo "   Execute manualmente: sudo apt install tree htop fzf bat xclip"
        fi
    # SEGUNDO: Detectar Termux puro (não proot)
    elif command -v pkg &> /dev/null && test ! -f /etc/os-release; then
        echo "📱 Detectado Termux puro..."
        pkg install -y $packages 2>/dev/null || {
            echo "⚠️  Alguns pacotes podem não estar disponíveis no Termux"
            echo "   Tente manualmente: pkg install tree htop fzf bat"
        }
    elif command -v apt &> /dev/null; then
        # Debian/Ubuntu (fora do proot)
        echo "🐧 Detectado Debian/Ubuntu..."
        if [ "$EUID" -eq 0 ]; then
            apt update && apt install -y $packages 2>/dev/null || true
        elif command -v sudo &> /dev/null; then
            sudo apt update && sudo apt install -y $packages 2>/dev/null || {
                echo "⚠️  Não foi possível instalar pacotes via apt"
                echo "   Execute manualmente: sudo apt install tree htop fzf bat xclip"
            }
        elif command -v doas &> /dev/null; then
            doas apt update && doas apt install -y $packages 2>/dev/null || {
                echo "⚠️  Não foi possível instalar pacotes via apt"
                echo "   Execute manualmente: doas apt install tree htop fzf bat xclip"
            }
        else
            echo "⚠️  Precisa de permissões de superusuário para instalar pacotes"
            echo "   Execute manualmente: sudo apt install tree htop fzf bat xclip"
        fi
    elif command -v brew &> /dev/null; then
        # macOS
        echo "🍎 Detectado macOS..."
        brew install $packages 2>/dev/null || true
    elif command -v pacman &> /dev/null; then
        # Arch
        echo "🔴 Detectado Arch Linux..."
        if [ "$EUID" -eq 0 ]; then
            pacman -S --noconfirm $packages 2>/dev/null || true
        elif command -v sudo &> /dev/null; then
            sudo pacman -S --noconfirm $packages 2>/dev/null || {
                echo "⚠️  Não foi possível instalar pacotes via pacman"
                echo "   Execute manualmente: sudo pacman -S tree htop fzf bat xclip"
            }
        elif command -v doas &> /dev/null; then
            doas pacman -S --noconfirm $packages 2>/dev/null || {
                echo "⚠️  Não foi possível instalar pacotes via pacman"
                echo "   Execute manualmente: doas pacman -S tree htop fzf bat xclip"
            }
        else
            echo "⚠️  Precisa de permissões de superusuário para instalar pacotes"
            echo "   Execute manualmente: sudo pacman -S tree htop fzf bat xclip"
        fi
    else
        echo "ℹ️  Gerenciador de pacotes não detectado"
        echo "   Instale manualmente: tree htop fzf bat xclip"
    fi
}

# Executar instalação
install_packages

# Verificar se os pacotes estão instalados
echo ""
echo "🔍 Verificando pacotes instalados..."
missing_packages=()

for pkg in tree htop fzf bat xclip; do
    if ! command -v $pkg &> /dev/null; then
        missing_packages+=($pkg)
    fi
done

if [ ${#missing_packages[@]} -gt 0 ]; then
    echo "⚠️  Pacotes não encontrados: ${missing_packages[*]}"
    echo ""
    echo "Para instalar manualmente, execute:"
    if test -f /etc/os-release && grep -qi 'proot\|debian\|ubuntu\|arch' /etc/os-release 2>/dev/null; then
        echo "  sudo apt install ${missing_packages[*]}"
    elif command -v pkg &> /dev/null && test ! -f /etc/os-release; then
        echo "  pkg install ${missing_packages[*]}"
    elif command -v apt &> /dev/null; then
        echo "  sudo apt install ${missing_packages[*]}"
    elif command -v brew &> /dev/null; then
        echo "  brew install ${missing_packages[*]}"
    elif command -v pacman &> /dev/null; then
        echo "  sudo pacman -S ${missing_packages[*]}"
    fi
else
    echo "✅ Todos os pacotes estão instalados!"
fi

echo ""
echo "🎉 Instalação concluída!"
echo ""
echo "Próximos passos:"
echo "1. Abra o tmux: tmux"
echo "2. Instale os plugins: Ctrl+a + I"
echo "3. Recarregue a configuração: Ctrl+a + r"
echo ""
echo "Comandos úteis:"
echo "  Ctrl+a + I    → Instalar plugins"
echo "  Ctrl+a + U    → Atualizar plugins"
echo "  Ctrl+a + r    → Recarregar configuração"
echo "  Ctrl+a + :    → Command palette"
echo "  Ctrl+a + e    → File explorer"
echo "  Ctrl+a + s    → Session picker"
echo ""
echo "Dica: No mobile, use:"
echo "  - Swipe para navegar entre painéis"
echo "  - Ctrl+a como prefix (mais fácil no mobile)"
echo "  - Copy mode: Ctrl+a [ → v → y (para copiar)"
echo ""
if [ ${#missing_packages[@]} -gt 0 ]; then
    echo "⚠️  Lembre-se de instalar os pacotes faltantes manualmente!"
fi
