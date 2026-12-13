using TravelService as service from '../../srv/service';
using from '@sap/cds/common';

annotate service.Trips with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'tripNumber',
                Value : tripNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status_code',
                Value : status_code,
                Criticality : status.criticality,
                CriticalityRepresentation : #WithIcon,
            },
            {
                $Type : 'UI.DataField',
                Label : 'purpose',
                Value : purpose,
            },
            {
                $Type : 'UI.DataField',
                Label : 'startDate',
                Value : startDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'endDate',
                Value : endDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'isAbroad',
                Value : isAbroad,
            },
            {
                $Type : 'UI.DataField',
                Label : 'settlementCurrency_code',
                Value : settlementCurrency_code,
            },
            {
                $Type : 'UI.DataField',
                Value : employee_ID,
                Label : '{i18n>Employeeid}',
            },
            {
                $Type : 'UI.DataFieldForAction',
                Action : 'TravelService.EntityContainer/getExchangeRate',
                Label : 'getExchangeRate',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Expenses',
            ID : 'Expenses',
            Target : 'expenses/@UI.LineItem#Expenses',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'CostAssignments',
            ID : 'CostAssignments',
            Target : 'costAssignments/@UI.LineItem#CostAssignments',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Attachements',
            ID : 'Attachements',
            Target : '@UI.FieldGroup#Attachements',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'tripNumber',
            Value : tripNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'status_code',
            Value : status_code,
            Criticality : status.criticality,
            CriticalityRepresentation : #WithIcon,
        },
        {
            $Type : 'UI.DataField',
            Label : 'purpose',
            Value : purpose,
        },
        {
            $Type : 'UI.DataField',
            Label : 'startDate',
            Value : startDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'endDate',
            Value : endDate,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'TravelService.submit',
            Label : 'Submit',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'TravelService.EntityContainer/settleApproved',
            Label : 'settleApproved',
        },
    ],
    UI.HeaderInfo : {
        TypeImageUrl : 'sap-icon://flight',
        TypeName : '',
        TypeNamePlural : '',
    },
    UI.FieldGroup #Dodatek : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForActionGroup',
            Actions : [
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.approve',
                    Label : 'Approve',
                },
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.reject',
                    Label : 'Reject',
                },
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.submit',
                    Label : 'Submit',
                },
            ],
            ID : 'StatusUpdate',
            Label : 'Status Update',
        },
    ],
    UI.FieldGroup #Attachements : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : receipt,
                Label : 'receipt',
            },
        ],
    },
);

annotate service.Trips with {
    employee @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Employees',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : employee_ID,
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'employeeNumber',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'email',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Expenses with @(
    UI.LineItem #Expenses : [
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : trip.employee_ID,
            Label : 'employee_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : description,
            Label : 'description',
        },
        {
            $Type : 'UI.DataField',
            Value : amount,
            Label : 'amount',
        },
        {
            $Type : 'UI.DataField',
            Value : currency_code,
        },
        {
            $Type : 'UI.DataField',
            Value : expenseType,
            Label : 'expenseType',
        },
        {
            $Type : 'UI.DataField',
            Value : expenseDate,
            Label : 'expenseDate',
        },
    ]
);

annotate service.TripCostAssignments with @(
    UI.LineItem #CostAssignments : [
        {
            $Type : 'UI.DataField',
            Value : costCenter_ID,
            Label : 'costCenter_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : sharePercent,
            Label : 'sharePercent',
        },
        {
            $Type : 'UI.DataField',
            Value : costCenter.code,
            Label : 'code',
        },
        {
            $Type : 'UI.DataField',
            Value : costCenter.name,
            Label : 'name',
        },
        {
            $Type : 'UI.DataField',
            Value : costCenter.ID,
            Label : 'ID',
        },
    ]
);

annotate service.TripCostAssignments with {
    costCenter @Common.FieldControl : #ReadOnly
};

annotate service.Employees with {
    ID @(
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextLast,
)};

annotate service.Currencies with {
    code @(
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate service.Trips with {
    settlementCurrency @Common.ValueListWithFixedValues : true
};

annotate service.Trips with {
    status @Common.Text : status.name
};

annotate service.Trips with {
    tripNumber @Common.FieldControl : #ReadOnly
};

