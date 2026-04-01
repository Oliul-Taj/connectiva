#!/bin/bash

# ============================================================
#   🚀 CONNECTIVA — Smart Startup Script
#   Works from ANY location — just run: bash start.sh
# ============================================================

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BOLD='\033[1m'
RESET='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKEND_PID_FILE="/tmp/connectiva_backend.pid"

echo -e "${BOLD}"
echo "  ╔════════════════════════════════════════════════╗"
echo "   Project:  🚀 CONNECTIVA"
echo "   $SCRIPT_DIR"                      
echo "  ╚════════════════════════════════════════════════╝"
echo -e "${RESET}"

# ── Find frontend and backend folders ──────────────────────
find_dir() {
    local name=$1
    for path in \
        "$SCRIPT_DIR/$name" \
        "$SCRIPT_DIR/website/$name" \
        "$SCRIPT_DIR/website/frontend" \
        "$SCRIPT_DIR/frontend"; do
        [ -d "$path" ] && echo "$path" && return
    done
}

FRONTEND_DIR=$(find_dir "frontend")
BACKEND_DIR=""
for path in \
    "$SCRIPT_DIR/backend" \
    "$SCRIPT_DIR/website/backend"; do
    [ -f "$path/app.py" ] && BACKEND_DIR="$path" && break
done

echo -e "${CYAN}Frontend: ${FRONTEND_DIR:-NOT FOUND}${RESET}"
echo -e "${CYAN}Backend:  ${BACKEND_DIR:-NOT FOUND}${RESET}"
echo ""

# ── Check Node.js ───────────────────────────────────────────
if ! command -v node &>/dev/null; then
    echo -e "${YELLOW}Node.js not found. Installing...${RESET}"
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo bash -
    sudo apt-get install -y nodejs
fi
echo -e "${GREEN}✔ Node $(node -v)${RESET}"

# ── Setup Backend ───────────────────────────────────────────
if [ -n "$BACKEND_DIR" ]; then
    echo -e "\n${CYAN}${BOLD}Setting up backend...${RESET}"
    # Backend now reads canonical CSVs directly from files/data, so startup
    # does not duplicate datasets into website/backend.
    cd "$BACKEND_DIR"

    # Always recreate venv to fix broken paths after copy
    if [ ! -f "venv/bin/python3" ] || ! venv/bin/python3 -c "import flask" &>/dev/null; then
        echo -e "${YELLOW}Recreating Python venv (broken or missing)...${RESET}"
        rm -rf venv
        python3 -m venv venv
        venv/bin/pip install --quiet flask flask-cors pandas numpy scikit-learn requests beautifulsoup4 openpyxl pdfplumber python-docx lxml
        echo -e "${GREEN}✔ Backend dependencies installed${RESET}"
    else
        echo -e "${GREEN}✔ Backend venv OK${RESET}"
    fi
else
    echo -e "${RED}✗ Backend not found — skipping${RESET}"
fi

# ── Setup Frontend predev Python deps (Pandas) ────────────
# process_ramgati_data.py is executed with `python3 scripts/...` (system python).
# We avoid system-wide pip (PEP668) by using a dedicated venv and then overriding predev.
echo -e "\n${CYAN}${BOLD}Ensuring Python deps for frontend predev...${RESET}"
FRONTEND_PY_VENV="$SCRIPT_DIR/website/frontend/.venv"
if [ ! -f "$FRONTEND_PY_VENV/bin/python3" ]; then
    echo -e "${YELLOW}Creating frontend python venv...${RESET}"
    python3 -m venv "$FRONTEND_PY_VENV"
fi
"$FRONTEND_PY_VENV/bin/pip" -q install --upgrade pip >/dev/null 2>&1 || true
"$FRONTEND_PY_VENV/bin/pip" -q show pandas >/dev/null 2>&1 || "$FRONTEND_PY_VENV/bin/pip" -q install pandas openpyxl

# ── Setup Frontend ───────────────────────────────────────────
if [ -n "$FRONTEND_DIR" ]; then
    echo -e "\n${CYAN}${BOLD}Setting up frontend...${RESET}"
    cd "$FRONTEND_DIR"
    VITE_ENTRY="node_modules/vite/dist/node/cli.js"
    VITE_CHUNKS="node_modules/vite/dist/node/chunks"
    if [ ! -d "node_modules" ] || [ ! -f "$VITE_ENTRY" ] || [ ! -d "$VITE_CHUNKS" ]; then
        echo -e "${YELLOW}Installing npm packages (repairing missing/corrupt Vite install if needed)...${RESET}"
        rm -rf node_modules
        if [ -f "package-lock.json" ]; then
            npm ci --legacy-peer-deps --silent
        else
            npm install --legacy-peer-deps --silent
        fi
    fi
    echo -e "${GREEN}✔ Frontend ready${RESET}"
