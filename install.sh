#!/bin/bash

# ===============================================
# Wi-Fi Security Auditor - Instalador Universal
# Instalación completa con UN SOLO COMANDO
# ===============================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# Variables de configuración
INSTALL_DIR="$HOME/wifi-security-auditor"
BIN_DIR="$HOME/.local/bin"
CONFIG_DIR="$HOME/.config/wifi-auditor"

# Banner de instalación
print_banner() {
    clear
    echo -e "${CYAN}"
    cat << 'EOF'
╔══════════════════════════════════════════════════════════════╗
║                Wi-Fi Security Auditor                       ║
║                  Instalador Universal                       ║
║              🚀 Instalación con UN comando 🚀               ║
╚══════════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
    echo -e "${GREEN}🎯 Instalando suite completa de auditoría Wi-Fi profesional${NC}"
    echo ""
}

# Detectar sistema operativo
detect_os() {
    if [[ -n "$TERMUX_VERSION" ]]; then
        OS="termux"
        PACKAGE_MANAGER="pkg"
    elif command -v apt >/dev/null 2>&1; then
        OS="debian"
        PACKAGE_MANAGER="apt"
    elif command -v yum >/dev/null 2>&1; then
        OS="redhat"
        PACKAGE_MANAGER="yum"
    elif command -v pacman >/dev/null 2>&1; then
        OS="arch"
        PACKAGE_MANAGER="pacman"
    else
        OS="unknown"
        PACKAGE_MANAGER="unknown"
    fi
    
    echo -e "${BLUE}🖥️ Sistema detectado: $OS${NC}"
}

# Verificar permisos
check_permissions() {
    if [[ "$OS" != "termux" && "$EUID" -eq 0 ]]; then
        echo -e "${RED}❌ No ejecutes este script como root${NC}"
        echo "Ejecuta como usuario normal - el script pedirá sudo cuando sea necesario"
        exit 1
    fi
}

# Instalar dependencias del sistema
install_system_dependencies() {
    echo -e "${BLUE}📦 Instalando dependencias del sistema...${NC}"
    
    case $OS in
        "termux")
            pkg update -y
            pkg install -y python git curl wget nmap hydra aircrack-ng hashcat
            ;;
        "debian")
            sudo apt update
            sudo apt install -y python3 python3-pip git curl wget nmap hydra aircrack-ng hashcat build-essential
            ;;
        "redhat")
            sudo yum update -y
            sudo yum install -y python3 python3-pip git curl wget nmap hydra aircrack-ng
            ;;
        "arch")
            sudo pacman -Syu --noconfirm
            sudo pacman -S --noconfirm python python-pip git curl wget nmap hydra aircrack-ng hashcat
            ;;
        *)
            echo -e "${YELLOW}⚠️ Sistema no reconocido, instalación manual de dependencias necesaria${NC}"
            ;;
    esac
    
    echo -e "${GREEN}✅ Dependencias del sistema instaladas${NC}"
}

# Crear estructura de directorios
create_directories() {
    echo -e "${BLUE}📁 Creando estructura de directorios...${NC}"
    
    mkdir -p "$INSTALL_DIR"/{core,tools,data,docs,scripts}
    mkdir -p "$BIN_DIR"
    mkdir -p "$CONFIG_DIR"
    mkdir -p "$HOME/.wifi-auditor"/{wordlists,captures,reports}
    
    echo -e "${GREEN}✅ Directorios creados${NC}"
}

