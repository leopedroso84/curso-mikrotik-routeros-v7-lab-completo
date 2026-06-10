# Checklist de validação final

## Ambiente

- [ ] Roteador acessível por Winbox/terminal.
- [ ] Interfaces renomeadas.
- [ ] Export inicial salvo.
- [ ] Backup salvo.

## LAN

- [ ] Bridge LAN criada.
- [ ] Portas LAN adicionadas à bridge.
- [ ] Gateway LAN configurado.
- [ ] DHCP Server ativo.
- [ ] Cliente recebe IP.
- [ ] Cliente recebe gateway.
- [ ] Cliente recebe DNS.

## Internet

- [ ] PPPoE Client conecta ou DHCP Client recebe IP.
- [ ] Rota padrão existe.
- [ ] Roteador pinga 8.8.8.8.
- [ ] Roteador resolve google.com.
- [ ] Cliente navega.

## NAT e Firewall

- [ ] NAT criado para link principal.
- [ ] NAT criado para link backup, se houver.
- [ ] Firewall permite LAN.
- [ ] Firewall bloqueia acesso pela WAN.
- [ ] Serviços inseguros desativados.

## Failover

- [ ] Rota principal com menor distância.
- [ ] Backup com maior distância.
- [ ] Backup assume na queda.
- [ ] Principal retorna após normalização.

## Documentação

- [ ] Topologia documentada.
- [ ] IPs documentados.
- [ ] Senhas não publicadas.
- [ ] Export final salvo.
