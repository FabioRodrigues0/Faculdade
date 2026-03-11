# Planeamento do Projeto - Diagnóstico de Segurança da Informação ISPGAYA

#SI #trabalho-pratico #seguranca-informacao #ispgaya #planeamento

---

## Informação Conhecida do ISPGAYA

### Cursos/Licenciaturas

| Curso                                | Área            | Implicações para Ativos de SI                                               |
| ------------------------------------ | --------------- | --------------------------------------------------------------------------- |
| Contabilidade                        | Gestão/Finanças | Software contabilístico (Primavera, PHC, SAP?), dados financeiros sensíveis |
| Engenharia Eletrónica e de Automação | Engenharia      | PLCs, SCADA, microcontroladores, FPGAs, software de automação               |
| Engenharia Informática               | TI              | Servidores, VMs, ambientes de teste, dados de projetos                      |
| Engenharia Mecânica                  | Engenharia      | Software CAD/CAM (Autodesk), CNCs ligados à rede, ficheiros de projeto      |
| Gestão                               | Gestão/Negócios | Software ERP, simuladores de negócios, bases de dados                       |
| Turismo e Negócios Sustentáveis      | Turismo         | Sistemas de reservas, bases de dados de contactos, plataformas online       |

### Resumo da Infraestrutura vindo do site

| Recurso                               | Quantidade | Confirmado |
| ------------------------------------- | ---------- | ---------- |
| Andares                               | 6          | Sim        |
| Salas de Aula (classrooms)            | 15         | Sim        |
| Auditórios                            | 1          | Sim        |
| Laboratórios (total)                  | 15         | Sim        |
| Laboratórios de Informática           | 7          | Sim        |
| Computadores nos Labs                 | +70        | Sim        |
| Bar/Snack                             | 1          | Sim        |
| Biblioteca                            | 1          | Sim        |
| Centro de Informática                 | 1          | Sim        |
| Centro de Eletrónica e Metalomecânica | 1          | Sim        |

### Ambiente de Software Confirmado

| Item              | Valor   | Notas                                     |
| ----------------- | ------- | ----------------------------------------- |
| Sistema Operativo | Windows | Todos os PCs observados                   |
|                   | Linux   | Possivelmente nas salas de aulas de redes |
| Software Autodesk | Sim     | Licenças académicas (AutoCAD)             |
Nonio


### Distribuição Detalhada por Andares

| Andar | Espaços                                                 | Computadores | Projetores | Notas              |                                                                                                     |
| ----- | ------------------------------------------------------- | ------------ | ---------- | ------------------ | --------------------------------------------------------------------------------------------------- |
| 1º    | Labs especializados (8) + Auditório                     | ?            | ?          | Labs Engenharia    |                                                                                                     |
| 2º    | Bar, Centro Informático, 1 sala                         | 8            | 1          | Técnico de suporte | cada computador com um bastidor pequeno com, modem e outro equipamento, sala com 1 bastidor grande. |
| 3º    | Entrada principal, Secretaria                           | 3            | ?          | Acesso ao edifício | 1 quadro interativo                                                                                 |
| 4º    | 2 salas + 2 labs informática + 2 mini-salas             | 26           | 4          | 12+1 PCs por lab   | 1 extintor, camera segurança                                                                        |
| 5º    | 2 salas + 2 labs informática + 2 mini-salas             | 26           | 4          | 12+1 PCs por lab   | 1 extintor, camera segurança                                                                        |
| 6º    | 1 sala + 2 labs informática + 2 mini-salas + Biblioteca | 26           | 3          | 12+1 PCs por lab   | 1 extintor, camera segurança                                                                        |

### Laboratórios Especializados (Andar 1)

| Laboratório                      | Equipamentos Relevantes                 | Curso           |
| -------------------------------- | --------------------------------------- | --------------- |
| Eletrónica Digital e Analógica   | Osciloscópios, microcontroladores, FPGA | Eng. Eletrónica |
| Máquinas Elétricas e Instalações | ITED/ITUR, domótica, variadores         | Eng. Eletrónica |
| Automação e Eletropneumática     | PLCs, cartas IO, células de teste       | Eng. Eletrónica |
| Fluidos e Calor                  | AVAC, UTA, termodinâmica                | Eng. Mecânica   |
| Fabrico Aditivo                  | Impressoras 3D, LASER, PCB              | Eng. Mecânica   |
| Ensaios Mecânicos                | Microscópio 1000x, forno                | Eng. Mecânica   |
| Processos de Produção            | CNC, tornos, soldadura, oxicorte        | Eng. Mecânica   |
| Energias Renováveis              | Solar, EV, monitorização                | Eng. Eletrónica |

