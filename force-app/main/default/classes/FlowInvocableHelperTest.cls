@IsTest
private class FlowInvocableHelperTest {
    @IsTest
    static void skipsWeekends() {
        // Friday 2026-12-04 + 1 business day = Monday 2026-12-07
        Date friday = Date.newInstance(2026, 12, 4);
        Date result = FlowInvocableHelper.addBusinessDays(friday, 1);
        System.assertEquals(Date.newInstance(2026, 12, 7), result);
    }

    @IsTest
    static void invocableWrapperWorks() {
        FlowInvocableHelper.Request req = new FlowInvocableHelper.Request();
        req.startDate = Date.newInstance(2026, 12, 7); // Monday
        req.businessDays = 3;
        List<FlowInvocableHelper.Result> results =
            FlowInvocableHelper.addBusinessDays(new List<FlowInvocableHelper.Request>{ req });
        System.assertEquals(Date.newInstance(2026, 12, 10), results[0].resultDate); // Thursday
    }
}
