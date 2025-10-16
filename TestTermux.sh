#!/data/data/com.termux/files/usr/bin/bash

# Script d'informations système pour Termux
# Utile pour monitorer votre appareil Android

clear
echo "======================================"
echo "   INFORMATIONS SYSTÈME TERMUX"
echo "======================================"
echo ""

# Informations de base
echo "📱 APPAREIL:"
echo "  Modèle: $(getprop ro.product.model)"
echo "  Fabricant: $(getprop ro.product.manufacturer)"
echo "  Version Android: $(getprop ro.build.version.release)"
echo ""

# Informations CPU
echo "🔧 PROCESSEUR:"
if [ -f /proc/cpuinfo ]; then
    cpu_model=$(grep -m1 "Hardware" /proc/cpuinfo | cut -d: -f2 | xargs)
    cpu_cores=$(grep -c "processor" /proc/cpuinfo)
    echo "  Modèle: $cpu_model"
    echo "  Cœurs: $cpu_cores"
fi
echo ""

# Informations mémoire
echo "💾 MÉMOIRE:"
if command -v free &> /dev/null; then
    free -h | grep -E "Mem|Swap"
else
    echo "  Commande 'free' non disponible"
    echo "  Installez avec: pkg install procps"
fi
echo ""

# Stockage
echo "💿 STOCKAGE:"
df -h | grep -E "Filesystem|/data|/storage"
echo ""

# Réseau
echo "🌐 RÉSEAU:"
if command -v ip &> /dev/null; then
    echo "  Interfaces actives:"
    ip -br addr | grep UP
else
    echo "  Commande 'ip' non disponible"
    echo "  Installez avec: pkg install iproute2"
fi
echo ""

# Batterie
echo "🔋 BATTERIE:"
battery_level=$(termux-battery-status 2>/dev/null | grep percentage | cut -d: -f2 | tr -d ' ,"')
battery_status=$(termux-battery-status 2>/dev/null | grep status | cut -d: -f2 | tr -d ' ,"')
if [ -n "$battery_level" ]; then
    echo "  Niveau: $battery_level%"
    echo "  État: $battery_status"
else
    echo "  API Termux non disponible"
    echo "  Installez: pkg install termux-api"
fi
echo ""

# Processus actifs
echo "⚙️  TOP 5 PROCESSUS (CPU):"
if command -v top &> /dev/null; then
    top -bn1 | head -n 12 | tail -n 5
else
    ps aux | head -n 6
fi
echo ""

echo "======================================"
echo "✅ Scan terminé!"
echo "======================================"
