#!/usr/bin/env python3
"""
Generador de contraseñas avanzado para auditoría Wi-Fi
Herramienta educativa para el Wi-Fi Security Auditor (Termux)
Versión mejorada con capacidades offline y análisis de patrones
"""

import random
import string
import sys
import argparse
import json
import re
from datetime import datetime
from typing import List, Dict, Set

class WiFiPasswordGenerator:
    def __init__(self):
        self.common_patterns = {
            'spanish': ['casa', 'familia', 'hogar', 'wifi', 'internet', 'router', 'modem'],
            'tech': ['admin', 'user', 'guest', 'password', 'login', 'access', 'network'],
            'numbers': ['123', '1234', '12345', '123456', '01', '02', '03', '2022', '2023', '2024', '2025'],
            'symbols': ['!', '@', '#', '$', '%', '^', '&', '*', '_', '-', '+', '='],
            'brands': ['tplink', 'linksys', 'dlink', 'netgear', 'asus', 'huawei', 'cisco']
        }
        
        self.leet_speak = {
            'a': ['@', '4'], 'e': ['3'], 'i': ['1', '!'], 'o': ['0'], 
            's': ['$', '5'], 't': ['7'], 'l': ['1'], 'g': ['9']
        }

    def generate_wordlist_from_ssid(self, ssid: str, include_patterns: bool = True) -> Set[str]:
        """Genera wordlist inteligente basada en SSID"""
        passwords = set()
        base_ssid = ssid.lower().strip()
        
        # Variaciones básicas del SSID
        passwords.update([
            ssid, ssid.lower(), ssid.upper(), ssid.capitalize(),
            base_ssid.replace(' ', ''), base_ssid.replace('-', ''),
            base_ssid.replace('_', '')
        ])
        
        # Combinaciones con números
        for num in self.common_patterns['numbers']:
            passwords.add(f"{base_ssid}{num}")
            passwords.add(f"{num}{base_ssid}")
            passwords.add(f"{ssid}{num}")
            passwords.add(f"{num}{ssid}")
        
        # Combinaciones con palabras comunes
        if include_patterns:
            for category in ['spanish', 'tech']:
                for word in self.common_patterns[category]:
                    passwords.add(f"{base_ssid}{word}")
                    passwords.add(f"{word}{base_ssid}")
                    passwords.add(f"{base_ssid}_{word}")
                    passwords.add(f"{word}_{base_ssid}")
        
        # Variaciones con símbolos
        for symbol in self.common_patterns['symbols'][:5]:  # Primeros 5 símbolos
            passwords.add(f"{base_ssid}{symbol}")
            passwords.add(f"{symbol}{base_ssid}")
        
        # Leet speak variations
        leet_ssid = self.apply_leet_speak(base_ssid)
        if leet_ssid != base_ssid:
            passwords.add(leet_ssid)
            passwords.add(leet_ssid + "123")
        
        # Patrones basados en marcas si el SSID contiene una
        for brand in self.common_patterns['brands']:
            if brand.lower() in base_ssid:
                passwords.add(f"{brand}admin")
                passwords.add(f"{brand}123")
                passwords.add(f"{brand}password")
        
        return passwords

    def apply_leet_speak(self, text: str) -> str:
        """Aplica transformaciones leet speak"""
        result = text.lower()
        for char, replacements in self.leet_speak.items():
            if char in result:
                result = result.replace(char, random.choice(replacements))
        return result

    def generate_common_passwords(self, count: int = 1000) -> List[str]:
        """Genera lista de contraseñas comunes en español/latinoamérica"""
        common_base = [
            # Contraseñas típicas
            "123456", "password", "123456789", "12345678", "qwerty", "abc123",
            "password123", "admin", "123321", "654321", "111111", "000000",
            
            # En español
            "contraseña", "clave", "secreto", "familia", "casa", "amor",
            "nombre", "usuario", "invitado", "administrador",
            
            # Wi-Fi específicas
            "wifi123", "internet", "router", "modem", "red", "wireless",
            "conexion", "acceso", "network", "wlan", "ssid",
            
            # Fechas y años
            "2023", "2024", "2025", "enero", "febrero", "marzo"
        ]
        
        passwords = set(common_base)
        
        # Generar variaciones
        for base in common_base[:20]:  # Top 20 para variaciones
            for num in ["1", "12", "123", "01", "2023", "2024"]:
                passwords.add(base + num)
                passwords.add(num + base)
        
        return list(passwords)[:count]

    def generate_secure_password(self, length: int = 16, complexity: str = "high") -> str:
        """Genera contraseña segura con nivel de complejidad especificado"""
        if complexity == "low":
            chars = string.ascii_letters + string.digits
        elif complexity == "medium":
            chars = string.ascii_letters + string.digits + "!@#$%^&*"
        else:  # high
            chars = string.ascii_letters + string.digits + "!@#$%^&*()_+-=[]{}|;:,.<>?"
        
        # Asegurar al menos un carácter de cada tipo
        password = []
        password.append(random.choice(string.ascii_lowercase))
        password.append(random.choice(string.ascii_uppercase))
        password.append(random.choice(string.digits))
        
        if complexity != "low":
            password.append(random.choice("!@#$%^&*"))
        
        # Rellenar el resto
        for _ in range(length - len(password)):
            password.append(random.choice(chars))
        
        # Mezclar
        random.shuffle(password)
        return ''.join(password)

    def analyze_password_strength(self, password: str) -> Dict:
        """Analiza la fortaleza de una contraseña"""
        score = 0
        feedback = []
        
        # Longitud
        if len(password) >= 12:
            score += 20
        elif len(password) >= 8:
            score += 10
            feedback.append("Considera usar al menos 12 caracteres")
        else:
            feedback.append("Contraseña muy corta (mínimo 8 caracteres)")
        
        # Complejidad de caracteres
        if re.search(r'[a-z]', password):
            score += 10
        else:
            feedback.append("Agrega letras minúsculas")
            
        if re.search(r'[A-Z]', password):
            score += 10
        else:
            feedback.append("Agrega letras mayúsculas")
            
        if re.search(r'\d', password):
            score += 10
        else:
            feedback.append("Agrega números")
            
        if re.search(r'[!@#$%^&*()_+\-=\[\]{}|;:,.<>?]', password):
            score += 15
        else:
            feedback.append("Agrega símbolos especiales")
        
        # Patrones comunes (penalización)
        common_patterns = ['123', 'abc', 'qwe', 'asd', 'password', 'admin']
        for pattern in common_patterns:
            if pattern in password.lower():
                score -= 10
                feedback.append(f"Evita patrones comunes como '{pattern}'")
        
        # Repeticiones
        if len(set(password)) < len(password) * 0.7:
            score -= 10
            feedback.append("Evita repetir muchos caracteres")
        
        # Clasificación
        if score >= 70:
            level = "MUY FUERTE"
        elif score >= 50:
            level = "FUERTE"
        elif score >= 30:
            level = "MODERADA"
        else:
            level = "DÉBIL"
        
        return {
            'score': max(0, score),
            'level': level,
            'feedback': feedback,
            'length': len(password),
            'unique_chars': len(set(password))
        }

    def save_wordlist(self, passwords: List[str], filename: str, include_stats: bool = True):
        """Guarda wordlist con estadísticas opcionales"""
        with open(filename, 'w', encoding='utf-8') as f:
            if include_stats:
                f.write(f"# Wordlist generado el {datetime.now()}\n")
                f.write(f"# Total de contraseñas: {len(passwords)}\n")
                f.write(f"# Rango de longitud: {min(len(p) for p in passwords)}-{max(len(p) for p in passwords)}\n")
                f.write("#\n")
            
            for password in passwords:
                f.write(password + '\n')

