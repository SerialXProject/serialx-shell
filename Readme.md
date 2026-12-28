<div align="center">
  <img src="banner.png" alt="SerialX Icon" width="100%">

  # SerialX Shell

  ![Python](https://img.shields.io/badge/Python-3-3776AB?logo=python&logoColor=white)
  ![Arduino](https://img.shields.io/badge/Arduino-Serial-00979D?logo=arduino&logoColor=white)
  ![JIT](https://img.shields.io/badge/SerialX__JIT-Live-blue)

  Shell ufficiale per collegarsi in modo semplice a un dispositivo con **SerialX Host**, con traduzione JIT live ed esecuzione rapida di script `.serialx` e `.serialx_jit`.
</div>

---

**Documentazione completa:** [SerialX Docs](https://serialxproject.github.io/serialx-docs)

> **Prerequisito:** sul dispositivo di destinazione deve essere attivo un software basato su [SerialX Host](https://github.com/SerialXPorject/serialx-host).

## Opzioni di Esecuzione

Puoi utilizzare **SerialX Shell** in due modi, a seconda delle tue necessità:

### 1. Eseguibile Precompilato (Consigliato)

Nelle **Release** del repository è disponibile il file singolo eseguibile, compilato con PyInstaller. È la scelta più rapida perché non richiede l'installazione o la configurazione di un ambiente Python sul computer.

### 2. Esecuzione da Codice Sorgente (Avanzato)

Se cloni il repository, puoi eseguire la shell direttamente con Python (a livello globale oppure in un *virtual environment* `venv`).

È consigliata se vuoi:

- Accesso diretto all'ambiente di esecuzione
- Provare il progetto e contribuire allo sviluppo
- Accedere alle funzionalità più recenti prima dei rilasci ufficiali (le pre-release possono contenere bug)

**Requisiti per l'esecuzione da sorgente:**

```bash
pip install "pySerialX[serial]"
```

## Utilizzo e Comandi

Oltre alla connessione diretta a **SerialX Host**, la shell aggiunge funzioni extra per lavorare più velocemente:

- **Traduzione JIT in shell (default):** puoi scrivere i comandi sfruttando la traduzione JIT integrata nella console.
- **JIT disabilitato:** la shell funziona come un normale monitor seriale e i comandi devono seguire la sintassi nativa di `SerialX_JIT` presente sul dispositivo.
- **Script da file (`.serialx` e `.serialx_jit`):** puoi lanciare in modo semplice file di script con comandi da eseguire.

## Avvio Avanzato tramite Terminale

Puoi passare i parametri da riga di comando per saltare la configurazione interattiva:

- `-port` — Porta seriale (es. `COM3` su Windows, `/dev/ttyUSB0` su Linux) oppure `Net/Tcp` per la comunicazione di rete.
- `-baud` — Baud rate (default: `9600`). Con `Net/Tcp` indica indirizzo IP e porta di destinazione (es. `xxx.xxx.x.xx:0000`).
- `-jit` — Attiva o disattiva il compilatore JIT (default: `True`). Valori negativi (`False`, `no`, `0`) attivano la modalità monitor seriale classico.
- `-f` — Percorso di un file di script con comandi da eseguire: con `.serialx_jit` la traduzione in `SerialX_JIT` viene impostata su `False` in automatico; con `.serialx` viene attivata.