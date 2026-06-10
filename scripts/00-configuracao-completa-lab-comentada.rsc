# ============================================================
# 00 - Configuração completa de laboratório - RouterOS v7
# Objetivo: criar base funcional com WAN PPPoE, LAN, DHCP, NAT,
# firewall básico e backup DHCP.
# ============================================================

# Define o nome do roteador para identificação.
/system identity set name="MikroTik-Curso-LAB"

# Renomeia interfaces para facilitar leitura e suporte.
/interface ethernet
set [find default-name=ether1] name=ether1-WAN comment="WAN principal"
set [find default-name=ether2] name=ether2-LAN comment="LAN principal"
set [find default-name=ether3] name=ether3-MANUTENCAO comment="Manutenção"
set [find default-name=ether4] name=ether4-APS comment="APs ou Wi-Fi"
set [find default-name=ether5] name=ether5-BACKUP comment="WAN backup"

# Ativa RoMON para acesso entre dispositivos MikroTik.
/tool romon set enabled=yes

# Cria bridge LAN.
/interface bridge add name=bridge-LAN comment="Bridge da rede local"

# Adiciona portas LAN na bridge.
/interface bridge port
add bridge=bridge-LAN interface=ether2-LAN comment="LAN principal"
add bridge=bridge-LAN interface=ether3-MANUTENCAO comment="Manutenção"
add bridge=bridge-LAN interface=ether4-APS comment="APs"

# Define gateway da LAN.
/ip address add address=192.168.10.1/24 interface=bridge-LAN comment="Gateway LAN"

# Cria pool DHCP.
/ip pool add name=pool-LAN ranges=192.168.10.100-192.168.10.250

# Cria DHCP Server.
/ip dhcp-server add name=dhcp-LAN interface=bridge-LAN address-pool=pool-LAN lease-time=12h disabled=no

# Define opções DHCP.
/ip dhcp-server network add address=192.168.10.0/24 gateway=192.168.10.1 dns-server=192.168.10.1,1.1.1.1,8.8.8.8 comment="Rede LAN"

# Configura DNS do roteador.
/ip dns set servers=1.1.1.1,8.8.8.8 allow-remote-requests=yes

# Cria PPPoE Client para link principal.
# Ajuste USUARIO_PPPOE e SENHA_PPPOE antes de usar.
/interface pppoe-client
add name=pppoe-WAN-PRINCIPAL interface=ether1-WAN user="USUARIO_PPPOE" password="SENHA_PPPOE" disabled=no add-default-route=yes default-route-distance=1 use-peer-dns=no comment="Link principal PPPoE"

# Cria DHCP Client para link backup.
/ip dhcp-client add interface=ether5-BACKUP add-default-route=yes default-route-distance=2 use-peer-dns=no disabled=no comment="Link backup DHCP"

# NAT para link principal.
/ip firewall nat add chain=srcnat out-interface=pppoe-WAN-PRINCIPAL action=masquerade comment="NAT link principal"

# NAT para link backup.
/ip firewall nat add chain=srcnat out-interface=ether5-BACKUP action=masquerade comment="NAT link backup"

# Firewall básico - permite conexões já estabelecidas.
/ip firewall filter add chain=input connection-state=established,related action=accept comment="INPUT established/related"

# Firewall básico - descarta conexões inválidas.
/ip firewall filter add chain=input connection-state=invalid action=drop comment="INPUT invalid drop"

# Permite ping para diagnóstico.
/ip firewall filter add chain=input protocol=icmp action=accept comment="INPUT ICMP"

# Permite gerenciamento apenas pela LAN.
/ip firewall filter add chain=input in-interface=bridge-LAN action=accept comment="INPUT gerenciamento LAN"

# Bloqueia acesso ao roteador vindo da WAN principal.
/ip firewall filter add chain=input in-interface=pppoe-WAN-PRINCIPAL action=drop comment="INPUT bloqueia WAN principal"

# Bloqueia acesso ao roteador vindo do backup.
/ip firewall filter add chain=input in-interface=ether5-BACKUP action=drop comment="INPUT bloqueia WAN backup"

# Permite forward estabelecido.
/ip firewall filter add chain=forward connection-state=established,related action=accept comment="FORWARD established/related"

# Descarta forward inválido.
/ip firewall filter add chain=forward connection-state=invalid action=drop comment="FORWARD invalid drop"

# Desativa serviços não utilizados.
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set api disabled=yes
set api-ssl disabled=yes

# Restringe Winbox e SSH à LAN.
/ip service
set winbox address=192.168.10.0/24
set ssh address=192.168.10.0/24

# Ajusta fuso horário.
/system clock set time-zone-name=America/Sao_Paulo

# Gera export para documentação.
/export file=export-configuracao-lab

# Log final.
/log info "LAB completo aplicado. Revisar PPPoE, NAT, rotas, DHCP e firewall."