---

## Ativos Prováveis (Inferidos dos Cursos)

> [!important] Ativos a Confirmar na Visita
> Baseado nas licenciaturas e ambiente observado

### Software Especializado (por curso)

#### Engenharia Informática

| Software                        | Tipo              | Notas                             |
| ------------------------------- | ----------------- | --------------------------------- |
| Git / GitHub                    | Controlo versões  | Cloud (GitHub) ou servidor local? |
| Docker                          | Containers        | Nos labs ou servidor?             |
| VirtualBox / VMware             | VMs               | Licenças VMware?                  |
| MySQL / PostgreSQL / SQL Server | Bases de dados    | Onde estão alojadas?              |
| Wireshark                       | Análise de rede   | Open source                       |
| Cisco Packet Tracer             | Simulação de rede | Cisco Academy?                    |

#### Engenharia Eletrónica e Automação

| Software               | Tipo                | Notas                 |
| ---------------------- | ------------------- | --------------------- |
| MATLAB / Simulink      | Simulação           | Licenças académicas?  |
| LabVIEW                | Instrumentação      | National Instruments  |
| Arduino IDE            | Microcontroladores  | Open source           |
| Quartus / Vivado       | FPGA                | Intel/Xilinx          |
| TIA Portal / Unity Pro | PLCs                | Siemens/Schneider     |
| AutoCAD Electrical     | Desenho elétrico    | Autodesk (confirmado) |
| Proteus / Multisim     | Simulação circuitos | Licenças?             |

#### Engenharia Mecânica

| Software           | Tipo          | Notas                 |
| ------------------ | ------------- | --------------------- |
| AutoCAD            | CAD 2D/3D     | Autodesk (confirmado) |
| Inventor           | CAD 3D        | Autodesk (confirmado) |
| Fusion 360         | CAD/CAM       | Autodesk (confirmado) |
| SolidWorks         | CAD 3D        | Licenças académicas?  |
| Ansys / Abaqus     | Simulação FEA | Licenças?             |
| Software CNC       | Maquinação    | Qual marca?           |
| Cura / PrusaSlicer | Impressão 3D  | Open source           |

#### Contabilidade

| Software        | Tipo              | Notas                |
| --------------- | ----------------- | -------------------- |
| Primavera       | ERP/Contabilidade | Muito usado em PT    |
| PHC             | ERP/Contabilidade | Comum em PMEs        |
| SAP             | ERP               | Módulo académico?    |
| Excel avançado  | Folhas de cálculo | Office/Microsoft 365 |
| SPSS / Power BI | Análise dados     | Licenças?            |

#### Gestão

| Software                | Tipo               | Notas                         |
| ----------------------- | ------------------ | ----------------------------- |
| ERP (Primavera, SAP)    | Gestão empresarial | Partilhado com Contabilidade? |
| Microsoft Project       | Gestão projetos    | Office?                       |
| Power BI / Tableau      | BI/Analytics       | Licenças?                     |
| Simuladores de negócios | Ensino             | Quais?                        |

#### Turismo e Negócios Sustentáveis

| Software               | Tipo         | Notas                |
| ---------------------- | ------------ | -------------------- |
| Amadeus / Galileo      | GDS reservas | Licenças académicas? |
| Opera / Protel         | Hotelaria    | Para ensino?         |
| GIS / Google Earth Pro | Mapeamento   | Licenças?            |

### Hardware Especializado (inferido)

| Equipamento               | Localização             | Qtd Estimada |
| ------------------------- | ----------------------- | ------------ |
| PLCs (Siemens, Schneider) | Lab Automação           | 5-10         |
| Kits Arduino/Raspberry Pi | Lab Eletrónica          | 15-30        |
| FPGAs (Intel/Xilinx)      | Lab Eletrónica          | 5-15         |
| Osciloscópios digitais    | Lab Eletrónica          | 10-15        |
| Impressoras 3D            | Lab Fabrico Aditivo     | 3+           |
| Máquinas CNC              | Lab Processos Produção  | 2-5          |
| Carregador EV             | Lab Energias Renováveis | 1-2          |

### Servidores/Serviços Prováveis

