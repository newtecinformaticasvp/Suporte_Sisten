import base64
import json
import sys

from nacl.signing import SigningKey

if len(sys.argv) != 4:
    print("uso: python assinar_config.py config.json chave_privada.txt custom.txt")
    sys.exit(1)

with open(sys.argv[1], encoding="utf-8") as f:
    config = json.load(f)
with open(sys.argv[2], encoding="utf-8") as f:
    seed = base64.b64decode(f.read().strip())

signed = SigningKey(seed).sign(json.dumps(config, ensure_ascii=False).encode("utf-8"))

with open(sys.argv[3], "w", encoding="utf-8") as f:
    f.write(base64.b64encode(bytes(signed)).decode())
print("custom.txt gerado:", sys.argv[3])
