# 18 — Troubleshooting geral

    ## Objetivo do módulo

    Diagnosticar falhas do laboratório.

    ## Conceito

    A validação final verifica camadas: física, interface, IP, rota, DNS, NAT, firewall e aplicação.

    ## Cenário de laboratório

    Neste módulo, considere um roteador MikroTik RouterOS v7 com pelo menos uma interface WAN e uma interface LAN. Quando houver necessidade de múltiplos roteadores, use CHR no EVE-NG ou equipamentos físicos de bancada.

    ## Como fazer

    1. Validar interfaces.
2. Validar IP.
3. Validar rota.
4. Validar DNS.
5. Validar NAT.
6. Validar firewall.
7. Validar logs.

    ## Comandos de apoio

    ```routeros
    /interface print
/ip address print
/ip route print
/ping 8.8.8.8
/ping google.com
/log print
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
