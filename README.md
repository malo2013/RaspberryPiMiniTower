# Polaris Prism Mini-Tower

Polaris Prism Mini-Tower est une mini-tour personnalisée de **160 × 220 × 280 mm**. Elle associe un **Raspberry Pi 5 avec 8 Go de RAM** à une carte contrôleur **ESP32-S3** conçue sur mesure. L’ensemble réunit un écran tactile en façade, des commandes mécaniques et trois rails lumineux RGB diffus.

Le projet est financé dans le cadre de **Hack Club Forge**.

## Architecture

- **Ordinateur principal :** Raspberry Pi 5 (8 Go), refroidisseur actif officiel et alimentation USB-C 27 W.
- **Carte contrôleur (`PCB/`) :** circuit imprimé 2 couches de **91,5 × 110 mm**, conçu sous KiCad autour d’un module **ESP32-S3-WROOM-1**, avec USB-C natif pour les commandes HID, régulateur AMS1117 3,3 V, interface écran SPI et sortie LED adressable 5 V.
- **Châssis (`CAD/`) :** boîtier modulaire paramétrique OpenSCAD avec vitrage panoramique en acrylique de 3 mm et diffuseurs de néons imprimés en 3D.
- **Firmware (`Firmware/`) :** programme C++/Arduino utilisant FastLED et ILI9341 pour piloter les animations LED, l’écran SPI et les commandes.

## Aperçu du projet

### Châssis paramétrique
![Rendu du boîtier Polaris Prism Mini-Tower](./Images/Capture%20d%27%C3%A9cran%202026-12-28%20085916.png)

### Simulation Wokwi
![Simulation Wokwi de l’écran, des contrôles et des LEDs](./Images/Capture%20d%27%C3%A9cran%202026-12-28%20085711.png)

[Ouvrir la simulation interactive Wokwi](https://wokwi.com/projects/484597558460626945).

## Proof of Costs

La nomenclature d’achat figure dans [`BOM.csv`](./BOM.csv). Les montants de cette BOM constituent la référence USD du projet. Les prix en euros visibles dans les captures sont comparés au taux de référence **1 EUR = 1.07 USD**.

| Composant | Fournisseur | Prix BOM (USD) |
|---|---|---:|
| PCB 2 couches, assemblage PCBA et livraison EuroPacket | JLCPCB | 89.84 |
| Raspberry Pi 5, 8 Go | Go-Pi | 221.52 |
| Alimentation officielle Raspberry Pi USB-C 27 W | Monraspberry | 19.26 |
| Active Cooler officiel Raspberry Pi 5 | Monraspberry | 5.78 |
| Bande LED néon adressable WS2812B, 1 m | Amazon.fr | 14.96 |
| Écran tactile SPI 2,8 pouces ILI9341 | AliExpress | 10.68 |
| Lot de 30 switches mécaniques | Amazon.fr | 8.55 |
| Encodeur rotatif EC11 | Amazon.fr | 7.48 |
| Lot de 2 plaques acryliques A4, 3 mm | Amazon.fr | 11.65 |
| **Total BOM** |  | **389.72** |

Le total de **389.72 USD** est la somme des neuf lignes d’achat de `BOM.csv`. Les frais de livraison affichés en EUR sont convertis au taux de référence indiqué ci-dessus ; les prix de la BOM restent exprimés en USD.

### Livraison par fournisseur

- **JLCPCB :** livraison EuroPacket incluse dans le montant de **89.84 USD** de la BOM.
- **Go-Pi :** frais de port affichés à **5.95 EUR**, soit **6.37 USD** au taux de référence.
- **Monraspberry :** port relais indiqué comme inclus pour l’alimentation et le refroidisseur ; montant distinct non affiché.
- **AliExpress :** livraison gratuite affichée à partir de **10.00 EUR** d’achat. L’écran apparaît à **8.39 EUR** ; les frais pour cet achat seul ne sont pas indiqués.
- **Amazon.fr :** la capture du ruban LED affiche une livraison gratuite pour une première commande. Les frais applicables au panier d’encodeur, de switches et de ruban LED ne sont pas détaillés dans la capture.

### Captures de coûts

Les captures produits et paniers sont conservées dans [`Images/`](./Images/) et indexées dans [`BOM_Evidence/`](./BOM_Evidence/).

![Panier de fabrication PCB sur JLCPCB](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20215415.png)

- [Raspberry Pi 5 — Go-Pi](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20215711.png)
- [Alimentation — Monraspberry](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20215936.png)
- [Active Cooler — Monraspberry](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20220034.png)
- [Bande LED — Amazon.fr](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20220112.png)
- [Écran tactile — AliExpress](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20220531.png)
- [Panier Amazon — encodeurs, switches et bande LED](./Images/Capture%20d%27%C3%A9cran%202026-12-27%20221102.png)
