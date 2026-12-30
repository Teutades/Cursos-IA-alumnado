#!/usr/bin/env python3
"""Comprobador de enlaces relativos en Markdown (reutilizable).

Uso:
  comprobar-enlaces.py <directorio> [--json informe.json]
  comprobar-enlaces.py --arbol arbol.json --md-dir <dir-con-md>   (ver auditoría)

Recorre los .md de un árbol local (la copia que se va a subir a GitHub),
extrae enlaces e imágenes inline, definiciones de referencia y href/src
HTML, y verifica que cada destino relativo exista (fichero o carpeta),
con coincidencia exacta de mayúsculas. Marca además rutas con espacios
o acentos sin codificar, que en GitHub suelen romperse.

Sale con código 1 si hay enlaces rotos, 0 si todo resuelve.
Pensado para ejecutarlo ANTES de subir: si el índice enlaza ficheros
sueltos, esos ficheros tienen que estar en el árbol que se sube,
no solo dentro de un ZIP.
"""
import argparse, json, os, re, sys
from pathlib import Path
from urllib.parse import unquote, urlparse

INLINE = re.compile(r'!?\[[^\]]*\]\(\s*<?([^)\s>]+)>?(?:\s+"[^"]*")?\s*\)')
REFDEF = re.compile(r'^\s{0,3}\[[^\]]+\]:\s*<?(\S+?)>?\s*$', re.M)
HTML = re.compile(r'(?:href|src)="([^"]+)"')
SKIP = ('http://', 'https://', 'mailto:', 'tel:', '#', 'data:', 'javascript:')

def enlaces(texto):
    # fuera bloques de código cercados y código inline: no son enlaces
    texto = re.sub(r'```.*?```', '', texto, flags=re.S)
    texto = re.sub(r'`[^`\n]*`', '', texto)
    for patron in (INLINE, REFDEF, HTML):
        for m in patron.finditer(texto):
            yield m.group(1)

def existe_exacto(base: Path, rel: str) -> bool:
    """Existencia con mayúsculas exactas, componente a componente."""
    actual = base
    for parte in Path(rel).parts:
        if parte in ('.', ''):
            continue
        if parte == '..':
            actual = actual.parent
            continue
        if not actual.is_dir():
            return False
        if parte not in os.listdir(actual):
            return False
        actual = actual / parte
    return actual.exists()

def auditar(raiz: Path):
    rotos, avisos, total = [], [], 0
    for md in sorted(raiz.rglob('*.md')):
        if '.git' in md.parts:
            continue
        texto = md.read_text(encoding='utf-8', errors='replace')
        for destino in enlaces(texto):
            if destino.startswith(SKIP) or destino.startswith('//'):
                continue
            limpio = unquote(urlparse(destino).path)
            if not limpio:
                continue
            total += 1
            if ' ' in destino or any(ord(c) > 127 for c in destino):
                avisos.append({'md': str(md.relative_to(raiz)), 'enlace': destino,
                               'aviso': 'espacios o acentos sin codificar'})
            rel = limpio.lstrip('/') if limpio.startswith('/') else limpio
            base = raiz if limpio.startswith('/') else md.parent
            if not existe_exacto(base, rel):
                rotos.append({'md': str(md.relative_to(raiz)), 'enlace': destino,
                              'buscado': str((base / rel).relative_to(raiz))
                              if str(base / rel).startswith(str(raiz)) else str(base / rel)})
    return total, rotos, avisos

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('directorio')
    ap.add_argument('--json')
    a = ap.parse_args()
    raiz = Path(a.directorio).resolve()
    total, rotos, avisos = auditar(raiz)
    print(f'{raiz}: {total} enlaces relativos, {len(rotos)} rotos, {len(avisos)} avisos')
    for r in rotos:
        print(f"  ROTO {r['md']} -> {r['enlace']}")
    for r in avisos:
        print(f"  AVISO {r['md']} -> {r['enlace']} ({r['aviso']})")
    if a.json:
        Path(a.json).write_text(json.dumps(
            {'directorio': str(raiz), 'enlaces': total, 'rotos': rotos, 'avisos': avisos},
            ensure_ascii=False, indent=1), encoding='utf-8')
    return 1 if rotos else 0

if __name__ == '__main__':
    sys.exit(main())
