# Cria interface WireGuard.
/interface wireguard add name=wg-acesso-remoto listen-port=13231 comment="VPN WireGuard acesso remoto"

# Define IP da interface VPN.
/ip address add address=10.200.200.1/24 interface=wg-acesso-remoto comment="Gateway VPN"

# Exemplo de peer. Ajustar public-key e allowed-address.
/interface wireguard peers add interface=wg-acesso-remoto public-key="CHAVE_PUBLICA_DO_CLIENTE" allowed-address=10.200.200.2/32 comment="Cliente VPN"
