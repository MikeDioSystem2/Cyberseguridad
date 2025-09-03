#!/bin/bash

# ===============================================
# Script de Pruebas Automatizadas
# Valida todas las funcionalidades del auditor Wi-Fi
# ===============================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# Contadores de pruebas
total_tests=0
passed_tests=0
failed_tests=0

print_test_header() {
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║                  SUITE DE PRUEBAS AUTOMATIZADAS              ║"
    echo "║            Wi-Fi Security Auditor - Validation Tests        ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo ""
}

# Función para ejecutar una prueba
run_test() {
    local test_name="$1"
    local test_command="$2"
    local expected_result="$3"
    
    total_tests=$((total_tests + 1))
    echo -n "Prueba $total_tests: $test_name... "
    
    # Ejecutar el comando y capturar resultado
    if eval "$test_command" >/dev/null 2>&1; then
        echo -e "${GREEN}✅ PASÓ${NC}"
        passed_tests=$((passed_tests + 1))
        return 0
    else
        echo -e "${RED}❌ FALLÓ${NC}"
        failed_tests=$((failed_tests + 1))
        return 1
    fi
}

# Función para pruebas con salida esperada
run_test_with_output() {
    local test_name="$1"
    local test_command="$2"
    local expected_pattern="$3"
    
    total_tests=$((total_tests + 1))
    echo -n "Prueba $total_tests: $test_name... "
    
    # Ejecutar comando y capturar salida
    local output
    output=$(eval "$test_command" 2>&1)
    
    # Verificar si la salida contiene el patrón esperado
    if echo "$output" | grep -q "$expected_pattern"; then
        echo -e "${GREEN}✅ PASÓ${NC}"
        passed_tests=$((passed_tests + 1))
        return 0
    else
        echo -e "${RED}❌ FALLÓ${NC}"
        echo -e "${YELLOW}    Salida esperada: $expected_pattern${NC}"
        echo -e "${YELLOW}    Salida obtenida: ${output:0:100}...${NC}"
        failed_tests=$((failed_tests + 1))
        return 1
    fi
}

# Pruebas de archivos necesarios
test_file_existence() {
    echo -e "${BLUE}🔍 VERIFICANDO ARCHIVOS NECESARIOS${NC}"
    echo ""
    
    required_files=(
        "wifi_audit_termux.sh"
        "real_wifi_attacks.sh"  
        "aircrack_concepts.sh"
        "install_dependencies.sh"
        "wifi_password_gen.py"
        "offline_wifi_data.json"
        "run_demo.sh"
    )
    
    for file in "${required_files[@]}"; do
        run_test "Verificar existencia de $file" "test -f '$file'" "success"
    done
    
    echo ""
}

# Pruebas de permisos de ejecución
test_execution_permissions() {
    echo -e "${BLUE}🔐 VERIFICANDO PERMISOS DE EJECUCIÓN${NC}"
    echo ""
    
    executable_files=(
        "wifi_audit_termux.sh"
        "real_wifi_attacks.sh"
        "aircrack_concepts.sh"
        "install_dependencies.sh"
        "wifi_password_gen.py"
        "run_demo.sh"
    )
    
    for file in "${executable_files[@]}"; do
        if [[ -f "$file" ]]; then
            run_test "Verificar permisos de $file" "test -x '$file'" "success"
        fi
    done
    
    echo ""
}

# Pruebas del generador de contraseñas Python
test_python_password_generator() {
    echo -e "${BLUE}🐍 PROBANDO GENERADOR DE CONTRASEÑAS PYTHON${NC}"
    echo ""
    
    # Verificar que Python está disponible
    run_test "Python3 disponible" "command -v python3" "success"
    
    # Probar ayuda
    run_test_with_output "Mostrar ayuda del generador" "python3 wifi_password_gen.py --help" "usage:"
    
    # Probar generación de contraseñas seguras
    run_test_with_output "Generar contraseñas seguras" "python3 wifi_password_gen.py --secure 3" "contraseñas seguras"
    
    # Probar generación basada en SSID
    run_test_with_output "Wordlist basado en SSID" "python3 wifi_password_gen.py --ssid TestNetwork --output test_wordlist.txt" "Wordlist guardado"
    
    # Verificar archivo generado
    run_test "Archivo wordlist creado" "test -f 'test_wordlist.txt'" "success"
    
    # Probar análisis de contraseña
    run_test_with_output "Análisis de fortaleza" "python3 wifi_password_gen.py --check 'password123'" "ANÁLISIS DE CONTRASEÑA"
    
    # Limpiar archivos de prueba
    rm -f test_wordlist.txt generated_wordlist.txt
    
    echo ""
}

