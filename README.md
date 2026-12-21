# WIA2002 Software Modelling — INGAT Platform UML Diagrams

This repository contains the complete, standalone PlantUML source files and rendered outputs (`SVG` and `300 DPI PNG`) for all 7 required UML diagram sections of the **INGAT Platform** report.

All diagrams share a consistent styling header (`skinparam shadowing false`, `skinparam defaultFontName Arial`) and aligned actors, use cases (`UC01`–`UC15`), classes, methods, states, and SLAs.

## Diagrams

| Section | Diagram | Owner | Source | SVG | PNG (300 DPI) |
| --- | --- | --- | --- | --- | --- |
| 2 | Use Case Diagram | Member 1 | [`diagrams/02_use_case.puml`](diagrams/02_use_case.puml) | [`output/svg/02_use_case.svg`](output/svg/02_use_case.svg) | [`output/png/02_use_case.png`](output/png/02_use_case.png) |
| 4 | Class Diagram | Member 2 | [`diagrams/04_class.puml`](diagrams/04_class.puml) | [`output/svg/04_class.svg`](output/svg/04_class.svg) | [`output/png/04_class.png`](output/png/04_class.png) |
| 5.1 | Sequence Diagram — Journey A: Cognitive Drift & Clinic Booking | Member 3 | [`diagrams/05_1_seq_cognitive_drift.puml`](diagrams/05_1_seq_cognitive_drift.puml) | [`output/svg/05_1_seq_cognitive_drift.svg`](output/svg/05_1_seq_cognitive_drift.svg) | [`output/png/05_1_seq_cognitive_drift.png`](output/png/05_1_seq_cognitive_drift.png) |
| 5.2 | Sequence Diagram — Journey B: Nocturnal Wandering Escalation | Member 3 | [`diagrams/05_2_seq_wandering_escalation.puml`](diagrams/05_2_seq_wandering_escalation.puml) | [`output/svg/05_2_seq_wandering_escalation.svg`](output/svg/05_2_seq_wandering_escalation.svg) | [`output/png/05_2_seq_wandering_escalation.png`](output/png/05_2_seq_wandering_escalation.png) |
| 5.3 | Sequence Diagram — Safety Gateway 7-Check Pipeline | Member 3 | [`diagrams/05_3_seq_safety_gateway.puml`](diagrams/05_3_seq_safety_gateway.puml) | [`output/svg/05_3_seq_safety_gateway.svg`](output/svg/05_3_seq_safety_gateway.svg) | [`output/png/05_3_seq_safety_gateway.png`](output/png/05_3_seq_safety_gateway.png) |
| 6.1 | Activity Diagram — Wandering Detection & Offline Edge Failsafe | Member 4 | [`diagrams/06_1_activity_wandering_failsafe.puml`](diagrams/06_1_activity_wandering_failsafe.puml) | [`output/svg/06_1_activity_wandering_failsafe.svg`](output/svg/06_1_activity_wandering_failsafe.svg) | [`output/png/06_1_activity_wandering_failsafe.png`](output/png/06_1_activity_wandering_failsafe.png) |
| 6.2 | Activity Diagram — Daily Check-in & Cognitive Drift Workflow | Member 4 | [`diagrams/06_2_activity_daily_checkin.puml`](diagrams/06_2_activity_daily_checkin.puml) | [`output/svg/06_2_activity_daily_checkin.svg`](output/svg/06_2_activity_daily_checkin.svg) | [`output/png/06_2_activity_daily_checkin.png`](output/png/06_2_activity_daily_checkin.png) |
| 7 | State Diagram — WanderingIncident | Member 4 | [`diagrams/07_state_wandering_incident.puml`](diagrams/07_state_wandering_incident.puml) | [`output/svg/07_state_wandering_incident.svg`](output/svg/07_state_wandering_incident.svg) | [`output/png/07_state_wandering_incident.png`](output/png/07_state_wandering_incident.png) |
| 8.1 | Timing Diagram — Nocturnal Wandering Escalation (Real-Time SLAs) | Member 5 | [`diagrams/08_1_timing_wandering_sla.puml`](diagrams/08_1_timing_wandering_sla.puml) | [`output/svg/08_1_timing_wandering_sla.svg`](output/svg/08_1_timing_wandering_sla.svg) | [`output/png/08_1_timing_wandering_sla.png`](output/png/08_1_timing_wandering_sla.png) |
| 8.2 | Timing Diagram — Daily Voice Check-in Latency (NFR-02) | Member 5 | [`diagrams/08_2_timing_voice_checkin_latency.puml`](diagrams/08_2_timing_voice_checkin_latency.puml) | [`output/svg/08_2_timing_voice_checkin_latency.svg`](output/svg/08_2_timing_voice_checkin_latency.svg) | [`output/png/08_2_timing_voice_checkin_latency.png`](output/png/08_2_timing_voice_checkin_latency.png) |
| 9 | Deployment Diagram | Member 5 | [`diagrams/09_deployment.puml`](diagrams/09_deployment.puml) | [`output/svg/09_deployment.svg`](output/svg/09_deployment.svg) | [`output/png/09_deployment.png`](output/png/09_deployment.png) |

## Regenerating Diagrams

Run the PowerShell script from the repository root (requires Java 11+):

```powershell
# Validate syntax and generate both SVG and 300 DPI PNG outputs
.\render.ps1

# Syntax check only
.\render.ps1 -CheckOnly

# Generate only SVG or only PNG (with optional custom DPI)
.\render.ps1 -Format svg
.\render.ps1 -Format png -Dpi 300
```

`render.ps1` automatically downloads `tools/plantuml.jar` (v1.2025.2, with built-in Graphviz on Windows) if it is not already present.

## Preview / Manual Rendering

Each `.puml` file is completely standalone and can also be opened or pasted directly into:
- VS Code **PlantUML** extension
- [PlantUML Online Server](https://www.plantuml.com/plantuml/)
- [PlantText](https://www.planttext.com/)
- Draw.io (`Arrange -> Insert -> Advanced -> PlantUML`)
