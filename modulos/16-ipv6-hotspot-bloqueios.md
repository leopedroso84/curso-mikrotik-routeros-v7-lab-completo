# 16 — IPv6, HotSpot e bloqueios

    ## Objetivo do módulo

    Conhecer serviços adicionais.

    ## Conceito

    IPv6, HotSpot e bloqueios exigem atenção a firewall, DNS, autenticação, permissões e política de uso.

    ## Cenário de laboratório

    Neste módulo, considere um roteador MikroTik RouterOS v7 com pelo menos uma interface WAN e uma interface LAN. Quando houver necessidade de múltiplos roteadores, use CHR no EVE-NG ou equipamentos físicos de bancada.

    ## Como fazer

    1. Planejar prefixos IPv6.
2. Configurar HotSpot em laboratório.
3. Testar bloqueios por DNS/address-list.
4. Documentar exceções.

    ## Comandos de apoio

    ```routeros
    /ipv6 address print
/ip hotspot print
/ip firewall address-list print
    ```

    ## Como validar se funcionou

    - Verifique se não há erro no log.
    - Confirme se a interface esperada está ativa.
    - Confirme se o IP esperado foi aplicado ou recebido.
    - Teste ping para um IP externo quando o módulo envolver internet.
    - Teste resolução DNS quando o módulo envolver navegação.
    - Documente o resultado no modelo de documentação.

    ## Erros comuns

    - Interface errada.
    - Nome de interface diferente do script.
    - Firewall bloqueando teste.
    - Falta de rota de retorno.
    - DNS não configurado.
    - NAT ausente.
    - Aplicação em equipamento de produção sem backup.
    - Diferença entre RouterOS v6 e RouterOS v7.

    ## Checklist do módulo

    - [ ] Conceito entendido.
    - [ ] Script lido antes da execução.
    - [ ] Variáveis ajustadas.
    - [ ] Comandos aplicados em laboratório.
    - [ ] Validação executada.
    - [ ] Resultado documentado.
