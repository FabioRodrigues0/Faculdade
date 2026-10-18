#set page(margin: 1.45cm, numbering: "1")
#set text(size: 9.2pt, lang: "pt")
#set heading(numbering: none)

#align(center)[
  #text(size: 15pt, weight: "bold")[Física — Guia de Estudo Final]

  #v(0.25em)
  #text(size: 9pt)[Baseado nos PDFs de `02_materiais/fis`, aulas e progresso dos testes]
]

#v(0.6em)

== Prioridade Real

O teu problema principal não é saber tudo: é executar os exercícios que já apareceram várias vezes.

Ordem de estudo:

1. Projéteis e queda livre.
2. Elevador.
3. Derivar vs integrar com condições iniciais.
4. Forças: decomposição, Newton, roldanas e plano inclinado.
5. Atrito e movimento circular.
6. Trabalho, energia e molas.

Se no teste ficares bloqueado, escreve pelo menos os dados, eixos, forças e equações base. Isso dá parcial.

== PDFs Verificados

#table(
  columns: (1.4fr, 3.4fr),
  inset: 4pt,
  [PDF], [Conteúdo usado no guia],
  [`ficha1fisica.pdf`], [cinemática 1D, queda livre, integração, gráficos],
  [`ficha2.pdf` + `resolução_ficha2.pdf`], [vetores, projéteis, helicóptero, lançamento oblíquo, movimento circular],
  [`ficha3.pdf` + `Resolução_ficha3.pdf`], [forças, decomposição, Newton, força variável],
  [`folha_4.pdf` + `Resolução_ficha_4.pdf`], [planos inclinados, tensões, roldanas, elevador],
  [`folha5.pdf` + `resolucao_folha5.pdf`], [atrito estático/cinético e circular],
  [`Folha_6.pdf`], [trabalho e energia cinética],
  [`folha_7.pdf`], [energia mecânica, molas, pêndulo],
  [`sebenta_2_3.pdf`], [movimento 2D/3D e projéteis],
  [`sebentas_4_5_6.pdf`], [Leis de Newton, força, atrito, tensão],
  [`sebentas_9_10.pdf`], [energia potencial, conservação de energia, molas],
  [`sebenta_1.pdf`, `Trabalho_e_molas.pdf`, `Resolução_folha1.pdf`], [PDFs de imagem/scan sem texto extraível; ficam como revisão visual],
  [`nota_elevador.md`, `nota_rampa.md`], [roteiros rápidos para elevador e plano inclinado],
)

== 1. Cinemática 1D

Relação fundamental:

$ x(t) -> v(t) -> a(t) $

$ v(t)=frac(d x, d t) $

$ a(t)=frac(d v, d t) $

Para voltar no sentido contrário:

$ a(t) -> v(t) -> x(t) $

$ v(t)=integral a(t) dif t + C $

$ x(t)=integral v(t) dif t + C $

Cada integração cria uma constante. Usa as condições iniciais.

Exemplo mental:

$ a(t)=2 $

$ v(t)=2t+C $

Se $v(0)=5$, então $C=5$ e:

$ v(t)=2t+5 $

Erro a evitar: $integral 2 dif t = 2t$, não é $t^2$.

Fórmulas com aceleração constante:

$ v=v_0+a t $

$ x=x_0+v_0 t+frac(1,2)a t^2 $

$ v^2=v_0^2+2a Delta x $

Queda livre, se eixo positivo for para cima:

$ a=-g=-9.8 " m/s"^2 $

Se um objeto é largado ou lançado e fica no ar, continua a ter aceleração vertical $-g$.

== 2. Projéteis

Separar sempre em horizontal e vertical.

Se o enunciado pede *componentes horizontal e vertical da velocidade inicial*, é só decompor:

$ v_(0x)=v_0 cos theta $

$ v_(0y)=v_0 sin theta $

Regra mental:

- horizontal usa $cos theta$;
- vertical usa $sin theta$;
- se o lançamento é acima da horizontal, $v_(0y)$ começa positivo;
- se o objeto é largado horizontalmente, então $v_(0y)=0$.

Horizontal:

$ a_x=0 $

$ v_x=v_(0x) $

$ x=x_0+v_(0x)t $

Vertical:

$ a_y=-g $

$ v_y=v_(0y)-g t $

$ y=y_0+v_(0y)t-frac(1,2)g t^2 $

Tempo até chegar ao chão:

1. Usar a equação vertical.
2. Pôr $y=0$ porque o chão é a altura final.
3. Resolver a equação em $t$.
4. Ficar com a raiz positiva.

Exemplo de forma:

$ 0=y_0+v_(0y)t-4.9t^2 $

