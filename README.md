# WIA2002 Software Modelling — INGAT Platform UML Diagram Suite

This repository contains the complete, redesigned **77-diagram** PlantUML source suite and rendered outputs (`SVG` and `200 DPI PNG`) for the **INGAT Platform** (reconciling the **RayeChanJunFoong SPD** and the **INGAT Final Report**, benchmarked against **YeowXinYi** and **HengXinPhei** WIA2002 reports).

All diagrams share a cohesive colour palette (`#1B365D` primary navy, `skinparam shadowing false`, `skinparam defaultFontName Arial`), standardised UML frame prefixes (`sd`, `act`, `iod`, `sm`, `td`), and aligned **3 AI agents, 3 MCP servers (20 tools, 9 resources), 4 Redis event bus messages, PDPA (Amendment) Act 2024 (Act A1727), and full SPD hardware/AI specs**.

## Diagram Suite Overview (77 Diagrams)

| Folder | Diagram Type | Count | Highlights |
| :--- | :--- | :---: | :--- |
| [`diagrams/01_context/`](diagrams/01_context/) | Context Diagram (DFD Level-0) | **1** | Balanced radial layout around Process `0` with 5 human + 4 external system entities |
| [`diagrams/02_use_case/`](diagrams/02_use_case/) | Master Use Case Diagram | **1** | 4 stacked functional modules (`UC01`–`UC15`), AI agent annotations, planar `«include»`/`«extend»` |
| [`diagrams/02_use_case/uc_desc/`](diagrams/02_use_case/uc_desc/) | Per-UC Mini Use Case Diagrams | **15** | 1 standalone diagram per `UC01`–`UC15` ready to embed above each UC description table |
| [`diagrams/03_class/`](diagrams/03_class/) | Split Class Diagrams | **5** | 1 Package Overview (`03_0`) + 4 readable focused package diagrams (`03_1`–`03_4`) |
| [`diagrams/04_sequence/`](diagrams/04_sequence/) | Sequence Diagrams (Full UML 2.5 + ECB) | **19** | All 15 per-UC SDs (`sd01`–`sd15`) + **Journey A, B, C** + **7-Check Safety Gateway** |
| [`diagrams/05_activity/`](diagrams/05_activity/) | Activity Diagrams (Swimlane) | **17** | All 15 per-UC ADs (`ad01`–`ad15`) + 2 end-to-end composite workflows |
| [`diagrams/06_iod/`](diagrams/06_iod/) | Interaction Overview Diagrams | **4** | Module-level `«ref»` orchestration flows stitching related SDs together |
| [`diagrams/07_state/`](diagrams/07_state/) | State Machine Diagrams | **8** | `WanderingIncident` (composite), `ConfirmationToken`, `CognitiveSession`, `IoTDevice`, `ClinicAppointment`, `ConsentRecord`, `SafetyGateway`, `MedicationPlan` |
| [`diagrams/08_timing/`](diagrams/08_timing/) | Timing Diagrams (Robust & Compact) | **6** | Wandering SLA (`TD-01`), Voice latency (`TD-02`), Offline failsafe (`TD-03`), Token TTL (`TD-04`), Drift & 14d screening (`TD-05`), SR-10 crisis interrupt (`TD-06`) |
| [`diagrams/09_deployment/`](diagrams/09_deployment/) | Deployment Diagram | **1** | 3-layer Malaysia-region PDPA Act A1727 architecture with full SPD hardware & AI stack |
| **Total** | | **77** | Every `.puml` has a verified matching file in `output/svg/` and `output/png/` |

## Sequence Diagram UML Notation Standard

All 19 Sequence Diagrams in [`diagrams/04_sequence/`](diagrams/04_sequence/) follow full UML 2.5 + Robustness (ECB) notation:

- `mainframe sd <Title>` outer UML interaction frame
- `actor`, `boundary`, `control`, and `entity` ECB lifeline icons
- `hnote over X : State` state invariant pills on lifelines
- Activation bars (`activate` / `deactivate`), including self-call colour highlights
- Combined fragments: `alt`, `opt`, `loop`, `break`, `par`
- Modular cross-diagram reuse via `ref over A, B : ...`
- Found/lost messages (`[->` / `->]`) and SLA timing constraint notes (`{<= 2.0s NFR-02}`, `{<= 90s FR-10}`, `{<= 120s NFR-01}`)

## Regenerating Diagrams

Run [`render.ps1`](render.ps1) from the repository root (requires Java 11+):

```powershell
# Syntax-check and render all 77 diagrams to SVG and PNG (200 DPI default)
.\render.ps1

# Syntax check only (recursive across all folders)
.\render.ps1 -CheckOnly

# Render a specific folder only (e.g., Sequence or Timing)
.\render.ps1 -Folder 04_sequence -Format png -Dpi 220
.\render.ps1 -Folder 08_timing -Format svg
```

`render.ps1` automatically locates Java and downloads `tools/plantuml.jar` (v1.2025.2) if missing. Output directories mirror `diagrams/` inside `output/svg/` and `output/png/`.

## Key Reconciliations (SPD vs. Final Report)

1. **MCP Surface**: Unified on all **3 servers, 20 tools, and 9 resources** from the SPD (adding `reschedule_appointment`, `cancel_appointment`, `start_session`, `get_baseline`, `get_medication_plan`, `log_medication_event`, `generate_weekly_report`, `get_device_events`, `get_current_location`, `create_police_report_pack`, and canonical `record_assessment`).
2. **Event Bus Messages**: Includes all **4 Redis Streams messages** (`AssessmentReady`, `RiskPhraseDetected`, `WanderingRiskRaised`, `IncidentClosed`).
3. **User Journeys**: Covers **Journey A** (Cognitive Drift — Mak Som), **Journey B** (Nocturnal Wandering — Pak Lim), and **Journey C** (Caregiver Co-pilot & Reschedule — Aina).
4. **Hardware, AI & Compliance**: Includes `faster-whisper`, Parselmouth/Praat, `librosa`, ESP32-S3 (`GNSS NEO-M8N`, `MPU6050`, `LTE-M`, 72h battery `NFR-10`), RPi 5 (`8GB/64GB NVMe`, `LiFePO4` 12h UPS, `Quectel EC25` 4G), wake phrase `"Hai INGAT"`, 4 languages (`BM/EN/ZH/TA`), `>=20 pt` elder UI, **8-week baseline / 4-week rolling mean**, and **PDPA (Amendment) Act 2024 (Act A1727)** (`24h` raw audio purge, `72h` breach notification runbook).
