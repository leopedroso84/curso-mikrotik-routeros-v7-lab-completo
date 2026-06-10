# 04 — LAN, DHCP, DNS e NAT

    ## Objetivo do módulo

    Criar rede local funcional.

    ## Conceito

    A LAN precisa de gateway, DHCP para clientes, DNS e NAT para navegar pela internet.

    ## Cenário de laboratório

    Neste módulo, considere um roteador MikroTik RouterOS v7 com pelo menos uma interface WAN e uma interface LAN. Quando houver necessidade de múltiplos roteadores, use CHR no EVE-NG ou equipamentos físicos de bancada.

    ## Como fazer

    1. Criar bridge LAN.
2. Adicionar portas LAN.
3. Configurar IP de gateway.
4. Criar pool DHCP.
5. Criar DHCP Server.
6. Configurar DNS.
7. Criar NAT.

    ## Comandos de apoio

    ```routeros
    /ip dhcp-server lease print
/ip firewall nat print
/ping google.com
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
