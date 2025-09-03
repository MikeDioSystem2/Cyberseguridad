#!/bin/bash

# ===============================================
# Demostración Completa del Wi-Fi Security Auditor
# Script de inicio rápido y demo
# ===============================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# Banner
print_demo_banner() {
    clear
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║              WI-FI SECURITY AUDITOR DEMO                    ║"
    echo "║                Educational Tool Showcase                     ║"
    echo "║                                                              ║"
    echo "║     📡 Para Termux (Sin Root) - Fines Educativos 📚        ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo ""
}

# Verificar archivos necesarios
check_files() {
    echo -e "${BLUE}🔍 Verificando archivos del proyecto...${NC}"
    
    required_files=(
        "wifi_audit_termux.sh:Script principal con menú interactivo"
        "install_dependencies.sh:Instalador de dependencias para Termux"  
        "aircrack_concepts.sh:Simulaciones de conceptos de Aircrack-ng"
        "wifi_password_gen.py:Generador de contraseñas en Python"
        "README.md:Documentación completa del proyecto"
    )
    
    all_present=true
    
    for file_info in "${required_files[@]}"; do
        filename=$(echo "$file_info" | cut -d':' -f1)
        description=$(echo "$file_info" | cut -d':' -f2)
        
        if [[ -f "$filename" ]]; then
            echo -e "${GREEN}✅ $filename${NC} - $description"
        else
            echo -e "${RED}❌ $filename${NC} - $description (FALTANTE)"
            all_present=false
        fi
    done
    
    echo ""
    
    if [[ "$all_present" == true ]]; then
        echo -e "${GREEN}🎉 Todos los archivos están presentes${NC}"
        return 0
    else
        echo -e "${RED}⚠️  Algunos archivos faltan. La demo puede no funcionar completamente.${NC}"
        return 1
    fi
}

# Demostración rápida de funcionalidades
quick_demo() {
    echo -e "${PURPLE}🚀 DEMOSTRACIÓN RÁPIDA DE FUNCIONALIDADES${NC}"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    
    echo -e "${BLUE}1. Generando diccionario de contraseñas comunes...${NC}"
    
    # Generar diccionario pequeño para demo
    demo_dict="demo_passwords.txt"
    cat > "$demo_dict" << 'EOF'
123456
password
admin
wifi
12345678
qwerty
123123
abc123
password123
welcome
EOF
    
    echo "✅ Diccionario generado: $demo_dict ($(wc -l < "$demo_dict") contraseñas)"
    echo ""
    
    echo -e "${BLUE}2. Demostrando generador de contraseñas seguras...${NC}"
    echo "Contraseñas seguras generadas:"
    
    for i in {1..3}; do
        secure_pass=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=' < /dev/urandom | head -c12)
        echo "  Contraseña $i: $secure_pass"
    done
    echo ""
    
    echo -e "${BLUE}3. Simulando análisis de red Wi-Fi...${NC}"
    echo "Redes Wi-Fi simuladas detectadas:"
    
    networks=(
        "HomeNetwork|WPA2|-45dBm|Canal 11"
        "OfficeWiFi|WPA2|-62dBm|Canal 6"  
        "PublicHotspot|Open|-58dBm|Canal 1"
        "OldRouter|WEP|-72dBm|Canal 3"
    )
    
    for network in "${networks[@]}"; do
        name=$(echo "$network" | cut -d'|' -f1)
        security=$(echo "$network" | cut -d'|' -f2)
        signal=$(echo "$network" | cut -d'|' -f3)
        channel=$(echo "$network" | cut -d'|' -f4)
        
        case $security in
            "WPA2") color="${GREEN}" ;;
            "WEP")  color="${RED}" ;;
            "Open") color="${YELLOW}" ;;
            *)      color="${NC}" ;;
        esac
        
        echo -e "  📶 $name - ${color}$security${NC} - $signal - $channel"
    done
    
    echo ""
    echo -e "${BLUE}4. Análisis de seguridad simulado...${NC}"
    echo ""
    
    security_analysis=(
        "HomeNetwork:WPA2:SEGURO:Contraseña compleja detectada"
        "OfficeWiFi:WPA2:MODERADO:Posible nombre predecible"
        "PublicHotspot:Open:CRÍTICO:Sin cifrado - Datos expuestos"
        "OldRouter:WEP:CRÍTICO:Cifrado obsoleto y vulnerable"
    )
    
    for analysis in "${security_analysis[@]}"; do
        name=$(echo "$analysis" | cut -d':' -f1)
        type=$(echo "$analysis" | cut -d':' -f2)
        level=$(echo "$analysis" | cut -d':' -f3)
        desc=$(echo "$analysis" | cut -d':' -f4)
        
        case $level in
            "SEGURO")   color="${GREEN}";   icon="✅" ;;
            "MODERADO") color="${YELLOW}";  icon="⚠️" ;;
            "CRÍTICO")  color="${RED}";     icon="🚨" ;;
        esac
        
        echo -e "  $icon $name ($type): ${color}$level${NC} - $desc"
    done
    
    echo ""
    
    # Limpiar archivo temporal
    rm -f "$demo_dict"
}

