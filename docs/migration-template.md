# Automation Migration Sign-Off Template

Copy one per Workflow Rule / Process Builder being migrated. BA signs off on intent; developer signs off on implementation + tests.

## 1. Legacy automation
- Name / type (Workflow Rule | Process Builder):
- Object / trigger event:
- Criteria (exact, including "newly met" vs "every edit"):
- Actions (field updates / emails / record creates / scheduled actions):
- Active since / owner:

## 2. Business intent (BA to complete)
- In one sentence, what business outcome does this automation guarantee?
- Who is affected if it stops working for one day?
- Edge cases / exceptions (bulk loads, integrations, API updates — should it fire?):

## 3. Flow replacement (developer to complete)
- Flow name / trigger (Before-save | After-save | Scheduled):
- Entry criteria (must match §1 or explain difference):
- Actions (must match §1 or explain difference):
- Bulk behavior (200-record test result):
- Recursion / re-fire protection:
- Rollback plan (legacy automation deactivated, not deleted, until: ___):

## 4. Test evidence
- [ ] Happy path (single record)
- [ ] Negative path (criteria not met — nothing happens)
- [ ] Re-edit path (no duplicate actions)
- [ ] Bulk path (200 records)
- [ ] Integration/API update path (fires or correctly does not fire)

## 5. Sign-off
- Business Analyst (name/date):
- Developer (name/date):
- Production activation date / legacy deactivation date:
