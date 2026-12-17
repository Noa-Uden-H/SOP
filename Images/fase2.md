```mermaid
---
config:
    layout: dagre,
    theme: forest
---
flowchart LR
    start((Start fase 2, sidste række)) --> check_first{"`Er rækkens første felt på bufferpladsen?`"}
    -- Nej --> rykførste["`Ryk første felt til første plads i rækken`"] --> loop@{shape: notch-pent, label: "For index fra første til næstsidste felt i rækken"} --> løst{Er feltet løst?} -- Nej --> indsæt[Indsæt]
    check_first -- Ja --> loop
    løst -- Ja --> loop
    indsæt --> tile{Er feltet på bufferen?} -- Ja --> Indsæt[Indsæt felt med kommutator]
    tile -- Nej --> bottomrow{Er feltet under bufferen?} -- Ja --> under[Brug kommutator til at rykke felt til buffer]
    bottomrow -- Nej --> nej[Brug kommutator til at rykke felt til buffer]
    under & nej --> Indsæt --> inc["`Tæl *l* +1`"] --> loopslut{Er loop slut?} -- Nej --> loop
    loopslut --> slut((Slut fase 2))

    
```