# Mostrar información del proyecto
show_project_info() {
    echo -e "${PURPLE}📋 INFORMACIÓN DEL PROYECTO${NC}"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    echo -e "${BLUE}🎯 OBJETIVO:${NC}"
    echo "Herramienta educativa para aprender conceptos de seguridad Wi-Fi"
    echo "basada en las técnicas de Aircrack-ng, pero adaptada para Termux sin root"
    echo ""
    
    echo -e "${BLUE}📦 COMPONENTES PRINCIPALES:${NC}"
    echo "• Script principal interactivo con múltiples opciones"
    echo "• Instalador automatizado de dependencias"
    echo "• Simulador de conceptos de Aircrack-ng" 
    echo "• Generador de contraseñas y diccionarios"
    echo "• Documentación completa y guías de uso"
    echo ""
    
    echo -e "${BLUE}🎓 VALOR EDUCATIVO:${NC}"
    echo "• Comprensión de vulnerabilidades Wi-Fi comunes"
    echo "• Aprendizaje de metodologías de auditoría"
    echo "• Conocimiento de herramientas de seguridad"
    echo "• Concienciación sobre aspectos legales y éticos"
    echo "• Mejores prácticas de seguridad inalámbrica"
    echo ""
    
    echo -e "${YELLOW}⚠️  LIMITACIONES TÉCNICAS:${NC}"
    echo "• Sin privilegios root: funcionalidad muy limitada"
    echo "• No puede capturar tráfico real ni handshakes"
    echo "• Solo simulaciones y conceptos teóricos"
    echo "• Dependiente de APIs de Termux para algunas funciones"
    echo ""
    
    echo -e "${GREEN}✅ USO APROPIADO:${NC}"
    echo "• Educación y aprendizaje personal"
    echo "• Auditorías autorizadas en redes propias"
    echo "• Investigación académica en entornos controlados"
    echo "• Preparación para certificaciones de seguridad"
    echo ""
}

# Menú de demostración
show_demo_menu() {
    echo -e "${CYAN}╔═══════════════════════════════════════╗"
    echo -e "║              MENÚ DEMO                ║"
    echo -e "╚═══════════════════════════════════════╝${NC}"
    echo ""
    echo "1) Verificar archivos del proyecto"
    echo "2) Ejecutar demostración rápida"
    echo "3) Mostrar información del proyecto"
    echo "4) Ejecutar instalador de dependencias"
    echo "5) Lanzar script principal"
    echo "6) Ejecutar simulaciones de Aircrack-ng"
    echo "7) 🔥 Ejecutar técnicas REALES (sin simulaciones)"
    echo "8) Probar generador de contraseñas Python"
    echo "9) Mostrar documentación (README)"
    echo "0) Salir"
    echo ""
    echo -n "Selecciona una opción [0-9]: "
}

