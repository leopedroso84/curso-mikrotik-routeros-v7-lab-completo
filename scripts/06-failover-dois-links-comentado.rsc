# Link principal PPPoE distance 1.
/interface pppoe-client add name=pppoe-WAN-PRINCIPAL interface=ether1-WAN user="USUARIO_PPPOE" password="SENHA_PPPOE" add-default-route=yes default-route-distance=1 use-peer-dns=no disabled=no

# Link backup DHCP distance 2.
/ip dhcp-client add interface=ether5-BACKUP add-default-route=yes default-route-distance=2 use-peer-dns=no disabled=no

# NAT principal.
/ip firewall nat add chain=srcnat out-interface=pppoe-WAN-PRINCIPAL action=masquerade comment="NAT principal"

# NAT backup.
/ip firewall nat add chain=srcnat out-interface=ether5-BACKUP action=masquerade comment="NAT backup"