| Serviço              | Finalidade                 | Criticidade |
| -------------------- | -------------------------- | ----------- |
| Active Directory     | Autenticação centralizada  | Alta        |
| File Server          | Armazenamento de ficheiros | Alta        |
| Print Server         | Gestão de impressão        | Média       |
| Servidor de Licenças | Autodesk, MATLAB, etc.     | Alta        |
| Servidor Web         | Website institucional      | Média       |
| Moodle / LMS         | E-learning                 | Alta        |
| Servidor de Email    | Comunicação                | Alta        |
| Servidor DNS/DHCP    | Rede interna               | Alta        |
| Servidor de Backups  | Cópias de segurança        | Alta        |
| Base de Dados        | Dados académicos           | Alta        |
| Proxy/Firewall       | Segurança de rede          | Alta        |

---

## Folha de Levantamento - Para Usar na Visita

> [!warning] Documento de Trabalho
> Imprimir ou usar durante as visitas técnicas para anotar os valores

### 1. CONTAGEM DE ATIVOS POR ANDAR

#### Andar 1 (Laboratórios Especializados + Auditório)

> [!note] Andar com maior concentração de equipamento industrial

**Auditório**

| Ativo                | Qtd |
| -------------------- | --- |
| Projetor             |     |
| Sistema de som       |     |
| Computador           |     |
| Microfones           |     |
| Capacidade (lugares) |     |

**Lab Eletrónica Digital e Analógica**

| Ativo                   | Qtd | Marca/Modelo | Rede? |
| ----------------------- | --- | ------------ | ----- |
| Computadores            |     |              | S/N   |
| Osciloscópios           |     |              | S/N   |
| Geradores de sinais     |     |              | S/N   |
| Fontes de alimentação   |     |              | S/N   |
| Kits microcontroladores |     |              | S/N   |
| Kits FPGA               |     |              | S/N   |
| Multímetros             |     |              | N     |
| Projetor                |     |              | -     |
| Switch de rede          |     |              | -     |
| Access Point WiFi       |     |              | -     |

**Lab Automação e Eletropneumática**

| Ativo | Qtd | Marca/Modelo | Rede? |
|-------|-----|--------------|-------|
| Computadores | | | S/N |
| PLCs | | | S/N |
| HMIs (ecrãs tácteis) | | | S/N |
| Células de teste | | | S/N |
| Variadores de frequência | | | S/N |
| Projetor | | | - |
| Switch de rede | | | - |

**Lab Máquinas Elétricas e Instalações**

| Ativo | Qtd | Marca/Modelo | Rede? |
|-------|-----|--------------|-------|
| Computadores | | | S/N |
| Maquetas ITED/ITUR | | | N |
| Painéis domótica | | | S/N |
| Variadores de velocidade | | | S/N |
| Maqueta média tensão | | | S/N |
| Projetor | | | - |

**Lab Fabrico Aditivo**

| Ativo | Qtd | Marca/Modelo | Rede? |
|-------|-----|--------------|-------|
| Computadores | | | S/N |
| Impressora 3D grande (500x500x600) | 1 | | S/N |
| Impressoras 3D câmara aquecida | 2 | | S/N |
| LASER corte/gravação | 1 | | S/N |
| Centro maquinação PCB | 1 | | S/N |
| Projetor | | | - |

**Lab Processos de Produção**

| Ativo | Qtd | Marca/Modelo | Rede? |
|-------|-----|--------------|-------|
| Computadores | | | S/N |
| Centro maquinação CNC | | | S/N |
| Torno CNC | | | S/N |
| Torno mecânico manual | | | N |
| Serrote mecânico | | | N |
| Guilhotina | | | N |
| Quinadora | | | N |
| Calandra manual | | | N |
| Soldadura TIG | | | N |
| Soldadura MIG | | | N |
| Soldadura MMA | | | N |
| Mesa CNC oxicorte | 1 | | S/N |
| Projetor | | | - |

**Lab Ensaios Mecânicos**

| Ativo | Qtd | Marca/Modelo | Rede? |
|-------|-----|--------------|-------|
| Computadores | | | S/N |
| Equipamento ensaio fadiga | | | S/N |
| Equipamento ensaio vibrações | | | S/N |
| Motor combustão (corte) | 1 | | N |
| Motor combustão (funcional) | 1 | | N |
| Equipamento tração cabos | | | S/N |
| Polimento metalográfico | | | N |
| Microscópio digital 1000x | | | S/N |
| Forno tratamento térmico | | | N |
| Projetor | | | - |

**Lab Fluidos e Calor**

