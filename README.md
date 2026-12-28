# Polaris Prism Mini-Tower

Une mini-tour PC sur mesure (**160 × 220 × 280 mm**) combinant un **Raspberry Pi 5 (8 Go)** pour la programmation et le graphisme, et une **carte d'extension sur mesure sous ESP32-S3** pilotant un écran tactile de façade, des raccourcis physiques mécaniques et 3 rails néons RGB diffus.

## Architecture du Projet
- **Unité Centrale :** Raspberry Pi 5 (8 Go RAM) + Active Cooler officiel + Alimentation USB-C 27W.
- **Carte Contrôleur Custom (`/PCB`) :** Circuit imprimé 2 couches (**91,5 × 110 mm**) conçu sous KiCad 10 autour d'un **ESP32-S3-WROOM-1**, USB-C natif (émulation clavier/molette USB HID), régulateur 3,3V AMS1117, connecteur écran SPI et sortie LED adressable 5V.
- **Châssis 3D Paramétrique (`/CAD`) :** Boîtier modulaire conçu sous OpenSCAD (`Polaris_MiniTower.scad`) avec baie vitrée panoramique d'angle en acrylique 3 mm et diffuseurs néons imprimés en 3D.
- **Firmware (`/Firmware`) :** Programme C++/Arduino (`Polaris_MiniTower.ino`) gérant les animations FastLED, l'interface graphique SPI (ILI9341) et les raccourcis clavier.

## Simulation Interactive
- [Tester l'écran SPI, les LEDs et les contrôles en direct sur Wokwi](https://wokwi.com/projects/484597558460626945)
## Aperçu & Rendus 3D
![Simulation Wokwi 1](./Images/Capture%20d'écran%202026-12-28%20085711.png)
![Simulation Wokwi 2](./Images/Capture%20d'écran%202026-12-28%20085916.png)


## Budget & Nomenclature
- Voir le détail complet des composants et des fournisseurs dans [`BOM.csv`](./BOM.csv) (Total : **377.57 USD**).
