# CALCARTE.BAS

**Anno:** 1988
**Linguaggio:** QuickBASIC
**Autore:** Marco da Venezia

---

## ?? Descrizione

Programma per il calcolo e la generazione di:

* **Combinazioni** (ordine non rilevante)
* **Permutazioni** (ordine rilevante)

applicate a un mazzo di carte (fino a 52 elementi).

Il programma consente sia il **calcolo teorico del numero di risultati**, sia la **generazione esplicita** (con limite configurato per evitare output eccessivo).

---

## ?? Funzionalità principali

* Calcolo di:

  * C(n, k) ? combinazioni
  * P(n, k) ? permutazioni
* Generazione:

  * combinazioni ? algoritmo **iterativo**
  * permutazioni ? algoritmo **ricorsivo**
* Mescolamento mazzo con algoritmo **Fisher–Yates**
* Modalità:

  * **Test** ? solo cronometro (nessuna stampa)
  * **Stampa** ? output su file `calcarte.ris`
* Limite automatico output (max 1000 risultati)
* Controllo sicurezza stack (QuickBASIC)

---

## ?? Note tecniche

* Il programma utilizza aritmetica in **DOUBLE precision**
* I risultati vengono **formattati come interi** per evitare artefatti (es. `2.999999999`)
* Per valori elevati, i risultati teorici possono essere **approssimati** (limiti floating point)

---

## ?? Prestazioni (storiche)

Esempio reale:

* Sistema: **80286 @ 20 MHz**
* Calcolo: **C(52, 13)**
* Tempo: ~ **0.9 secondi**

---

## ?? Output

In modalità stampa, i risultati vengono salvati in:

```
calcarte.ris
```

Ogni riga rappresenta una combinazione o permutazione.

---

## ?? Limitazioni

* Il numero di risultati cresce molto rapidamente (fattoriali)
* L’output completo è limitato a 1000 risultati per evitare tempi eccessivi
* Precisione limitata dall’aritmetica floating point

---

## ??? Contesto storico

Questo programma è stato scritto nel 1988 in ambiente QuickBASIC.

Rappresenta un esempio di:

* gestione efficiente della memoria
* uso combinato di algoritmi iterativi e ricorsivi
* attenzione ai limiti hardware dell’epoca

---

## ?? Licenza

Libero utilizzo per scopi didattici e personali.
