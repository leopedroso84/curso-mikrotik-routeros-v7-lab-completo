# Cria bridge VLAN com filtering desligado inicialmente.
/interface bridge add name=bridge-VLAN vlan-filtering=no comment="Bridge VLAN"

# Define portas access e trunk.
/interface bridge port
add bridge=bridge-VLAN interface=ether2-LAN pvid=10 comment="Access VLAN 10"
add bridge=bridge-VLAN interface=ether3-MANUTENCAO pvid=20 comment="Access VLAN 20"
add bridge=bridge-VLAN interface=ether4-APS comment="Trunk APs"

# Define VLANs.
/interface bridge vlan
add bridge=bridge-VLAN vlan-ids=10 tagged=bridge-VLAN,ether4-APS untagged=ether2-LAN
add bridge=bridge-VLAN vlan-ids=20 tagged=bridge-VLAN,ether4-APS untagged=ether3-MANUTENCAO
add bridge=bridge-VLAN vlan-ids=30 tagged=bridge-VLAN,ether4-APS

# Cria interfaces VLAN.
/interface vlan
add name=vlan10-ADM interface=bridge-VLAN vlan-id=10
add name=vlan20-VISITANTES interface=bridge-VLAN vlan-id=20
add name=vlan30-IOT interface=bridge-VLAN vlan-id=30

# Ative apenas após revisar:
# /interface bridge set bridge-VLAN vlan-filtering=yes