def main():
    parser = argparse.ArgumentParser(
        description='Generador avanzado de contraseñas para auditoría Wi-Fi',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Ejemplos de uso:
  %(prog)s --ssid "MiWiFi" --output mi_wordlist.txt
  %(prog)s --secure 10 --length 16 --complexity high
  %(prog)s --common 500 --analyze
  %(prog)s --wordlist casa familia wifi --secure 5
        """
    )
    
    # Opciones principales
    parser.add_argument('--ssid', '-s', help='Generar wordlist basado en SSID específico')
    parser.add_argument('--wordlist', '-w', nargs='+', help='Generar wordlist basado en palabras personalizadas')
    parser.add_argument('--secure', type=int, default=0, help='Generar N contraseñas seguras (default: 0)')
    parser.add_argument('--common', type=int, default=0, help='Generar N contraseñas comunes (default: 0)')
    
    # Configuraciones
    parser.add_argument('--length', '-l', type=int, default=16, help='Longitud de contraseñas seguras (default: 16)')
    parser.add_argument('--complexity', choices=['low', 'medium', 'high'], default='high', help='Complejidad de contraseñas (default: high)')
    parser.add_argument('--output', '-o', default='generated_wordlist.txt', help='Archivo de salida (default: generated_wordlist.txt)')
    
    # Análisis
    parser.add_argument('--analyze', '-a', action='store_true', help='Analizar fortaleza de contraseñas generadas')
    parser.add_argument('--check', help='Analizar fortaleza de una contraseña específica')
    
    # Opciones avanzadas
    parser.add_argument('--no-patterns', action='store_true', help='No incluir patrones comunes en SSID wordlist')
    parser.add_argument('--format', choices=['txt', 'json'], default='txt', help='Formato de salida (default: txt)')
    
    args = parser.parse_args()
    
    generator = WiFiPasswordGenerator()
    all_passwords = []
    
    print("🔑 Wi-Fi Password Generator - Herramienta Educativa")
    print("=" * 50)
    
    # Analizar contraseña específica
    if args.check:
        analysis = generator.analyze_password_strength(args.check)
        print(f"\n🔍 ANÁLISIS DE CONTRASEÑA: '{args.check}'")
        print(f"Puntuación: {analysis['score']}/100")
        print(f"Nivel: {analysis['level']}")
        print(f"Longitud: {analysis['length']} caracteres")
        print(f"Caracteres únicos: {analysis['unique_chars']}")
        
        if analysis['feedback']:
            print("\n📝 Recomendaciones:")
            for feedback in analysis['feedback']:
                print(f"  • {feedback}")
        return
    
    # Generar desde SSID
    if args.ssid:
        print(f"\n📡 Generando wordlist para SSID: '{args.ssid}'")
        ssid_passwords = generator.generate_wordlist_from_ssid(
            args.ssid, 
            not args.no_patterns
        )
        all_passwords.extend(list(ssid_passwords))
        print(f"✅ {len(ssid_passwords)} variaciones del SSID generadas")
    
    # Generar desde palabras personalizadas
    if args.wordlist:
        print(f"\n📝 Generando wordlist con palabras: {', '.join(args.wordlist)}")
        for word in args.wordlist:
            word_passwords = generator.generate_wordlist_from_ssid(word)
            all_passwords.extend(list(word_passwords))
        print(f"✅ Wordlist personalizado generado")
    
    # Generar contraseñas comunes
    if args.common > 0:
        print(f"\n🔤 Generando {args.common} contraseñas comunes...")
        common_passwords = generator.generate_common_passwords(args.common)
        all_passwords.extend(common_passwords)
        print(f"✅ {len(common_passwords)} contraseñas comunes agregadas")
    
    # Generar contraseñas seguras
    if args.secure > 0:
        print(f"\n🔐 Generando {args.secure} contraseñas seguras ({args.length} chars, {args.complexity}):")
        for i in range(args.secure):
            secure_pass = generator.generate_secure_password(args.length, args.complexity)
            all_passwords.append(secure_pass)
            
            if args.analyze:
                analysis = generator.analyze_password_strength(secure_pass)
                print(f"  {i+1}: {secure_pass} [{analysis['level']}]")
            else:
                print(f"  {i+1}: {secure_pass}")
    
    # Guardar wordlist si hay contraseñas
    if all_passwords:
        # Eliminar duplicados y ordenar
        unique_passwords = sorted(list(set(all_passwords)))
        
        if args.format == 'json':
            output_data = {
                'generated_at': datetime.now().isoformat(),
                'total_passwords': len(unique_passwords),
                'config': {
                    'ssid': args.ssid,
                    'wordlist': args.wordlist,
                    'secure_count': args.secure,
                    'common_count': args.common,
                    'complexity': args.complexity
                },
                'passwords': unique_passwords
            }
            
            with open(args.output.replace('.txt', '.json'), 'w', encoding='utf-8') as f:
                json.dump(output_data, f, indent=2, ensure_ascii=False)
            print(f"\n💾 Wordlist guardado en formato JSON: {args.output.replace('.txt', '.json')}")
        else:
            generator.save_wordlist(unique_passwords, args.output)
            print(f"\n💾 Wordlist guardado: {args.output}")
        
        print(f"📊 Total de contraseñas únicas: {len(unique_passwords)}")
        
        # Análisis estadístico opcional
        if args.analyze and len(unique_passwords) > 0:
            print(f"\n📈 ESTADÍSTICAS:")
            lengths = [len(p) for p in unique_passwords]
            print(f"  Longitud promedio: {sum(lengths) / len(lengths):.1f}")
            print(f"  Longitud mínima: {min(lengths)}")
            print(f"  Longitud máxima: {max(lengths)}")
            
            # Analizar una muestra
            sample_size = min(5, len(unique_passwords))
            sample_passwords = random.sample(unique_passwords, sample_size)
            
            print(f"\n🔍 ANÁLISIS DE MUESTRA ({sample_size} contraseñas):")
            for pwd in sample_passwords:
                analysis = generator.analyze_password_strength(pwd)
                print(f"  '{pwd}' -> {analysis['level']} ({analysis['score']}/100)")
    
    else:
        print("\n⚠️  No se especificaron opciones de generación")
        print("Usa --help para ver todas las opciones disponibles")

if __name__ == "__main__":
    main()
