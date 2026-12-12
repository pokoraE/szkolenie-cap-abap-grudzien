using {training.travel as db} from '../db/schema';

service TravelService {
    entity Trips     as projection on db.Trips;
    entity Expenses  as projection on db.Expenses;
    entity Employees as projection on db.Employees;
}
