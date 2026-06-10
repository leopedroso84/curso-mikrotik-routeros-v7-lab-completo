# Modelo de documentação do ambiente

## Identificação

```text
Cliente/ambiente:
Data:
Técnico:
Modelo MikroTik:
Versão RouterOS:
```

## Interfaces

| Interface | Função | Observação |
|---|---|---|
| ether1 | WAN | |
| ether2 | LAN | |
| ether3 | Manutenção | |
| ether4 | APs | |
| ether5 | Backup | |

## WAN

```text
Tipo: PPPoE / DHCP / IP Fixo
VLAN:
Usuário PPPoE:
Senha: armazenar em local seguro
Gateway:
DNS:
```

## LAN

```text
Rede:
Gateway:
Pool DHCP:
DNS:
```

## Testes

```text
Ping 8.8.8.8:
Ping google.com:
Cliente recebeu IP:
NAT:
Firewall:
Failover:
Backup/export:
```
