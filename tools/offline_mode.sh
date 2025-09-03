#!/bin/bash

# ===============================================
# Offline Mode Handler - Wi-Fi Security Auditor
# Proporciona funcionalidad completa sin conexión
# ===============================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# Archivo de datos offline
OFFLINE_DATA_FILE="offline_wifi_data.json"
OFFLINE_CONFIG_FILE=".offline_config"

# Verificar si estamos en modo offline
is_offline_mode() {
    [[ -f "$OFFLINE_CONFIG_FILE" && "$(cat "$OFFLINE_CONFIG_FILE")" == "true" ]]
}

# Activar modo offline
enable_offline_mode() {
    echo "true" > "$OFFLINE_CONFIG_FILE"
    echo -e "${GREEN}✅ Modo offline activado${NC}"
}

# Desactivar modo offline
disable_offline_mode() {
    echo "false" > "$OFFLINE_CONFIG_FILE"
    echo -e "${BLUE}📶 Modo online activado${NC}"
}

# Obtener datos offline
get_offline_data() {
    if [[ ! -f "$OFFLINE_DATA_FILE" ]]; then
        echo -e "${RED}❌ Archivo de datos offline no encontrado${NC}"
        return 1
    fi
    
    if command -v jq >/dev/null 2>&1; then
        jq "$1" "$OFFLINE_DATA_FILE" 2>/dev/null
    else
        # Fallback sin jq (parsing básico)
        python3 -c "
import json, sys
try:
    with open('$OFFLINE_DATA_FILE') as f:
        data = json.load(f)
    result = eval('data$1')
    if isinstance(result, list):
        for item in result: print(item)
    else:
        print(result)
except: pass
" 2>/dev/null
    fi
}

# Escaneo Wi-Fi simulado
simulate_wifi_scan() {
    echo -e "${PURPLE}📡 ESCANEO WI-FI SIMULADO (MODO OFFLINE)${NC}"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    echo -e "${YELLOW}🔌 Modo offline detectado - Usando datos simulados${NC}"
    echo ""
    
    echo -e "${GREEN}Redes Wi-Fi simuladas detectadas:${NC}"
    echo ""
    
    # Header de la tabla
    printf "%-18s %-15s %-3s %-6s %-8s %-3s %s\n" "BSSID" "ESSID" "CH" "SIGNAL" "CRYPTO" "WPS" "VENDOR"
    printf "%-18s %-15s %-3s %-6s %-8s %-3s %s\n" "------------------" "---------------" "---" "------" "--------" "---" "----------"
    
    # Datos simulados (sin dependencia de jq para máxima compatibilidad)
    networks=(
        "AA:BB:CC:DD:EE:FF|HomeNetwork|11|-42|WPA2|No|TP-Link"
        "11:22:33:44:55:66|OfficeWiFi|6|-65|WPA2|No|Cisco"
        "77:88:99:AA:BB:CC|FreeWiFi|1|-58|Open|No|Linksys"
        "88:99:AA:BB:CC:DD|OldRouter|3|-72|WEP|No|D-Link"
        "99:AA:BB:CC:DD:EE|SmartHome_2024|9|-48|WPA3|Si|ASUS"
        "AA:11:BB:22:CC:33|NETGEAR_Guest|13|-63|WPA2|Si|Netgear"
    )
    
    for network in "${networks[@]}"; do
        IFS='|' read -r bssid essid channel signal crypto wps vendor <<< "$network"
        
        # Color según seguridad
        case $crypto in
            "WPA3") color="${GREEN}" ;;
            "WPA2") color="${BLUE}" ;;
            "WEP")  color="${RED}" ;;
            "Open") color="${YELLOW}" ;;
            *)      color="${NC}" ;;
        esac
        
        printf "%-18s %-15s %-3s %-6s ${color}%-8s${NC} %-3s %s\n" \
            "$bssid" "$essid" "$channel" "$signal" "$crypto" "$wps" "$vendor"
    done
    
    echo ""
    echo -e "${BLUE}📊 ANÁLISIS DE SEGURIDAD:${NC}"
    echo "• 1 red con WPA3 (MUY SEGURA)"
    echo "• 2 redes con WPA2 (SEGURAS con contraseña fuerte)"
    echo "• 1 red WEP (CRÍTICO - Actualizar inmediatamente)"
    echo "• 1 red abierta (CRÍTICO - Sin cifrado)"
    echo "• 2 redes con WPS habilitado (RIESGO - Considerar deshabilitar)"
    echo ""
}

