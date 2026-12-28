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

Le total des montants actuellement consignés dans la BOM est de **389.72 USD**. Les montants ne sont pas recalculés à partir des captures ; les frais non confirmés ne sont pas supposés gratuits.

### Frais de livraison
- **Affiché sur une capture :** Go-Pi indique 5,95 € de frais de port pour le Raspberry Pi. La capture ne précise pas si ces frais sont inclus dans le montant de 221.52 USD de la BOM.
- **Indiqué comme inclus dans la BOM :** la ligne JLCPCB mentionne la livraison EuroPacket ; l’estimation de livraison n’est pas visible sur la capture. Le port relais Monraspberry est indiqué comme inclus pour l’alimentation et le refroidisseur.
- **À confirmer :** la capture AliExpress affiche la livraison gratuite à partir de 10,00 € d’achat, tandis que l’écran y est affiché à 8,39 €. Les captures Amazon ne confirment pas les frais applicables à toutes les lignes ; une capture indique une livraison gratuite pour une première commande. Ces conditions ne sont pas considérées comme une livraison gratuite générale.

### Captures de référence
Les captures de produits, prix et livraison sont conservées dans [`Images/`](./Images/). Ce sont des captures de pages produits ou de panier, pas des reçus ni des preuves de paiement.

- [Panier JLCPCB](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20215415.png)
- [Raspberry Pi 5 — Go-Pi](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20215711.png)
- [Alimentation Raspberry Pi — Monraspberry](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20215936.png)
- [Active Cooler — Monraspberry](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20220034.png)
- [Bande LED — Amazon](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20220112.png)
- [Écran tactile — AliExpress](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20220531.png)
- [Panier Amazon — encodeurs, switches et bande LED](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20221102.png)

Aucune capture de prix pour les plaques acryliques n’a été identifiée dans `Images/`.

Les captures affichent des montants en euros, tandis que la BOM est en USD ; elles ne documentent pas le taux de conversion ni, pour chaque ligne, l’inclusion du port dans le prix USD. Les montants de la BOM sont donc conservés sans prétendre que les captures valident leur conversion. À rapprocher avant soumission, notamment pour le Raspberry Pi, l’écran, les switches, l’encodeur, la bande LED et les deux articles Monraspberry.

L’index du dossier [`BOM_Evidence/`](./BOM_Evidence/) pointe vers ces captures existantes, sans les dupliquer.
