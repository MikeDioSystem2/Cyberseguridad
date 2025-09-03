# 📡 Wi-Fi Security Auditor - Versión Educativa para Termux

## ⚠️ ADVERTENCIA LEGAL

**Este conjunto de scripts es EXCLUSIVAMENTE para fines educativos.** El acceso no autorizado a redes Wi-Fi es ilegal en la mayoría de países y puede resultar en consecuencias legales graves. Solo usa estos scripts en:

- Redes de tu propiedad
- Auditorías autorizadas por escrito
- Entornos de laboratorio controlados
- Propósitos educativos legítimos

## 🎯 Propósito

Este proyecto está diseñado para demostrar conceptos de seguridad Wi-Fi basados en las técnicas de **Aircrack-ng**, pero adaptado para funcionar en **Termux sin privilegios de root**. Es una herramienta educativa que enseña sobre:

- Vulnerabilidades comunes en redes Wi-Fi
- Limitaciones de auditorías sin privilegios
- Mejores prácticas de seguridad
- Conceptos teóricos de Aircrack-ng suite

## 🔴 Limitaciones sin Root

Sin privilegios de root, el script **NO PUEDE**:
- ❌ Activar modo monitor en tarjetas Wi-Fi
- ❌ Capturar handshakes WPA/WPA2 reales
- ❌ Realizar inyección de paquetes
- ❌ Usar aircrack-ng para ataques activos
- ❌ Forzar desconexiones de clientes

## ✅ Funcionalidades Disponibles

El script **SÍ PUEDE**:
- ✅ Escanear redes Wi-Fi disponibles (con Termux:API)
- ✅ Generar diccionarios de contraseñas comunes
- ✅ Simular análisis de handshakes (educativo)
- ✅ Proporcionar información sobre WPS
- ✅ Enseñar conceptos de seguridad Wi-Fi
- ✅ Mostrar herramientas de Aircrack-ng suite
- ✅ Generar contraseñas seguras

## 📦 Instalación

