#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Lanzador del código fuente de Mosaico de Impresión."""

from pathlib import Path

_BASE = Path(__file__).resolve().parent
_FRAGMENTOS = sorted((_BASE / "fuente").glob("parte_*.pyfrag"))

if not _FRAGMENTOS:
    raise RuntimeError("No se encontraron los fragmentos del código fuente")

_CODIGO = "".join(
    fragmento.read_text(encoding="utf-8")
    for fragmento in _FRAGMENTOS
)

exec(compile(_CODIGO, str(_BASE / "mosaico_impresion_completo.py"), "exec"), globals())
