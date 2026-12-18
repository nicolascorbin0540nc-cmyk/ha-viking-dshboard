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
lovelace:
  dashboards:
    lovelace-viking:
      mode: yaml
      title: ᛗ Domus Viking
      icon: mdi:shield-crown-outline
      filename: ui-lovelace.yaml
      show_in_sidebar: true
```

Le dashboard viking apparaît alors dans la barre latérale sous le nom **ᛗ Domus Viking**, sans toucher à ta vue d'ensemble existante. (Le thème se charge déjà via `frontend: themes: !include_dirmerge_named themes`.)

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

## Synchronisation automatique vers Home Assistant

Au lieu de copier les fichiers à la main, lance le script de sync dans le terminal de HA
(addon **Advanced SSH & Web Terminal** ou terminal de **Studio Code Server** — `git` requis) :

```bash
git clone --depth 1 https://github.com/nicolascorbin0540nc-cmyk/ha-viking-dshboard.git /config/.domus-viking
sh /config/.domus-viking/sync/install.sh
```

Le script clone le dépôt dans `/config/.domus-viking`, copie thème, dashboard et automatisation
aux bons endroits, et t'indique la configuration restante. Pour mettre à jour plus tard :

```bash
sh /config/.domus-viking/sync/install.sh
```

Ta vidéo `gardien.mp4` reste dans `/config/www/viking/` (non versionnée) et n'est jamais écrasée.

## Optionnel — Gardien viking animé (MP4)

Le dashboard contient une carte centrale « ᛗ Gardien » qui joue une vidéo dès qu'une interaction survient.

1. Copie ta vidéo dans `/config/www/viking/gardien.mp4`
2. Crée le helper **Bouton** `input_boolean.gardien` (Paramètres → Entrées)
3. La carte est déjà dans `lovelace/ui-lovelace.yaml` (vue Salle du Trône) ; le détail est dans `custom-cards/gardien.yaml`
4. Ajoute `automations/gardien.yaml` (coupe la vidéo après 8 s) via `automation: !include_dirmerge_named automations`
5. Déclencheurs d'exemple (lumière allumée, arrivée d'une personne, porte ouverte) sont en commentaire dans `automations/gardien.yaml` — décommente ceux que tu veux, ou ajoute `input_boolean.turn_on` sur `input_boolean.gardien` dans le `hold_action` de tes boutons

Variante plein écran avec [browser_mod](https://github.com/thomasloven/hass-browser_mod) (HACS) : voir le commentaire en tête de `custom-cards/gardien.yaml`.

## Optionnel — polices & fond

- Dépose les polices `Rajdhani`/`Norse Bold` dans `/config/www/fonts/` et ajoute les `@font-face` correspondants via card-mod.
- Pour une image de fond (longhouse), remplace dans le thème :
  `lovelace-background: center / cover no-repeat url('/local/viking/fond.jpg') fixed`
