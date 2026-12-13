using {training.travel as db} from '../db/schema';

service TravelService {
    @odata.draft.enabled
    entity Trips     as projection on db.Trips;
    @readonly
    entity Expenses  as projection on db.Expenses;
    @readonly
    entity Employees as projection on db.Employees;
    @readonly
    entity CostCenters as projection on db.CostCenters;
    entity TripCostAssignments as projection on db.TripCostAssignments;
    entity TripStatuses as projection on db.TripStatuses;
}