### 1. Instalar Termux
Descarga Termux desde [F-Droid](https://f-droid.org/packages/com.termux/) (recomendado) o Google Play Store.

### 2. Ejecutar el instalador
```bash
# Dar permisos de ejecución
chmod +x install_dependencies.sh

# Ejecutar instalador
./install_dependencies.sh
```

### 3. Instalar Termux:API (Opcional pero recomendado)
1. Descarga **Termux:API** desde [F-Droid](https://f-droid.org/packages/com.termux.api/)
2. Otorga permisos de ubicación a Termux en configuración de Android
3. Reinicia Termux

## 🚀 Uso

### Ejecutar el script principal
```bash
./wifi_audit_termux.sh
```

### Usar el generador de contraseñas Python
```bash
# Generar diccionario personalizado
python wifi_password_gen.py --wordlist casa familia wifi internet

# Generar contraseñas seguras
python wifi_password_gen.py --secure 10 --length 20

# Combinado
python wifi_password_gen.py --wordlist router admin --secure 5 --output mi_diccionario.txt
```

## 📁 Archivos Incluidos

| Archivo | Descripción |
|---------|-------------|
| `wifi_audit_termux.sh` | Script principal con menú interactivo |
| `install_dependencies.sh` | Instalador de dependencias |
| `wifi_password_gen.py` | Generador de contraseñas en Python |
| `README.md` | Esta documentación |
| `Aircrack-ng.pdf` | Documentación de referencia |

## 🎮 Opciones del Menú

1. **Mostrar limitaciones sin root** - Explica qué no se puede hacer sin privilegios
2. **Verificar herramientas** - Revisa qué herramientas están disponibles
3. **Escanear redes Wi-Fi** - Lista redes disponibles (requiere Termux:API)
4. **Generar diccionario** - Crea lista de contraseñas comunes
5. **Simulación de handshake** - Demuestra conceptos de análisis (educativo)
6. **Información WPS** - Explica vulnerabilidades de WPS
7. **Contraseñas seguras** - Genera contraseñas robustas
8. **Herramientas Aircrack-ng** - Lista herramientas de la suite
9. **Información legal** - Aspectos legales y éticos
10. **Recursos de aprendizaje** - Links y referencias útiles

## 🛠️ Herramientas de Aircrack-ng Suite

El script proporciona información sobre las herramientas principales de Aircrack-ng:

- **aircrack-ng**: Descifra contraseñas WEP/WPA
- **airodump-ng**: Captura paquetes y muestra redes
- **aireplay-ng**: Inyecta paquetes para acelerar ataques
- **airmon-ng**: Activa modo monitor
- **airdecap-ng**: Descifra archivos de captura
- **airbase-ng**: Implementa puntos de acceso falsos

*Nota: Estas herramientas requieren privilegios de root para funcionar completamente.*

## 📚 Conceptos Educativos

### Tipos de Cifrado Wi-Fi
- **WEP**: Obsoleto, muy vulnerable
- **WPA/WPA2**: Vulnerable con contraseñas débiles
- **WPA3**: Más seguro, estándar actual

### Vulnerabilidades Comunes
- Contraseñas débiles o por defecto
- WPS habilitado (vulnerable a fuerza bruta)
- Cifrado WEP (completamente roto)
- Configuraciones inseguras

### Ataques Teóricos
- **Handshake Capture**: Captura del proceso de autenticación
- **Dictionary Attack**: Prueba contraseñas de una lista
- **Brute Force**: Prueba todas las combinaciones posibles
- **WPS PIN Attack**: Explota debilidades en WPS

## 🔐 Recomendaciones de Seguridad

### Para tu Red Wi-Fi
- ✅ Usa contraseñas largas y complejas (16+ caracteres)
- ✅ Habilita WPA3 o WPA2 como mínimo
- ✅ Deshabilita WPS si no lo necesitas
- ✅ Cambia credenciales por defecto del router
- ✅ Actualiza firmware regularmente
- ✅ Usa filtrado MAC como capa adicional
- ✅ Oculta SSID (seguridad por oscuridad)

### Para Auditorías Éticas
- ✅ Obtén autorización escrita antes de cualquier prueba
- ✅ Documenta todas las actividades
- ✅ Reporta vulnerabilidades de manera responsable
- ✅ No accedas a datos personales
- ✅ Mantén confidencialidad de la información

## 📖 Recursos de Aprendizaje

### Documentación Oficial
- [Aircrack-ng Wiki](https://aircrack-ng.org/)
- [Termux Wiki](https://wiki.termux.com/)

### Laboratorios Virtuales
- [VulnHub](https://vulnhub.com/) - Máquinas virtuales vulnerables
- [TryHackMe](https://tryhackme.com/) - Plataforma interactiva
- [HackTheBox](https://hackthebox.com/) - Laboratorios de pentesting

### Libros Recomendados
- "Hacking: The Art of Exploitation" - Jon Erickson
- "The Wireless Network Security Megaprimer" - SecurityTube
- "WiFi Security - WEP, WPA and WPA2" - Guillaume Lehembre

## ⚖️ Aspectos Legales

### Marco Legal
El acceso no autorizado a redes informáticas está tipificado como delito en la mayoría de países:

- **España**: Arts. 197 bis y 264 del Código Penal
- **México**: Art. 211 bis del Código Penal Federal
- **Argentina**: Ley 26.388 - Delitos Informáticos
- **Colombia**: Ley 1273 de 2009
- **USA**: Computer Fraud and Abuse Act (CFAA)

### Consecuencias
- Multas económicas significativas
- Penas privativas de libertad
- Antecedentes penales
- Prohibición de uso de tecnología

## 🤝 Contribuciones

Este es un proyecto educativo. Si encuentras mejoras o errores:

1. Documenta el problema claramente
2. Proporciona soluciones constructivas
3. Mantén el enfoque educativo y ético
4. Respeta las limitaciones de seguridad

## 📞 Soporte

Para dudas sobre conceptos educativos:
- Consulta la documentación oficial de Aircrack-ng
- Participa en foros de seguridad informática legítimos
- Considera cursos formales de ciberseguridad

## 📝 Licencia

Este proyecto es de uso educativo. El usuario es completamente responsable del uso que haga de estos scripts y debe cumplir con todas las leyes aplicables en su jurisdicción.

---

**🎓 Recuerda: El conocimiento de seguridad informática debe usarse para proteger, no para atacar. Sé ético, sé legal, sé responsable.**
