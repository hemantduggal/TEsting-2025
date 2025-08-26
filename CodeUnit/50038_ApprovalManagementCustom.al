codeunit 50038 "Approval Management Custom"
{
    trigger OnRun()
    begin

    end;

    ///Gen. Journal Line

    [IntegrationEvent(false, false)]
    procedure OnSendGLForApproval(Var GL: Record "Gen. Journal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelGLForApproval(Var GL: Record "Gen. Journal Line")
    begin
    end;

    procedure CheckGLApprovalsWorkflowEnabled(var GL: Record "Gen. Journal Line"): Boolean
    begin
        IF NOT WorkflowManagement.CanExecuteWorkflow(GL, Subscriber_CU.RunWorkflowOnSendGLDocForApprovalCode) then
            ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;


    //GL

    ///Gen. Journal Line

    [IntegrationEvent(false, false)]
    procedure OnSendBUDBATCHForApproval(Var BUDBATCH: Record "Reallocation Batch")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelBUDBATCHForApproval(Var BUDBATCH: Record "Reallocation Batch")
    begin
    end;

    procedure CheckBUDBATCHApprovalsWorkflowEnabled(Var BUDBATCH: Record "Reallocation Batch"): Boolean
    begin
        IF NOT WorkflowManagement.CanExecuteWorkflow(BUDBATCH, Subscriber_CU.RunWorkflowOnSendBUDBATCHDocForApprovalCode) then
            ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;


    //GL

    ///Gen. Journal Line

    // [IntegrationEvent(false, false)]
    procedure OnSendBudgetForApproval(Var bud: Record "Reallocation Batch")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelBudgetForApproval(Var bud: Record "Reallocation Batch")
    begin
    end;

    procedure CheckBudgetApprovalsWorkflowEnabled(Var bud: Record "Reallocation Batch"): Boolean
    begin
        IF NOT WorkflowManagement.CanExecuteWorkflow(bud, Subscriber_CU.RunWorkflowOnSendBudgetDocForApprovalCode) then
            ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;


    //GL




    //start requisition code 
    [IntegrationEvent(false, false)]
    procedure OnSendRequisitionForApproval(Var Requisitionmaster: Record "Requisition Header")
    begin

    end;

    procedure OnSendPurchRequisitionForApproval(Var Requisitionmaster: Record "purchase Requisition Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelRequisitionForApproval(Var RequisitionMaster: Record "Requisition Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelRequisitionMasterForApproval(Var RequisitionMaster: Record "Requisition Header")
    begin
    end;

    procedure OnCancelPurchRequisitionMasterForApproval(Var RequisitionMaster: Record "purchase Requisition Header")
    begin
    end;

    procedure CheckRequisitionApprovalsWorkflowEnabled(var RequisitionMaster: Record "Requisition Header"): Boolean
    begin
        IF NOT WorkflowManagement.CanExecuteWorkflow(RequisitionMaster, Subscriber_CU.RunWorkflowOnSendRequisitionDocForApprovalCode) then
            ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;
    ////end requsition code
    procedure CheckpurchRequisitionApprovalsWorkflowEnabled(var RequisitionMaster: Record "purchase Requisition Header"): Boolean
    begin
        IF NOT WorkflowManagement.CanExecuteWorkflow(RequisitionMaster, Subscriber_CU.RunWorkflowOnSendRequisitionDocForApprovalCode) then
            ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    //start Bank Acc  code 

    [IntegrationEvent(false, false)]
    procedure OnSendVendorBankAccForApproval(Var VendBankAcc: Record "Vendor Bank Account")
    begin
    end;



    [IntegrationEvent(false, false)]
    procedure OnCancelVendorBankAccForApproval(Var VendBankAcc: Record "Vendor Bank Account")
    begin
    end;

    procedure CheckVendorBankAccApprovalsWorkflowEnabled(Var VendBankAcc: Record "Vendor Bank Account"): Boolean
    begin
        IF NOT WorkflowManagement.CanExecuteWorkflow(VendBankAcc, Subscriber_CU.RunWorkflowOnSendVendorBankAccDocForApprovalCode) then
            ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    ////end Bank Acc code



    ///////////////

    [IntegrationEvent(false, false)]
    procedure OnSendGLBudNameForApproval(Var GLBudName: Record "G/L Budget Name")
    begin
    end;



    [IntegrationEvent(false, false)]
    procedure OnCancelGLBudNameForApproval(Var GLBudName: Record "G/L Budget Name")
    begin
    end;

    procedure CheckGLBudNameApprovalsWorkflowEnabled(Var GLBudName: Record "G/L Budget Name"): Boolean
    begin
        IF NOT WorkflowManagement.CanExecuteWorkflow(GLBudName, Subscriber_CU.RunWorkflowOnSendGLBudNameDocForApprovalCode) then
            ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;




    /// //////////
    [IntegrationEvent(false, false)]
    procedure OnSendPMForApproval(Var PM: Record PCN)
    begin
    end;



    [IntegrationEvent(false, false)]
    procedure OnCancelPMForApproval(Var PM: Record PCN)
    begin
    end;

    procedure CheckPMApprovalsWorkflowEnabled(Var PM: Record PCN): Boolean
    begin
        IF WorkflowManagement.CanExecuteWorkflow(pm, Subscriber_CU.RunWorkflowOnSendPMDocForApprovalCode) then
            ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;



    var
        myInt: Integer;
        NoWorkflowEnabledErr: TextConst ENU = 'This record is not supported by related approval workflow.';
        WorkflowManagement: Codeunit "Workflow Management";
        Subscriber_CU: Codeunit 50035;
        work: Codeunit "Record Restriction Mgt.";



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', true, true)]
    local procedure OnPopulateApprovalEntryArgument(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry")
    var


        GL: Record "Gen. Journal Line";
        pm: record PCN;
        bud: record "Reallocation Batch";


    begin
        case RecRef.Number of
            Database::"Gen. Journal Line":
                begin
                    RecRef.SetTable(GL);
                    // ApprovalEntryArgument.Amount := GL.Budget;
                    // ApprovalEntryArgument."Service Item Group" := GL."Service Item Group";
                    ApprovalEntryArgument."Document No." := GL."Document No.";
                    // ApprovalEntryArgument."Start Date" := GL."start Date";
                    // ApprovalEntryArgument."End Date" := GL."End date";
                    //   Message('%1..%2', ApprovalEntryArgument."Start Date", ."start Date");
                end;
            Database::"Reallocation Batch":
                begin
                    recref.SetTable(bud);
                    ApprovalEntryArgument."Document No." := bud.BatchName;
                end;
            Database::pcn:
                begin
                    RecRef.SetTable(PM);
                    // ApprovalEntryArgument.Amount := GL.Budget;
                    // ApprovalEntryArgument."Service Item Group" := GL."Service Item Group";
                    ApprovalEntryArgument."Document No." := pm."Project No";
                    // ApprovalEntryArgument."Start Date" := GL."start Date";
                    // ApprovalEntryArgument."End Date" := GL."End date";
                    //   Message('%1..%2', ApprovalEntryArgument."Start Date", ."start Date");
                end;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnBeforeApprovalEntryInsert', '', true, true)]
    local procedure "Approvals Mgmt._OnBeforeApprovalEntryInsert"
   (
       var ApprovalEntry: Record "Approval Entry";
       ApprovalEntryArgument: Record "Approval Entry"
   )
    begin
        ApprovalEntry."Document No." := ApprovalEntryArgument."Document No.";
        //ApprovalEntry  ApprovalEntryArgument."Document No." := FixedAssetrec."Service Item Group";
        // ApprovalEntry."Start Date" := ApprovalEntryArgument."start Date";
        // ApprovalEntry."End Date" := ApprovalEntryArgument."End date";
    end;

}
