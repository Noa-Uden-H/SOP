```mermaid
---
config:
    layout: dagre,
    theme: forest
---
flowchart LR
    start((Start af fase 1, første rækker)) -->
    for@{shape: notch-pent, label: "Så længe index, 
    i < n^2-n"} --> 
    solved{"`Er felt *i* løst?`"} -- Ja --> for
    solved -- Nej --> check_y{"`Er *y* < *r*`"} -- Nej --> komm[Indsæt felt med kommutator]
    check_y -- Ja --> konj[Konjugering: Udfør opsætningstræk] --> komm -->
    check_setup{Udført opsætningstræk?} -- Ja --> undo[Omgør opsætningstræk]
    check_setup & undo --> for
    undo -- Loop slut --> slut((Fase 1 slut))
```