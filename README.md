# WIA2002 Software Modelling — INGAT System UML Diagram Suite

Clean, academic-report-ready PlantUML source suite and rendered outputs (`SVG` and `PNG`) for **INGAT: Agentic Brain-Health Companion & Caregiver Co-pilot**, aligned to the **INGAT System Project Description (SPD)**, **University of Malaya WIA2002 Software Modelling**, **UML 2.5**, and **2026 Agentic AI + Model Context Protocol (MCP)** standards.

All diagrams share a cohesive colour palette (`#1B365D` primary navy, `skinparam shadowing false`, `Arial` font) and trace strictly to a single **Master Use Case Diagram** (`15` use cases, `5` modules, `7` external actors: `5` human + `2` `<<system>>` actors).

## Canonical Naming Standard

- **3 AI Agents (`<<agent>>`, internal):** `CompanionAgent`, `CareCoordinatorAgent`, `SafeReturnAgent`
- **Deterministic Controller (`<<control>>`):** `OnboardingAuthController` (non-agentic onboarding, MFA login via Keycloak OAuth 2.0 / OIDC / MyDigital ID & consent)
- **Safety & MCP Infrastructure:** `SafetyGateway` (7-check zero-trust pipeline on every MCP call), `MCPClient`, `ClinicBookingMCP`, `CognitiveHealthRecordsMCP`, `HomeIoTSafetyMCP`
- **External Systems (`<<system>>`):** `Home IoT & INGAT Band`, `Memory Clinic System` *(cognitive health records reside internally on `CognitiveHealthRecordsMCP`)*

## Single Source of Truth (SPD Tables 5.1, 5.2 & 5.3)

- **External Actors (7):**
  - Human (`5`): `Caregiver`, `Care Recipient`, `Clinician`, `Vetted Volunteer`, `System Administrator`
  - External Systems via MCP (`2`, `<<system>>`): `Home IoT & INGAT Band`, `Memory Clinic System`
- **Modules & Use Cases (15):**
  1. **Onboarding & Governance:** `UC01 Register Household`, `UC02 Log In` *(MFA + lock after max attempts)*, `UC03 Manage Consent`, `UC14 Manage Agent Policies & Audit`
  2. **Daily Companion:** `UC04 Conduct Daily Check-in` (`<<agent-driven>>`), `UC05 Play Cognitive Game` (`<<extend>>` `UC04`)
  3. **Cognitive Care & Clinical:** `UC06 Analyse Cognitive Trend` (`<<agent-driven>>`), `UC07 Book Memory Screening` (`<<agent-driven>>`, `<<include>>` `UC15`), `UC08 Manage Medication`, `UC09 Receive Weekly Report` (`<<agent-driven>>`), `UC13 Review Patient Report`
  4. **Wandering & Safe-Return:** `UC10 Detect Wandering` (`<<agent-driven>>`), `UC11 Coordinate Search` (`<<agent-driven>>`, `<<extend>>` `UC10`, `<<extend>>` from `UC15`), `UC12 Respond to Search Request`
  5. **Shared High-Risk Gate:** `UC15 Confirm High-Risk Action` *(token issued only after approval; consumed once at execution; pre-consent may replace a token **only** for `alert_volunteers`)*
- **MCP Servers, Tools & Resources (3 servers, 20 tools, 9 resources — SPD Table 5.2):**
  - **`ClinicBookingMCP`** (4 tools, 2 resources): `find_slots` [Low], `book_appointment` [High], `reschedule_appointment` [High], `cancel_appointment` [High]; `clinic://directory` [RO], `clinic://appointments/{id}` [RO]
  - **`CognitiveHealthRecordsMCP`** (8 tools, 4 resources): `start_session` [Med], `record_assessment` [Med], `get_baseline` [Low], `get_cognitive_trend` [Low], `get_medication_plan` [Low], `log_medication_event` [Med], `generate_weekly_report` [Med], `share_report_with_clinic` [High]; `records://recipients/{id}/profile` [RO], `records://recipients/{id}/assessments` [RO], `records://recipients/{id}/medication-plan` [RO], `records://recipients/{id}/consents` [RO — Safety Gateway]
  - **`HomeIoTSafetyMCP`** (8 tools, 3 resources): `get_device_events` [Low], `get_current_location` [Low-Inc], `get_routine_model` [Low — Digital Twin], `play_audio` [Med], `notify_caregiver` [Med], `alert_volunteers` [High — max 1x/incident], `create_police_report_pack` [High — interactive family confirmation + 999 guidance, never auto-contacts police], `close_incident` [Med — only when confirmed safe]; `iot://households/{id}/devices` [RO], `iot://recipients/{id}/geofence` [RO], `iot://incidents/{id}` [RO]
- **Agent-to-Agent Event Bus Messages (SPD Table 5.3):**
  - `AssessmentReady`: `CompanionAgent` → `CareCoordinatorAgent`
  - `RiskPhraseDetected`: `CompanionAgent` → `CareCoordinatorAgent`
  - `WanderingRiskRaised`: `CareCoordinatorAgent` → `SafeReturnAgent`
  - `IncidentClosed`: `SafeReturnAgent` → `CareCoordinatorAgent`
- **Key Timing & Safety SLAs (anchored at `T+0s` door-open for wandering):**
  - `UC04`: Voice reply `<= 2s` (`td01`); risk phrase halts check-in, alerts family (`RiskPhraseDetected`), and shows emergency hotlines
  - `UC10`: Wandering detection `<= 90s` from door-open using Digital Twin routine model (`td02`)
  - `UC11`: Parallel `play_audio` + `notify_caregiver` (`<= 120s` from door-open); `alert_volunteers` at most once per incident (`<= 300s` from door-open if no response and pre-consented); `create_police_report_pack` always requires interactive `UC15` confirmation + 999 guidance; incident closes **only** when confirmed safe (`td03`)
  - `UC07`: Screening approval expiry `24h` (`@4` → `@28`); no token issued if declined/expired (`td04`)
  - `UC15`: Single-use token issued **only after** approval and consumed **once at tool execution**; immutable audit anchoring (`td05`)

## Diagram Suite Overview (64 Diagrams: 49 Core + 15 Mini UC Views)

| Folder | Diagram Type | Count | Standard Applied |
| :--- | :--- | :---: | :--- |
| [`diagrams/01_context/`](diagrams/01_context/) | Context Diagram (DFD Level-0) | **1** | Central `INGAT System` bubble + 7 external entities matching Master UC (`5` human + `Home IoT & INGAT Band` + `Memory Clinic System`) |
| [`diagrams/02_use_case/`](diagrams/02_use_case/) | Master Use Case Diagram | **1** | 5 module packages, 15 UCs (`6` `<<agent-driven>>`), 7 external actors (`2` `<<system>>`), `UC11 <<extend>> UC10`, `UC05 <<extend>> UC04`, `UC07 <<include>> UC15`, `UC15 <<extend>> UC11` |
| [`diagrams/02_use_case/uc_desc/`](diagrams/02_use_case/uc_desc/) | Per-UC Mini Use Case Diagrams | **15** | Standalone mini diagram per `UC01`–`UC15` matching Master UC stereotypes, relationships & secondary actors |
| [`diagrams/03_class/`](diagrams/03_class/) | Unified Class Diagram | **1** | Complete BCE + Agentic AI + `MCPClient` + 3 concrete MCP servers (all 20 tools & 9 resources) + state-machine methods |
| [`diagrams/04_sequence/`](diagrams/04_sequence/) | Sequence Diagrams | **15** | Every MCP call passes `SafetyGateway` (7-check) before `MCPClient` → MCP server (may exceed 6 lifelines); Table 5.3 agent messages & internal operations explicitly distinguished |
| [`diagrams/05_activity/`](diagrams/05_activity/) | Activity Diagrams (Swimlane) | **15** | Swimlane flows aligned with sequence/state diagrams; `ad11` enforces parallel alert/prompt, max-1x volunteer broadcast (no retry loop), interactive police confirmation, and close-only-when-safe |
| [`diagrams/06_iod/`](diagrams/06_iod/) | System-Level Interaction Overview Diagram | **1** | Canonical `06_interaction_overview.puml` linking `sd01`–`sd15` with concurrent care & wandering monitoring, single `UC15` call in `UC07`, check-in-only risk halt, caregiver-handles-it & declined paths, and Table 5.3 messages |
| [`diagrams/07_state/`](diagrams/07_state/) | State Machine Diagrams | **8** | `HouseholdAccount`, `CompanionSession`, `CognitiveAssessment`, `ScreeningAppointment`, `WanderingIncident`, `SafetyGateway` (`TokenIssued` → consumed once at execution), `INGATBand`, and `Agent` |
| [`diagrams/08_timing/`](diagrams/08_timing/) | Timing Diagrams | **5** | `UC04` (`<= 2s`), `UC10` (`<= 90s` from door-open), `UC11` (`<= 90s` detect, `<= 120s` caregiver alert, `<= 300s` volunteer broadcast once), `UC07` (`24h` expiry), `UC15` (`None` → `Issued` on approval → `Consumed` at execution) |
| [`diagrams/09_deployment/`](diagrams/09_deployment/) | Component & Deployment Diagrams | **2** | `08_component_diagram.puml` (MCP servers **provide** `ICB`/`ICR`/`IHS`, `MCPClient` requires; zero bypass around `SafetyGateway`) & `09_deployment.puml` (5 nodes including Keycloak IdP) |
| **Total** | | **64** | Every `.puml` verified and rendered to `output/svg/` and `output/png/` |

## Traceability Matrix (`UC01`–`UC15`)

