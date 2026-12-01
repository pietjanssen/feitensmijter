# Feitensmijter

Voor nu nog even niets.

## Lokaal draaien

Vereist alleen Docker en `just`; Node hoeft niet geïnstalleerd te zijn.

```sh
just start   # dev server op http://localhost:3000
just build   # productiebuild in ./build
just test    # tests eenmalig draaien
just --list  # overige recipes
```

## Deployen naar Firebase Hosting

De site draait op https://feitensmijter.web.app (Firebase-project `feitensmijter`).

```sh
just firebase-login   # eenmalig; login blijft bewaard in een Docker volume
just deploy           # bouwt en zet de site direct live
```

Eerdere releases staan in de Firebase console onder Hosting > Release history en zijn daar terug te zetten.
