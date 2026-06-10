# Cria instância OSPF.
/routing ospf instance add name=ospf-lab router-id=1.1.1.1

# Cria área backbone.
/routing ospf area add name=backbone area-id=0.0.0.0 instance=ospf-lab

# Anuncia rede LAN.
/routing ospf interface-template add area=backbone networks=192.168.10.0/24
