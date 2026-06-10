# Pool para clientes PPPoE.
/ip pool add name=pool-PPPoE ranges=10.10.10.10-10.10.10.200

# Profile PPPoE.
/ppp profile add name=profile-PPPoE local-address=10.10.10.1 remote-address=pool-PPPoE dns-server=1.1.1.1,8.8.8.8

# PPPoE Server na bridge LAN.
/interface pppoe-server server add service-name=PPPoE-LAB interface=bridge-LAN default-profile=profile-PPPoE one-session-per-host=yes disabled=no

# Usuário PPPoE de laboratório.
/ppp secret add name=cliente01 password=123456 service=pppoe profile=profile-PPPoE
