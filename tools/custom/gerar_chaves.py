import base64

from nacl.signing import SigningKey

sk = SigningKey.generate()
print("CHAVE PRIVADA (guarde em local seguro, nunca no repositorio):")
print(base64.b64encode(bytes(sk)).decode())
print()
print("CHAVE PUBLICA (vai em src/common.rs, constante KEY de read_custom_client):")
print(base64.b64encode(bytes(sk.verify_key)).decode())
