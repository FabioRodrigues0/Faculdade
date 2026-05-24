%%cb:1 c:1%%
# Aula — 25/02/2026
%%/cb%%

%%cb:1.1 c:2%%
## Segurança da Informação — Introdução
- Informação = dados trabalhados
- Abordou-se o que é segurança da informação

%%/cb%%

%%cb:1.2 c:2%%
## Conceitos Chave
- Reativo vs Preventivo
- Normas ISO/IEC
- Normas 2700#

%%/cb%%

%%cb:2 c:1%%
# Aula — 04/03/2026
%%/cb%%

%%cb:2.1 c:2%%
## Trabalho de Grupo
Apresentado trabalho de grupo:
1. Listar todos os ativos do ISPGaya
2. Catalogá-los

%%/cb%%

%%cb:3 c:1%%
# Aula — 11/03/2026
%%/cb%%

%%cb:3.1 c:2%%
Continuação do levantamento dos ativos do ISPGaya. Após ter todos os ativos listados, abordou-se o que fazer a seguir.
%%/cb%%

%%cb:4 c:1%%
# Aula — 18/03/2026
%%/cb%%

%%cb:4.1 c:2%%
## Ativos
- É preciso estar identificado quem é o responsável pelo ativo
- Há ativos **tangíveis** (palpáveis) e **intangíveis** (experiência, nome, conhecimento)

%%/cb%%

%%cb:4.1.1 c:3%%
### Definições
- Classificação
- Grau
- Designação
- Proprietário

%%/cb%%

%%cb:4.2 c:2%%
## Certificados a Considerar
| Certificado | Área |
| ----------- | ---- |
| COBIT | Governança de TI — muito utilizado por FINTECH |
| ITIL | Gestão de Serviços de TI |
| PMP (PMI) | Gestão de projetos |
| CCNA/CCNP (CISCO) | Redes |

- ISO/IEC 27001
- ISO/IEC 27002
- Norma DORA (FINTECH)

%%/cb%%

%%cb:4.3 c:2%%
## Incidentes e Ciclo
> Incidente é um problema que já tem uma solução associada.

```
Detecção → Tratamento
    ↑           ↓
Prevenção ← Resposta
```

Gestão de Informação não é só segurança — serve também para logs, avaliar problemas, identificar causas e proteger o negócio.

%%/cb%%

%%cb:5 c:1%%
# Aula — 25/03/2026
%%/cb%%

%%cb:5.1 c:2%%
## Risco
$$"Risco" = "Impacto" + "Probabilidade"$$

- **SWOT** — Strengths, Weaknesses, Opportunities, Threats
- Tudo na segurança não pode ser interpretado de uma única forma

> Recurso: https://trustedci.org/guide

%%/cb%%

%%cb:6 c:1%%
# Aula — 22/04/2026
%%/cb%%

%%cb:6.1 c:2%%
## Firewall
%%/cb%%

%%cb:6.1.1 c:3%%
### Função
Filtrar e controlar o tráfego de rede, abrindo ou bloqueando portas e endereços IP com base em regras definidas pelo administrador.

$$
"firewall" = 
cases("Físico" space"(caro)", 
wide wide wide -> "Qual o Melhor?" -> "Defender", 
"Lógico" space"(barato)") \ arrow.b \ "Melhor" space "Solução" \ "FW" space "Lógico" + "Físico" 
$$$

%%/cb%%

%%cb:6.1.2 c:3%%
### Protocolos e Portas Comuns
| Protocolo | Porta |
| --------- | ----- |
| DNS | 53 |
| SSH | 22 |
| HTTP | 80 (alternativa: 8080) |
| HTTPS | 443 |
| FTP | 21 |
| SMTP | 25 |

%%/cb%%

%%cb:6.1.2.1 c:4%%
#### Número de Portas
65 536 portas no total (0 a 65535):
- **0–1023**: 
	- portas bem conhecidas
	- reservadas para serviços do sistema (requerem privilégios de root)
- **1024–49151**: 
	- portas registadas 
	- atribuídas a aplicações específicas
- **49152–65535**: 
	- portas dinâmicas/privadas
	- usadas temporariamente pelo sistema operativo

%%/cb%%

%%cb:6.1.3 c:3%%
### Pacotes
Cada pacote TCP tem um payload máximo de 1460 bytes (MTU Ethernet de 1500 bytes, menos 40 bytes de cabeçalho IP + TCP). A firewall inspeciona o cabeçalho para decidir se aceita ou rejeita o pacote.

%%/cb%%

%%cb:6.1.4 c:3%%
### Portas e Filtragem
A firewall atua filtrando tráfego por porta e protocolo (TCP/UDP). Pode operar de forma **stateless** (analisa cada pacote individualmente) ou **stateful** (mantém registo do estado das ligações ativas, mais segura).

%%/cb%%

%%cb:6.1.4.1 c:4%%
#### Broadcast
Mensagens enviadas para todos os dispositivos da rede local usam o endereço IP terminado em `.255` (endereço de broadcast da sub-rede).

%%/cb%%

%%cb:6.1.4.2 c:4%%
#### ICMP
Protocolo usado para mensagens de controlo de rede (ex: `ping`, `traceroute`). Não usa portas TCP/UDP — opera diretamente sobre IP.

%%/cb%%

%%cb:6.1.5 c:3%%
### TCP vs UDP
- **TCP**(*connection-oriented*): estabelece ligação com *three-way handshake* (SYN → SYN-ACK → ACK), garante entrega e ordem dos pacotes.
- **UDP**(*connectionless*): sem handshake, não garante entrega nem ordem. Mais rápido; usado quando a velocidade importa mais que a fiabilidade (VoIP, streaming, DNS).

%%/cb%%

%%cb:6.1.6 c:3%%
### iptables
Ferramenta Linux para configurar regras de firewall ao nível do kernel. As regras são organizadas em cadeias (*chains*): 
`INPUT`, `OUTPUT`, `FORWARD`. 
São aplicadas por ordem a primeira regra que corresponder é executada e as seguintes ignoradas.

%%/cb%%

%%cb:6.1.6.1 c:4%%
#### Exemplos
%%/cb%%

%%cb:6.1.6.1.1 c:5%%
# Aceitar tráfego UDP na porta 53 (DNS)
```bash
iptables -A INPUT -p udp --dport 53 -j ACCEPT
```

%%/cb%%

%%cb:6.1.6.1.2 c:5%%
# Bloquear todo o tráfego de um IP específico
```bash
iptables -A INPUT -p ALL -s 88.191.79.206 -j DROP
```

%%/cb%%

# Aula - 20/05/2025

## Protocolo e uma linguagem na informatica

### Protocolos de Segurança

Dois tipos de encriptografia

- Simétrico
  - Dois lados sao gerados e partilhados
  - rapida
- Assimétrica
  - Dum dos lados e gerado e usado em geral o outro e que gerado e dado individualmente
  - lenta
  







