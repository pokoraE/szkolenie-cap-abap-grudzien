using {cuid} from '@sap/cds/common';
using {Amount, Rate} from './type';


namespace training.travel;

entity Trips : cuid {

    tripNumber         : Integer;
    status             : String;
    employee           : String;
    purpose            : String(200);
    startDate          : Date;
    endDate            : Date;
    isAbroad           : Boolean default false;
    settlementCurrency : String(3) default 'PLN';
}

entity Expenses : cuid {
    tripNumber         : Integer;
    status             : String;
    employee           : String;
    purpose            : String(200);
    startDate          : Date;
    endDate            : Date;
    isAbroad           : Boolean default false;
    settlementCurrency : String(3) default 'PLN';

}