# Pruebas de herramientas del sistema
test_system_tools() {
    echo -e "${BLUE}🛠️ VERIFICANDO HERRAMIENTAS DEL SISTEMA${NC}"
    echo ""
    
    common_tools=(
        "bash"
        "grep"
        "awk"
        "sed"
        "curl"
        "wget"
    )
    
    for tool in "${common_tools[@]}"; do
        run_test "Verificar $tool" "command -v '$tool'" "success"
    done
    
    # Herramientas opcionales
    optional_tools=(
        "nmap"
        "aircrack-ng"
        "hashcat"
        "john"
        "hydra"
        "nikto"
    )
    
    echo ""
    echo -e "${YELLOW}Herramientas opcionales (no críticas):${NC}"
    
    for tool in "${optional_tools[@]}"; do
        if command -v "$tool" >/dev/null 2>&1; then
            echo -e "  ${GREEN}✅ $tool disponible${NC}"
        else
            echo -e "  ${YELLOW}⚠️  $tool no disponible${NC}"
        fi
    done
    
    echo ""
}

# Pruebas de funcionalidad de red
test_network_functionality() {
    echo -e "${BLUE}🌐 PROBANDO FUNCIONALIDADES DE RED${NC}"
    echo ""
    
    # Verificar conectividad básica
    run_test "Conectividad a internet" "ping -c 1 8.8.8.8 >/dev/null 2>&1" "success"
    
    # Verificar resolución DNS
    run_test "Resolución DNS" "nslookup google.com >/dev/null 2>&1" "success"
    
    # Verificar información de red local
    run_test "Obtener gateway" "ip route | grep default" "success"
    
    # Verificar interfaz de red
    run_test "Información de interfaces" "ip addr show" "success"
    
    echo ""
}

# Pruebas de scripts principales
test_main_scripts() {
    echo -e "${BLUE}📜 PROBANDO SCRIPTS PRINCIPALES${NC}"
    echo ""
    
    # Verificar sintaxis de bash en todos los scripts
    bash_scripts=(
        "wifi_audit_termux.sh"
        "real_wifi_attacks.sh"
        "aircrack_concepts.sh"
        "install_dependencies.sh"
        "run_demo.sh"
    )
    
    for script in "${bash_scripts[@]}"; do
        if [[ -f "$script" ]]; then
            run_test "Verificar sintaxis de $script" "bash -n '$script'" "success"
        fi
    done
    
    echo ""
}

# Prueba de datos offline
test_offline_data() {
    echo -e "${BLUE}💾 VERIFICANDO DATOS OFFLINE${NC}"
    echo ""
    
    # Verificar archivo JSON de datos offline
    if [[ -f "offline_wifi_data.json" ]]; then
        run_test "Validar JSON offline" "python3 -m json.tool offline_wifi_data.json" "success"
        
        # Verificar contenido del JSON
        run_test_with_output "Verificar redes simuladas" "python3 -c \"import json; data=json.load(open('offline_wifi_data.json')); print(len(data['simulated_networks']))\"" "[0-9]"
        
        run_test_with_output "Verificar handshakes de ejemplo" "python3 -c \"import json; data=json.load(open('offline_wifi_data.json')); print(len(data['sample_handshakes']))\"" "[0-9]"
    else
        echo -e "${YELLOW}⚠️  Archivo offline_wifi_data.json no encontrado${NC}"
    fi
    
    echo ""
}

