# Technology Radar - Будущее 2.0

## Запуск

```bash
npm install
npm run serve
```

Открыть в браузере:

```text
http://localhost:3000/techradar
```

## Static build

```bash
npm run build
```

Готовая статическая сборка будет создана в папке `build`.

## Важно

В AOE Technology Radar v4 больше не используются команды:

```bash
aoe_technology_radar-generateJson
aoe_technology_radar-buildRadar
```

Вместо них используется CLI `techradar`:

```bash
techradar build --strict
techradar serve
```
