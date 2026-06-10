# Define identidade do roteador.
/system identity set name="MikroTik-LAB-01"

# Renomeia interfaces.
/interface ethernet
set [find default-name=ether1] name=ether1-WAN comment="WAN principal"
set [find default-name=ether2] name=ether2-LAN comment="LAN principal"
set [find default-name=ether3] name=ether3-MANUTENCAO comment="Manutenção"
set [find default-name=ether4] name=ether4-APS comment="APs/Wi-Fi"
set [find default-name=ether5] name=ether5-BACKUP comment="Link backup"

# Ativa RoMON.
/tool romon set enabled=yes

# Configura DNS.
/ip dns set servers=1.1.1.1,8.8.8.8 allow-remote-requests=yes

# Desativa serviços inseguros.
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set api disabled=yes
set api-ssl disabled=yes

# Restringe serviços administrativos à LAN.
/ip service
set winbox address=192.168.10.0/24
set ssh address=192.168.10.0/24
