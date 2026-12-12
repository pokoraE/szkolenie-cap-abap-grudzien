using {training.travel as db} from '../db/schema';

service TravelService {
    entity Trips     as projection on db.Trips;
    entity Expenses  as projection on db.Expenses;
    entity Employees as projection on db.Employees;
    entity CostCenters as projection on db.CostCenters;
    entity TripCostAssignments as projection on db.TripCostAssignments;
    entity TripStatuses as projection on db.TripStatuses;
}
