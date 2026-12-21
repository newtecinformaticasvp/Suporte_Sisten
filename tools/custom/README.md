# Configuração assinada do Suporte Sisten

Cada programa (cliente e TI) é o mesmo executável com um `custom.txt` assinado ao lado.

1. Gerar as chaves (uma vez, no seu PC): `pip install pynacl` e `python gerar_chaves.py`.
   Guarde a chave privada num arquivo fora do repositório (ex.: `chave_privada.txt`).
2. Colocar a chave pública em `src/common.rs`, na constante `KEY` de `read_custom_client`.
3. Gerar os dois arquivos:
   - `python assinar_config.py cliente.json chave_privada.txt custom-cliente.txt`
   - `python assinar_config.py ti.json chave_privada.txt custom-ti.txt`
4. Ao montar cada programa, renomear o arquivo para `custom.txt` na pasta do executável.
