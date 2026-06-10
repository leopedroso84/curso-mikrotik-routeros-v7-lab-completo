# Cria cliente PPPoE para autenticar no provedor.
# Ajuste usuário e senha.
/interface pppoe-client
add name=pppoe-WAN-PRINCIPAL interface=ether1-WAN user="USUARIO_PPPOE" password="SENHA_PPPOE" disabled=no add-default-route=yes default-route-distance=1 use-peer-dns=no comment="PPPoE principal"
