# Template BGP didático.
/routing bgp template add name=template-BGP-LAB as=65001 router-id=10.255.255.1

# Peer BGP de exemplo. Não usar em produção sem filtros.
/routing bgp connection add name=peer-exemplo remote.address=192.0.2.1 remote.as=65002 local.address=192.0.2.2 templates=template-BGP-LAB disabled=no
