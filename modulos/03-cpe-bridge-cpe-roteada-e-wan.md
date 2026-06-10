# 03 — CPE bridge, CPE roteada e WAN

    ## Objetivo do módulo

    Entender como o MikroTik recebe internet.

    ## Conceito

    Em CPE bridge, a autenticação ou IP chega no MikroTik. Em CPE roteada, a CPE já roteia e o MikroTik recebe IP privado por DHCP ou IP fixo.

    ## Cenário de laboratório

    Neste módulo, considere um roteador MikroTik RouterOS v7 com pelo menos uma interface WAN e uma interface LAN. Quando houver necessidade de múltiplos roteadores, use CHR no EVE-NG ou equipamentos físicos de bancada.

    ## Como fazer

    1. Identificar se a CPE está bridge ou roteada.
2. Configurar DHCP Client se CPE roteada.
3. Configurar PPPoE Client se CPE bridge.
4. Validar rota padrão.
5. Criar NAT.

    ## Comandos de apoio

    ```routeros
    /ip dhcp-client print detail
/interface pppoe-client print detail
/ip route print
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