| UC | Use Case | Module | Actors (Primary / Secondary `<<system>>`) | Agent(s) / SPD MCP Tools, Resources & Internal Ops | SD | AD | SM / TD |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `UC01` | Register Household | Onboarding & Governance | Caregiver / `Home IoT & INGAT Band` | *Non-agentic* (`OnboardingAuthController`) | `sd01` | `ad01` | `sm01`, `sm07` |
| `UC02` | Log In | Onboarding & Governance | All 5 human actors | *Non-agentic* (`OnboardingAuthController`, MFA via Keycloak OAuth 2.0 / OIDC / MyDigital ID; lock after max attempts) | `sd02` | `ad02` | `sm01` |
| `UC03` | Manage Consent | Onboarding & Governance | Caregiver | *Non-agentic* (`OnboardingAuthController`, `SafetyGateway`) | `sd03` | `ad03` | `sm06` |
| `UC04` | Conduct Daily Check-in `<<agent-driven>>` | Daily Companion | Care Recipient | `CompanionAgent` → `SafetyGateway` → `CognitiveHealthRecordsMCP` (`start_session` [Med], `record_assessment` [Med] after game); speech biomarkers; `RiskPhraseDetected` & `AssessmentReady` | `sd04` | `ad04` | `sm02`, `sm08`, `td01` |
| `UC05` | Play Cognitive Game | Daily Companion | Care Recipient | `CompanionAgent` *(extension of `UC04`, returns score; `UC04` saves & completes session once)* | `sd05` | `ad05` | `sm02` |
| `UC06` | Analyse Cognitive Trend `<<agent-driven>>` | Cognitive Care & Clinical | Caregiver | `CareCoordinatorAgent` → `SafetyGateway` (`records://recipients/{id}/consents` [RO]) → `CognitiveHealthRecordsMCP` (`records://recipients/{id}/assessments` [RO], `get_baseline` [Low], `get_cognitive_trend` [Low]); internal `flagDrift()`, `saveTrendSummary()`; `WanderingRiskRaised` | `sd06` | `ad06` | `sm03`, `sm08` |
| `UC07` | Book Memory Screening `<<agent-driven>>` | Cognitive Care & Clinical | Caregiver / `Memory Clinic System` | `CareCoordinatorAgent` → `SafetyGateway` → `ClinicBookingMCP` (`find_slots` [Low], `book_appointment` [High via `UC15`], `reschedule_appointment` [High via `UC15`], `cancel_appointment` [High via `UC15`], `clinic://directory` [RO], `clinic://appointments/{id}` [RO]) + `CognitiveHealthRecordsMCP` (`share_report_with_clinic` [High via `UC15`]) | `sd07` | `ad07` | `sm04`, `sm06`, `sm08`, `td04` |
| `UC08` | Manage Medication | Cognitive Care & Clinical | Caregiver, Care Recipient | `CareCoordinatorAgent` → `SafetyGateway` → `CognitiveHealthRecordsMCP` (`get_medication_plan` [Low], `log_medication_event` [Med], `records://recipients/{id}/medication-plan` [RO]) | `sd08` | `ad08` | — |
| `UC09` | Receive Weekly Report `<<agent-driven>>` | Cognitive Care & Clinical | Caregiver | `CareCoordinatorAgent` → `SafetyGateway` (`records://recipients/{id}/consents` [RO]) → `CognitiveHealthRecordsMCP` (`records://recipients/{id}/assessments` [RO], `get_cognitive_trend` [Low], `generate_weekly_report` [Med]); internal `fetchReport()`, `exportPdf()` | `sd09` | `ad09` | `sm03`, `sm08` |
| `UC10` | Detect Wandering `<<agent-driven>>` | Wandering & Safe-Return | `Home IoT & INGAT Band` | `SafeReturnAgent` → `SafetyGateway` → `HomeIoTSafetyMCP` (`get_device_events` [Low], `get_current_location` [Low-Inc], `get_routine_model` [Low — Digital Twin], `iot://recipients/{id}/geofence` [RO], `iot://households/{id}/devices` [RO]); internal `activateAlertState()` | `sd10` | `ad10` | `sm05`, `sm07`, `sm08`, `td02` |
| `UC11` | Coordinate Search `<<agent-driven>>` | Wandering & Safe-Return | Caregiver, Vetted Volunteer | `SafeReturnAgent` (`<<extend>>` `UC10`) → `SafetyGateway` → `HomeIoTSafetyMCP` (parallel `play_audio` [Med] + `notify_caregiver` [Med], `alert_volunteers` [High, max 1x], `create_police_report_pack` [High, interactive `UC15` + 999], `close_incident` [Med, only when safe]); `IncidentClosed` | `sd11` | `ad11` | `sm05`, `sm06`, `sm08`, `td03` |
| `UC12` | Respond to Search Request | Wandering & Safe-Return | Vetted Volunteer | `SafeReturnAgent` *(volunteer response handling & location revocation on `WanderingIncident`)* | `sd12` | `ad12` | `sm05` |
| `UC13` | Review Patient Report | Cognitive Care & Clinical | Clinician | `CareCoordinatorAgent` + `SafetyGateway` *(consent-gated read)*; internal `recordScreeningOutcome()` (FR-13) | `sd13` | `ad13` | `sm03`, `sm04`, `sm06` |
| `UC14` | Manage Agent Policies & Audit | Onboarding & Governance | System Administrator | *Non-agentic* (`SafetyGateway`, `PolicyAndAuditLog`) | `sd14` | `ad14` | `sm06` |
| `UC15` | Confirm High-Risk Action | Shared High-Risk Gate | Caregiver | *Non-agentic gate* (`SafetyGateway`, `ConfirmationToken`, `PolicyAndAuditLog`); issues token only after approval, consumed once at execution | `sd15` | `ad15` | `sm06`, `td05` |

## Regenerating Diagrams

```powershell
# Syntax check only
.\render.ps1 -CheckOnly

# Syntax-check and render all diagrams to SVG and PNG
.\render.ps1

# Render a specific folder only
.\render.ps1 -Folder 04_sequence -Format svg
```
