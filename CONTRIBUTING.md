# 🤝 Contribuyendo a Wi-Fi Security Auditor

¡Gracias por tu interés en contribuir! Este proyecto es una herramienta educativa de código abierto para auditoría de seguridad Wi-Fi.

## 🎯 Tipos de Contribuciones Bienvenidas

### 🐛 **Bug Reports**
- Reporta errores usando [GitHub Issues](https://github.com/MikeDioSystem2/Cyberseguridad/issues)
- Incluye información del sistema, pasos para reproducir, y salida esperada vs real
- Usa las plantillas proporcionadas

### ✨ **Nuevas Características**
- Propón nuevas funcionalidades via [GitHub Discussions](https://github.com/MikeDioSystem2/Cyberseguridad/discussions)
- Asegúrate de que mantengan el enfoque educativo
- Considera la compatibilidad con diferentes sistemas

### 📚 **Documentación**
- Mejoras al README, guías de uso, ejemplos
- Traducciones a otros idiomas
- Tutoriales y casos de uso

### 🧪 **Tests**
- Ampliar la suite de pruebas automatizadas
- Tests para nuevas características
- Tests de compatibilidad multiplataforma

## 🔄 **Proceso de Contribución**

### 1. **Preparación**
```bash
# Fork el repositorio en GitHub
git clone https://github.com/TU-USUARIO/Cyberseguridad.git
cd Cyberseguridad
git remote add upstream https://github.com/MikeDioSystem2/Cyberseguridad.git
```

### 2. **Crear Branch**
```bash
git checkout -b feature/nueva-caracteristica
# o
git checkout -b bugfix/corregir-error
```

### 3. **Desarrollo**
- Mantén el código limpio y comentado
- Sigue las convenciones existentes
- Añade tests si es aplicable
- Actualiza documentación

### 4. **Testing**
```bash
# Ejecutar suite de pruebas
./tools/test_all_functions.sh

# Probar instalador
./install.sh

# Verificar funcionalidades afectadas
```

### 5. **Commit y Push**
```bash
git add .
git commit -m "feat: descripción clara del cambio"
git push origin feature/nueva-caracteristica
```

### 6. **Pull Request**
- Crea PR hacia la rama `main`
- Usa plantilla de PR proporcionada
- Describe claramente los cambios
- Referencias issues relacionados

## 📝 **Estándares de Código**

### **Bash Scripts**
- Usar `set -e` para manejo de errores
- Comentarios claros en español
- Funciones modulares y reutilizables
- Validación de entrada de usuario

```bash
#!/bin/bash
# Descripción del script
# Autor: Tu Nombre

set -e

# Colores
GREEN='\033[0;32m'
NC='\033[0m'

# Función de ejemplo
example_function() {
    local param="$1"
    echo -e "${GREEN}Procesando: $param${NC}"
}
```

### **Python**
- PEP 8 compliance
- Docstrings para funciones
- Type hints donde sea apropiado
- Manejo de excepciones

```python
#!/usr/bin/env python3
"""
Descripción del módulo
"""

def example_function(param: str) -> bool:
    """
    Descripción de la función
    
    Args:
        param: Descripción del parámetro
        
    Returns:
        Descripción del valor de retorno
    """
    pass
```

## 🧪 **Testing**

### **Tests Requeridos**
- Tests unitarios para nuevas funciones
- Tests de integración para workflows completos
- Tests de compatibilidad multiplataforma
- Validación de entrada/salida

### **Ejecutar Tests**
```bash
# Suite completa
./tools/test_all_functions.sh

# Test específico
python3 -m pytest tests/test_password_gen.py

# Test manual
./wifi-auditor test
```

## 📋 **Checklist de PR**

Antes de enviar tu PR, verifica:

- [ ] ✅ Código funciona en Linux y Termux
- [ ] ✅ Tests pasan exitosamente
- [ ] ✅ Documentación actualizada
- [ ] ✅ Commit messages claros
- [ ] ✅ Sin archivos sensibles (contraseñas, etc.)
- [ ] ✅ Mantiene enfoque educativo
- [ ] ✅ Compatible con licencia del proyecto

## 🚫 **Qué NO Contribuir**

### **Características Prohibidas**
- Herramientas puramente maliciosas
- Funcionalidades que faciliten uso ilegal
- Código que viole términos de servicio
- Exploits 0-day sin divulgación responsable

### **Contenido Inapropiado**
- Información personal/credenciales
- Capturas de redes reales sin autorización
- Contenido ofensivo o discriminatorio

## 🎓 **Guías Específicas**

### **Nuevas Herramientas**
1. Mantener enfoque educativo
2. Incluir advertencias legales
3. Documentar uso apropiado
4. Proporcionar ejemplos seguros

### **Mejoras de Rendimiento**
1. Benchmarks antes/después
2. Consideraciones de recursos
3. Compatibilidad con sistemas limitados
4. Escalabilidad

### **Características de UI/UX**
1. Interfaz intuitiva
2. Mensajes claros y útiles
3. Manejo de errores amigable
4. Accesibilidad

## 🌍 **Internacionalización**

### **Traducciones**
- Mantener estructura de archivos existente
- Traducir solo texto de interfaz
- Preservar términos técnicos apropiados
- Incluir contexto cultural relevante

### **Idiomas Prioritarios**
1. Español (principal)
2. Inglés 
3. Português
4. Français

## 📞 **Contacto y Soporte**

### **Canales de Comunicación**
- **Issues**: Para bugs y características
- **Discussions**: Para ideas y preguntas generales
- **Email**: Para asuntos sensibles

### **Tiempo de Respuesta**
- Issues: 24-48 horas
- PRs: 3-7 días
- Discussions: Variable

## 📜 **Código de Conducta**

### **Nuestros Valores**
- **Educación**: Priorizar el aprendizaje
- **Ética**: Uso responsable de herramientas
- **Respeto**: Tratamiento amable a todos
- **Colaboración**: Trabajo en equipo constructivo

### **Comportamiento Esperado**
- Comunicación constructiva
- Respeto por diferentes perspectivas
- Ayuda a otros contribuyentes
- Mantener un ambiente inclusivo

### **Comportamiento Inaceptable**
- Lenguaje ofensivo o discriminatorio
- Promoción de actividades ilegales
- Spam o self-promotion excesivo
- Violación de privacidad

## 🎉 **Reconocimiento**

Los contribuyentes serán reconocidos en:
- Lista de colaboradores en README
- Release notes
- Hall of Fame (para contribuciones significativas)

## 📚 **Recursos Adicionales**

- [Git Workflow](https://guides.github.com/introduction/flow/)
- [Markdown Guide](https://guides.github.com/features/mastering-markdown/)
- [Bash Style Guide](https://google.github.io/styleguide/shellguide.html)
- [Python Style Guide](https://www.python.org/dev/peps/pep-0008/)

---

**¡Gracias por hacer que Wi-Fi Security Auditor sea mejor! 🚀**
