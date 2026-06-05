#set enum(numbering: "1.a)", full: true)
= Ficha 6
+
  +
  +
  +
  +
+
    + $ & w_"cabo" = 850 dot 5000 dot cos 0 \
        & w_"cabo" = 4250000 dot 1 \
        & w_"cabo" = 4250000
    $
  + $ & w_"cabo" = 850 dot 5000 dot cos 35 \
      &   w_"cabo" = 4250000 dot 0.819152044 \
      & w_"cabo" = 3481396.187
    $
  +
  +
+
  + $ & d = 4.5m; m= 30"kg"
      & w_"pessoa" = F dot 4.5 dot cos(0)
    $
  + $ & "atrito" = 0.25
      & w_"atrito" = 0.25 dot 4.5 dot cos(180)
      & w_"atrito" = - 1.125
    $
  + $N = 0; g=0$
  + $ & w_"total" = w_"pessoa" + w_"atrito" + w_"normal" w_"peso" \
      & w_"total" = w_"pessoa" + (-1.125) + 0 + 0
    $

//Local Variables:
// typst-preview--master-file: "/var/home/fabio/Documents/into_sparta_life/02_faculdade/99_testes/fis/8/main.typ"
// End:
