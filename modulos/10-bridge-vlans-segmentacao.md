# 10 — Bridge, VLANs e segmentação

    ## Objetivo do módulo

    Separar redes com VLANs.

    ## Conceito

    VLAN permite separar administração, visitantes, câmeras, Wi-Fi e outros ambientes usando a mesma infraestrutura física.

    ## Cenário de laboratório

    Neste módulo, considere um roteador MikroTik RouterOS v7 com pelo menos uma interface WAN e uma interface LAN. Quando houver necessidade de múltiplos roteadores, use CHR no EVE-NG ou equipamentos físicos de bancada.

    ## Como fazer

    1. Criar bridge VLAN.
2. Definir portas access.
3. Definir trunk.
4. Criar tabela de VLANs.
5. Criar interfaces VLAN.
6. Ativar vlan-filtering após revisão.

    ## Comandos de apoio

    ```routeros
    /interface bridge vlan print
/interface vlan print
/ip address print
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