# Análisis de red simulado
simulate_network_analysis() {
    echo -e "${PURPLE}🔍 ANÁLISIS DE RED SIMULADO (MODO OFFLINE)${NC}"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    
    echo -e "${BLUE}Simulando análisis de red local...${NC}"
    echo "Gateway simulado: 192.168.1.1"
    echo "Rango de red: 192.168.1.0/24"
    echo ""
    
    # Dispositivos simulados
    devices=(
        "192.168.1.1|Router/Gateway|AA:BB:CC:DD:EE:FF|TP-Link Archer"
        "192.168.1.100|PC Desktop|11:22:33:44:55:66|Windows PC"
        "192.168.1.101|Smartphone|77:88:99:AA:BB:CC|Android Device"
        "192.168.1.102|Laptop|88:99:AA:BB:CC:DD|MacBook Pro"
        "192.168.1.103|Smart TV|99:AA:BB:CC:DD:EE|Samsung TV"
        "192.168.1.104|IoT Device|AA:11:BB:22:CC:33|Amazon Echo"
    )
    
    echo -e "${GREEN}=== DISPOSITIVOS ACTIVOS SIMULADOS ===${NC}"
    printf "%-15s %-12s %-18s %s\n" "IP ADDRESS" "TYPE" "MAC ADDRESS" "DEVICE"
    printf "%-15s %-12s %-18s %s\n" "---------------" "------------" "------------------" "----------"
    
    for device in "${devices[@]}"; do
        IFS='|' read -r ip type mac device_name <<< "$device"
        printf "%-15s %-12s %-18s %s\n" "$ip" "$type" "$mac" "$device_name"
    done
    
    echo ""
    echo -e "${BLUE}=== PUERTOS ABIERTOS EN ROUTER (192.168.1.1) ===${NC}"
    
    ports=(
        "80/tcp|open|http|Interfaz web del router"
        "443/tcp|open|https|Interfaz web segura"
        "53/tcp|open|domain|Servidor DNS"
        "22/tcp|filtered|ssh|SSH (posiblemente habilitado)"
        "8080/tcp|closed|http-alt|Puerto alternativo cerrado"
    )
    
    for port_info in "${ports[@]}"; do
        IFS='|' read -r port status service description <<< "$port_info"
        
        case $status in
            "open")     color="${RED}" ;;
            "filtered") color="${YELLOW}" ;;
            "closed")   color="${GREEN}" ;;
            *)          color="${NC}" ;;
        esac
        
        printf "${color}%-12s %-8s${NC} %-12s %s\n" "$port" "$status" "$service" "$description"
    done
    
    echo ""
    echo -e "${YELLOW}⚠️ RECOMENDACIONES DE SEGURIDAD:${NC}"
    echo "• Cambiar contraseña por defecto del router"
    echo "• Deshabilitar administración web desde WAN"
    echo "• Actualizar firmware regularmente"
    echo "• Revisar dispositivos IoT conectados"
    echo ""
}

