using ApprovalService as service from '../../srv/complaints';
annotate service.complaints with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'rfxId',
                Value : rfxId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'rfxDescription',
                Value : rfxDescription,
            },
            {
                $Type : 'UI.DataField',
                Label : 'supplierId',
                Value : supplierId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'supplierName',
                Value : supplierName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'processType',
                Value : processType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'amount',
                Value : amount,
            },
            {
                $Type : 'UI.DataField',
                Label : 'currency',
                Value : currency,
            },
            {
                $Type : 'UI.DataField',
                Label : 'justification',
                Value : justification,
            },
            {
                $Type : 'UI.DataField',
                Label : 'correctiveAction',
                Value : correctiveAction,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status',
                Value : status,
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
            Label : 'FileAttachments',
            ID : 'FileAttachments',
            Target : 'fileattachments/@UI.LineItem#FileAttachments',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'rfxId',
            Value : rfxId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'rfxDescription',
            Value : rfxDescription,
        },
        {
            $Type : 'UI.DataField',
            Label : 'supplierId',
            Value : supplierId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'supplierName',
            Value : supplierName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'processType',
            Value : processType,
        },
    ],
);

annotate service.fileattachments with @(
    UI.LineItem #FileAttachments : [
    ]
);

