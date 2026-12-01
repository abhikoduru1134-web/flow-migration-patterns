# Before / After — Conversion Notes

## Example 1: Workflow Field Update → Before-Save Flow
**Before (Workflow Rule, illustrative):** When Opportunity Stage = "Negotiation" and Amount > 0, set `Priority__c = "High"`.
**After (Before-save Record-Triggered Flow):** Trigger: Opportunity created/updated. Entry criteria: StageName = Negotiation. Assignment: `$Record.Priority__c = "High"` (before-save, no DML).
**Behavior differences to verify:** Before-save runs before validation/workflow order-of-execution differs — confirm no validation rule depends on the old value. Bulk: Flow handles bulk natively; test with 200 Opps.
**Test cases:** (1) Stage→Negotiation sets High. (2) Other stages leave Priority unchanged. (3) Bulk 200-record update succeeds. (4) No recursion errors in debug log.

## Example 2: Process Builder Alert/Create → After-Save Flow
**Before (Process Builder, illustrative):** When Opportunity Stage = "Closed Won", create follow-up Task for owner + send email alert.
**After (After-save Record-Triggered Flow):** Trigger: Opportunity updated, Stage changes to Closed Won (use "only when a record is updated to meet criteria" to avoid re-firing). Actions: Create Task (Owner = Opportunity Owner, Due +3 days via invocable business-day helper if needed), Send Email (template).
**Behavior differences to verify:** After-save has the record ID (Workflow/Process Builder timing differed). "Run only when criteria newly met" prevents duplicate Tasks on every edit — the #1 migration bug.
**Test cases:** (1) Close Won creates exactly one Task. (2) Editing a Closed Won Opp does NOT create another Task. (3) Bulk close (200) creates 200 Tasks without limits errors. (4) Email sends once per close.

## General conversion rules
- Same-record field update → **Before-save**. Related records, emails, callouts → **After-save**.
- Time-dependent Workflow actions → Scheduled Paths in Flow (re-test timing; scheduled paths behave differently across DST/time zones).
- Cross-object field updates → After-save + Update Records (never before-save across objects).
- Always copy the BA template (`migration-template.md`) per automation and get sign-off before deactivating legacy logic.
