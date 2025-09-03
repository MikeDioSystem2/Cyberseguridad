#!/bin/bash

# ================================
# Instalador de Dependencias
# Para Wi-Fi Audit Script (Termux)
# ================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}📦 INSTALADOR DE DEPENDENCIAS PARA TERMUX${NC}"
echo "════════════════════════════════════════════════════"
echo ""

# Verificar si estamos en Termux
if [[ ! "$PREFIX" == *"termux"* ]]; then
    echo -e "${RED}❌ Este script está diseñado para Termux${NC}"
    echo "Para otros sistemas, adapta los comandos de instalación"
    exit 1
fi

echo -e "${YELLOW}🔄 Actualizando repositorios...${NC}"
pkg update -y

echo ""
echo -e "${BLUE}📱 Instalando herramientas básicas...${NC}"

# Lista de paquetes a instalar
packages=(
    "nmap"          # Escaneo de red
    "curl"          # Descargas
    "wget"          # Descargas alternativo
    "git"           # Control de versiones
    "python"        # Python para scripts adicionales
    "openssh"       # SSH
    "termux-api"    # APIs de Termux
    "ncurses-utils" # Utilidades de terminal
    "coreutils"     # Utilidades básicas
    "grep"          # Búsqueda de texto
    "sed"           # Editor de stream
    "awk"           # Procesamiento de texto
    "which"         # Localizar comandos
    "file"          # Información de archivos
    "net-tools"     # Herramientas de red
)

successful_installs=()
failed_installs=()

for package in "${packages[@]}"; do
    echo -n "Instalando $package... "
    if pkg install -y "$package" >/dev/null 2>&1; then
        echo -e "${GREEN}✅${NC}"
        successful_installs+=("$package")
    else
        echo -e "${RED}❌${NC}"
        failed_installs+=("$package")
    fi
done

echo ""
echo -e "${BLUE}📲 Configurando Termux:API...${NC}"
echo "Para usar termux-wifi-scaninfo, necesitas:"
echo "1. Instalar Termux:API desde F-Droid"
echo "2. Otorgar permisos de ubicación a Termux"
echo "3. El paquete termux-api ya está instalado"
echo ""

# Crear archivo de configuración
config_file="$HOME/.wifi_audit_config"
cat > "$config_file" << EOF
# Configuración del Wi-Fi Audit Script
WIFI_SCAN_AVAILABLE=false
NMAP_AVAILABLE=true
PYTHON_AVAILABLE=true
LAST_SETUP=$(date)
EOF

echo -e "${GREEN}✅ Archivo de configuración creado: $config_file${NC}"

# Mostrar resumen
echo ""
echo -e "${BLUE}📊 RESUMEN DE INSTALACIÓN:${NC}"
echo "═══════════════════════════════════════"

