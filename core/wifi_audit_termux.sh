#!/bin/bash

# ===================================
# Script Educativo de Auditoría Wi-Fi
# Para Termux (Sin Privilegios Root)
# ===================================
# 
# ⚠️  ADVERTENCIA LEGAL ⚠️
# Este script es SOLO para fines educativos y pruebas en redes propias.
# El acceso no autorizado a redes Wi-Fi es ILEGAL en muchos países.
# El usuario es responsable del uso de este script.
# 
# 📚 PROPÓSITO EDUCATIVO:
# - Demostrar conceptos de seguridad Wi-Fi
# - Mostrar limitaciones sin privilegios root
# - Enseñar mejores prácticas de seguridad
# 
# 🔴 LIMITACIONES SIN ROOT:
# - No se puede activar modo monitor
# - No se pueden capturar handshakes reales
# - No se puede usar aircrack-ng completamente
# - Funcionalidades muy limitadas de análisis
#
# Basado en conceptos de Aircrack-ng suite
# ===================================

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Banner
print_banner() {
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║                   WiFi Security Auditor                     ║"
    echo "║                    Educational Version                      ║"
    echo "║                   For Termux (No Root)                     ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo -e "${RED}⚠️  SOLO PARA FINES EDUCATIVOS Y REDES PROPIAS ⚠️${NC}"
    echo ""
}

# Función para mostrar limitaciones sin root
show_limitations() {
    echo -e "${YELLOW}🔴 LIMITACIONES SIN PRIVILEGIOS ROOT:${NC}"
    echo "• No se puede poner la tarjeta Wi-Fi en modo monitor"
    echo "• No se pueden capturar handshakes WPA/WPA2 reales"
    echo "• No se puede usar aircrack-ng para ataques activos"
    echo "• No se puede realizar inyección de paquetes"
    echo "• Funcionalidades de análisis muy limitadas"
    echo ""
    echo -e "${GREEN}✅ LO QUE SÍ PODEMOS HACER:${NC}"
    echo "• Escanear redes Wi-Fi disponibles"
    echo "• Generar diccionarios de contraseñas comunes"
    echo "• Analizar información básica de redes"
    echo "• Aprender conceptos de seguridad Wi-Fi"
    echo "• Simular ataques de diccionario (educativo)"
    echo ""
}