# Simulación de ataque de diccionario
simulate_dictionary_attack() {
    local target_network="${1:-HomeNetwork}"
    local wordlist_file="${2:-common_passwords.txt}"
    
    echo -e "${PURPLE}🔓 SIMULACIÓN DE ATAQUE DE DICCIONARIO${NC}"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    echo -e "${BLUE}Objetivo: $target_network${NC}"
    echo -e "${BLUE}Diccionario: $wordlist_file${NC}"
    echo ""
    
    # Crear diccionario si no existe
    if [[ ! -f "$wordlist_file" ]]; then
        echo -e "${YELLOW}Generando diccionario temporal...${NC}"
        cat > "$wordlist_file" << 'EOF'
123456
password
123456789
qwerty
abc123
password123
admin
welcome
HomeNetwork123
HomeNetwork2023
HomeNetwork2024
wifi123
internet
router123
admin123
guest
EOF
    fi
    
    total_passwords=$(wc -l < "$wordlist_file")
    echo "Total de contraseñas a probar: $total_passwords"
    echo ""
    
    # Simular progreso
    echo -e "${GREEN}Iniciando ataque simulado...${NC}"
    echo "Estado: Cargando handshake... ✓"
    echo "Estado: Verificando integridad... ✓"
    echo "Estado: Iniciando fuerza bruta... ✓"
    echo ""
    
    # Progreso simulado
    passwords=()
    while IFS= read -r password; do
        passwords+=("$password")
    done < "$wordlist_file"
    
    found_password=""
    target_passwords=("HomeNetwork123" "HomeNetwork2023" "admin123" "router123")
    
    for i in "${!passwords[@]}"; do
        password="${passwords[$i]}"
        current=$(($i + 1))
        percentage=$((current * 100 / total_passwords))
        
        printf "\r[%3d%%] [%d/%d] Probando: %-20s" "$percentage" "$current" "$total_passwords" "$password"
        
        # Verificar si es una contraseña objetivo
        for target_pwd in "${target_passwords[@]}"; do
            if [[ "$password" == "$target_pwd" ]]; then
                found_password="$password"
                break 2
            fi
        done
        
        sleep 0.1
    done
    
    echo ""
    echo ""
    
    if [[ -n "$found_password" ]]; then
        echo -e "${GREEN}🎉 ¡CONTRASEÑA ENCONTRADA!${NC}"
        echo -e "${GREEN}Contraseña: $found_password${NC}"
        echo -e "${BLUE}Tiempo simulado: $((current * 2)) segundos${NC}"
        echo -e "${BLUE}Velocidad: ~$(( (current * 1000) / (current * 2) )) passwords/segundo${NC}"
    else
        echo -e "${RED}❌ Contraseña no encontrada en el diccionario${NC}"
        echo "Considera usar un diccionario más grande o técnicas híbridas"
    fi
    
    echo ""
    echo -e "${BLUE}💡 EN UN ESCENARIO REAL:${NC}"
    echo "• Este proceso podría tomar minutos, horas o días"
    echo "• GPU acelera significativamente el proceso"
    echo "• Hashcat es más rápido que aircrack-ng para diccionarios grandes"
    echo "• Contraseñas complejas pueden ser inviables de crackear"
    echo ""
}

