using {cuid, managed, sap.common.CodeList, Currency} from '@sap/cds/common';
using {Amount, Rate, Percent, ExpenseType} from './type';

namespace training.travel;

entity TripStatuses : CodeList {
    key code : String(1);
    criticality : Integer;
}
entity CostCenters : cuid {
    code : String(10);
    name : String(60);
}
entity TripCostAssignments : cuid, managed {
    trip         : Association to Trips;
    costCenter   : Association to CostCenters;
    sharePercent : Percent;
}
@assert.unique.tripNumber: [tripNumber]
entity Trips : cuid, managed {
    tripNumber         : Integer;
    status             : Association to TripStatuses default 'D';
    employee           : Association to Employees;
    purpose            : String(200);
    startDate          : Date;
    endDate            : Date;
    isAbroad           : Boolean default false;
    settlementCurrency : Currency;
    expenses           : Composition of many Expenses
                             on expenses.trip = $self;
    costAssignments    : Composition of many TripCostAssignments
                             on costAssignments.trip = $self;
}
entity Expenses : cuid, managed {
    expenseDate  : Date @mandatory;
    expenseType  : ExpenseType default 'Other' @assert.range;
    description  : String(120);
    amount       : Amount;
    currency     : Currency;
    exchangeRate : Rate;
    amountLocal  : Amount;
    trip         : Association to Trips
}

entity Employees : cuid, managed {
    employeeNumber : String(10);
    name           : String(80);
    email          : String(120);
    trips          : Association to many Trips
                         on trips.employee = $self;
}