# Función para verificar herramientas instaladas
check_tools() {
    echo -e "${BLUE}🔧 Verificando herramientas disponibles...${NC}"
    
    tools=("termux-wifi-scaninfo" "nmap" "curl" "awk" "grep")
    available_tools=()
    
    for tool in "${tools[@]}"; do
        if command -v "$tool" >/dev/null 2>&1; then
            echo -e "${GREEN}✅ $tool: Disponible${NC}"
            available_tools+=("$tool")
        else
            echo -e "${YELLOW}⚠️  $tool: No disponible${NC}"
        fi
    done
    
    echo ""
    if [[ ${#available_tools[@]} -eq 0 ]]; then
        echo -e "${RED}❌ No se encontraron herramientas útiles${NC}"
        echo "Instale algunas herramientas con: pkg install nmap curl"
    fi
}

# Función para escanear redes Wi-Fi
scan_wifi_networks() {
    echo -e "${PURPLE}📡 ESCANEANDO REDES WI-FI...${NC}"
    echo "════════════════════════════════════════════════════"
    
    if command -v termux-wifi-scaninfo >/dev/null 2>&1; then
        echo -e "${GREEN}Usando termux-wifi-scaninfo:${NC}"
        termux-wifi-scaninfo 2>/dev/null || echo -e "${YELLOW}No se pudo obtener información de Wi-Fi${NC}"
    else
        echo -e "${YELLOW}termux-wifi-scaninfo no disponible${NC}"
        echo "Para instalarlo: pkg install termux-api"
        echo "Luego instala Termux:API desde F-Droid"
    fi
    
    echo ""
    echo -e "${BLUE}💡 INFORMACIÓN EDUCATIVA SOBRE CIFRADO:${NC}"
    echo "• WEP: Cifrado obsoleto y muy vulnerable (no usar)"
    echo "• WPA: Vulnerable a ataques de diccionario"
    echo "• WPA2: Más seguro, pero vulnerable con contraseñas débiles"
    echo "• WPA3: Estándar más reciente y seguro"
    echo "• WPS: Protocolo vulnerable, puede ser explotado"
    echo ""
}

# Función para generar diccionario de contraseñas comunes
generate_password_dictionary() {
    echo -e "${PURPLE}📝 GENERANDO DICCIONARIO DE CONTRASEÑAS COMUNES...${NC}"
    echo "════════════════════════════════════════════════════════════"
    
    dict_file="common_passwords.txt"
    
    # Contraseñas comunes en español y latinoamérica
    cat > "$dict_file" << 'EOF'
123456
password
123456789
12345678
1234
12345
password123
admin
qwerty
123123
abc123
Password1
12341234
1234567890
password1
123qwe
admin123
root
toor
pass
usuario
123321
654321
111111
000000
1q2w3e4r
qwerty123
abcd1234
1234qwer
welcome
guest
letmein
dragon
monkey
sunshine
iloveyou
princess
rockyou
123abc
soccer
football
master
jordan
harley
ranger
jennifer
hunter
buster
tigger
cookie
1234567
michelle
freedom
charlie
orange
chicken
rainbow
secret
jessica
martin
hannah
shadow
mickey
angel
987654321
superman
michael
internet
service
computer
scooter
bluemoon
rabbit
enter
chelsea
mustang
access
dallas
thunder
taylor
matrix
mobilemail
mom
monitor
keyboard
StartPage
alexander
diamond
1111
2222
3333
4444
5555
6666
7777
8888
9999
0000
wifi
password
internet
router
admin
user
guest
public
private
network
wireless
modem
conexion
casa
hogar
familia
nombre
default
1234567890
qwertyuiop
asdfghjkl
zxcvbnm
abcdefg
mypassword
changeme
newpass
temp
test
demo
sample
example
default
EOF

    echo -e "${GREEN}✅ Diccionario generado: $dict_file${NC}"
    echo "Total de contraseñas: $(wc -l < "$dict_file")"
    echo ""
    
    echo -e "${BLUE}💡 EDUCATIVO - CONTRASEÑAS DÉBILES:${NC}"
    echo "Las contraseñas más comunes son:"
    head -10 "$dict_file" | nl
    echo ""
    echo -e "${YELLOW}⚠️  Estas contraseñas SON MUY INSEGURAS${NC}"
    echo "Usa contraseñas largas, complejas y únicas para cada red"
    echo ""
}

# Función para simular análisis de handshake (educativo)
simulate_handshake_analysis() {
    echo -e "${PURPLE}🤝 SIMULACIÓN EDUCATIVA: ANÁLISIS DE HANDSHAKE${NC}"
    echo "═════════════════════════════════════════════════════════════"
    
    echo -e "${BLUE}📚 CONCEPTO DE HANDSHAKE WPA/WPA2:${NC}"
    echo "1. Un handshake es el intercambio de paquetes durante la conexión"
    echo "2. Contiene información cifrada que puede ser atacada offline"
    echo "3. Se necesitan 4 paquetes específicos para captura completa"
    echo "4. Sin modo monitor, NO podemos capturar handshakes reales"
    echo ""
    
    echo -e "${YELLOW}🔴 LIMITACIONES EN TERMUX SIN ROOT:${NC}"
    echo "• No acceso a modo monitor de la tarjeta Wi-Fi"
    echo "• No se puede usar airodump-ng para capturar tráfico"
    echo "• No se puede forzar desconexión con aireplay-ng"
    echo "• aircrack-ng requiere archivos de captura reales"
    echo ""
    
    echo -e "${GREEN}✅ SIMULACIÓN EDUCATIVA:${NC}"
    echo "Supongamos que tenemos un archivo de handshake: ejemplo.cap"
    echo "Comando teórico de aircrack-ng:"
    echo "aircrack-ng -w common_passwords.txt ejemplo.cap"
    echo ""
    
    # Simulación de proceso
    echo "Simulando análisis de diccionario..."
    total_passwords=$(wc -l < "common_passwords.txt" 2>/dev/null || echo "100")
    
    for i in {1..10}; do
        password=$(sed -n "${i}p" "common_passwords.txt" 2>/dev/null || echo "password$i")
        echo "Probando contraseña $i/$total_passwords: $password"
        sleep 0.5
    done
    
    echo -e "${GREEN}✅ Simulación completada${NC}"
    echo -e "${YELLOW}En un escenario real, esto podría tomar horas o días${NC}"
    echo ""
}

# Función para información sobre WPS
wps_info() {
    echo -e "${PURPLE}📶 INFORMACIÓN EDUCATIVA SOBRE WPS${NC}"
    echo "═══════════════════════════════════════════════════════"
    
    echo -e "${BLUE}❓ ¿QUÉ ES WPS?${NC}"
    echo "Wi-Fi Protected Setup - protocolo para simplificar conexiones"
    echo ""
    
    echo -e "${RED}🔓 VULNERABILIDADES DE WPS:${NC}"
    echo "• PIN de 8 dígitos vulnerable a fuerza bruta"
    echo "• Ataques Pixie Dust en implementaciones defectuosas"
    echo "• NULL PIN attacks en algunos routers"
    echo "• Reaver y Bully son herramientas comunes para WPS"
    echo ""
    
    echo -e "${YELLOW}⚠️  EN TERMUX SIN ROOT:${NC}"
    echo "• No se pueden ejecutar ataques WPS reales"
    echo "• Se requiere modo monitor para wash/reaver/bully"
    echo "• Solo podemos aprender sobre la teoría"
    echo ""
    
    echo -e "${GREEN}✅ RECOMENDACIONES DE SEGURIDAD:${NC}"
    echo "• DESHABILITA WPS en tu router si no lo necesitas"
    echo "• Usa contraseñas WPA2/WPA3 largas y complejas"
    echo "• Actualiza firmware del router regularmente"
    echo "• Usa filtrado MAC como capa adicional"
    echo ""
}

# Función para generar contraseñas seguras
generate_secure_passwords() {
    echo -e "${PURPLE}🔐 GENERADOR DE CONTRASEÑAS SEGURAS${NC}"
    echo "═══════════════════════════════════════════════════════"
    
    echo -e "${GREEN}Generando contraseñas seguras para Wi-Fi:${NC}"
    echo ""
    
    for i in {1..5}; do
        # Generar contraseña segura de 16 caracteres
        password=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=' < /dev/urandom | head -c16)
        echo "Contraseña $i: $password"
    done
    
    echo ""
    echo -e "${BLUE}💡 CARACTERÍSTICAS DE UNA CONTRASEÑA SEGURA:${NC}"
    echo "• Al menos 12-16 caracteres de longitud"
    echo "• Mezcla de mayúsculas, minúsculas, números y símbolos"
    echo "• No usar palabras del diccionario"
    echo "• No usar información personal"
    echo "• Única para cada red/servicio"
    echo ""
}

# Función para mostrar herramientas de Aircrack-ng suite
show_aircrack_tools() {
    echo -e "${PURPLE}🛠️  HERRAMIENTAS DE AIRCRACK-NG SUITE${NC}"
    echo "═════════════════════════════════════════════════════════"
    
    echo -e "${BLUE}HERRAMIENTAS PRINCIPALES:${NC}"
    echo ""
    
    tools_info=(
        "aircrack-ng:Descifra contraseñas WEP/WPA a partir de archivos de captura"
        "airodump-ng:Captura paquetes y muestra información de redes Wi-Fi"
        "aireplay-ng:Inyecta paquetes para acelerar ataques y capturar handshakes"
        "airmon-ng:Activa y desactiva el modo monitor en tarjetas Wi-Fi"
        "airdecap-ng:Descifra archivos de captura WEP/WPA"
        "packetforge-ng:Crea paquetes cifrados para inyección"
        "ivstools:Herramientas para manipular archivos IVS"
        "airbase-ng:Implementa puntos de acceso falsos"
        "airtun-ng:Crea túneles virtuales"
    )
    
    for tool_info in "${tools_info[@]}"; do
        tool_name=$(echo "$tool_info" | cut -d':' -f1)
        tool_desc=$(echo "$tool_info" | cut -d':' -f2)
        
        if command -v "$tool_name" >/dev/null 2>&1; then
            echo -e "${GREEN}✅ $tool_name:${NC} $tool_desc"
        else
            echo -e "${YELLOW}❌ $tool_name:${NC} $tool_desc ${YELLOW}(No disponible)${NC}"
        fi
    done
    
    echo ""
    echo -e "${RED}⚠️  NOTA IMPORTANTE:${NC}"
    echo "La mayoría de estas herramientas requieren:"
    echo "• Privilegios de root"
    echo "• Tarjeta Wi-Fi compatible con modo monitor"
    echo "• Drivers específicos"
    echo "• En Termux sin root, estas herramientas NO funcionarán completamente"
    echo ""
}

# Función para información legal y ética
legal_ethical_info() {
    echo -e "${RED}⚖️  INFORMACIÓN LEGAL Y ÉTICA${NC}"
    echo "═════════════════════════════════════════════════════"
    
    echo -e "${RED}🚨 ADVERTENCIAS LEGALES:${NC}"
    echo "• El acceso no autorizado a redes Wi-Fi es ILEGAL"
    echo "• Puede resultar en multas y tiempo de cárcel"
    echo "• Las leyes varían por país, pero generalmente es delito"
    echo "• Solo prueba en redes de tu propiedad o con autorización explícita"
    echo ""
    
    echo -e "${YELLOW}📋 USO ÉTICO:${NC}"
    echo "• Pentesting autorizado por el propietario de la red"
    echo "• Auditorías de seguridad profesionales"
    echo "• Investigación académica en entornos controlados"
    echo "• Educación y aprendizaje personal en laboratorios"
    echo ""
    
    echo -e "${GREEN}✅ BUENAS PRÁCTICAS:${NC}"
    echo "• Obtén autorización escrita antes de cualquier prueba"
    echo "• Documenta todas las actividades"
    echo "• Reporta vulnerabilidades de manera responsable"
    echo "• No accedas a datos personales sin autorización"
    echo "• Mantén la confidencialidad de la información"
    echo ""
    
    echo -e "${BLUE}📚 EDUCACIÓN CONTINUA:${NC}"
    echo "• Estudia seguridad informática de manera formal"
    echo "• Practica en laboratorios virtuales seguros"
    echo "• Participa en programas de bug bounty legítimos"
    echo "• Considera certificaciones como CEH, OSCP, etc."
    echo ""
}

# Función para mostrar recursos de aprendizaje
show_learning_resources() {
    echo -e "${PURPLE}📚 RECURSOS DE APRENDIZAJE${NC}"
    echo "══════════════════════════════════════════════"
    
    echo -e "${BLUE}DOCUMENTACIÓN OFICIAL:${NC}"
    echo "• Aircrack-ng Wiki: https://aircrack-ng.org/"
    echo "• Termux Wiki: https://wiki.termux.com/"
    echo ""
    
    echo -e "${GREEN}LABORATORIOS VIRTUALES:${NC}"
    echo "• VulnHub: Máquinas virtuales vulnerables"
    echo "• TryHackMe: Plataforma de aprendizaje interactiva"
    echo "• HackTheBox: Laboratorios de pentesting"
    echo "• WiFi-Pineapple University: Cursos específicos de Wi-Fi"
    echo ""
    
    echo -e "${YELLOW}LIBROS RECOMENDADOS:${NC}"
    echo "• 'Hacking: The Art of Exploitation' - Jon Erickson"
    echo "• 'The Wireless Network Security Megaprimer' - SecurityTube"
    echo "• 'WiFi Security - WEP, WPA and WPA2' - Guillaume Lehembre"
    echo ""
    
    echo -e "${CYAN}HERRAMIENTAS ALTERNATIVAS:${NC}"
    echo "• Kismet: Monitor de redes inalámbricas"
    echo "• Wireshark: Análisis de paquetes de red"
    echo "• Fern WiFi Cracker: GUI para auditorías Wi-Fi"
    echo "• Wifite: Herramienta automatizada de auditoría"
    echo ""
}

# Menú principal
show_menu() {
    echo -e "${CYAN}╔═══════════════════════════════════════╗"
    echo -e "║              MENÚ PRINCIPAL           ║"
    echo -e "╚═══════════════════════════════════════╝${NC}"
    echo ""
    echo "1) Mostrar limitaciones sin root"
    echo "2) Verificar herramientas disponibles"
    echo "3) Escanear redes Wi-Fi"
    echo "4) Generar diccionario de contraseñas"
    echo "5) Simulación de análisis de handshake"
    echo "6) Información sobre WPS"
    echo "7) Generar contraseñas seguras"
    echo "8) Mostrar herramientas Aircrack-ng"
    echo "9) Conceptos de Aircrack-ng (Simulaciones)"
    echo "10) 🎓 Herramientas Profesionales (Supervisadas)"
    echo "11) Información legal y ética"
    echo "12) Recursos de aprendizaje"
    echo "0) Salir"
    echo ""
    echo -n "Selecciona una opción [0-12]: "
}

# Función principal
main() {
    print_banner
    
    while true; do
        show_menu
        read -r choice
        echo ""
        
        case $choice in
            1) show_limitations ;;
            2) check_tools ;;
            3) scan_wifi_networks ;;
            4) generate_password_dictionary ;;
            5) simulate_handshake_analysis ;;
            6) wps_info ;;
            7) generate_secure_passwords ;;
            8) show_aircrack_tools ;;
            9) 
                if [[ -f "aircrack_concepts.sh" ]]; then
                    echo -e "${GREEN}Ejecutando simulaciones de conceptos Aircrack-ng...${NC}"
                    ./aircrack_concepts.sh
                else
                    echo -e "${RED}❌ No se encontró aircrack_concepts.sh${NC}"
                    echo "Asegúrate de que el archivo esté en el mismo directorio"
                fi
                ;;
            10) 
                if [[ -f "real_wifi_attacks.sh" ]]; then
                    echo -e "${GREEN}🎓 TÉCNICAS PROFESIONALES - ENTORNO SUPERVISADO${NC}"
                    echo "Herramientas reales para auditoría profesional"
                    echo "Apropiado para clases supervisadas por expertos en ciberseguridad"
                    echo ""
                    read -p "¿Confirmas que esto es para uso educativo supervisado? [si/NO]: " confirm
                    if [[ "$confirm" == "si" || "$confirm" == "SI" ]]; then
                        ./real_wifi_attacks.sh
                    else
                        echo -e "${RED}❌ Solo para uso educativo supervisado${NC}"
                    fi
                else
                    echo -e "${RED}❌ No se encontró real_wifi_attacks.sh${NC}"
                fi
                ;;
            11) legal_ethical_info ;;
            12) show_learning_resources ;;
            0) 
                echo -e "${GREEN}¡Gracias por usar el script educativo!${NC}"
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
        clear
        print_banner
    done
}

# Verificar si el script se ejecuta directamente
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi
