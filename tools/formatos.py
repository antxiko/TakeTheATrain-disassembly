"""Los datos del cartucho, leidos de la ROM."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "atrain.rom"), "rb") as _f:
    ROM = _f.read()
