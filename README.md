# Terminal Teleporter

Create web-accessible terminal sessions with Telegram notifications. Instantly share a terminal from your machine via a secure Cloudflare tunnel and get notified on Telegram with a direct link.

## Features

- **Web Terminal**: Access your terminal from any browser via ttyd
- **Secure Tunneling**: Uses Cloudflare Tunnel for secure, encrypted access
- **Telegram Notifications**: Get instant notifications with clickable links
- **Multiple Sessions**: Run multiple terminal sessions simultaneously
- **Persistent Sessions**: Uses tmux for session persistence across browser reconnects
- **Auto DNS**: Automatically configures DNS records for each session
- **Easy Management**: Simple commands to start, stop, and list sessions

## Prerequisites

- macOS or Linux
- [Homebrew](https://brew.sh) (for macOS)
- A [Cloudflare](https://cloudflare.com) account with a domain
- A [Telegram Bot](https://core.telegram.org/bots#creating-a-new-bot)

## Installation

### Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/user/terminal-teleporter/main/install.sh | bash
```

### Manual Install

```bash
# Clone the repository
git clone https://github.com/user/terminal-teleporter.git
cd terminal-teleporter

# Run the installer
./install.sh
```

### Dependencies

Install the required dependencies:

```bash
brew install cloudflared ttyd tmux
```

## Setup

### 1. Cloudflare Setup

1. Log in to your Cloudflare account
2. Add your domain to Cloudflare (if not already)
3. Authenticate cloudflared:
   ```bash
   cloudflared tunnel login
   ```

### 2. Telegram Bot Setup

1. Message [@BotFather](https://t.me/BotFather) on Telegram
2. Send `/newbot` and follow the prompts
3. Copy the bot token
4. Get your Chat ID by messaging your bot, then visiting:
   ```
   https://api.telegram.org/bot<YOUR_TOKEN>/getUpdates
   ```

### 3. First Run

Run `terminal-teleporter` for the first time to configure:

```bash
terminal-teleporter
```

You'll be prompted to enter:
- Telegram Bot Token
- Telegram Chat ID
- Your domain (e.g., `example.com`)
- Domain prefix (default: `terminal`)

## Usage

### Start a Session

```bash
# Start with a random name
terminal-teleporter

# Start with a custom name
terminal-teleporter start mysession
```

This will:
1. Start a ttyd server on an available port
2. Create/update the Cloudflare tunnel
3. Route DNS to `terminal-mysession.example.com`
4. Send you a Telegram message with the link

### Stop a Session

```bash
terminal-teleporter stop mysession
```

### List Sessions

```bash
terminal-teleporter list
```

### View Logs

```bash
# View tunnel logs
terminal-teleporter logs

# View session logs
terminal-teleporter logs mysession
```

### Stop All Sessions

```bash
terminal-teleporter stop-all
```

### Reconfigure

```bash
terminal-teleporter config
```

## Configuration

Configuration is stored in `~/.config/terminal-teleporter/config`:

```bash
TELEGRAM_BOT_TOKEN="your-bot-token"
TELEGRAM_CHAT_ID="your-chat-id"
BASE_DOMAIN="example.com"
DOMAIN_PREFIX="terminal"
TUNNEL_NAME="terminal-teleporter"
```

## How It Works

```
┌─────────────┐     ┌──────────────┐     ┌─────────────────┐
│   Browser   │────▶│  Cloudflare  │────▶│  Your Machine   │
│             │     │    Tunnel    │     │                 │
└─────────────┘     └──────────────┘     │  ┌───────────┐  │
                                         │  │   ttyd    │  │
                                         │  │     +     │  │
                                         │  │   tmux    │  │
                                         │  └───────────┘  │
                                         └─────────────────┘
```

1. **ttyd** provides a web-based terminal interface
2. **tmux** keeps sessions persistent across reconnects
3. **cloudflared** creates a secure tunnel to Cloudflare
4. **Cloudflare** handles DNS and provides HTTPS

## Troubleshooting

### Session won't start

Check the logs:
```bash
terminal-teleporter logs mysession
```

### Tunnel connection issues

```bash
terminal-teleporter logs
```

### DNS not resolving

DNS propagation can take a few minutes. Check:
```bash
dig terminal-mysession.example.com
```

### tmux not found

Install tmux for persistent sessions:
```bash
brew install tmux
```

## Uninstall

```bash
# Remove the binary
rm -f /usr/local/bin/terminal-teleporter

# Remove configuration (optional)
rm -rf ~/.config/terminal-teleporter

# Remove the cloudflared tunnel (optional)
cloudflared tunnel delete terminal-teleporter
```

## License

MIT License - see [LICENSE](LICENSE) for details.

## Contributing

Contributions are welcome! Please open an issue or submit a pull request.
