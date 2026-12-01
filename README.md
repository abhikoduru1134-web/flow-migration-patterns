# Flow Migration Patterns

Workflow Rules / Process Builder → Flow migration examples with a Business Analyst sign-off template. Sanitized portfolio code — all field/stage names are generic. No client automation logic is included.

## Problem
Salesforce retired Workflow Rules and Process Builder. Orgs that lift-and-shift without documenting intent end up with Flows nobody can maintain — and subtle behavior changes (timing, recursion, bulk handling) that surface as production incidents. Migration needs before/after pairs plus sign-off, not just rebuilt logic.

## Architecture
Two canonical conversions cover most legacy automation:
- **Field update → Before-save Record-Triggered Flow** (`Opportunity_Before_FieldUpdate`) — same-record field changes run before save: faster, no extra DML, no recursion risk from update loops.
- **Alert / create record → After-save Record-Triggered Flow** (`Opportunity_After_Alert`) — emails, Tasks, and related-record creation run after save, where IDs exist and related records can be created safely.
- **FlowInvocableHelper** (Apex) — small invocable for logic Flows can't express cleanly (e.g., business-day math), with tests. Use sparingly: Flow first, Apex only where needed.

```
force-app/main/default/
  flows/    Before-save field update, After-save alert/create
  classes/  FlowInvocableHelper (+ test)
docs/
  before-after.md         Side-by-side conversion notes
  migration-template.md   BA sign-off template (copy per automation)
```

## Decisions
- **Before-save for same-record updates, after-save for everything else.** This single rule prevents most migration defects (extra DML, missing IDs, recursion).
- **Document intent before rebuilding:** every automation gets a one-page template (trigger, criteria, actions, bulk behavior, rollback) signed off by a BA. The Flow is the implementation; the template is the contract.
- **Bulk-test every Flow:** legacy tools hid bulk behavior; Flows must be tested with 200-record loads in sandbox before production.
- **Deactivate, don't delete (at first):** keep legacy automation inactive-but-present for one release cycle as rollback, then remove.

## How to deploy
```bash
sf project deploy start --source-dir force-app --target-org <your-sandbox>
# Open each Flow in Flow Builder, verify trigger/object/fields against your org, activate in sandbox first.
# Run bulk tests (200 records) before production activation. Deactivate legacy equivalents only after sign-off.
```

## Test notes
```bash
sf apex run test --target-org <your-sandbox> --code-coverage --result-format human
```
Apex helper is unit-tested. Flows are tested manually in Flow Builder Debug + sandbox bulk loads (no Apex test can prove Flow behavior). Test cases per Flow are listed in `docs/before-after.md`.

## Resume pattern shown (genericized)
Enterprise migration off Workflow Rules/Process Builder: documented existing logic for BA sign-off, rebuilt with before-triggered Flows for field updates and after-triggered Flows for alerts/record creation. All criteria, stages, and messages have been genericized.
