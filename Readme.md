![SerialX Icon](banner.png)

# SerialX Shell

Shell Ufficiale di SerialX con interprete live SerialX_JIT integrato.

## Opzioni di Esecuzione

Puoi utilizzare SerialX Shell in due modi, a seconda delle tue necessità:

### 1. Eseguibile Precompilato (Consigliato per utilizzo standard)

Nelle **Release** della repository è sempre disponibile il file singolo eseguibile, già compilato con PyInstaller. Questa è la scelta più rapida perché non richiede l'installazione o la configurazione di un ambiente Python sul tuo computer.

### 2. Esecuzione da Codice Sorgente (Avanzato)

Se cloni il repository, puoi eseguire la Shell direttamente con Python (sia a livello globale che all'interno di un *Virtual Environment* `venv`).

Questa opzione è consigliata se vuoi:

* Avere un accesso nativo e diretto all'ambiente di esecuzione.
* Provare il progetto per poi contribuire allo sviluppo.
* Avere accesso alle ultimissime funzionalità prima dei rilasci ufficiali (nota: le versioni pre-release potrebbero contenere bug).

**Requisiti per l'esecuzione da sorgente:**
Assicurati di aver soddisfatto le dipendenze di sistema installandole tramite `pip`:

```bash
pip install pyserial
pip install pySerialX @ https://github.com/SerialXProject/pySerialX/releases/latest/download/pyserialx-py3-none-any.whl
```

---

## Requisiti Generali (Hardware/Firmware)

* **Integrazione Firmware**: Il codice caricato su Arduino deve integrare l'intero sistema SerialX. Per l'implementazione corretta lato scheda, fai riferimento alla repository ufficiale della libreria.
* **Arduino IDE**: Necessario per compilare e caricare il firmware sulla scheda.
* **Estensione SerialX**: Installabile per Arduino IDE seguendo le [istruzioni ufficiali](https://www.google.com/search?q=http://pasqualo.local:3000/SerialXProject/arduino-library).
* **Connessione Seriale**: Un cavo USB per collegare la scheda Arduino al computer.

---

## Utilizzo e Comandi

I comandi utilizzabili all'interno della shell appartengono al **linguaggio SerialX**. Il loro funzionamento dipende dalla modalità in cui hai avviato la console:

* **Con JIT Live Attivo (Default)**: Puoi digitare i comandi sfruttando tutte le comodità della sintassi dell'interprete JIT integrato.
* **Con JIT Disabilitato**: La shell si comporterà come un normale Monitor Seriale. Interagendo direttamente con l'interprete `SerialX_JIT` caricato su Arduino, dovrai scrivere i comandi rigorosamente nella loro sintassi nativa.

---

## Avvio Avanzato tramite Terminale

Se esegui la shell da terminale puoi usare i parametri da riga di comando per evitare la configurazione interattiva.

I parametri supportati sono:

* `-port` : Specifica la porta seriale esatta (es. `COM3` su Windows o `/dev/ttyUSB0` su Linux).
* `-baud` : Imposta il baud rate (il valore di default è `9600`).
* `-jit`  : Attiva o disattiva il compilatore JIT (default `True`). Passando un valore negativo (`False`, `no`, o `0`), passerai alla modalità Monitor Seriale classico.
* `-f`    : Specifica il percorso di un file di testo contenente comandi da eseguire. Se il file viene caricato correttamente, l'interprete JIT si abiliterà in automatico.