else
    echo -e "${RED}✗ Frontend not found${RESET}"
    exit 1
fi

# ── Launch Backend in background ───────────────────────────
if [ -n "$BACKEND_DIR" ]; then
    echo -e "\n${CYAN}${BOLD}Starting backend on port 5000...${RESET}"

    if curl -s http://localhost:5000/api/summary &>/dev/null; then
        echo -e "${GREEN}✔ Backend already responding on http://localhost:5000${RESET}"
        if [ -f "$BACKEND_PID_FILE" ] && kill -0 "$(cat "$BACKEND_PID_FILE")" 2>/dev/null; then
            BACKEND_PID="$(cat "$BACKEND_PID_FILE")"
            echo -e "${CYAN}Tracking existing backend PID $BACKEND_PID for Ctrl+C cleanup.${RESET}"
        else
            BACKEND_PID=""
            echo -e "${YELLOW}Existing backend was not started by this setup.sh session; it will not be killed automatically.${RESET}"
        fi
    else
        cd "$BACKEND_DIR"
        nohup venv/bin/python3 app.py > /tmp/connectiva_backend.log 2>&1 &
        BACKEND_PID=$!
        echo "$BACKEND_PID" > "$BACKEND_PID_FILE"
        echo -e "${GREEN}✔ Backend started (PID $BACKEND_PID)${RESET}"

        echo -n "  Waiting for backend"
        for i in $(seq 1 15); do
            sleep 1
            echo -n "."
            if curl -s http://localhost:5000/api/summary &>/dev/null; then
                echo -e "\n${GREEN}✔ Backend responding on http://localhost:5000${RESET}"
                break
            fi
            if ! kill -0 "$BACKEND_PID" 2>/dev/null; then
                echo -e "\n${RED}✗ Backend process exited early — check /tmp/connectiva_backend.log${RESET}"
                break
            fi
            if [ $i -eq 15 ]; then
                echo -e "\n${YELLOW}⚠ Backend slow to start — check /tmp/connectiva_backend.log${RESET}"
            fi
        done
    fi
fi

# ── Launch Frontend ─────────────────────────────────────────
echo -e "\n${CYAN}${BOLD}Starting frontend...${RESET}"
cd "$FRONTEND_DIR"

(sleep 3 && xdg-open http://localhost:5173 2>/dev/null || open http://localhost:5173 2>/dev/null) &

# Use local node_modules binaries (prevents "vite: not found")
export PATH="$FRONTEND_DIR/node_modules/.bin:$PATH"

# Ensure the predev python step uses the venv python
export PREDEV_PY="$FRONTEND_PY_VENV/bin/python3"

# ── Cleanup only when user stops the program ────────────────
cleanup() {
    echo -e "\n${YELLOW}Ctrl+C received. Shutting down and cleaning up...${RESET}"
    [ -n "$BACKEND_PID" ] && kill "$BACKEND_PID" 2>/dev/null
    rm -f "$BACKEND_PID_FILE"

    echo -e "${YELLOW}Removing dependencies to save space and keep project dynamic...${RESET}"
    [ -n "$BACKEND_DIR" ] && rm -rf "$BACKEND_DIR/venv" "$BACKEND_DIR/__pycache__" "$BACKEND_DIR/"*.csv
    [ -n "$FRONTEND_DIR" ] && rm -rf "$FRONTEND_DIR/node_modules" "$FRONTEND_DIR/.venv" "$FRONTEND_DIR/dist" "$FRONTEND_DIR/data"

    rm -f /tmp/connectiva_backend.log
    find "$SCRIPT_DIR" -name "*.log" -type f -delete 2>/dev/null || true

    echo -e "${GREEN}Cleanup complete. Space saved.${RESET}"
    exit 0
}
trap cleanup INT TERM

npm run dev
FRONTEND_STATUS=$?

if [ "$FRONTEND_STATUS" -eq 130 ] || [ "$FRONTEND_STATUS" -eq 143 ]; then
    cleanup
fi

echo -e "${RED}Frontend stopped unexpectedly (exit $FRONTEND_STATUS). Keeping backend and dependencies for debugging.${RESET}"
echo -e "${YELLOW}When ready to clean manually, press Ctrl+C during ./setup.sh or remove venv/node_modules yourself.${RESET}"
exit "$FRONTEND_STATUS"