Depois esse tempo entra na distância horizontal:

$ x=x_0+v_(0x)t $

Altura máxima:

1. No ponto mais alto, a velocidade vertical é zero.
2. Pôr $v_y=0$.
3. Resolver $0=v_(0y)-g t$ para obter o tempo até ao topo.
4. Substituir esse tempo em $y=y_0+v_(0y)t-4.9t^2$.

Atenção: na altura máxima, a aceleração não é zero. Continua a ser:

$ a_y=-g $

Caso helicóptero/bomba:

- helicóptero voa horizontalmente: $v_(0y)=0$
- bomba começa com a mesma velocidade horizontal do helicóptero
- verticalmente cai com $a_y=-g$

Roteiro:

1. Escolher eixo $y$ positivo para cima.
2. Se há ângulo, calcular primeiro $v_(0x)$ e $v_(0y)$.
3. Escrever $y=y_0+v_(0y)t-4.9t^2$.
4. Para impacto no solo, pôr $y=0$.
5. Resolver $t$.
6. Usar $x=x_0+v_x t$.
7. Velocidade final: $v_y=v_(0y)-g t$, $v=sqrt(v_x^2+v_y^2)$.

No ponto mais alto:

$ v_y=0 $

$ a_y=-g $

$ a_x=0 $

Erro teu recorrente: escrever $a_x=9.8$. Em projéteis, $a_x=0$.

== 3. Vetores em 2D/3D

Se:

$ vec(r)(t)=x(t) vec(i)+y(t) vec(j)+z(t) vec(k) $

então:

$ vec(v)(t)=frac(d vec(r), d t) $

$ vec(a)(t)=frac(d vec(v), d t) $

Velocidade média:

$ vec(v)_m=frac(vec(r)(t_2)-vec(r)(t_1), t_2-t_1) $

Velocidade escalar:

$ v=norm(vec(v))=sqrt(v_x^2+v_y^2+v_z^2) $

Módulo de vetor força/resultante:

$ R=sqrt(R_x^2+R_y^2) $

Direção:

$ tan theta=frac(R_y,R_x) $

Cuidado com sinais: se o ângulo é negativo, o seno fica negativo e o cosseno mantém sinal positivo no 4.º quadrante.

== 4. Leis de Newton

Regra principal:

$ sum vec(F)=m vec(a) $

Se movimento é constante:

$ a=0 quad => quad sum vec(F)=0 $

Peso:

$ P=m g $

Se te dão peso em N e precisas de massa:

$ m=frac(P,g) $

Força normal em superfície horizontal simples:

$ N=m g $

Atrito:

$ F_(at,e,max)=mu_e N $

$ F_(at,c)=mu_c N $

Estático ajusta-se até ao máximo. Cinético usa o valor fixo $mu_c N$ depois de mover.

== 5. Elevador

Este é para decorar.

No rapaz:

$ N-P=m a $

onde:

- $N$ é a leitura da balança.
- $P=m g$ é o peso real.

Comparar:

- $N<P$: aceleração para baixo.
- $N>P$: aceleração para cima.
- $N=P$: aceleração nula.
- $N=0$: queda livre.

Aceleração:

$ a=frac(N-P,m) $

Para a tensão no cabo do elevador completo:

$ T-M g=M a $

$ T=M(g+a) $

Se $a$ for negativo, entra como $g-a_("mod")$.

Caso queda livre:

$ N=0, quad a=-g, quad T=0 $

Frase para teste: se a balança indica zero, o rapaz deve preocupar-se, pois está em queda livre.

== 6. Plano Inclinado

Escolher eixos:

- eixo $x$: ao longo do plano.
- eixo $y$: perpendicular ao plano.

Peso:

$ P_("paralelo")=P sin alpha $

$ P_("perp")=P cos alpha $

Normal sem outras forças perpendiculares:

$ N=P cos alpha $

Sem atrito e em equilíbrio:

$ T=P sin alpha $

Com dois blocos iguais de peso $p$ no plano, sem atrito:

$ T_1=p sin alpha $

$ T_2=2p sin alpha $

Verificação útil:

- $alpha=0 degree$: $sin alpha=0$, tensões nulas.
- $alpha=90 degree$: $sin alpha=1$, normal nula.

== 7. Roldanas e Cabos

Máquina de Atwood:

$ a=frac(m_2-m_1, m_1+m_2) g $

O lado mais pesado desce.

Tensão usando o bloco que sobe:

$ T-m_1 g=m_1 a $

$ T=m_1(g+a) $

Tensão usando o bloco que desce:

$ m_2 g-T=m_2 a $

$ T=m_2(g-a) $

Usa os dois dados do enunciado com cuidado. No progresso aparece erro de ler $28 " kg"$ como outro valor.