# Función principal de demo
main() {
    print_demo_banner
    
    echo -e "${BLUE}🌟 ¡Bienvenido a la demostración del Wi-Fi Security Auditor!${NC}"
    echo ""
    echo -e "${YELLOW}Esta herramienta educativa te permitirá explorar conceptos de${NC}"
    echo -e "${YELLOW}seguridad Wi-Fi de manera segura y legal en Termux.${NC}"
    echo ""
    echo -e "${RED}⚠️  RECORDATORIO: Solo para fines educativos y redes propias ⚠️${NC}"
    echo ""
    echo "Presiona Enter para continuar..."
    read -r
    
    while true; do
        clear
        print_demo_banner
        show_demo_menu
        read -r choice
        echo ""
        
        case $choice in
            1) check_files ;;
            2) quick_demo ;;
            3) show_project_info ;;
            4) 
                if [[ -f "install_dependencies.sh" ]]; then
                    echo -e "${GREEN}Ejecutando instalador...${NC}"
                    ./install_dependencies.sh
                else
                    echo -e "${RED}❌ install_dependencies.sh no encontrado${NC}"
                fi
                ;;
            5)
                if [[ -f "wifi_audit_termux.sh" ]]; then
                    echo -e "${GREEN}Lanzando script principal...${NC}"
                    ./wifi_audit_termux.sh
                else
                    echo -e "${RED}❌ wifi_audit_termux.sh no encontrado${NC}"
                fi
                ;;
            6)
                if [[ -f "aircrack_concepts.sh" ]]; then
                    echo -e "${GREEN}Ejecutando simulaciones...${NC}"
                    ./aircrack_concepts.sh
                else
                    echo -e "${RED}❌ aircrack_concepts.sh no encontrado${NC}"
                fi
                ;;
            7)
                if [[ -f "real_wifi_attacks.sh" ]]; then
                    echo -e "${RED}⚠️ TÉCNICAS REALES - SOLO PARA REDES PROPIAS ⚠️${NC}"
                    echo "Estas técnicas NO son simuladas y funcionan realmente"
                    echo ""
                    read -p "¿Confirmas que usarás esto solo en TU red Wi-Fi? [si/NO]: " confirm
                    if [[ "$confirm" == "si" || "$confirm" == "SI" ]]; then
                        ./real_wifi_attacks.sh
                    else
                        echo -e "${RED}❌ Acceso denegado por seguridad${NC}"
                    fi
                else
                    echo -e "${RED}❌ real_wifi_attacks.sh no encontrado${NC}"
                fi
                ;;
            8)
                if [[ -f "wifi_password_gen.py" ]]; then
                    echo -e "${GREEN}Probando generador Python...${NC}"
                    echo "Generando 5 contraseñas seguras:"
                    python3 wifi_password_gen.py --secure 5 --length 14
                else
                    echo -e "${RED}❌ wifi_password_gen.py no encontrado${NC}"
                fi
                ;;
            9)
                if [[ -f "README.md" ]]; then
                    echo -e "${GREEN}Mostrando README.md:${NC}"
                    echo ""
                    if command -v less >/dev/null 2>&1; then
                        less README.md
                    else
                        cat README.md
                    fi
                else
                    echo -e "${RED}❌ README.md no encontrado${NC}"
                fi
                ;;
            0) 
                echo -e "${GREEN}🎉 ¡Gracias por probar la demostración!${NC}"
                echo ""
                echo -e "${BLUE}💡 Próximos pasos sugeridos:${NC}"
                echo "1. Ejecuta el instalador si aún no lo has hecho"
                echo "2. Explora el script principal con todas sus opciones"
                echo "3. Revisa la documentación completa en README.md"
                echo "4. Practica con las simulaciones de Aircrack-ng"
                echo ""
                echo -e "${YELLOW}Recuerda: Usa estos conocimientos de manera ética y legal${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}❌ Opción no válida. Intenta de nuevo.${NC}"
                ;;
        esac
        
        echo ""
        echo -e "${BLUE}Presiona Enter para continuar...${NC}"
        read -r
    done
}

# Ejecutar si es llamado directamente
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi
