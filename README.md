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


## Proof of Costs

Le projet est financé dans le cadre de **Hack Club Forge**. La nomenclature complète et les prix en USD sont indiqués dans [`BOM.csv`](./BOM.csv).

Le total des montants actuellement consignés dans la BOM est de **389.72 USD**. Ce total reprend les prix listés et ne comprend pas les frais de livraison qui restent à confirmer ; ces frais ne sont pas considérés comme gratuits.

### Frais de livraison
- **Inclus et connus :** le prix du PCB assemblé JLCPCB comprend la livraison EuroPacket. Le port relais Monraspberry est indiqué comme inclus pour l’alimentation et le refroidisseur.
- **À confirmer :** les frais de livraison des autres articles ne sont pas précisés dans les informations actuellement disponibles.

Les captures originales des produits, prix et informations de livraison seront déposées dans [`BOM_Evidence/`](./BOM_Evidence/) lorsqu’elles seront disponibles. Aucune preuve d’achat ou capture n’est incluse pour le moment.
