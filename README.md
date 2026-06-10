# Curso Completo — MikroTik RouterOS v7 com Laboratório Prático

Repositório de estudo e portfólio técnico com um curso passo a passo de **MikroTik RouterOS v7**, estruturado para a pessoa montar um laboratório do início ao fim e validar o funcionamento da rede.

O curso aborda desde a preparação do ambiente até configurações práticas de **LAN, DHCP, NAT, PPPoE, firewall, failover, VLAN, CGNAT, VPN, OSPF, BGP, Wi-Fi, HotSpot, IPv6, backup, export, templates e troubleshooting**.

---

## Objetivo do projeto

Criar uma trilha prática que permita:

- Entender o conceito de cada tecnologia.
- Montar um laboratório do zero.
- Aplicar configurações no RouterOS v7.
- Validar cada etapa com comandos de verificação.
- Identificar erros comuns.
- Documentar o ambiente.
- Usar scripts comentados como base de estudo.

---

## Topologia do laboratório sugerida

```text
Internet / Cloud
      |
 ether1 - WAN Principal
      |
 MikroTik RouterOS v7
      |
 bridge-LAN
 |       |        |
ether2  ether3   ether4
LAN     Manut.   APs/Wi-Fi

ether5 - WAN Backup
```

---

## Endereçamento usado nos laboratórios

```text
LAN principal: 192.168.10.0/24
Gateway LAN: 192.168.10.1
DHCP LAN: 192.168.10.100-192.168.10.250

VLAN 10 - Administração: 192.168.10.0/24
VLAN 20 - Visitantes:    192.168.20.0/24
VLAN 30 - Câmeras/IoT:   192.168.30.0/24

PPPoE clientes LAB: 10.10.10.0/24
CGNAT exemplo: 100.64.0.0/10
```

---

## Ordem recomendada

1. Preparar o laboratório.
2. Fazer configuração inicial.
3. Criar LAN, DHCP, DNS e NAT.
4. Ativar link via DHCP Client ou PPPoE Client.
5. Criar PPPoE Server de laboratório.
6. Aplicar firewall básico.
7. Criar failover.
8. Trabalhar com bridge e VLANs.
9. Simular CGNAT.
10. Montar VPN.
11. Simular OSPF e BGP.
12. Revisar Wi-Fi, HotSpot e IPv6.
13. Fazer backup, export e template.
14. Executar troubleshooting final.

---

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `modulos/` | Aulas com conceito, passo a passo, comandos e validação |
| `scripts/` | Arquivos `.rsc` comentados linha a linha |
| `laboratorios/` | Laboratórios integrados do início ao fim |
| `templates/` | Modelos de documentação |
| `checklists/` | Checklists de implantação e troubleshooting |

---

## Arquivos principais

- [`laboratorios/LAB-GERAL-DO-INICIO-AO-FIM.md`](laboratorios/LAB-GERAL-DO-INICIO-AO-FIM.md)
- [`scripts/00-configuracao-completa-lab-comentada.rsc`](scripts/00-configuracao-completa-lab-comentada.rsc)
- [`checklists/CHECKLIST-VALIDACAO-FINAL.md`](checklists/CHECKLIST-VALIDACAO-FINAL.md)
- [`VALIDACAO_DO_REPOSITORIO.md`](VALIDACAO_DO_REPOSITORIO.md)

---

## Aviso técnico

Este material é educacional. Antes de aplicar em ambiente real:

- Faça backup.
- Ajuste interfaces, IPs, senhas e provedores.
- Leia todos os comentários.
- Teste em laboratório.
- Tenha acesso físico ou plano de reversão.
- Não publique credenciais reais.

---

## Autor

**Leandro Augusto Pedroso de Souza**  
Suporte Técnico | Help Desk | Service Desk | ERP | Redes e Telecom

- GitHub: [github.com/leopedroso84](https://github.com/leopedroso84)
- LinkedIn: [linkedin.com/in/leopedroso84](https://www.linkedin.com/in/leopedroso84)
