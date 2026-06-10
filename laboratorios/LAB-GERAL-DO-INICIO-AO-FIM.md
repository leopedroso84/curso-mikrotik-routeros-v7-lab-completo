# LAB Geral — Do início ao fim

Este laboratório integra os principais módulos do curso em uma sequência funcional.

## Objetivo

Ao final, o laboratório deve ter:

- Roteador nomeado.
- Interfaces padronizadas.
- LAN com DHCP.
- DNS funcional.
- NAT funcionando.
- Link principal via PPPoE ou DHCP.
- Link backup configurado.
- Firewall básico.
- VLANs em laboratório.
- Backup e export final.
- Checklist de validação preenchido.

---

## Etapa 1 — Acesso inicial

1. Acesse pelo Winbox.
2. Confirme as interfaces.
3. Faça export inicial.

```routeros
/interface print
/export file=00-export-antes
```

---

## Etapa 2 — Configuração inicial

Execute ou adapte:

```routeros
/import scripts/01-configuracao-inicial-comentada.rsc
```

Valide:

```routeros
/system identity print
/ip service print
```

---

## Etapa 3 — LAN, DHCP e NAT

Execute ou adapte:

```routeros
/import scripts/02-lan-dhcp-nat-comentado.rsc
```

Valide:

```routeros
/ip dhcp-server lease print
/ip firewall nat print
```

---

## Etapa 4 — Link principal

Para PPPoE:

```routeros
/import scripts/03-pppoe-client-comentado.rsc
```

Valide:

```routeros
/interface pppoe-client monitor pppoe-WAN-PRINCIPAL
/ip route print
/ping 8.8.8.8
```

---

## Etapa 5 — Firewall

```routeros
/import scripts/05-firewall-basico-comentado.rsc
```

Valide:

```routeros
/ip firewall filter print stats
```

---

## Etapa 6 — Failover

```routeros
/import scripts/06-failover-dois-links-comentado.rsc
```

Teste:

1. Com link principal conectado, navegue.
2. Desconecte o principal.
3. Verifique se o backup assume.
4. Reconecte o principal.
5. Confirme retorno.

---

## Etapa 7 — Backup final

```routeros
/export file=99-export-final
/system backup save name=99-backup-final
```

---

## Resultado esperado

- Cliente LAN recebe IP.
- Cliente LAN navega.
- PPPoE principal autentica.
- NAT funciona.
- Firewall não bloqueia navegação.
- Backup assume quando o principal cai.
- Export e backup são gerados.