| Ativo | Qtd | Marca/Modelo | Rede? |
|-------|-----|--------------|-------|
| Computadores | | | S/N |
| AVAC Didático | | | S/N |
| UTA Didática | | | S/N |
| Ciclo Frigorífico | | | S/N |
| Bancada bombas | | | S/N |
| Projetor | | | - |

**Lab Energias Renováveis**

| Ativo | Qtd | Marca/Modelo | Rede? |
|-------|-----|--------------|-------|
| Computadores | | | S/N |
| Painéis solares térmicos | | | S/N |
| Painéis fotovoltaicos | | | S/N |
| Aerogerador didático | | | S/N |
| Carregador EV | | | S/N |
| Monitorização consumos | | | S/N |
| Projetor | | | - |

**Resumo Andar 1**

| Ativo | Total |
|-------|-------|
| Computadores | |
| Projetores | |
| Switches de rede | |
| Access Points WiFi | |
| Câmaras CCTV | |
| Extintores | |
| PLCs | |
| CNCs/Máquinas em rede | |

---

#### Andar 2 (Bar, Centro Informático, 1 sala)

| Ativo | Qtd | Notas |
|-------|-----|-------|
| Computadores - Centro Informático | | |
| Computadores - Sala | | |
| Servidores | | |
| Projetores | | |
| Impressoras | | |
| Switches de rede | | |
| Routers | | |
| Firewalls | | |
| Access Points WiFi | | |
| Câmaras CCTV | | |
| Extintores | | |
| UPS/Nobreak | | kVA: |
| Racks de servidores | | |
| Ar condicionado (sala servidores) | | |

---

#### Andar 3 (Entrada, Secretaria)

| Ativo                     | Qtd | Notas       |         |
| ------------------------- | --- | ----------- | ------- |
| Computadores - Secretaria |     |             | 1       |
| Impressoras               |     |             |         |
| Scanners                  |     |             |         |
| Fotocopiadoras            |     |             |         |
| Telefones fixos           |     |             |         |
| Terminal de pagamento     | 0   | Multibanco? | Não Tem |
| Câmaras CCTV - Entrada    |     |             |         |
| Câmaras CCTV - Interior   |     |             |         |
| Catracas/Torniquetes      |     |             | Não Tem |
| Extintores                |     |             |         |
| Detetores de fumo         |     |             |         |
| Cofre                     |     |             |         |
| Arquivo com fechadura     |     |             |         |

---

#### Andar 4 (2 salas normais + 2 labs informática + 2 mini-salas)

| Ativo                        | Qtd | Notas     |
| ---------------------------- | --- | --------- |
| Computadores - Lab 1         | 13  | Confirmar |
| Computadores - Lab 2         | 13  | Confirmar |
| Computadores - Salas normais |     |           |
| Computadores - Mini-salas    |     |           |
| Projetores                   | 4   | Confirmar |
| Impressoras                  | 0   |           |
| Switches de rede             |     |           |
| Access Points WiFi           |     |           |
| Câmaras CCTV                 |     |           |
| Extintores                   |     |           |

---

#### Andar 5 (2 salas normais + 2 labs informática + 2 mini-salas)

| Ativo | Qtd | Notas |
|-------|-----|-------|
| Computadores - Lab 1 | 13 | Confirmar |
| Computadores - Lab 2 | 13 | Confirmar |
| Computadores - Salas normais | | |
| Computadores - Mini-salas | | |
| Projetores | 4 | Confirmar |
| Impressoras | | |
| Switches de rede | | |
| Access Points WiFi | | |
| Câmaras CCTV | | |
| Extintores | | |

---

#### Andar 6 (1 sala normal + 2 labs informática + 2 mini-salas + Biblioteca)

| Ativo | Qtd | Notas |
|-------|-----|-------|
| Computadores - Lab 1 | 13 | Confirmar |
| Computadores - Lab 2 | 13 | Confirmar |
| Computadores - Sala normal | | |
| Computadores - Mini-salas | | |
| Computadores - Biblioteca | | Consulta pública |
| Projetores | 3 | Confirmar |
| Impressoras | | |
| Impressoras - Biblioteca | | |
| Switches de rede | | |
| Access Points WiFi | | |
| Câmaras CCTV | | |
| Extintores | | |

---

### 2. RESUMO TOTAL DE ATIVOS

