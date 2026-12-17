# ᛗ Domus Viking — Thème & Dashboard Home Assistant

Un dashboard Home Assistant façon **Jarvis**, mais viking : runes, longhouse, feu de forge et glace des fjords.

## Aperçu

- Palette : acier `#2b2e33`, bois `#3e2f1c`, glace `#7fd4e8`, braise `#e8862a`, rune dorée `#c9a227`
- Typographie : `Rajdhani` / `Orbitron` (HUD) — runes en titre de cartes
- Animations : flamme qui vacille (`viking-flicker`), halo pulsé sur alarme (`viking-pulse`)

## Vues

| Vue | Contenu |
|---|---|
| ᛗ Salle du Trône | Horloge + salutation, météo, températures, bouclier (alarme), veille, éclairage, portes |
| ᚠ Éclairage | Toutes les lumières avec contrôles luminosité/température de couleur |
| ᚦ Chaud & Froid | Thermostat + courbes 48 h |
| ᚱ Guette | Caméras et capteurs d'ouverture |
| ᛒ Hydromel | Énergie (jauges type tonneau) |
| ᛗ Ragnarsök | Batteries faibles et entités indisponibles (auto-entities) |

## Installation

### 1. Copier les fichiers

```bash
cp themes/viking.yaml  /config/themes/viking.yaml
cp lovelace/ui-lovelace.yaml /config/ui-lovelace.yaml
```

### 2. Cartes custom (via HACS)

| Carte | Dépôt HACS |
|---|---|
| card-mod | `custom-cards/card-mod` |
| button-card | `custom-cards/button-card` |
| Mushroom | `custom-cards/mushroom` |
| mini-graph-card | `kalkih/mini-graph-card` |
| auto-entities | `thomasloven/lovelace-auto-entities` |

### 3. configuration.yaml

```yaml
homeassistant:
  themes: !include_dirmerge_named themes

lovelace:
  mode: yaml
  filename: ui-lovelace.yaml
```

Redémarre HA, puis active **Profil → Thème → viking**.

## Entités à adapter

Les noms d'entités dans `lovelace/ui-lovelace.yaml` sont des placeholders :

| Placeholder | Exemple |
|---|---|
| `weather.maison` | ta météo |
| `sensor.temperature_interieure` / `_exterieure` / `humidite_interieure` | tes capteurs |
| `light.salon`, `light.cuisine`, `light.chambre`, `light.couloir`, `light.exterieur` | tes lumières |
| `climate.thermostat_salon` | ton thermostat |
| `alarm_control_panel.maison` | ton alarme |
| `binary_sensor.porte_entree`, `porte_garage`, `fenetre_salon` | capteurs d'ouverture |
| `camera.entree` | ta caméra |
| `sensor.puissance_instantanee`, `sensor.energie_journaliere` | énergie |
| `person.nicolas` | tes personnes |
| `script.veille`, `script.cor_de_guerre` | scènes/scripts |

## Optionnel — polices & fond

- Dépose les polices `Rajdhani`/`Norse Bold` dans `/config/www/fonts/` et ajoute les `@font-face` correspondants via card-mod.
- Pour une image de fond (longhouse), remplace dans le thème :
  `lovelace-background: center / cover no-repeat url('/local/viking/fond.jpg') fixed`
