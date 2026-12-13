using {training.travel as db} from '../db/schema';
using {Rate} from '../db/type';
 
service TravelService {
    @odata.draft.enabled
    entity Trips               as projection on db.Trips
        actions {
            @Common.SideEffects: {TargetProperties: ['in/status_code']}
            action submit(in: $self);
            @Common.SideEffects: {TargetProperties: ['in/status_code']}
            action approve(in: $self);
            @Common.SideEffects: {TargetProperties: ['in/status_code']}
            action reject(in: $self);
        };
 
    entity Expenses            as projection on db.Expenses;
 
    @readonly
    entity Employees           as projection on db.Employees;
 
    @readonly
    entity CostCenters         as projection on db.CostCenters;
 
    entity TripCostAssignments as projection on db.TripCostAssignments;
    entity TripStatuses        as projection on db.TripStatuses;
 
    @Common.SideEffects: {TargetEntities: ['/TravelService.EntityContainer/Trips']}
    action   settleApproved()                                                            returns Integer;
 
    function getExchangeRate(fromCurrency: String(3), toCurrency: String(3), date: Date) returns Rate;
}
 
annotate TravelService.Trips with actions {
    approve @requires: 'TripApprover';
};
 
 