# Pruebas de seguridad básicas
test_basic_security() {
    echo -e "${BLUE}🔒 VERIFICACIONES DE SEGURIDAD BÁSICAS${NC}"
    echo ""
    
    # Verificar que no hay contraseñas hardcodeadas obvias
    run_test "Sin contraseñas hardcodeadas" "! grep -r 'password=' *.sh *.py | grep -v '#'" "success"
    
    # Verificar permisos seguros de archivos
    run_test "Permisos de archivos seguros" "! find . -name '*.sh' -perm -o+w" "success"
    
    # Verificar advertencias legales en scripts
    run_test_with_output "Advertencias legales presentes" "grep -l 'LEGAL\\|legal\\|ADVERTENCIA' *.sh" "real_wifi_attacks.sh"
    
    echo ""
}

# Prueba de generación de reportes
test_reporting() {
    echo -e "${BLUE}📊 PROBANDO GENERACIÓN DE REPORTES${NC}"
    echo ""
    
    # Crear directorio temporal para reportes
    test_reports_dir="test_reports_$$"
    mkdir -p "$test_reports_dir"
    
    # Verificar capacidad de crear archivos de reporte
    run_test "Crear archivo de reporte" "echo 'Test report' > '$test_reports_dir/test_report.txt'" "success"
    
    # Verificar formato de fecha para reportes
    run_test_with_output "Formato de fecha" "date +%Y%m%d_%H%M%S" "[0-9]\\{8\\}_[0-9]\\{6\\}"
    
    # Limpiar directorio de pruebas
    rm -rf "$test_reports_dir"
    
    echo ""
}

# Mostrar resumen final
show_test_summary() {
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║                    RESUMEN DE PRUEBAS                        ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo ""
    
    echo -e "${BLUE}📊 ESTADÍSTICAS:${NC}"
    echo "Total de pruebas: $total_tests"
    echo -e "${GREEN}Pruebas exitosas: $passed_tests${NC}"
    echo -e "${RED}Pruebas fallidas: $failed_tests${NC}"
    
    if [[ $failed_tests -eq 0 ]]; then
        echo ""
        echo -e "${GREEN}🎉 ¡TODAS LAS PRUEBAS PASARON EXITOSAMENTE!${NC}"
        echo -e "${GREEN}El sistema está listo para uso profesional${NC}"
        exit_code=0
    else
        echo ""
        echo -e "${RED}⚠️ ALGUNAS PRUEBAS FALLARON${NC}"
        echo -e "${YELLOW}Revisa los fallos anteriores antes del uso en producción${NC}"
        exit_code=1
    fi
    
    success_rate=$(( passed_tests * 100 / total_tests ))
    echo ""
    echo -e "${BLUE}Tasa de éxito: ${success_rate}%${NC}"
    
    # Recomendaciones basadas en resultados
    echo ""
    echo -e "${BLUE}💡 RECOMENDACIONES:${NC}"
    
    if [[ $success_rate -ge 95 ]]; then
        echo "• El sistema está en excelente estado"
        echo "• Listo para uso en entorno de clase supervisada"
        echo "• Todas las funciones principales están operativas"
    elif [[ $success_rate -ge 80 ]]; then
        echo "• El sistema está en buen estado"
        echo "• Algunas funciones opcionales pueden faltar"
        echo "• Instalar herramientas faltantes si es necesario"
    else
        echo "• Se requiere atención adicional"
        echo "• Varias funciones críticas pueden no estar disponibles"
        echo "• Revisar instalación de dependencias"
    fi
    
    echo ""
    echo -e "${BLUE}📅 Fecha de la prueba: $(date)${NC}"
    echo -e "${BLUE}🖥️ Sistema: $(uname -a | cut -d' ' -f1-3)${NC}"
    
    return $exit_code
}

# Función principal
main() {
    print_test_header
    
    echo -e "${GREEN}Iniciando suite de pruebas automatizadas...${NC}"
    echo "Esto validará todas las funcionalidades del auditor Wi-Fi"
    echo ""
    
    # Ejecutar todas las pruebas
    test_file_existence
    test_execution_permissions  
    test_python_password_generator
    test_system_tools
    test_network_functionality
    test_main_scripts
    test_offline_data
    test_basic_security
    test_reporting
    
    # Mostrar resumen
    show_test_summary
}

# Verificar si se ejecuta directamente
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi
