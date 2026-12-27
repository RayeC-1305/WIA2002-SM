# WIA2002 Software Modelling — INGAT System UML Diagram Suite

Clean, academic-report-ready PlantUML source suite and rendered outputs (`SVG` and `PNG`) for **INGAT: Agentic Brain-Health Companion & Caregiver Co-pilot**, aligned to **University of Malaya WIA2002 Software Modelling**, **UML 2.5**, and **2026 Agentic AI + Model Context Protocol (MCP)** standards.

All diagrams share a cohesive colour palette (`#1B365D` primary navy, `skinparam shadowing false`, `Arial` font) and trace strictly to a single **Master Use Case Diagram** (`15` use cases, `5` modules, `8` external actors: `5` human + `3` `<<system>>` actors).

## Canonical Naming Standard

- **3 AI Agents (`<<agent>>`, internal):** `CompanionAgent`, `CareCoordinatorAgent`, `SafeReturnAgent`
- **Deterministic Controller (`<<control>>`):** `OnboardingAuthController` (non-agentic auth, onboarding & consent only)
- **Safety & MCP Infrastructure:** `SafetyGateway`, `MCPClient`, `ClinicBookingMCP`, `CognitiveHealthRecordsMCP`, `HomeIoTSafetyMCP`
- **External Systems (`<<system>>`):** `Home IoT & INGAT Band`, `Memory Clinic System`, `External Health Records System`

## Single Source of Truth

- **External Actors (8):**
  - Human (`5`): `Caregiver`, `Care Recipient`, `Clinician`, `Vetted Volunteer`, `System Administrator`
  - External Systems via MCP (`3`, `<<system>>`): `Home IoT & INGAT Band`, `Memory Clinic System`, `External Health Records System`
- **Modules & Use Cases (15):**
  1. **Onboarding & Governance:** `UC01 Register Household`, `UC02 Log In`, `UC03 Manage Consent`, `UC14 Manage Agent Policies & Audit`
  2. **Daily Companion:** `UC04 Conduct Daily Check-in` (`<<agent-driven>>`), `UC05 Play Cognitive Game` (`<<extend>>` `UC04`)
  3. **Cognitive Care & Clinical:** `UC06 Analyse Cognitive Trend` (`<<agent-driven>>`), `UC07 Book Memory Screening` (`<<agent-driven>>`, `<<include>>` `UC15`), `UC08 Manage Medication`, `UC09 Receive Weekly Report` (`<<agent-driven>>`), `UC13 Review Patient Report`
  4. **Wandering & Safe-Return:** `UC10 Detect Wandering` (`<<agent-driven>>`, `<<include>>` `UC11`), `UC11 Coordinate Search` (`<<agent-driven>>`, `<<extend>>` from `UC15`), `UC12 Respond to Search Request`
  5. **Shared High-Risk Gate:** `UC15 Confirm High-Risk Action`
- **Key Timing & Safety SLAs:**
  - `UC04`: Voice reply `<= 2s` (`td01`)
  - `UC10`: Wandering confirmation `<= 90s` (`td02`)
  - `UC11`: Caregiver alert `<= 2 min` from detection (`@0` -> `@120`); **No response by 5 min from detection (3 min after caregiver alert)** triggers Tier 3 volunteer broadcast (`<= 5 min` total SLA from `@0` -> `@300`) (`td03`)
  - `UC07`: Screening approval expiry `24h` (`@4` -> `@28`); audit anchored immediately (`< 1s`, see `td05`) (`td04`)
  - `UC15`: Single-use atomic confirmation token validation & immutable audit anchoring (`td05`)

## Diagram Suite Overview (64 Diagrams: 49 Core + 15 Mini UC Views)

| Folder | Diagram Type | Count | Standard Applied |
| :--- | :--- | :---: | :--- |
| [`diagrams/01_context/`](diagrams/01_context/) | Context Diagram (DFD Level-0) | **1** | Central `INGAT System` bubble + external entities, high-level flows |
| [`diagrams/02_use_case/`](diagrams/02_use_case/) | Master Use Case Diagram | **1** | 5 module packages, 15 UCs (`6` `<<agent-driven>>`), 8 external actors (`3` `<<system>>`), exact `<<include>>`/`<<extend>>` |
| [`diagrams/02_use_case/uc_desc/`](diagrams/02_use_case/uc_desc/) | Per-UC Mini Use Case Diagrams | **15** | Standalone mini diagram per `UC01`–`UC15` matching Master UC stereotypes & secondary actors |
| [`diagrams/03_class/`](diagrams/03_class/) | Unified Class Diagram | **1** | Complete BCE + abstract Agentic AI & MCP Core (`Agent`, `Goal`, `MCPClient`, `MCPServer`, `Tool`, `Resource`) with **all associations explicitly drawn** |
| [`diagrams/04_sequence/`](diagrams/04_sequence/) | Sequence Diagrams | **15** | Max 6 lifelines; `sd04`, `sd06`, `sd07`, `sd09`, `sd10`, `sd11` show full Actor -> Boundary -> Agent -> SafetyGateway/MCPClient -> MCPServer flow; remaining 9 in clean BCE style |
| [`diagrams/05_activity/`](diagrams/05_activity/) | Activity Diagrams (Swimlane) | **15** | Max 3 swimlanes; `ad04`, `ad06`, `ad07`, `ad09`, `ad10`, `ad11` explicitly model the Agent reasoning loop (`Plan -> Invoke MCP Tool -> Evaluate -> Decide`) |
| [`diagrams/06_iod/`](diagrams/06_iod/) | System-Level Interaction Overview Diagram | **1** | Single canonical `06_interaction_overview.puml` linking `sd01`–`sd15` end-to-end |
| [`diagrams/07_state/`](diagrams/07_state/) | State Machine Diagrams | **8** | `HouseholdAccount`, `CompanionSession`, `CognitiveAssessment`, `ScreeningAppointment`, `WanderingIncident`, `SafetyGateway`, `INGATBand`, and `Agent` (`sm08_agent_lifecycle.puml`) |
| [`diagrams/08_timing/`](diagrams/08_timing/) | Timing Diagrams | **5** | `UC04` (`<= 2s`), `UC10` (`<= 90s`), `UC11` (`<= 2 min` alert, `<= 5 min` total / `3 min` window), `UC07` (`24h` expiry + immediate audit), `UC15` (token & audit) |
| [`diagrams/09_deployment/`](diagrams/09_deployment/) | Component & Deployment Diagrams | **2** | `08_component_diagram.puml` (provided/required UML interfaces on each MCP server) & `09_deployment.puml` (5 physical nodes with unbundled agents, `MCPClient`, and 3 MCP servers) |
| **Total** | | **64** | Every `.puml` verified and rendered to `output/svg/` and `output/png/` |

## Traceability Matrix (`UC01`–`UC15`)

| UC | Use Case | Module | Actors (Primary / Secondary `<<system>>`) | Agent(s) / MCP Tool(s) | SD | AD | SM / TD |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `UC01` | Register Household | Onboarding & Governance | Caregiver / `Home IoT & INGAT Band` | *Non-agentic* (`OnboardingAuthController`) | `sd01` | `ad01` | `sm01`, `sm07` |
| `UC02` | Log In | Onboarding & Governance | All 5 human actors | *Non-agentic* (`OnboardingAuthController`) | `sd02` | `ad02` | `sm01` |
| `UC03` | Manage Consent | Onboarding & Governance | Caregiver | *Non-agentic* (`OnboardingAuthController`, `SafetyGateway`) | `sd03` | `ad03` | `sm06` |
| `UC04` | Conduct Daily Check-in `<<agent-driven>>` | Daily Companion | Care Recipient | `CompanionAgent` / `CognitiveHealthRecordsMCP` (`log_checkin`, `save_assessment`) | `sd04` | `ad04` | `sm02`, `sm08`, `td01` |
| `UC05` | Play Cognitive Game | Daily Companion | Care Recipient | `CompanionAgent` *(extension of `UC04`, local session)* | `sd05` | `ad05` | `sm02` |
| `UC06` | Analyse Cognitive Trend `<<agent-driven>>` | Cognitive Care & Clinical | Caregiver / `External Health Records System` | `CareCoordinatorAgent` / `CognitiveHealthRecordsMCP` (`cognitive://assessments/recent`, `flag_cognitive_drift`, `save_trend_summary`) | `sd06` | `ad06` | `sm03`, `sm08` |
| `UC07` | Book Memory Screening `<<agent-driven>>` | Cognitive Care & Clinical | Caregiver / `Memory Clinic System` | `CareCoordinatorAgent` / `ClinicBookingMCP` (`find_screening_slots`, `book_screening_slot` via `UC15`) | `sd07` | `ad07` | `sm04`, `sm06`, `sm08`, `td04` |
| `UC08` | Manage Medication | Cognitive Care & Clinical | Caregiver, Care Recipient | `CareCoordinatorAgent` *(local `MedicationPlan` workflow)* | `sd08` | `ad08` | — |
| `UC09` | Receive Weekly Report `<<agent-driven>>` | Cognitive Care & Clinical | Caregiver / `External Health Records System` | `CareCoordinatorAgent` / `CognitiveHealthRecordsMCP` (`cognitive://weekly/aggregates`, `save_weekly_report`, `save_partial_report`, `reports://weekly/latest`, `export_report_pdf`) | `sd09` | `ad09` | `sm03`, `sm08` |
| `UC10` | Detect Wandering `<<agent-driven>>` | Wandering & Safe-Return | `Home IoT & INGAT Band` | `SafeReturnAgent` / `HomeIoTSafetyMCP` (`iot://band/location`, `set_band_alert_state`) | `sd10` | `ad10` | `sm05`, `sm07`, `sm08`, `td02` |
| `UC11` | Coordinate Search `<<agent-driven>>` | Wandering & Safe-Return | Caregiver, Vetted Volunteer | `SafeReturnAgent` / `HomeIoTSafetyMCP` (`trigger_voice_prompt`, `dispatch_volunteer_broadcast`, `mark_resolved`, `close_incident`) | `sd11` | `ad11` | `sm05`, `sm06`, `sm08`, `td03` |
| `UC12` | Respond to Search Request | Wandering & Safe-Return | Vetted Volunteer | `SafeReturnAgent` *(volunteer response handling on `WanderingIncident`)* | `sd12` | `ad12` | `sm05` |
| `UC13` | Review Patient Report | Cognitive Care & Clinical | Clinician / `External Health Records System` | `CareCoordinatorAgent` + `SafetyGateway` *(consent-gated report read)* | `sd13` | `ad13` | `sm03`, `sm06` |
| `UC14` | Manage Agent Policies & Audit | Onboarding & Governance | System Administrator | *Non-agentic* (`SafetyGateway`, `PolicyAndAuditLog`) | `sd14` | `ad14` | `sm06` |
| `UC15` | Confirm High-Risk Action | Shared High-Risk Gate | Caregiver | *Non-agentic gate* (`SafetyGateway`, `ConfirmationToken`, `PolicyAndAuditLog`) | `sd15` | `ad15` | `sm06`, `td05` |

## Regenerating Diagrams

```powershell
# Syntax check only
.\render.ps1 -CheckOnly

# Syntax-check and render all diagrams to SVG and PNG
.\render.ps1

# Render a specific folder only
.\render.ps1 -Folder 04_sequence -Format svg
```
