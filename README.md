# tmux-config

Configuração de tmux inspirada no VS Code, otimizada para proot-distro e Termux.

## Instalação

```bash
git clone https://github.com/leirbagxis/tmux-config.git
cd tmux-config
sudo ./scripts/install.sh
```

## Keybindings

### Prefixos por Área

| Prefix | Área |
|--------|------|
| `Ctrl+n` | Navegação (janelas/sessões) |
| `Ctrl+e` | Edição (copy/paste/clipboard) |
| `Ctrl+l` | Layout (splits/resize/painéis) |
| `Ctrl+r` | Config (reload/plugins) |

### Ctrl+n → Navegação

| Atalho | Ação |
|--------|------|
| `Ctrl+n` | Nova janela |
| `Ctrl+x` | Fechar janela |
| `Ctrl+,` | Renomear janela |
| `Ctrl+Tab` | Próxima janela |
| `Ctrl+s` | Session picker |
| `Ctrl+1-9` | Ir para janela N |

### Ctrl+e → Edição

| Atalho | Ação |
|--------|------|
| `Ctrl+e` | Entrar no copy mode |
| `v` | Visual selection |
| `y` | Copy para clipboard |
| `Ctrl+v` | Paste |
| `Ctrl+f` | Search |

### Ctrl+l → Layout

| Atalho | Ação |
|--------|------|
| `Ctrl+\|` | Split horizontal |
| `Ctrl+-` | Split vertical |
| `Ctrl+x` | Fechar painel |
| `Ctrl+z` | Zen mode |
| `Ctrl+h/j/k/l` | Navegar painéis |
| `Ctrl+setas` | Redimensionar |

### Ctrl+r → Config

| Atalho | Ação |
|--------|------|
| `Ctrl+r` | Recarregar config |
| `Ctrl+:` | Command palette |
| `Ctrl+I` | Instalar plugins |
| `Ctrl+U` | Atualizar plugins |

## Uso

### Instalar plugins
1. Abra o tmux
2. Pressione `Ctrl+I`

### Atualizar
```bash
./scripts/update.sh
```

### Desinstalar
```bash
./scripts/uninstall.sh
```

## Troubleshooting

**Clipboard não funciona** → `sudo apt install xclip`

**Plugins não instalam** → `git clone https://github.com/tmux-plugins/tpm ~/.config/tmux-tmux/plugins/tpm` + `Ctrl+I`

**Erro de permissão** → Use `sudo ./scripts/install.sh`

## Licença

MIT
