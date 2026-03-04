namespace complaints.srm.flow;



using {

    cuid,

    managed

} from '@sap/cds/common';



using { Attachments } from '@cap-js/attachments';





entity ApprovalConfig : cuid, managed {

    approverId   : String(50);

    approverName : String(100);

    approverDept : String(100);



    processType  : String(50); // ProccessType

    level        : Integer; // Logical level

    sequence     : Integer; // Execution order

    role         : String(100); // Role Collection name

    department   : String(100);

    minAmount    : Decimal(15, 2);

    maxAmount    : Decimal(15, 2);

    isActive     : Boolean default true;

}



@odata.draft.enabled

entity Complaint : cuid, managed {

    rfxId            : String(50); // RFx reference from backend

    rfxDescription   : String(255); // From backend

    supplierId       : String(50); // From backend

    supplierName     : String(255); // From backend



    processType      : String(50); // To match ApprovalConfig



    amount           : Decimal(15, 2);

    currency         : String(5);



    justification    : LargeString; // User input

    correctiveAction : LargeString; // User input

    status           : String(30); // Draft / Submitted / Approved / Rejected



      fileattachments      : Composition of many FileAttachments

                           on fileattachments.parent = $self;

 attachments : Composition of many Attachments ;

}





entity FileAttachments : cuid, managed {

 



    content  : LargeBinary   @Core.MediaType:fileType

    @Core.ContentDisposition.Filename: fileName;

    @Core.AcceptableMediaTypes : [

        'application/pdf',

        'text/planin',

        'text/csv'

    ]



    parent   : Association to Complaint;



    fileName : String;

    fileType : String(100) @Core.IsMediaType;



    objectId : String(255); // OpenText ID or local ID





}