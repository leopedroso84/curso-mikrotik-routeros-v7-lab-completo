# 01 — Preparação do laboratório

    ## Objetivo do módulo

    Preparar EVE-NG, CHR ou roteador físico para estudar RouterOS v7.

    ## Conceito

    A pessoa precisa conseguir acessar o roteador, ligar os nós do laboratório, testar conectividade e ter um ambiente seguro para errar sem impactar clientes reais.

    ## Cenário de laboratório

    Neste módulo, considere um roteador MikroTik RouterOS v7 com pelo menos uma interface WAN e uma interface LAN. Quando houver necessidade de múltiplos roteadores, use CHR no EVE-NG ou equipamentos físicos de bancada.

    ## Como fazer

    1. Verificar virtualização na BIOS.
2. Instalar Winbox.
3. Instalar EVE Client quando usar EVE-NG.
4. Confirmar que o roteador liga.
5. Testar ping para internet.

    ## Comandos de apoio

    ```routeros
    /system resource print
/interface print
/ping 8.8.8.8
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