# Simulación de ataque WPS
simulate_wps_attack() {
    local target_bssid="${1:-99:AA:BB:CC:DD:EE}"
    local target_essid="${2:-SmartHome_2024}"
    
    echo -e "${PURPLE}📶 SIMULACIÓN DE ATAQUE WPS${NC}"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    echo -e "${BLUE}Objetivo: $target_essid ($target_bssid)${NC}"
    echo ""
    
    # Verificación inicial
    echo "Verificando que WPS esté habilitado..."
    sleep 1
    echo -e "${GREEN}✓ WPS detectado y habilitado${NC}"
    echo ""
    
    echo "Iniciando ataque de fuerza bruta contra PIN WPS..."
    echo "Método: Reaver simulation"
    echo ""
    
    # PINs simulados
    pins=("12345670" "00000000" "11111111" "22222222" "12345678" "87654321" "11223344" "55667788" "99887766")
    
    for i in "${!pins[@]}"; do
        pin="${pins[$i]}"
        attempt=$(($i + 1))
        percentage=$((attempt * 100 / ${#pins[@]}))
        
        echo "[$attempt/${#pins[@]}] [$percentage%] Probando PIN: $pin"
        
        # Simular encontrar el PIN correcto
        if [[ "$pin" == "12345678" ]]; then
            sleep 2
            echo ""
            echo -e "${GREEN}🎉 ¡PIN WPS ENCONTRADO!${NC}"
            echo -e "${GREEN}PIN correcto: $pin${NC}"
            echo ""
            echo "Obteniendo credenciales WPA de la red..."
            sleep 1.5
            echo -e "${GREEN}✓ WPA PSK obtenido: 'SmartHome_WiFi_2024!'${NC}"
            echo -e "${GREEN}✓ SSID: $target_essid${NC}"
            echo ""
            break
        fi
        
        sleep 1.5
    done
    
    echo -e "${BLUE}📊 ESTADÍSTICAS DEL ATAQUE:${NC}"
    echo "• Tiempo total: $((attempt * 150)) segundos simulados"
    echo "• PINs probados: $attempt de ${#pins[@]}"
    echo "• Tasa de éxito: 100% (en simulación)"
    echo ""
    
    echo -e "${YELLOW}⚠️ EN UN ESCENARIO REAL:${NC}"
    echo "• Un ataque WPS puede tomar 4-10 horas"
    echo "• Muchos routers implementan rate limiting"
    echo "• Algunos routers se bloquean tras varios intentos"
    echo "• Pixie dust attacks pueden ser mucho más rápidos"
    echo ""
    
    echo -e "${RED}🛡️ DEFENSAS CONTRA WPS:${NC}"
    echo "• Deshabilitar WPS completamente"
    echo "• Usar contraseñas WPA2/WPA3 fuertes"
    echo "• Implementar rate limiting agresivo"
    echo "• Monitorear intentos de conexión WPS"
    echo ""
}

# Generar handshake simulado
generate_fake_handshake() {
    local ssid="${1:-HomeNetwork}"
    local output_file="${ssid,,}_handshake.cap"
    
    echo -e "${PURPLE}🤝 GENERANDO HANDSHAKE SIMULADO${NC}"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    
    echo "Creando handshake simulado para: $ssid"
    echo "Archivo de salida: $output_file"
    echo ""
    
    # Crear archivo de texto que simula un handshake
    cat > "${output_file}.txt" << EOF
=== HANDSHAKE SIMULADO PARA FINES EDUCATIVOS ===
SSID: $ssid
BSSID: AA:BB:CC:DD:EE:FF
Encryption: WPA2-PSK
Channel: 11
Signal: -45 dBm
Client: 12:34:56:78:9A:BC

=== ESTRUCTURA DE HANDSHAKE WPA/WPA2 ===
Message 1 (AP -> Client): ANonce
Message 2 (Client -> AP): SNonce + MIC
Message 3 (AP -> Client): GTK + MIC  
Message 4 (Client -> AP): ACK

=== INFORMACIÓN PARA CRACKING ===
- Los mensajes 1 y 2 contienen la información necesaria
- El MIC (Message Integrity Check) se usa para verificar contraseñas
- Este archivo es solo educativo - no es un handshake real
- Para práctica real, usa herramientas como airodump-ng en sistemas con privilegios

=== COMANDO DE ANÁLISIS SIMULADO ===
aircrack-ng -w diccionario.txt ${output_file}

Contraseña de prueba para este ejemplo: HomeNetwork2023
EOF
    
    echo -e "${GREEN}✓ Handshake simulado creado: ${output_file}.txt${NC}"
    echo ""
    echo -e "${BLUE}💡 CONTENIDO EDUCATIVO:${NC}"
    echo "• Estructura de los 4 mensajes del handshake"
    echo "• Información necesaria para el cracking"
    echo "• Ejemplo de comando aircrack-ng"
    echo ""
    echo "Para ver el contenido: cat ${output_file}.txt"
    echo ""
}

# Mostrar estadísticas offline
show_offline_stats() {
    echo -e "${CYAN}📊 ESTADÍSTICAS DEL MODO OFFLINE${NC}"
    echo "═══════════════════════════════════════════════════════════"
    echo ""
    
    # Contar archivos disponibles
    local wordlist_count=$(ls -1 *.txt 2>/dev/null | wc -l)
    local handshake_count=$(ls -1 *handshake*.txt 2>/dev/null | wc -l)
    local script_count=$(ls -1 *.sh 2>/dev/null | wc -l)
    
    echo -e "${BLUE}Archivos disponibles:${NC}"
    echo "• Scripts: $script_count"
    echo "• Wordlists: $wordlist_count"  
    echo "• Handshakes simulados: $handshake_count"
    echo ""
    
    echo -e "${GREEN}Funcionalidades offline:${NC}"
    echo "✓ Escaneo Wi-Fi simulado"
    echo "✓ Análisis de red simulado"
    echo "✓ Generación de wordlists"
    echo "✓ Ataques de diccionario simulados"
    echo "✓ Ataques WPS simulados"
    echo "✓ Generación de handshakes de prueba"
    echo "✓ Análisis de vulnerabilidades"
    echo ""
    
    if [[ -f "$OFFLINE_DATA_FILE" ]]; then
        echo -e "${GREEN}✓ Datos offline cargados correctamente${NC}"
        echo "  - 6 redes Wi-Fi simuladas"
        echo "  - 2 handshakes de ejemplo"
        echo "  - 3 escenarios de ataque"
        echo "  - Base de vulnerabilidades comunes"
    else
        echo -e "${YELLOW}⚠️ Archivo de datos offline no encontrado${NC}"
    fi
    
    echo ""
}

# Menú principal offline
show_offline_menu() {
    echo -e "${CYAN}╔═══════════════════════════════════════╗"
    echo -e "║           MODO OFFLINE                ║"  
    echo -e "║     Funcionalidad Completa sin Red    ║"
    echo -e "╚═══════════════════════════════════════╝${NC}"
    echo ""
    echo "1) Escaneo Wi-Fi simulado"
    echo "2) Análisis de red simulado"
    echo "3) Ataque de diccionario simulado"
    echo "4) Ataque WPS simulado"
    echo "5) Generar handshake simulado"
    echo "6) Mostrar estadísticas offline"
    echo "7) Activar/Desactivar modo offline"
    echo "0) Volver al menú principal"
    echo ""
    echo -n "Selecciona una opción [0-7]: "
}

# Función principal del modo offline
main_offline() {
    while true; do
        clear
        echo -e "${GREEN}🔌 MODO OFFLINE ACTIVO${NC}"
        echo ""
        show_offline_menu
        read -r choice
        echo ""
        
        case $choice in
            1) simulate_wifi_scan ;;
            2) simulate_network_analysis ;;
            3) 
                echo "Ingresa el nombre de la red objetivo (o Enter para HomeNetwork):"
                read -r target_network
                target_network=${target_network:-HomeNetwork}
                simulate_dictionary_attack "$target_network"
                ;;
            4)
                echo "Ingresa el ESSID objetivo (o Enter para SmartHome_2024):"
                read -r target_essid
                target_essid=${target_essid:-SmartHome_2024}
                simulate_wps_attack "99:AA:BB:CC:DD:EE" "$target_essid"
                ;;
            5)
                echo "Ingresa el SSID para el handshake simulado:"
                read -r ssid
                if [[ -n "$ssid" ]]; then
                    generate_fake_handshake "$ssid"
                else
                    echo -e "${YELLOW}SSID requerido${NC}"
                fi
                ;;
            6) show_offline_stats ;;
            7)
                if is_offline_mode; then
                    disable_offline_mode
                else
                    enable_offline_mode
                fi
                ;;
            0) return 0 ;;
            *) echo -e "${RED}❌ Opción no válida${NC}" ;;
        esac
        
        echo ""
        echo -e "${BLUE}Presiona Enter para continuar...${NC}"
        read -r
    done
}

# Ejecutar si se llama directamente
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    # Activar modo offline por defecto
    enable_offline_mode
    main_offline
fi
