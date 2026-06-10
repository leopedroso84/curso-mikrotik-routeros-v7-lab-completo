# Permite conexões estabelecidas.
/ip firewall filter add chain=input connection-state=established,related action=accept comment="INPUT established/related"

# Descarta inválidas.
/ip firewall filter add chain=input connection-state=invalid action=drop comment="INPUT invalid"

# Permite ping.
/ip firewall filter add chain=input protocol=icmp action=accept comment="INPUT ICMP"

# Permite acesso pela LAN.
/ip firewall filter add chain=input in-interface=bridge-LAN action=accept comment="INPUT LAN"

# Bloqueia acesso pela WAN.
/ip firewall filter add chain=input in-interface=pppoe-WAN-PRINCIPAL action=drop comment="INPUT drop WAN"

# Forward established.
/ip firewall filter add chain=forward connection-state=established,related action=accept comment="FORWARD established/related"

# Forward invalid.
/ip firewall filter add chain=forward connection-state=invalid action=drop comment="FORWARD invalid"