| Categoria | Ativo | Estimado | Real |
|-----------|-------|----------|------|
| **COMPUTADORES** | | | |
| | PCs Labs Informática (6x13) | 78 | |
| | PCs Labs Especializados | ~20 | |
| | PCs Salas normais | ~5 | |
| | PCs Mini-salas | ~6 | |
| | PCs Biblioteca | ~5 | |
| | PCs Secretaria | ~5 | |
| | PCs Centro Informático | ~3 | |
| | PCs Docentes (gabinetes) | ~20 | |
| | **TOTAL** | ~140 | |
| **SERVIDORES** | | | |
| | Físicos | ~3-5 | |
| | Virtuais | ~5-10 | |
| | NAS/Storage | ~1-2 | |
| **REDE** | | | |
| | Switches | ~15-20 | |
| | Routers | ~1-2 | |
| | Firewalls | ~1 | |
| | Access Points WiFi | ~15-20 | |
| **PROJETORES** | | ~15-20 | |
| **IMPRESSÃO** | | | |
| | Impressoras de rede | ~5-10 | |
| | Fotocopiadoras | ~2-3 | |
| | Impressoras 3D | 3 | |
| **INDUSTRIAL** | | | |
| | PLCs | ~5-10 | |
| | CNCs | ~3-5 | |
| | Osciloscópios | ~10-15 | |
| **SEGURANÇA** | | | |
| | Câmaras CCTV | ~10-20 | |
| | DVR/NVR | ~1-2 | |
| | Catracas | ~1-2 | |
| **ENERGIA** | | | |
| | UPS/Nobreak | ~2-5 | |
| | Geradores | ~0-1 | |
| **INCÊNDIO** | | | |
| | Extintores | ~20-30 | |
| | Detetores de fumo | ~30-50 | |
| | Botoneiras de alarme | ~10-15 | |

---

### 3. PERGUNTAS PARA ENTREVISTAS

#### A. Centro de Informática (Andar 2)

**Infraestrutura de Rede**

| Pergunta | Resposta |
|----------|----------|
| Quantos servidores físicos? | |
| Virtualização? (VMware, Hyper-V, Proxmox) | |
| Quantas VMs em produção? | |
| Capacidade total de armazenamento? | |
| Redundância? (RAID, cluster) | |
| Quantos switches no total? | |
| Quantos Access Points WiFi? | |
| Firewall dedicado? Marca? | |
| Velocidade da Internet? | |
| Ligação redundante (2 ISPs)? | |

**Segurança Lógica**

| Pergunta | Resposta |
|----------|----------|
| Existe Active Directory? | |
| Quantas contas de utilizador ativas? | |
| Política de passwords? | |
| Antivírus? Qual? | |
| Atualizações automáticas? (WSUS?) | |
| Sistema de backup? Frequência? | |
| Onde são guardados os backups? | |
| Backups já testados? | |
| Logs de acesso? Retenção? | |

**Software e Licenças**

| Pergunta | Resposta |
|----------|----------|
| Servidor de licenças? (FlexLM) | |
| Microsoft: tipo de licença? | |
| Autodesk: como são geridas? | Académicas (confirmar) |
| Siemens (TIA Portal): licenças? | |
| MATLAB: licenças? | |
| Software contabilidade: licenças? | |
| Antivírus: licenças? | |

**Sala de Servidores**

| Pergunta | Resposta |
|----------|----------|
| Sala dedicada? | |
| Ar condicionado dedicado? | |
| Controlo de acesso? (chave/cartão/bio) | |
| Quem tem acesso? | |
| UPS? Capacidade e autonomia? | |
| Detetor de temperatura? | |
| Detetor de humidade? | |
| Extinção de incêndio na sala? | |

#### B. Secretaria (Andar 3)

| Pergunta | Resposta |
|----------|----------|
| Quantos funcionários? | |
| Sistema de gestão académica? Qual? | |
| Local ou cloud? | |
| Onde são guardados processos alunos? | |
| Documentos em papel? Onde? | |
| Arquivo físico? Fechadura? | |
| Existe cofre? | |
| Quem tem acesso aos dados? | |
| Atendimento presencial/online? | |
| Portal do aluno? Que dados mostra? | |

#### C. Biblioteca (Andar 6)

| Pergunta | Resposta |
|----------|----------|
| Quantos computadores consulta? | |
| Sistema de gestão biblioteca? | |
| Controlo de empréstimos digital? | |
| Quantos funcionários? | |
| WiFi dedicado? | |
| Sistema anti-furto? (RFID, EM) | |
| Acesso a B-on ou outras bases? | |

#### D. Coordenação de Cursos

