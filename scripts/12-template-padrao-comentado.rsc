# Template padrão base.
/system identity set name="MikroTik-TEMPLATE"

/ip dns set servers=1.1.1.1,8.8.8.8 allow-remote-requests=yes

/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set api disabled=yes
set api-ssl disabled=yes

/system clock set time-zone-name=America/Sao_Paulo

/tool romon set enabled=yes

# Completar com LAN, WAN, NAT, firewall e regras do ambiente.
