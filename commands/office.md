---
description: Avvia Agent Office, lo sviluppo di software a fasi con checkpoint sull'architettura e review a occhi freschi
argument-hint: "[cosa vuoi costruire]"
disable-model-invocation: true
---

Usa la skill `agent-office` per questa richiesta.
Se la richiesta è vuota: se nella cartella esiste `.agent-office/`, riprendi il lavoro in corso; se c'è un `PROGETTO.md`, la richiesta è quella; altrimenti chiedi all'utente cosa vuole costruire.

Richiesta: $ARGUMENTS