| Pergunta | Resposta |
|----------|----------|
| Moodle ou outra plataforma LMS? | |
| Onde está alojado? | |
| Docentes usam contas institucionais? | |
| Repositório de trabalhos alunos? | |
| Como são submetidos trabalhos? | |
| Software anti-plágio? | |

#### E. Administração/Direção

| Pergunta | Resposta |
|----------|----------|
| Quantos alunos matriculados? | |
| Quantos docentes tempo inteiro? | |
| Quantos docentes tempo parcial? | |
| Quantos funcionários não-docentes? | |
| Existe DPO? | |
| Políticas de segurança escritas? | |
| Seguro contra ciber-riscos? | |
| Já houve incidentes? Quais? | |
| Plano de continuidade de negócio? | |

#### F. Segurança Física

| Pergunta | Resposta |
|----------|----------|
| Quantos seguranças/porteiros? | |
| Horário de funcionamento? | |
| Como é controlada a entrada? | |
| Visitantes registados? Como? | |
| Sistema de videovigilância? | |
| Quantas câmaras total? | |
| Quem monitoriza as câmaras? | |
| Retenção das gravações? | |
| Alarme de intrusão? | |
| Contrato com empresa segurança? | |

---

### 4. CHECKLIST DE OBSERVAÇÃO

#### Segurança Física

- [ ] Portas de entrada - quantas e tipo de fechadura
- [ ] Existe receção/portaria?
- [ ] Visitantes precisam de identificação?
- [ ] Existem catracas ou torniquetes?
- [ ] Câmaras visíveis - quantas e localização
- [ ] Extintores visíveis - quantos por andar
- [ ] Sinalização de saídas de emergência
- [ ] Plantas de evacuação afixadas?
- [ ] Portas corta-fogo?
- [ ] Janelas - tipo de fecho

#### Laboratórios de Informática

- [ ] PCs fixos às mesas? (cabo Kensington)
- [ ] Tomadas de rede visíveis/acessíveis?
- [ ] Cabos organizados?
- [ ] Ar condicionado?
- [ ] Portas com fechadura?
- [ ] Inventário visível na sala?
- [ ] SO instalado: Windows (confirmar versão)
- [ ] PCs com etiqueta de património?

#### Laboratórios Especializados (Andar 1)

- [ ] PLCs ligados à rede da escola?
- [ ] CNCs ligados à rede?
- [ ] Impressoras 3D: rede ou USB?
- [ ] USBs expostas nos equipamentos?
- [ ] Separação de rede (VLAN) para industriais?

#### Centro de Informática

- [ ] Sala separada para servidores?
- [ ] Porta com fechadura especial?
- [ ] Ar condicionado dedicado?
- [ ] UPS visível? Capacidade?
- [ ] Racks organizados?
- [ ] Cabos etiquetados?
- [ ] Documentação visível?
- [ ] Registo de entrada na sala?

#### Secretaria

- [ ] Documentos visíveis nas mesas?
- [ ] Ecrãs visíveis do exterior?
- [ ] Política de mesa limpa?
- [ ] Arquivo com fechadura?
- [ ] Destruidor de papel?
- [ ] PCs bloqueados quando ausentes?

---

### 5. REDES WiFi A IDENTIFICAR

| SSID | Segurança | Utilizadores | Segregada? |
|------|-----------|--------------|------------|
| | | | |
| | | | |
| | | | |
| eduroam | WPA2-Enterprise | Académicos | Sim (se existir) |

---

### 6. SISTEMAS/APLICAÇÕES A IDENTIFICAR

| Sistema | Função | Local/Cloud | Gestor | Dados sensíveis? |
|---------|--------|-------------|--------|------------------|
| Gestão Académica | Alunos, notas | | | Sim |
| Email institucional | Comunicação | | | Sim |
| Moodle / LMS | E-learning | | | Sim |
| Website | Institucional | | | Não |
| Gestão Biblioteca | Empréstimos | | | Sim |
| Contabilidade | Finanças | | | Sim |
| RH/Salários | Funcionários | | | Sim |
| File Server | Armazenamento | | | Sim |
| Active Directory | Autenticação | | | Sim |
| Antivírus (consola) | Segurança | | | Não |
| Backup | Cópias segurança | | | Sim |

---

## Próximos Passos

1. [ ] Imprimir folhas de levantamento (secções 1-6)
2. [ ] Fazer contagem de ativos durante as aulas / intervalos
3. [ ] Preparar perguntas para entrevista ao professor
4. [ ] Realizar entrevista (todas as questões dirigidas ao professor)
5. [ ] Compilar resultados no relatório de diagnóstico