== 8. Atrito

Superfície horizontal:

$ N=m g $

Atrito estático máximo:

$ F_(at,e,max)=mu_e N $

Atrito cinético:

$ F_(at,c)=mu_c N $

Casos:

- Sem força aplicada e sem tendência de movimento: atrito $0$.
- Força aplicada menor que $F_(at,e,max)$: objeto parado e atrito igual à força aplicada.
- Força aplicada maior que $F_(at,e,max)$: objeto move-se; usar atrito cinético.
- Velocidade constante: $a=0$, logo força aplicada equilibra atrito.

Com força inclinada:

1. Decompor $F_x=F cos theta$.
2. Decompor $F_y=F sin theta$.
3. Ajustar a normal.

Se a força empurra para baixo:

$ N=m g+F_y $

Se puxa para cima:

$ N=m g-F_y $

== 9. Movimento Circular

Velocidade angular/período:

$ v=frac(2 pi R,T) $

Aceleração centrípeta:

$ a_c=frac(v^2,R) $

Direção: sempre para o centro.

Se houver aceleração tangencial:

$ a=sqrt(a_c^2+a_t^2) $

Curva/roda gigante:

- no ponto mais baixo, aceleração centrípeta aponta para cima;
- no ponto mais alto, aceleração centrípeta aponta para baixo.

== 10. Trabalho e Energia

Trabalho:

$ W=F d cos theta $

Produto escalar:

$ W=vec(F) dot Delta vec(r) $

Energia cinética:

$ E_c=frac(1,2)m v^2 $

Teorema trabalho-energia:

$ W_("total")=Delta E_c $

Peso:

$ W_p=m g h $

Se o corpo desce, gravidade faz trabalho positivo. Se sobe, negativo.

Atrito:

$ W_(at)=-F_(at)d $

Normal:

Se deslocamento é paralelo à superfície, normal faz trabalho zero.

== 11. Energia Potencial e Molas

Energia potencial gravítica:

$ E_p=m g h $

Energia mecânica:

$ E=E_c+E_p $

Se só há forças conservativas:

$ E_i=E_f $

Se há atrito ou força externa:

$ Delta E=W_("outras") $

Mola:

$ F=k x $

$ E_(p,e)=frac(1,2)k x^2 $

Energia com mola:

$ E=frac(1,2)m v^2+m g h+frac(1,2)k x^2 $

Compressão máxima: normalmente $v=0$ no ponto de máxima compressão.

== 12. Checklist de Resolução

Antes de calcular:

1. Copiar dados com unidades.
2. Converter para SI.
3. Escolher eixo positivo.
4. Fazer desenho mental: forças ou movimento.
5. Escrever equações base.
6. Só depois substituir números.

Se for cinemática:

- tenho $x(t)$? derivar para $v$ e $a$.
- tenho $a(t)$? integrar para $v$ e $x$.
- tenho projétil? separar $x$ e $y$.

Se for dinâmica:

- desenhar forças.
- decompor forças.
- aplicar $sum F=m a$ em cada eixo.

Se for energia:

- identificar alturas, velocidades e atrito.
- usar $E_i+W_("outras")=E_f$.

== 13. Se Só Tiveres 30 Minutos

Lê isto:

1. Projéteis:

$ v_(0x)=v_0 cos theta $

$ v_(0y)=v_0 sin theta $

$ x=x_0+v_(0x)t $

$ y=y_0+v_(0y)t-4.9t^2 $

$ v_y=v_(0y)-9.8t $

Chão: pôr $y=0$.

Altura máxima: pôr $v_y=0$, não $a_y=0$.

2. Elevador:

$ N-P=m a $

$ T-M g=M a $

3. Derivar/integrar:

$ r -> v -> a $ por derivadas.

$ a -> v -> r $ por integrais e condições iniciais.

4. Newton:

$ sum F=m a $

5. Atrito:

$ F_(at,e,max)=mu_e N $

$ F_(at,c)=mu_c N $

6. Energia:

$ W_("total")=Delta E_c $

$ E_i+W_("outras")=E_f $

7. Mola:

$ E_(p,e)=frac(1,2)k x^2 $

== 14. Erros Teus a Não Repetir

- Não pôr $a=0$ em queda livre.
- Não esquecer altura inicial em queda/projétil.
- Não abandonar a equação antes de resolver $t$.
- Não integrar quando é para derivar.
- Não esquecer constantes de integração.
- Não trocar valores do enunciado.
- Não dar só componentes se pedem módulo e direção.
- Não confundir decompor força com dividir força por massa.
- Não deixar elevador em branco: começa sempre por $N-P=m a$.
