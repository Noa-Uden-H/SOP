```mermaid
---
config:
    layout: dagre
    theme: forest
---
flowchart LR
    start3((Start af fase 3)) --> løst{Er brættet løst?} --Ja--> slut3((Slut på program))
    løst -- Nej --> størrelse{Har brættet ulige sidelængde?} --Ja--> checkmove@{shape: notch-pent, label: "Gentag nV1 4 gange"}
    checkmove --> løst1{Er brættet løst?} --Ja--> slut3
    løst1 --Nej--> parity["`Udfør vN1 og løs rækken med algoritme`"] --> løst
    størrelse --Nej--> fase2[Gentag fase 2]

```