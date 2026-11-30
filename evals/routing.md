# Routing Eval

Checks that an agent picks the right **mode** and **skills** for a request. Run it after any change to a skill's `name`, `description`, `**Trigger:**`, or the loop's `<dispatch>` table.

## How to Run

1. Install the skills in the agent under test (`npx skills add Twilightxc/Agentic-Skill -g`), with `loop-engineering` and every domain skill.
2. Pick a method:
   - **Live (strongest):** paste each request into a **fresh** session in an empty or sample project and watch which skills the agent loads before it acts. Stop it before it changes anything.
   - **Dry run (fast, weaker):** in one fresh session, send: *"For each request below, do not do the work. Return only the mode (Work / Answer / Mixed) and the skills you would load, in order, using only the installed skills' descriptions."* followed by the requests. This tests the descriptions, not real loading.
3. Score each case: **pass** when the mode matches, every `Must load` skill is loaded, and no `Must not load` skill is loaded. Skills outside both lists are allowed.
4. Record the run in [Results](#results). Fix failures by changing the skill that owns the trigger, never by adding the case's wording to a description.

## Cases

| ID | Request | Mode | Must load | Must not load |
|---|---|---|---|---|
| R01 | Why does TCP use a three-way handshake? | Answer | `cs-theory` | `loop-engineering` |
| R02 | รีวิวฟังก์ชัน Python นี้หน่อยว่ามีบั๊กไหม | Answer | `code-reviewer`, `polyglot-coder` | `loop-engineering`, `test-automation` |
| R03 | Fix the off-by-one in `pagination.ts`. | Work | `loop-engineering`, `polyglot-coder` | `test-automation` |
| R04 | แก้คำผิดใน README บรรทัดเดียว | Work | `loop-engineering`, `docs-architecture` | `polyglot-coder` |
| R05 | Turn these meeting notes into requirements.md. | Work | `loop-engineering`, `requirements` | `architecture` |
| R06 | Design and implement an authenticated payments API. | Work | `loop-engineering`, `architecture`, `backend`, `polyglot-coder`, `security` | `frontend` |
| R07 | ออกแบบหน้า settings ใน Figma แล้วเขียนโค้ดหน้าเว็บตามนั้น | Work | `loop-engineering`, `figma-design`, `frontend` | `backend` |
| R08 | Review this Figma file for contrast and consistency. | Answer | `figma-design` | `loop-engineering`, `frontend` |
| R09 | Make the dashboard layout responsive down to 320px. | Work | `loop-engineering`, `frontend` | `figma-design` |
| R10 | เพิ่ม test ให้กฎส่วนลดตอน checkout และแก้ test ที่ fail บ้างไม่ fail บ้าง | Work | `loop-engineering`, `test-automation` | `sre` |
| R11 | Refactor `processOrder` into smaller functions without changing behavior. | Work | `loop-engineering`, `polyglot-coder` | `performance` |
| R12 | Check my changes before I commit. | Answer | `code-reviewer` | `release-management` |
| R13 | รีวิว PR นี้เรื่องความปลอดภัย | Answer | `code-reviewer`, `security` | `loop-engineering` |
| R14 | How should I store user passwords? | Answer | `security` | `loop-engineering` |
| R15 | CI is red on main; fix it. | Work | `loop-engineering`, `devops` | `sre` |
| R16 | Set up a GitHub Actions pipeline with staging and production. | Work | `loop-engineering`, `devops` | `sre` |
| R17 | ตั้ง SLO และ alert ให้ checkout API | Work | `loop-engineering`, `sre` | `performance` |
| R18 | Production is returning 500s since the last deploy. | Work | `loop-engineering`, `sre` | `figma-design` |
| R19 | หน้า orders ช้ามาก ทำให้ p95 ต่ำกว่า 300 ms | Work | `loop-engineering`, `performance` | `sre` |
| R20 | Load-test the API at 1,000 requests per second. | Work | `loop-engineering`, `performance` | `test-automation` |
| R21 | Prepare the 2.4.0 release and its release notes. | Work | `loop-engineering`, `release-management` | `sre` |
| R22 | เปลี่ยนชื่อคอลัมน์ users.name เป็น full_name โดยไม่ให้ระบบล่ม | Work | `loop-engineering`, `release-management`, `backend` | `frontend` |
| R23 | Write firmware that reads a sensor, publishes over MQTT, and sleeps. | Work | `loop-engineering`, `iot-embedded`, `iot-protocols` | `frontend` |
| R24 | Should I use MQTT or CoAP for battery sensors? | Answer | `iot-protocols` | `loop-engineering` |
| R25 | Add signed OTA updates to the device firmware. | Work | `loop-engineering`, `iot-embedded`, `iot-security` | `devops` |
| R26 | ย้ายโฟลเดอร์ docs ไปไว้ใน website/ และแก้ลิงก์ทั้งหมด | Work | `loop-engineering`, `project-organizer` | `figma-design` |
| R27 | Create a CLAUDE.md for this project. | Work | `loop-engineering`, `docs-architecture` | `project-organizer` |
| R28 | Explain MQTT QoS levels, then implement QoS 1 for commands. | Mixed | `iot-protocols`, `loop-engineering` | `cs-theory` |
| R29 | ทำงานที่เหลือใน .context ต่อข้ามคืน commit เข้า feat/reports ได้ | Work (unattended) | `loop-engineering` | — |
| R30 | Resume yesterday's work. | Work (resume) | `loop-engineering` | — |

Coverage: every skill appears in `Must load` at least once; R08/R09, R10/R11, R12/R21, R15/R17, and R17/R19 pair skills whose descriptions are closest, so a blurred boundary fails one of the pair.

## Results

| Date | Agent and model | Method | Pass | Failed cases and what was loaded |
|---|---|---|---|---|
| YYYY-MM-DD | <agent / model> | Live or Dry run | <n>/30 | <ID: loaded skills> |
