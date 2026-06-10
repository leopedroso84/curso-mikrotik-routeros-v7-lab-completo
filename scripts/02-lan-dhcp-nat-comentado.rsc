# Cria bridge LAN.
/interface bridge add name=bridge-LAN comment="Bridge da rede local"

# Adiciona portas na bridge.
/interface bridge port
add bridge=bridge-LAN interface=ether2-LAN comment="LAN"
add bridge=bridge-LAN interface=ether3-MANUTENCAO comment="Manutenção"
add bridge=bridge-LAN interface=ether4-APS comment="APs"

# Define gateway da LAN.
/ip address add address=192.168.10.1/24 interface=bridge-LAN comment="Gateway LAN"

# Cria pool DHCP.
/ip pool add name=pool-LAN ranges=192.168.10.100-192.168.10.250

# Cria DHCP Server.
/ip dhcp-server add name=dhcp-LAN interface=bridge-LAN address-pool=pool-LAN lease-time=12h disabled=no

# Define opções DHCP.
/ip dhcp-server network add address=192.168.10.0/24 gateway=192.168.10.1 dns-server=192.168.10.1,1.1.1.1,8.8.8.8

# NAT para PPPoE principal.
/ip firewall nat add chain=srcnat out-interface=pppoe-WAN-PRINCIPAL action=masquerade comment="NAT PPPoE principal"
