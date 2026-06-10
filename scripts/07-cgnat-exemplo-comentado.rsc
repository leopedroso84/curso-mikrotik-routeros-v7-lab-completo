# Address-list com faixa CGNAT.
/ip firewall address-list add list=CLIENTES-CGNAT address=100.64.0.0/10 comment="Faixa CGNAT exemplo"

# NAT para clientes CGNAT.
/ip firewall nat add chain=srcnat src-address-list=CLIENTES-CGNAT out-interface=pppoe-WAN-PRINCIPAL action=masquerade comment="CGNAT didático"