if [[ ${#successful_installs[@]} -gt 0 ]]; then
    echo -e "${GREEN}✅ Paquetes instalados exitosamente (${#successful_installs[@]}):${NC}"
    printf '   %s\n' "${successful_installs[@]}"
    echo ""
fi

if [[ ${#failed_installs[@]} -gt 0 ]]; then
    echo -e "${RED}❌ Paquetes que fallaron (${#failed_installs[@]}):${NC}"
    printf '   %s\n' "${failed_installs[@]}"
    echo ""
    echo -e "${YELLOW}Puedes intentar instalarlos manualmente con:${NC}"
    for package in "${failed_installs[@]}"; do
        echo "   pkg install $package"
    done
    echo ""
fi

# Verificar herramientas instaladas
echo -e "${BLUE}🔍 Verificando herramientas instaladas:${NC}"
tools_check=(
    "nmap:Escaneo de red"
    "curl:Descargas HTTP"
    "python:Lenguaje de programación"
    "termux-wifi-scaninfo:Escaneo Wi-Fi"
)

for tool_info in "${tools_check[@]}"; do
    tool_name=$(echo "$tool_info" | cut -d':' -f1)
    tool_desc=$(echo "$tool_info" | cut -d':' -f2)
    
    if command -v "$tool_name" >/dev/null 2>&1; then
        echo -e "   ${GREEN}✅ $tool_name${NC} - $tool_desc"
    else
        echo -e "   ${YELLOW}⚠️  $tool_name${NC} - $tool_desc (No disponible)"
    fi
done

# Crear script de Python auxiliar para generar contraseñas
python_script="$HOME/wifi_password_gen.py"
cat > "$python_script" << 'EOF'
#!/usr/bin/env python3
"""
Generador de contraseñas para auditoría Wi-Fi
Script auxiliar para el auditor Wi-Fi de Termux
"""

import random
import string
import sys
import argparse

def generate_wordlist_passwords(base_words, output_file="custom_wordlist.txt"):
    """Genera un diccionario basado en palabras comunes con variaciones"""
    
    variations = []
    
    for word in base_words:
        # Palabra original
        variations.append(word)
        
        # Variaciones comunes
        variations.append(word.lower())
        variations.append(word.upper())
        variations.append(word.capitalize())
        
        # Con números comunes
        for num in ["123", "1234", "12345", "01", "2023", "2024"]:
            variations.append(word + num)
            variations.append(num + word)
        
        # Con símbolos comunes
        for symbol in ["!", "@", "#", "$", "*"]:
            variations.append(word + symbol)
            variations.append(symbol + word)
        
        # Reemplazos comunes
        leet_replacements = {
            'a': '@', 'e': '3', 'i': '1', 'o': '0', 's': '$', 't': '7'
        }
        leet_word = word.lower()
        for char, replacement in leet_replacements.items():
            leet_word = leet_word.replace(char, replacement)
        variations.append(leet_word)
    
    # Eliminar duplicados y ordenar
    unique_variations = sorted(list(set(variations)))
    
    with open(output_file, 'w') as f:
        for password in unique_variations:
            f.write(password + '\n')
    
    print(f"✅ Diccionario generado: {output_file}")
    print(f"Total de contraseñas: {len(unique_variations)}")

def generate_secure_password(length=16, include_symbols=True):
    """Genera una contraseña segura aleatoria"""
    
    characters = string.ascii_letters + string.digits
    if include_symbols:
        characters += "!@#$%^&*()_+-=[]{}|;:,.<>?"
    
    password = ''.join(random.choice(characters) for _ in range(length))
    return password

def main():
    parser = argparse.ArgumentParser(description='Generador de contraseñas para auditoría Wi-Fi')
    parser.add_argument('--wordlist', '-w', nargs='+', help='Generar wordlist basado en palabras')
    parser.add_argument('--secure', '-s', type=int, default=5, help='Generar N contraseñas seguras')
    parser.add_argument('--length', '-l', type=int, default=16, help='Longitud de contraseñas seguras')
    parser.add_argument('--output', '-o', default='custom_wordlist.txt', help='Archivo de salida')
    
    args = parser.parse_args()
    
    if args.wordlist:
        print("🔑 Generando diccionario personalizado...")
        generate_wordlist_passwords(args.wordlist, args.output)
    
    if args.secure > 0:
        print(f"\n🔐 Generando {args.secure} contraseñas seguras ({args.length} caracteres):")
        for i in range(args.secure):
            secure_pass = generate_secure_password(args.length)
            print(f"  {i+1}: {secure_pass}")

if __name__ == "__main__":
    main()
EOF

chmod +x "$python_script"
echo -e "${GREEN}✅ Script de Python creado: $python_script${NC}"

echo ""
echo -e "${GREEN}🎉 ¡INSTALACIÓN COMPLETADA!${NC}"
echo ""
echo -e "${BLUE}📝 PRÓXIMOS PASOS:${NC}"
echo "1. Ejecuta el script principal: ./wifi_audit_termux.sh"
echo "2. Para Termux:API, descarga desde F-Droid y otorga permisos"
echo "3. Explora las opciones educativas del menú"
echo ""
echo -e "${YELLOW}⚠️  RECORDATORIO IMPORTANTE:${NC}"
echo "Este script es SOLO para fines educativos y redes propias"
echo "El uso no autorizado es ilegal y puede tener consecuencias legales"
echo ""

# Verificar si Termux:API está instalado
if ! command -v termux-wifi-scaninfo >/dev/null 2>&1; then
    echo -e "${YELLOW}💡 CONSEJO:${NC}"
    echo "Para funcionalidad completa de escaneo Wi-Fi:"
    echo "1. Descarga 'Termux:API' desde F-Droid (no Google Play)"
    echo "2. Otorga permisos de ubicación a Termux en configuración de Android"
    echo "3. Reinicia Termux después de la instalación"
    echo ""
fi
