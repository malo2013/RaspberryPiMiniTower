// ============================================================================
// POLARIS PRISM MINI-TOWER - Firmware Complet (Écran SPI Rapide + LEDs)
// ============================================================================

#include <Arduino.h>
#include <SPI.h>
#include <Adafruit_GFX.h>
#include <Adafruit_ILI9341.h>
#include <FastLED.h>

// --- BROCHES ÉCRAN SPI (Connecteur J2) ---
#define TFT_CS      11
#define TFT_RST     12
#define TFT_DC      13
#define TFT_MOSI    14
#define TFT_SCK     21

// --- BROCHES LEDS & CONTRÔLES ---
#define LED_PIN     18
#define NUM_LEDS    16
#define ENC_CLK     4
#define ENC_DT      5
#define ENC_SW      6
const int SWITCH_PINS[4] = {7, 8, 9, 10};

Adafruit_ILI9341 tft = Adafruit_ILI9341(TFT_CS, TFT_DC, TFT_RST);
CRGB leds[NUM_LEDS];

int lastClkState;
int ledMode = 0;
uint8_t hue = 0;
String lastAction = "Pret (En attente)";
String piStats = "CPU: 41 C | RAM: 32%";

const char* modeNames[3] = {"CYBERPUNK NEON", "RAINBOW WAVE", "BUREAU BLANC"};

void dessinerInterface() {
  tft.fillScreen(ILI9341_BLACK);
  
  tft.fillRect(0, 0, 240, 42, tft.color565(0, 180, 210));
  tft.setTextColor(ILI9341_BLACK);
  tft.setTextSize(2);
  tft.setCursor(16, 13);
  tft.println("POLARIS MINI-TOWER");

  tft.drawRoundRect(10, 55, 220, 65, 8, tft.color565(0, 240, 255));
  tft.setTextColor(tft.color565(0, 240, 255));
  tft.setTextSize(1);
  tft.setCursor(20, 65);
  tft.println("SYSTEME PRINCIPAL : RASPBERRY PI 5");
  tft.setTextColor(ILI9341_WHITE);
  tft.setTextSize(2);
  tft.setCursor(20, 88);
  tft.println(piStats);

  tft.drawRoundRect(10, 135, 220, 65, 8, tft.color565(180, 0, 255));
  tft.setTextColor(tft.color565(200, 100, 255));
  tft.setTextSize(1);
  tft.setCursor(20, 145);
  tft.println("AMBIANCE NEON LED :");
  tft.setTextColor(ILI9341_WHITE);
  tft.setTextSize(2);
  tft.setCursor(20, 168);
  tft.println(modeNames[ledMode]);

  tft.drawRoundRect(10, 215, 220, 85, 8, ILI9341_DARKGREY);
  tft.setTextColor(ILI9341_LIGHTGREY);
  tft.setTextSize(1);
  tft.setCursor(20, 225);
  tft.println("DERNIER RACCOURCI / ACTION :");
  tft.setTextColor(ILI9341_GREEN);
  tft.setTextSize(2);
  tft.setCursor(20, 252);
  tft.println(lastAction);
}

void mettreAJourAction(String txt) {
  lastAction = txt;
  tft.fillRect(15, 245, 210, 45, ILI9341_BLACK);
  tft.setTextColor(ILI9341_GREEN);
  tft.setTextSize(2);
  tft.setCursor(20, 252);
  tft.println(lastAction);
}

void mettreAJourModeLED() {
  tft.fillRect(15, 162, 210, 30, ILI9341_BLACK);
  tft.setTextColor(ILI9341_WHITE);
  tft.setTextSize(2);
  tft.setCursor(20, 168);
  tft.println(modeNames[ledMode]);
}

void setup() {
  Serial.begin(115200);
  
  SPI.begin(TFT_SCK, -1, TFT_MOSI, TFT_CS);
  tft.begin();
  tft.setRotation(0);
  dessinerInterface();

  FastLED.addLeds<WS2812B, LED_PIN, GRB>(leds, NUM_LEDS);
  FastLED.setBrightness(200);

  pinMode(ENC_CLK, INPUT_PULLUP);
  pinMode(ENC_DT, INPUT_PULLUP);
  pinMode(ENC_SW, INPUT_PULLUP);
  lastClkState = digitalRead(ENC_CLK);

  for (int i = 0; i < 4; i++) {
    pinMode(SWITCH_PINS[i], INPUT_PULLUP);
  }
}

void loop() {
  int currentClk = digitalRead(ENC_CLK);
  if (currentClk != lastClkState && currentClk == LOW) {
    if (digitalRead(ENC_DT) != currentClk) {
      mettreAJourAction("Zoom + (Ctrl +)");
    } else {
      mettreAJourAction("Zoom - (Ctrl -)");
    }
  }
  lastClkState = currentClk;

  if (digitalRead(ENC_SW) == LOW) {
    ledMode = (ledMode + 1) % 3;
    mettreAJourModeLED();
    mettreAJourAction("Clic Molette LED");
    delay(250);
  }

  const char* actions[4] = {"Copier (Ctrl+C)", "Coller (Ctrl+V)", "Annuler (Ctrl+Z)", "Switch Mode LED"};
  for (int i = 0; i < 4; i++) {
    if (digitalRead(SWITCH_PINS[i]) == LOW) {
      if (i == 3) {
        ledMode = (ledMode + 1) % 3;
        mettreAJourModeLED();
      }
      mettreAJourAction(actions[i]);
      delay(250);
    }
  }

  if (Serial.available()) {
    piStats = Serial.readStringUntil('\n');
    tft.fillRect(15, 82, 210, 30, ILI9341_BLACK);
    tft.setTextColor(ILI9341_WHITE);
    tft.setTextSize(2);
    tft.setCursor(20, 88);
    tft.println(piStats);
  }

  EVERY_N_MILLISECONDS(30) {
    if (ledMode == 0) {
      fill_gradient_RGB(leds, 0, CRGB(0, 240, 255), NUM_LEDS - 1, CRGB(180, 0, 255));
    } else if (ledMode == 1) {
      fill_rainbow(leds, NUM_LEDS, hue++, 8);
    } else {
      fill_solid(leds, NUM_LEDS, CRGB(220, 230, 255));
    }
    FastLED.show();
  }
}
