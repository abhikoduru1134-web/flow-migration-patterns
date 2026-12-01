/**
 * Small invocable helpers for Flows — use only where Flow formulas
 * become unreadable. Example: add business days (skip Sat/Sun).
 * Keep helpers pure and bulk-safe; Flows call them per interview.
 */
public with sharing class FlowInvocableHelper {

    public class Request {
        @InvocableVariable(label='Start Date' required=true) public Date startDate;
        @InvocableVariable(label='Business Days to Add' required=true) public Integer businessDays;
    }

    public class Result {
        @InvocableVariable(label='Result Date') public Date resultDate;
    }

    @InvocableMethod(label='Add Business Days' description='Adds business days (Mon-Fri) to a date. Holidays not considered.' category='Flow Helpers')
    public static List<Result> addBusinessDays(List<Request> requests) {
        List<Result> out = new List<Result>();
        for (Request req : requests) {
            Result r = new Result();
            r.resultDate = addBusinessDays(req.startDate, req.businessDays);
            out.add(r);
        }
        return out;
    }

    @TestVisible
    static Date addBusinessDays(Date startDate, Integer businessDays) {
        if (startDate == null || businessDays == null) return startDate;
        Date d = startDate;
        Integer remaining = Math.abs(businessDays);
        Integer step = businessDays >= 0 ? 1 : -1;
        while (remaining > 0) {
            d = d.addDays(step);
            Integer dow = Math.mod(Date.newInstance(1900, 1, 7).daysBetween(d), 7); // 0=Sun..6=Sat (1900-01-07 was Sunday)
            if (dow != 0 && dow != 6) remaining--;
        }
        return d;
    }
}
