# 05 — PPPoE Client e PPPoE Server

    ## Objetivo do módulo

    Configurar autenticação PPPoE no cliente e no servidor.

    ## Conceito

    PPPoE Client autentica o MikroTik no provedor. PPPoE Server permite simular clientes PPPoE em laboratório ou operação de provedor.

    ## Cenário de laboratório

    Neste módulo, considere um roteador MikroTik RouterOS v7 com pelo menos uma interface WAN e uma interface LAN. Quando houver necessidade de múltiplos roteadores, use CHR no EVE-NG ou equipamentos físicos de bancada.

    ## Como fazer

    1. Criar PPPoE Client.
2. Criar pool de clientes.
3. Criar PPP profile.
4. Criar PPPoE Server.
5. Criar secret de teste.
6. Validar autenticação.

    ## Comandos de apoio

    ```routeros
    /interface pppoe-client monitor pppoe-WAN-PRINCIPAL
/ppp active print
/log print where message~"ppp"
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
