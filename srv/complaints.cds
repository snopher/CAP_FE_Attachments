using {complaints.srm.flow as db} from '../db/schema';



service ApprovalService {



    @readonly

    entity ApprovalConfigs as projection on db.ApprovalConfig;



    action getApprovers(processType: String,

                        department: String,

                        amount: Decimal(15, 2)) returns array of ApprovalConfigs;



    @odata.draft.enabled

    entity complaints      as projection on db.Complaint;

    entity fileattachments as projection on db.FileAttachments;

   

   





}



annotate ApprovalService.complaints with @odata.draft.enabled;

