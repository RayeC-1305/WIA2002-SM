# WIA2002 Software Modelling — INGAT System UML Diagram Suite

Clean, academic-report-ready PlantUML source suite and rendered outputs (`SVG` and `PNG`) for **INGAT: Agentic Brain-Health Companion & Caregiver Co-pilot**, aligned to **University of Malaya WIA2002 Software Modelling** and **UML 2.5** standards.

All diagrams share a cohesive colour palette (`#1B365D` primary navy, `skinparam shadowing false`, `Arial` font) and trace strictly to a single **Master Use Case Diagram** (`15` use cases, `5` modules, `6` external actors).

## Single Source of Truth

- **External Actors (6):** `Caregiver`, `Care Recipient`, `Clinician`, `Vetted Volunteer`, `System Administrator`, `Home IoT & INGAT Band` (secondary hardware actor)
- **Modules & Use Cases (15):**
  1. **Onboarding & Governance:** `UC01 Register Household`, `UC02 Log In`, `UC03 Manage Consent`, `UC14 Manage Agent Policies & Audit`
  2. **Daily Companion:** `UC04 Conduct Daily Check-in`, `UC05 Play Cognitive Game` (`<<extend>>` `UC04`)
  3. **Cognitive Care & Clinical:** `UC06 Analyse Cognitive Trend`, `UC07 Book Memory Screening` (`<<include>>` `UC15`), `UC08 Manage Medication`, `UC09 Receive Weekly Report`, `UC13 Review Patient Report`
  4. **Wandering & Safe-Return:** `UC10 Detect Wandering` (`<<include>>` `UC11`), `UC11 Coordinate Search` (`<<extend>>` from `UC15`), `UC12 Respond to Search Request`
  5. **Shared High-Risk Gate:** `UC15 Confirm High-Risk Action`

## Diagram Suite Overview (66 Diagrams: 51 Core + 15 Mini UC Views)

| Folder | Diagram Type | Count | Standard Applied |
| :--- | :--- | :---: | :--- |
| [`diagrams/01_context/`](diagrams/01_context/) | Context Diagram (DFD Level-0) | **1** | 1 central `INGAT System` bubble + 6 external entities, high-level flows only |
| [`diagrams/02_use_case/`](diagrams/02_use_case/) | Master Use Case Diagram | **1** | 5 module packages, 15 UCs, 6 external actors, exact `<<include>>`/`<<extend>>` |
| [`diagrams/02_use_case/uc_desc/`](diagrams/02_use_case/uc_desc/) | Per-UC Mini Use Case Diagrams | **15** | Standalone mini diagram per `UC01`–`UC15` matching the Master UC Diagram |
| [`diagrams/03_class/`](diagrams/03_class/) | Unified Class Diagram | **1** | 27 classes derived strictly from BCE lifelines across `sd01`–`sd15` |
| [`diagrams/04_sequence/`](diagrams/04_sequence/) | Sequence Diagrams (BCE) | **15** | 4–5 lifelines max, `alt`/`opt`/`loop`/`break`/`ref`, state invariants & SPD SLAs |
| [`diagrams/05_activity/`](diagrams/05_activity/) | Activity Diagrams (Swimlane) | **15** | 2–3 swimlanes max, rounded actions, `[guard]` decisions |
| [`diagrams/06_iod/`](diagrams/06_iod/) | Interaction Overview Diagrams | **5** | 1 per module combining control flow with `<<ref>>` sequence frames |
| [`diagrams/07_state/`](diagrams/07_state/) | State Machine Diagrams | **7** | `HouseholdAccount`, `CompanionSession`, `CognitiveAssessment`, `ScreeningAppointment`, `WanderingIncident`, `SafetyGateway`, `INGATBand` |
| [`diagrams/08_timing/`](diagrams/08_timing/) | Timing Diagrams | **5** | `UC04` (`<= 2s`), `UC10` (`<= 90s`), `UC11` (`<= 2 min`, `<= 5 min`), `UC07` (`24h`), `UC15` (token & audit) |
| [`diagrams/09_deployment/`](diagrams/09_deployment/) | Deployment Diagram | **1** | 5 physical nodes with `<<component>>` artifacts and `<<MQTT/TLS>>`, `<<HTTPS>>`, `<<TCP/IP>>` |
| **Total** | | **66** | Every `.puml` verified and rendered to `output/svg/` and `output/png/` |

## Regenerating Diagrams

```powershell
# Syntax check only
.\render.ps1 -CheckOnly

# Syntax-check and render all diagrams to SVG and PNG
.\render.ps1

# Render a specific folder only
.\render.ps1 -Folder 04_sequence -Format svg
```
