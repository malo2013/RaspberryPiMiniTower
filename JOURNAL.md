---
title: "Polaris Prism Mini-Tower"
author: "malo2013"
description: "Custom 3D-printed mini-PC tower powered by Raspberry Pi 5 and a custom ESP32-S3 controller PCB"
created_at: "2026-12-27"
---

# Journal de Conception — Polaris Prism Mini-Tower

### Session 1 : Architecture & Cahier des Charges (3h)
- Définition du concept : concevoir une mini-tour de bureau compacte avec vitrine panoramique, éclairage néon diffus et contrôles physiques dédiés (molette de zoom + 4 touches macros mécaniques).
- Sélection de l'architecture double processeur : **Raspberry Pi 5 (8 Go)** pour le système principal et **ESP32-S3** sur PCB maison pour le pilotage temps réel des LEDs, de l'écran façade et des raccourcis USB HID.

### Session 2 : Conception Électronique & PCB sous KiCad 10 (6h)
- Saisie du schéma électrique complet : régulation 5V vers 3,3V (AMS1117), résistances CC1/CC2 de 5,1k sur le port USB-C, boutons poussoirs BOOT/RESET, connecteur écran SPI et port LED WS2812B.
- Placement des composants sur un PCB de 91,5 × 110 mm avec 4 trous de fixation M3, routage double couche et plans de masse GND.
- Validation DRC (0 erreur) et vérification visuelle 3D sur JLCPCB (recalage de l'empreinte du module ESP32-S3 et rotation à 180° du régulateur AMS1117).

### Session 3 : Modélisation 3D Paramétrique sous OpenSCAD (4h)
- Développement du modèle paramétrique (`Polaris_MiniTower.scad`, 160 × 220 × 280 mm) découpé en 5 pièces imprimables en 3D.
- Intégration des glissières de 3,2 mm pour les vitres acryliques d'angle, des 3 canaux néons LED, et des entretoises M3 alignées sur le PCB maison (83,5 × 102 mm) et le Raspberry Pi 5 (58 × 49 mm).

### Session 4 : Firmware & Simulation sur Wokwi (3h)
- Développement du firmware ESP32-S3 (`Polaris_MiniTower.ino`) intégrant FastLED, Adafruit ILI9341 et les entrées encodeur/switches.
- Câblage complet (`diagram.json`) et validation fonctionnelle de l'écran couleur, des animations LED et des raccourcis dans le simulateur Wokwi.