# Descargar archivos del repositorio
download_files() {
    echo -e "${BLUE}⬇️ Descargando archivos del repositorio...${NC}"
    
    cd "$INSTALL_DIR"
    
    # URLs base del repositorio
    BASE_URL="https://raw.githubusercontent.com/MikeDioSystem2/Cyberseguridad/main"
    
    # Descargar archivos core
    curl -sSL "$BASE_URL/core/wifi_audit_termux.sh" -o core/wifi_audit_termux.sh
    curl -sSL "$BASE_URL/core/real_wifi_attacks.sh" -o core/real_wifi_attacks.sh
    
    # Descargar herramientas
    curl -sSL "$BASE_URL/tools/wifi_password_gen.py" -o tools/wifi_password_gen.py
    curl -sSL "$BASE_URL/tools/aircrack_concepts.sh" -o tools/aircrack_concepts.sh
    curl -sSL "$BASE_URL/tools/test_all_functions.sh" -o tools/test_all_functions.sh
    curl -sSL "$BASE_URL/tools/offline_mode.sh" -o tools/offline_mode.sh
    
    # Descargar scripts
    curl -sSL "$BASE_URL/scripts/install_dependencies.sh" -o scripts/install_dependencies.sh
    curl -sSL "$BASE_URL/scripts/run_demo.sh" -o scripts/run_demo.sh
    
    # Descargar datos
    curl -sSL "$BASE_URL/data/offline_wifi_data.json" -o data/offline_wifi_data.json
    
    # Hacer ejecutables
    chmod +x core/*.sh tools/*.sh tools/*.py scripts/*.sh
    
    echo -e "${GREEN}✅ Archivos descargados y configurados${NC}"
}

# Crear launcher principal
create_launcher() {
    echo -e "${BLUE}🚀 Creando launcher principal...${NC}"
    
    cat > "$BIN_DIR/wifi-auditor" << 'EOF'
#!/bin/bash

# Wi-Fi Security Auditor - Launcher Principal
INSTALL_DIR="$HOME/wifi-security-auditor"

# Verificar instalación
if [[ ! -d "$INSTALL_DIR" ]]; then
    echo "❌ Wi-Fi Security Auditor no está instalado"
    echo "Ejecuta: curl -sSL https://raw.githubusercontent.com/MikeDioSystem2/Cyberseguridad/main/install.sh | bash"
    exit 1
fi

cd "$INSTALL_DIR"

# Procesar argumentos
case "${1:-menu}" in
    "menu"|"")
        echo "🎯 Iniciando Wi-Fi Security Auditor..."
        ./core/wifi_audit_termux.sh
        ;;
    "demo")
        echo "🎬 Iniciando demostración..."
        ./scripts/run_demo.sh
        ;;
    "professional"|"pro")
        echo "🔥 Modo profesional - Técnicas reales..."
        ./core/real_wifi_attacks.sh
        ;;
    "test")
        echo "🧪 Ejecutando suite de pruebas..."
        ./tools/test_all_functions.sh
        ;;
    "wordlist")
        shift
        echo "📝 Generador de wordlists..."
        ./tools/wifi_password_gen.py "$@"
        ;;
    "offline")
        echo "📴 Modo offline..."
        ./tools/offline_mode.sh
        ;;
    "update")
        echo "🔄 Actualizando herramienta..."
        curl -sSL https://raw.githubusercontent.com/MikeDioSystem2/Cyberseguridad/main/install.sh | bash
        ;;
    "uninstall")
        echo "🗑️ Desinstalando..."
        rm -rf "$HOME/wifi-security-auditor"
        rm -f "$HOME/.local/bin/wifi-auditor"
        echo "✅ Desinstalación completa"
        ;;
    "help"|"-h"|"--help")
        echo "🛡️ Wi-Fi Security Auditor - Suite Profesional"
        echo ""
        echo "Uso: wifi-auditor [comando] [opciones]"
        echo ""
        echo "Comandos disponibles:"
        echo "  menu         Menú principal interactivo (default)"
        echo "  demo         Ejecutar demostración"
        echo "  pro          Modo profesional (técnicas reales)"
        echo "  test         Suite de pruebas automatizadas"
        echo "  wordlist     Generador de wordlists"
        echo "  offline      Modo offline completo"
        echo "  update       Actualizar herramienta"
        echo "  uninstall    Desinstalar completamente"
        echo "  help         Mostrar esta ayuda"
        echo ""
        echo "Ejemplos:"
        echo "  wifi-auditor                    # Menú principal"
        echo "  wifi-auditor demo              # Demostración"
        echo "  wifi-auditor pro               # Modo profesional"
        echo "  wifi-auditor wordlist --help   # Ayuda del generador"
        ;;
    *)
        echo "❌ Comando no reconocido: $1"
        echo "Usa 'wifi-auditor help' para ver comandos disponibles"
        exit 1
        ;;
esac
EOF
    
    chmod +x "$BIN_DIR/wifi-auditor"
    
    echo -e "${GREEN}✅ Launcher creado en $BIN_DIR/wifi-auditor${NC}"
}

# Configurar PATH
setup_path() {
    echo -e "${BLUE}🔧 Configurando PATH...${NC}"
    
    # Verificar si ya está en PATH
    if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
        # Agregar a shell profiles
        for profile in ~/.bashrc ~/.zshrc ~/.profile; do
            if [[ -f "$profile" ]]; then
                echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$profile"
            fi
        done
        
        # Para Termux
        if [[ "$OS" == "termux" ]]; then
            echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> ~/.bashrc
        fi
        
        export PATH="$BIN_DIR:$PATH"
    fi
    
    echo -e "${GREEN}✅ PATH configurado${NC}"
}

# Crear configuración inicial
create_config() {
    echo -e "${BLUE}⚙️ Creando configuración inicial...${NC}"
    
    cat > "$CONFIG_DIR/config.yml" << EOF
# Wi-Fi Security Auditor - Configuración
version: "2.0"
install_date: "$(date)"
install_dir: "$INSTALL_DIR"

# Configuración general
mode: "educational"  # educational | professional
gpu_acceleration: false
max_threads: 4
default_wordlist: "$HOME/.wifi-auditor/wordlists/common.txt"
output_directory: "$HOME/.wifi-auditor/reports"
report_format: "html"

# Configuración de red
interface_monitor: "auto"
channel_hopping: true
capture_timeout: 300

# Configuración de cracking
dictionary_size_limit: 100000000  # 100MB max
hashcat_workload: 3
aircrack_threads: 4
EOF
    
    echo -e "${GREEN}✅ Configuración creada${NC}"
}

# Descargar wordlists comunes
download_wordlists() {
    echo -e "${BLUE}📚 Descargando wordlists básicos...${NC}"
    
    WORDLIST_DIR="$HOME/.wifi-auditor/wordlists"
    
    # Wordlist común pequeño
    cat > "$WORDLIST_DIR/common.txt" << 'EOF'
123456
password
123456789
12345678
qwerty
abc123
password123
admin
123321
654321
111111
000000
iloveyou
adobe123
123123
sunshine
1314520
a1b2c3
123qwe
aaa111
qweasd
hello123
zxcvbn
1qaz2wsx
123654
superman
asdfgh
zxcvbnm
qwertyuiop
EOF
    
    echo -e "${GREEN}✅ Wordlists descargados${NC}"
}

# Ejecutar tests de instalación
run_installation_tests() {
    echo -e "${BLUE}🧪 Ejecutando tests de instalación...${NC}"
    
    cd "$INSTALL_DIR"
    
    # Test básico
    if ./tools/test_all_functions.sh >/dev/null 2>&1; then
        echo -e "${GREEN}✅ Tests básicos pasaron${NC}"
    else
        echo -e "${YELLOW}⚠️ Algunos tests fallaron (puede ser normal)${NC}"
    fi
    
    # Verificar comando principal
    if command -v wifi-auditor >/dev/null 2>&1; then
        echo -e "${GREEN}✅ Comando 'wifi-auditor' disponible${NC}"
    else
        echo -e "${YELLOW}⚠️ Comando no en PATH, reinicia terminal${NC}"
    fi
}

# Mostrar información post-instalación
show_post_install_info() {
    echo ""
    echo -e "${GREEN}🎉 ¡INSTALACIÓN COMPLETADA EXITOSAMENTE!${NC}"
    echo ""
    echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗"
    echo -e "║                    INFORMACIÓN DE USO                       ║"
    echo -e "╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${BLUE}🚀 Comandos disponibles:${NC}"
    echo -e "  ${GREEN}wifi-auditor${NC}          # Menú principal"
    echo -e "  ${GREEN}wifi-auditor demo${NC}     # Demostración interactiva"
    echo -e "  ${GREEN}wifi-auditor pro${NC}      # Modo profesional"
    echo -e "  ${GREEN}wifi-auditor test${NC}     # Suite de pruebas"
    echo -e "  ${GREEN}wifi-auditor help${NC}     # Ayuda completa"
    echo ""
    echo -e "${BLUE}📁 Directorios importantes:${NC}"
    echo -e "  Instalación: ${YELLOW}$INSTALL_DIR${NC}"
    echo -e "  Configuración: ${YELLOW}$CONFIG_DIR${NC}"
    echo -e "  Wordlists: ${YELLOW}$HOME/.wifi-auditor/wordlists${NC}"
    echo -e "  Reportes: ${YELLOW}$HOME/.wifi-auditor/reports${NC}"
    echo ""
    echo -e "${BLUE}🔧 Próximos pasos:${NC}"
    echo -e "  1. ${GREEN}Reinicia tu terminal${NC} (para actualizar PATH)"
    echo -e "  2. ${GREEN}Ejecuta: wifi-auditor${NC}"
    echo -e "  3. ${GREEN}¡Disfruta la herramienta!${NC}"
    echo ""
    echo -e "${RED}⚠️ RECORDATORIO LEGAL:${NC}"
    echo -e "  Solo usa en redes propias o con autorización explícita"
    echo -e "  El uso no autorizado es ilegal en la mayoría de países"
    echo ""
    echo -e "${YELLOW}📚 Documentación completa: https://github.com/MikeDioSystem2/Cyberseguridad${NC}"
    echo ""
}

# Función principal
main() {
    print_banner
    detect_os
    check_permissions
    
    echo -e "${BLUE}🔄 Iniciando instalación...${NC}"
    echo ""
    
    install_system_dependencies
    create_directories
    download_files
    create_launcher
    setup_path
    create_config
    download_wordlists
    run_installation_tests
    
    show_post_install_info
}

# Manejo de errores
handle_error() {
    echo ""
    echo -e "${RED}❌ Error durante la instalación en la línea $1${NC}"
    echo -e "${YELLOW}💡 Soluciones:${NC}"
    echo "  1. Verifica tu conexión a internet"
    echo "  2. Ejecuta con más privilegios si es necesario"
    echo "  3. Instala dependencias manualmente"
    echo "  4. Reporta el error en: https://github.com/MikeDioSystem2/Cyberseguridad/issues"
    exit 1
}

trap 'handle_error $LINENO' ERR

# Ejecutar instalación
main "$@"
