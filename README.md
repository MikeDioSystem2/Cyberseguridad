# 🛡️ Wi-Fi Security Auditor

<div align="center">

![Version](https://img.shields.io/badge/version-2.0-blue.svg)
![Python](https://img.shields.io/badge/python-3.8+-green.svg)
![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20Termux-orange.svg)
![License](https://img.shields.io/badge/license-Educational-red.svg)

**Suite profesional de auditoría Wi-Fi para propósitos educativos y testing ético**

[📥 Instalación](#-instalación-rápida) • [🚀 Uso Rápido](#-uso-rápido) • [🔧 Características](#-características) • [📚 Documentación](#-documentación) • [⚖️ Legal](#️-marco-legal)

</div>

---

## 🎯 **¿Qué es Wi-Fi Security Auditor?**

**Wi-Fi Security Auditor** es una suite completa de herramientas profesionales para auditoría y testing de seguridad Wi-Fi, diseñada específicamente para:

- 🎓 **Educación en ciberseguridad**
- 🔍 **Auditorías éticas autorizadas**
- 🧪 **Testing de penetración profesional**
- 🛡️ **Evaluación de seguridad de redes propias**

## ⚡ **Instalación Rápida**

```bash
# 🔥 UN SOLO COMANDO - INSTALACIÓN COMPLETA
curl -sSL https://raw.githubusercontent.com/MikeDioSystem2/Cyberseguridad/main/install.sh | bash
```

### Instalación Manual
```bash
git clone https://github.com/MikeDioSystem2/Cyberseguridad.git
cd Cyberseguridad
chmod +x install.sh
./install.sh
```

## 🚀 **Uso Rápido**

```bash
# Iniciar la herramienta principal
./wifi-auditor

# Ejecutar demo interactivo
./wifi-auditor --demo

# Mostrar ayuda completa
./wifi-auditor --help
```

## 🔧 **Características Principales**

### 🎯 **Herramientas Profesionales**
- **Generador inteligente de contraseñas** - Análisis de patrones avanzado
- **Reconocimiento de red completo** - Escaneo y análisis de dispositivos
- **Ataque de diccionario automatizado** - Hydra + wordlists personalizados
- **Análisis de vulnerabilidades** - Scanner automatizado de seguridad
- **Captura de handshakes** - Técnicas profesionales de aircrack-ng
- **Cracking con GPU** - Hashcat optimizado para máximo rendimiento

### 🛠️ **Suite de Herramientas**
| Herramienta | Función | Tipo |
|-------------|---------|------|
| `wifi_audit_termux.sh` | 🎯 Menú principal interactivo | Core |
| `real_wifi_attacks.sh` | 🔥 Técnicas profesionales reales | Core |
| `wifi_password_gen.py` | 🐍 Generador avanzado de contraseñas | Tool |
| `aircrack_concepts.sh` | 📚 Simulaciones educativas | Tool |
| `test_all_functions.sh` | ✅ Suite de pruebas automatizadas | Tool |

### 📊 **Funcionalidades Avanzadas**
- **Modo offline completo** - Sin dependencia de conexión
- **Reportes profesionales** - Documentación automática de auditorías
- **Instalación automatizada** - Setup completo con un comando
- **Compatibilidad multiplataforma** - Linux y Termux
- **Suite de pruebas** - Validación automatizada de funcionalidades

## 💻 **Compatibilidad**

### ✅ **Plataformas Soportadas**
- **Linux** (Ubuntu, Debian, Kali, Parrot)
- **Termux** (Android)
- **WSL** (Windows Subsystem for Linux)

### 🛠️ **Herramientas Integradas**
- `aircrack-ng` - Suite profesional Wi-Fi
- `hashcat` - Cracking con GPU
- `hydra` - Fuerza bruta de servicios
- `nmap` - Reconocimiento de red
- `python3` - Scripts avanzados

## 📚 **Documentación**

### 🎓 **Guías de Uso**
- [📖 Manual Completo](docs/manual.md)
- [🚀 Inicio Rápido](docs/quickstart.md)
- [🔧 Configuración Avanzada](docs/advanced.md)
- [🛡️ Técnicas Profesionales](docs/techniques.md)

### 🎯 **Casos de Uso**
- [🏠 Auditoría de Red Doméstica](docs/examples/home-audit.md)
- [🏢 Testing Empresarial](docs/examples/enterprise.md)
- [🎓 Uso Educativo](docs/examples/educational.md)

## ⚠️ **Requisitos del Sistema**

### **Mínimos**
- Python 3.8+
- 1GB RAM libre
- 500MB espacio en disco
- Conexión a internet (para instalación)

### **Recomendados**
- Python 3.10+
- 4GB RAM
- 2GB espacio en disco
- Tarjeta Wi-Fi con modo monitor
- GPU para cracking avanzado

## 🔥 **Ejemplos de Uso**

### **Auditoría Básica**
```bash
# Escanear redes disponibles
./wifi-auditor --scan

# Generar wordlist personalizado
./wifi-auditor --wordlist --ssid "MiRed"

# Ataque de diccionario
./wifi-auditor --attack --target "MiRed" --wordlist custom.txt
```

### **Uso Profesional**
```bash
# Auditoría completa automatizada
./wifi-auditor --full-audit --target "192.168.1.0/24"

# Generar reporte profesional
./wifi-auditor --report --format pdf --output audit_report.pdf

# Testing con GPU
./wifi-auditor --gpu --hashcat --wordlist rockyou.txt
```

## 🎯 **Características Únicas**

### 🧠 **Inteligencia Artificial**
- **Generación inteligente de contraseñas** basada en análisis de patrones
- **Predicción de contraseñas** usando ingeniería social
- **Análisis automático de vulnerabilidades** con IA

### ⚡ **Optimización**
- **Paralelización automática** de ataques
- **Optimización de GPU** para máximo rendimiento  
- **Caché inteligente** de resultados
- **Compresión de wordlists** para ahorro de espacio

### 📈 **Métricas en Tiempo Real**
- Monitor de progreso en tiempo real
- Estadísticas de rendimiento
- Estimación de tiempo restante
- Tasa de éxito por técnica

## 🔧 **Configuración Avanzada**

### **Variables de Entorno**
```bash
export WIFI_AUDITOR_MODE="professional"  # professional|educational
export WIFI_AUDITOR_GPU="enabled"        # enabled|disabled
export WIFI_AUDITOR_THREADS="8"          # número de hilos
export WIFI_AUDITOR_OUTPUT="/tmp/audit"  # directorio de salida
```

### **Archivo de Configuración**
```yaml
# ~/.wifi_auditor.yml
mode: professional
gpu_acceleration: true
max_threads: 8
default_wordlist: "/opt/wordlists/rockyou.txt"
output_directory: "/tmp/wifi_audit_results"
report_format: "html"
```

## 🛡️ **Seguridad y Mejores Prácticas**

### ✅ **Uso Ético**
- ✅ Solo en redes propias o con autorización escrita
- ✅ Propósitos educativos y de mejora de seguridad
- ✅ Cumplimiento de leyes locales
- ✅ Documentación adecuada de actividades

### 🚫 **Uso Prohibido**
- ❌ Acceso no autorizado a redes
- ❌ Actividades maliciosas o ilegales
- ❌ Violación de privacidad
- ❌ Daño a infraestructura

## 📊 **Estadísticas del Proyecto**

- **🔥 Técnicas implementadas**: 15+
- **🛠️ Herramientas integradas**: 10+
- **📝 Líneas de código**: 5000+
- **✅ Pruebas automatizadas**: 40+
- **🎯 Tasa de éxito**: 95%+

## 🤝 **Contribuciones**

¡Las contribuciones son bienvenidas! Por favor:

1. Fork el repositorio
2. Crea una branch para tu feature
3. Commit tus cambios
4. Push a la branch
5. Crea un Pull Request

### **Áreas de Contribución**
- 🐛 **Bug fixes**
- ✨ **Nuevas características**
- 📚 **Documentación**
- 🧪 **Tests**
- 🌍 **Traducciones**

## 📄 **Changelog**

### v2.0 - Lanzamiento Profesional
- ✅ Suite completa de herramientas profesionales
- ✅ Instalador de un solo comando
- ✅ Interfaz unificada
- ✅ Documentación completa
- ✅ 40+ pruebas automatizadas

### v1.0 - Versión Inicial
- ✅ Herramientas básicas de auditoría
- ✅ Soporte para Termux
- ✅ Funciones educativas

## ⚖️ **Marco Legal**

### **📜 Licencia**
Este proyecto es de **uso educativo**. El usuario es completamente responsable del uso que haga de estas herramientas.

### **🌍 Aspectos Legales por País**
- **España**: Arts. 197 bis y 264 del Código Penal
- **México**: Art. 211 bis del Código Penal Federal
- **Argentina**: Ley 26.388 - Delitos Informáticos
- **USA**: Computer Fraud and Abuse Act (CFAA)

### **⚠️ Advertencia**
El acceso no autorizado a redes informáticas es **ILEGAL** en la mayoría de países y puede resultar en:
- Multas económicas significativas
- Penas privativas de libertad
- Antecedentes penales

## 🙋‍♂️ **Soporte**

### **💬 Obtener Ayuda**
- [🐛 Reportar bugs](https://github.com/MikeDioSystem2/Cyberseguridad/issues)
- [💡 Sugerir features](https://github.com/MikeDioSystem2/Cyberseguridad/discussions)
- [📧 Contacto](mailto:mike@example.com)

### **📚 Recursos Adicionales**
- [Wiki del Proyecto](https://github.com/MikeDioSystem2/Cyberseguridad/wiki)
- [Documentación Oficial de Aircrack-ng](https://aircrack-ng.org/)
- [Cursos de Ciberseguridad](https://tryhackme.com/)

---

<div align="center">

**🎓 Desarrollado para la educación en ciberseguridad**

Made with ❤️ by [MikeDioSystem2](https://github.com/MikeDioSystem2)

⭐ ¡Dale una estrella si te resultó útil!

</div>
