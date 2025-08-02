# Docker Non-Root Template

This template helps you run Docker containers as a non-root user using UID and GID from your host system.

## 🛠 Features
- `docker-compose.yml` that uses environment variables for UID and GID
- Cross-platform support:
  - `generate-user-env.sh` for Linux/macOS
  - `generate-user-env.bat` for Windows
- Simple `.env` setup for non-root container execution

## 🚀 Usage

### 1. Generate `.env`

**Linux/macOS:**
```bash
./generate-user-env.sh
```

**Windows:**
```cmd
generate-user-env.bat
```

You can manually edit the `.env` file if needed.

### 2. Start your container

```bash
docker compose up -d
```

## 📁 Structure

```
.
├── data/                     # Example data volume
├── docker-compose.yml        # Main Compose file
├── generate-user-env.sh      # Linux/macOS UID/GID script
├── generate-user-env.bat     # Windows UID/GID fallback
└── README.md
```
