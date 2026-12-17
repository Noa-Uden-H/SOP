```mermaid
---
config:
    layout: dagre,
    theme: forest
---
flowchart LR
    start1((Start af fase 1, første rækker)) -->
    for@{shape: notch-pent, label: "Så længe index, 
    i < n^2-n"} --> 
    solved{"`Er felt *i* løst?`"} -- Ja --> for
    solved -- Nej --> check_y{"`Er *y* < *r*`"} -- Nej --> komm[Indsæt felt med kommutator]
    check_y -- Ja --> konj[Konjugering: Udfør opsætningstræk] --> komm -->
    check_setup{Udført opsætningstræk?} -- Ja --> undo[Omgør opsætningstræk]
    check_setup & undo --> for
    undo -- Loop slut --> slut1((Fase 1 slut, til fase 2))

    start2((Start fase 2, sidste række)) --> check_first{"`Er rækkens første felt på bufferpladsen?`"}
    -- Nej --> rykførste["`Ryk første felt til første plads i rækken`"] --> loop@{shape: notch-pent, label: "For index fra første til næstsidste felt i rækken"} --> løstf2{Er feltet løst?} -- Nej --> indsæt[Indsæt]
    check_first -- Ja --> loop
    løstf2 -- Ja --> loop
    indsæt --> tile{Er feltet på bufferen?} -- Ja --> Indsæt[Indsæt felt med kommutator]
    tile -- Nej --> bottomrow{Er feltet under bufferen?} -- Ja --> under[Brug kommutator til at rykke felt til buffer]
    bottomrow -- Nej --> nej[Brug kommutator til at rykke felt til buffer]
    under & nej --> Indsæt --> inc["`Tæl *l* +1`"] --> loopslut{Er loop slut?} -- Nej --> loop
    loopslut --> slut2((Fase 2 slut, til fase 3))

    start3((Start af fase 3)) --> løst{Er brættet løst?} --Ja--> slut3((Slut på program))
    løst -- Nej --> størrelse{Har brættet ulige sidelængde?} --Ja--> checkmove@{shape: notch-pent, label: "Gentag nV1 4 gange"}
    checkmove --> løst1{Er brættet løst?} --Ja--> slut3
    løst1 --Nej--> parity["`Udfør vN1 og løs rækken med algoritme`"] --> løst
    størrelse --Nej--> fase2[Gentag fase 2]
```