# Aquametro TOPAS PMK 25 – AI on the Edge with indirect LED lighting

**English** | [Deutsch](README_DE.md)

**Public V1.0 (pre-release) · Hardware revision V11.9l · 3 December 2026**

3D-printable camera housing for optical reading of an Aquametro TOPAS PMK 25 mechanical water meter using an ESP32-CAM and [AI on the Edge Device](https://github.com/jomjol/AI-on-the-edge-device). The housing fits onto the existing meter without modifying the meter itself.

[Assembly manual (English PDF)](docs/Assembly_Manual_EN.pdf) · [Montageanleitung (Deutsch PDF)](docs/Montageanleitung_DE.pdf) · [Release downloads](https://github.com/sickboy2711/Aquametro-TOPAS-PMK25-AI-on-the-Edge/releases/tag/v1.0.0)

## Lighting performance – before and after

Initial camera test on 3 December 2026 with two opposing WS2812B LEDs and indirect illumination, compared with the original lighting.

![Before/after lighting comparison](docs/images/lighting-comparison.png)

Left: original lighting (Vorher). Right: new indirect lighting (Nachher).

- More even illumination and fewer distracting reflections in the reading area.
- Digits, analogue pointers and the red rotating indicator are easier to see.
- Small residual reflections remain.

The images have different camera orientations and are a qualitative comparison, not a controlled measurement. Long-term automatic reading reliability has not yet been confirmed.

## 1. Background and operating principle

The flash LED next to the camera lens can cause disturbing reflections on the transparent meter cover. On a TOPAS PMK 25 manufactured in 2001, illumination of the three analogue pointers was also uneven. This design aims to reduce both problems with two lateral, indirect light sources.

Two WS2812B modules sit in removable rectangular slides outside the central viewing channel. The LEDs shine upwards onto matt white paper reflectors. Diffused light reaches the dial through openings. The existing firmware controls the external lighting; no separate controller is intended.

The base housing is specifically designed for this TOPAS meter. Other meter models and camera variants have not been tested. The design uses the ESP box and cover from Thomas's model (see [Sources and attribution](SOURCES.md)).

![Extension adapter with LED slides, CAD view](docs/images/adapter.png)

> **Project status:** LED and slide fit were established using printed gauges. The first camera test shows an optical improvement. Full mechanical acceptance, light sealing and long-term reading accuracy remain to be confirmed. V11.9l is the internal hardware revision, not a fully validated production design.

## 2. Print files

Five STL models make six printed parts. All dimensions are in mm and are nominal CAD values.

![Printed parts and print orientation](docs/images/drucklagen.png)

| File | Qty | Print orientation |
|---|---:|---|
| [V10 base housing](STL/01_TOPAS_V10_Grundgehaeuse.stl) | 1 | Camera side on the build plate; already rotated 180° |
| [V11.9l extension](STL/02_TOPAS_V11_9l_Verlaengerung.stl) | 1 | Normal installation orientation, meter-side socket down |
| [V11.9l LED slide](STL/03_TOPAS_V11_9l_LED_Schlitten.stl) | 2 | Flat body on build plate, rectangular faceplate vertical |
| [ESPbox1 – Thomas](STL/04_ESPbox1_Thomas.stl) | 1 | Original orientation, moved to Z=0 |
| [ESPbox-cover – Thomas](STL/05_ESPbox-cover_Thomas.stl) | 1 | Original orientation |

### Print settings

Starting profile: FlashForge Adventurer 3, FlashPrint, black Purefill PLA, 0.20 mm layer height. Brim: 5 mm for base and extension, 3 mm for slides; original parts as needed. Raft off. STL files are already oriented. The design aims to print without supports; check the bridge above the slide opening and the internal LED support ledge in the slicer preview. Dimensional adjustments may be needed for other printers.

### Fit dimensions

| Feature | CAD dimension | Status |
|---|---:|---|
| LED seat | Ø 10.30 mm | Confirmed using a physical gauge |
| Slide guide | 13.00 × 5.60 mm | Confirmed using a gauge in vertical print orientation |
| Slide guide clearance | 0.30 mm per side | From selected fit gauge |
| New rectangular faceplate | Recess width 14.90 mm | Checked computationally, not separately confirmed in practice |
| Rear cable slot | 1.50 mm | Design value |
| Solder clearance | 4.50 mm | Design value |
| Opening below LED | Ø 8.60 mm | Design value |
| Lower extension socket | Ø 74.30 mm | Nominal CAD value |
| Extension part height | 40.75 mm | Effective extension approx. 30 mm |

The 30 mm is the additional installed height, not the total printed-part height. Overall assembled height including the cover has not been measured.

## 3. Bill of materials

| Qty | Component | Specification |
|---:|---|---|
| 1 | ESP32-CAM | OV2640 camera |
| 1 | ESP32-CAM-MB | Micro-USB programming/power board |
| 1 | microSD card | For AI on the Edge Device |
| 2 | RGB LED | WS2812B, 5 V, round PCB approx. Ø 10 mm |
| 1 | Resistor | 470 Ω, through-hole |
| 1 | Electrolytic capacitor | 470 µF / 10 V, approx. Ø 6 × 11 mm, polarised |
| 2 | Reflector | Matt white paper, 12.5 × 16.5 mm each, e.g. 80 g/m² |
| As needed | Wire and insulation | Flexible stranded wire approx. Ø 1 mm outside; heat-shrink tubing; thin double-sided tape for paper |
| 1 | USB power supply and cable | Stable 5 V, e.g. rated 2 A |
| 6 | Printed parts | See section 2 |

## 4. Assembly

1. Cut the paper reflectors and attach them flat to the sloped roofs of the two lighting pockets. No paper edge may protrude into the camera viewing channel.
2. Solder the LEDs and other components outside the housing according to section 5. Insulate every exposed solder joint.
3. Feed the wires individually through the 1.5 mm side-access slot in each slide. The 4.5 mm recesses leave space for solder joints. Insert LEDs into their round seats without excessive force.
4. Insert both slides from the outside. When installed, each LED must point upwards towards its reflector.
5. Place the extension onto the base housing. Fit the camera and MB board into the ESP box, then fit the box and cover. Do not trap cables between mating surfaces.
6. Place the base on the water meter. Leave the meter lid and hinge unchanged. Align the camera with the dial.

![LED slide – actual CAD geometry](docs/images/led-schlitten.png)

Left: print orientation, faceplate upwards. Right: rear view, open cable slot.

V11.9l deliberately has **no integrated electronics mounts and no extra external cable channels**. Insulate and secure the capacitor, resistor and wiring separately outside the viewing channel, without putting strain on the solder joints. The final cable passage into the closed ESP box has not been validated.

## 5. Wiring

Both WS2812B modules share 5 V and GND in parallel. Data runs from the ESP32-CAM through the series resistor to the first LED input, then from its output to the second LED input.

![Wiring diagram: two WS2812B LEDs, common power, daisy-chained data](docs/images/schaltplan.png)

Diagram legend: red = +5 V; grey = GND (black wire); green = data; “DOUT frei” = leave DOUT unconnected.

| From | To |
|---|---|
| ESP32-CAM 5 V | LED 1 5 V, LED 2 5 V, capacitor positive |
| ESP32-CAM GND | LED 1 GND, LED 2 GND, capacitor negative |
| GPIO12 | 470 Ω in series → LED 1 DIN |
| LED 1 DOUT | LED 2 DIN |
| LED 2 DOUT | Leave unconnected |

Recommended wire colours: red = 5 V; black = GND; green = data. Connect the capacitor in parallel between 5 V and GND near LED 1, not in series. Observe the negative stripe on the electrolytic capacitor. Route wires from LED 1 to LED 2 clockwise as viewed from the camera side and leave sufficient bend radius.

![ESP32-CAM connection positions – technical redrawing](docs/images/esp32-anschluesse.png)

This drawing shows the connection positions on the board type used in the project. Check the actual markings on your board before soldering.

![Rear of a WS2812B module used in the project](docs/images/led-anschluesse.jpg)

Both sides of the LED PCB have power pads and different data pads (DIN and DOUT). Check the labels and arrows. Leave the final LED's DOUT unconnected.

**Electrical precautions:** Disconnect USB power before soldering. GPIO12 is a 3.3 V logic signal and a boot-strapping pin; never connect it directly to 5 V. GPIO12 must be available for external lighting (SD card in 1-bit mode). This design uses no level shifter. Direct 3.3 V data drive of a 5 V WS2812B may be outside the guaranteed logic levels, depending on the chip variant. If operation is unstable, check power, ground and data; use a suitable 3.3 V-to-5 V level shifter if necessary. Check polarity and absence of short circuits before applying power.

## 6. Configuring AI on the Edge

Project firmware: v16.1.0. No special firmware is required. Back up the existing configuration before changing settings. Enable GPIO settings in the web interface (show expert options if needed).

| Setting | Value / recommendation |
|---|---|
| GPIO Settings | Enable |
| GPIO 12 state | External WS281x flash lighting (`extern flash light ws281x ...`) |
| LED-Type | WS2812 / WS2812B, depending on available options |
| Numbers of LED / LEDNumbers | 2 |
| LED Color / LEDColor | RGB 80 / 80 / 80 as a starting value (0–255 per channel) |
| GPIO4 / internal flash | Leave disabled |

The standard firmware controls both LEDs together; separate brightness settings per LED are not provided. RGB 80/80/80 is a suggested starting point, not a confirmed optimum for this meter.

Save, restart if necessary and trigger a manual reading. Both LEDs must illuminate during image capture. Adjust brightness gradually until all digits and all three analogue pointers are clearly visible. Check reflections and shadows. Update the reference image and alignment markers if necessary; check ROIs afterwards and adjust only where actual displacement has occurred. Observe several reading cycles with and without water consumption.

The firmware's existing MQTT and discovery functions can be used for Home Assistant integration. Verify units and decimal places against the physical meter. Individual network settings are outside the scope of this project.

Further documentation: [External LED](https://jomjol.github.io/AI-on-the-edge-device-docs/External-LED/) · [Parameters](https://jomjol.github.io/AI-on-the-edge-device-docs/Parameters/) · [AI on the Edge Device](https://github.com/jomjol/AI-on-the-edge-device).

## 7. Validation and known limitations

- All five included STL meshes were previously checked for watertightness and connected geometry.
- The earlier V10 mating interfaces are the mechanical reference. Printed gauges confirm the LED seat and slide guide under the print conditions used.
- Insertion of the new faceplate was checked computationally without soldered wires. Separate physical confirmation of the rectangular faceplate fit, bridge print quality and complete wiring harness remains open.
- The first camera test shows more even illumination and fewer distracting reflections. Improved automatic recognition rates and complete absence of reflections have not been demonstrated.
- Other meters, ESP32-CAM variants and print profiles are unvalidated. This is not a certified measuring instrument and does not replace reading the official meter.

## 8. Sources, licensing and CAD

The design combines third-party and project-specific models. The ESP box and cover come from [water meter – AI on the edge – 50mm](https://www.printables.com/model/315643-water-meter-ai-on-the-edge-50mm) by **Thomas**, published 13 November 2022 under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The underlying remixes and modifications are documented in [SOURCES.md](SOURCES.md) and [QUELLEN.md](QUELLEN.md).

Original protectable design contributions and original documentation are provided under [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/). Commercial use of these contributions requires separate permission. Third-party models and contributions retain their original licences, notably CC BY 4.0 for Thomas's ESP box and cover. See [LICENSE.md](LICENSE.md) and [LIZENZHINWEIS.md](LIZENZHINWEIS.md) for details.

The [OpenSCAD source](CAD/V11_9l.scad) for the extension and slide is in `CAD`, together with the required base STL. It describes geometry in installation orientation; use the supplied STL files for printing, especially for the final slide orientation. Full parametric sources of third-party parts are not included; they may be available from the original model.

The shared original CAD illustrations and comparison image contain some German labels. The English tables and captions explain their technical content; the models and images are stored only once.
