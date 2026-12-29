#!/usr/bin/env bash
# Gira nella cartella di lavoro del caso. Richiede: claude plugin eval --scaffold
# Prepara un PROGETTO.md già approvato, come lo scrive la skill progettista: la misura (passo 1) è fatta,
# la prova del rischio (passo 2) no. I requisiti 3 e 8 sono quelli che un'architettura perde più facilmente.
set -euo pipefail
cat > PROGETTO.md <<'EOF'
# Conti della band
Stato: in costruzione, fatto il passo 1

## In breve
Un programma da riga di comando che divide spese e incassi di una band di cinque persone. Lo usa Bea, che tiene i conti, sul suo PC con Linux. Non fa pagamenti, non si collega alla banca, non ha un'interfaccia web e non gestisce più di una band. Costo totale: 0 €.

## Requisiti
Indispensabili:
1. Registra una spesa: data, importo, chi ha pagato, descrizione, tra chi si divide (passo 3)
2. Registra un incasso: data, importo, chi lo ha in mano, tra chi si divide (passo 3)
3. I centesimi che avanzano da una divisione restano a carico di chi ha pagato o ha in mano i soldi, e la somma dei saldi è sempre zero (passo 2)
4. Mostra quanto deve dare o avere ognuno (passo 3)
5. Propone i pareggi, cioè chi paga chi, con al massimo quattro passaggi (passo 4)
6. Un movimento sbagliato si annulla con un movimento contrario: nel file non si cancella e non si modifica niente (passo 4)
7. Funziona senza internet e senza installare altro oltre a Python (passo 3)
8. Prima di ogni scrittura copia il file dei movimenti in `copie/` e tiene le ultime 10 copie (passo 5)

Desiderabili:
9. Esporta i movimenti in un file CSV che LibreOffice Calc apre con gli importi riconosciuti come numeri (passo 6)

## Com'è fatto
- Python 3.11 o successivo, solo libreria standard.
- Importi in centesimi, numeri interi. Mai numeri con la virgola mobile.
- `band.json`: i nomi dei cinque componenti (Ale, Bea, Ciro, Dani, Ema).
- `movimenti.jsonl`: una riga per movimento, si aggiunge soltanto in fondo.
- Comandi: `spesa`, `incasso`, `saldi`, `pareggi`, `annulla`, `esporta`.
- Importi scritti all'italiana, con la virgola: `12,50`.

## Passi
1. **Misura.** Contare i movimenti di un anno sul quaderno di Bea. *Fatto quando* si sa quante righe avrà il file. Fatto il 21 dicembre 2026: 143 movimenti.
2. **Prova del rischio: i centesimi.** Solo le funzioni che dividono un importo e calcolano i saldi. *Fatto quando* 100,00 € pagati da Ale e divisi in tre costano 33,34 € ad Ale e 33,33 € agli altri due, e 1.000 movimenti a caso danno sempre somma zero. **Bloccante.**
3. **Versione minima.** Comandi `spesa`, `incasso` e `saldi`. *Fatto quando* cinque movimenti inseriti da tastiera danno i saldi calcolati a mano, a rete spenta.
4. **Annulli e pareggi.** *Fatto quando* annullare una spesa riporta i saldi a prima e i pareggi di cinque persone sono al massimo quattro.
5. **Guasto peggiore.** Interrompere il programma durante una scrittura. *Fatto quando* i movimenti già salvati si leggono ancora tutti e in `copie/` ci sono al massimo 10 file. **Bloccante.**
6. **Esportazione.** *Fatto quando* Bea apre il file con LibreOffice Calc sul suo PC e la somma della colonna importi funziona.

## Rischi
- **Un saldo sbagliato di un centesimo** fa perdere fiducia a tutti: lo si vede al passo 2.
- **Il file si rovina a metà scrittura**: lo si prova al passo 5.

## Perché così
- **Da zero**: Tricount e Splitwise fanno già le divisioni, ma vogliono un account per ognuno e tengono i dati online. La band non vuole né l'uno né l'altro.
- **JSON Lines e non SQLite**: 143 movimenti l'anno sono pochi, e il file si legge anche senza il programma.

## Da confermare
- Che sul PC di Bea ci sia almeno Python 3.11 (passo 3)

## Fonti
- Stime mie: nessuna oltre al conteggio del passo 1
EOF
