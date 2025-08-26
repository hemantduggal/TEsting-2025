codeunit 50042 "Workflow Response HandlingExt"
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', true, true)]
    local procedure OnOpenDocument(RecRef: RecordRef; Var Handled: Boolean)
    var
        BudgetMaster: Record "Requisition Header";
        VendBankAcc: Record "Vendor Bank Account";
        GLBudName: Record "G/L Budget Name";
        ItemJournal: Record "Item Journal Line";
        gl: record "Gen. Journal Line";
        Pm: record PCN;
        bud: record "Reallocation Batch";
    begin
        case RecRef.Number of
            DATABASE::"Requisition Header":
                begin
                    RecRef.SetTable(BudgetMaster);
                    BudgetMaster.Status := BudgetMaster.Status::Open;
                    BudgetMaster.Modify();
                    Handled := true;
                end;
            Database::"Reallocation Batch":
                begin
                    recref.SetTable(bud);
                    bud."Status" := bud."Status"::Open;
                    bud.Modify();
                    Handled := true;
                end;
            DATABASE::"Vendor Bank Account":
                begin
                    RecRef.SetTable(VendBankAcc);
                    VendBankAcc.Status := VendBankAcc.Status::Open;
                    VendBankAcc.Modify();
                    Handled := true;
                end;
            DATABASE::"G/L Budget Name":
                begin
                    RecRef.SetTable(GLBudName);
                    GLBudName."Budget Status" := GLBudName."Budget Status"::"Initial Budget";
                    GLBudName.Modify();
                    Handled := true;
                end;

            DATABASE::"Gen. Journal Line":
                begin
                    RecRef.SetTable(GL);
                    GL."FAGL Status" := GL."FAGL Status"::Open;
                    gl.Modify();
                    Handled := true;
                end;
            DATABASE::PCN:
                begin
                    RecRef.SetTable(pm);
                    pm."Status" := pm."Status"::Open;
                    pm.Modify();
                    Handled := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', true, true)]
    local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        BudgetMaster: Record "Requisition Header";
        BaseCalenderChange_Rec: Record "Base Calendar Change";
        VendBankAcc: Record "Vendor Bank Account";
        GLBudName: Record "G/L Budget Name";
        gl: record "Gen. Journal Line";
        Pm: record PCN;
        bud: record "Reallocation Batch";
    begin
        case RecRef.Number of
            DATABASE::"Requisition Header":
                begin
                    RecRef.SetTable(BudgetMaster);
                    BudgetMaster.Status := BudgetMaster.Status::Approved;
                    BudgetMaster.Modify();
                    Handled := true;
                end;
            Database::"Reallocation Batch":
                begin
                    recref.SetTable(bud);
                    bud."Status" := bud.Status::Approved;
                    bud.Modify();
                    Handled := true;
                end;

            DATABASE::"Vendor Bank Account":
                begin
                    RecRef.SetTable(VendBankAcc);
                    VendBankAcc.Status := VendBankAcc.Status::Released;
                    VendBankAcc.Modify();
                    Handled := true;
                end;
            DATABASE::"Gen. Journal Line":
                begin
                    RecRef.SetTable(gl);
                    gl."FAGL Status" := gl."FAGL Status"::Approved;
                    gl.Modify();
                    Handled := true;
                end;
            DATABASE::"G/L Budget Name":
                begin
                    RecRef.SetTable(GLBudName);
                    GLBudName."Budget Status" := GLBudName."Budget Status"::"Final Budget";
                    GLBudName.Modify();
                    Handled := true;
                end;
            DATABASE::PCN:
                begin
                    RecRef.SetTable(pm);
                    pm."Status" := Pm."Status"::Approved;
                    pm.Modify();
                    Handled := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsePredecessorsToLibrary', '', true, true)]
    local procedure OnAddWorkflowResponsePredecessorsToLibrary(ResponseFunctionName: Code[128])
    var
        WorkflowResponseHandling: Codeunit "Workflow Response Handling"; //1521;
        WorkflowEventHandlingCust: Codeunit 50035; // 50112;
    begin
        case ResponseFunctionName of
            WorkflowResponseHandling.SetStatusToPendingApprovalCode:
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendRequisitionDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendVendorBankAccDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendGLBudNameDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendGLDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendPMDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendBudgetDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendBudBATCHDocForApprovalCode);
                end;
            WorkflowResponseHandling.CreateApprovalRequestsCode():
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode(), WorkflowEventHandlingCust.RunWorkflowOnSendBudgetDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode(), WorkflowEventHandlingCust.RunWorkflowOnSendBUDBATCHDocForApprovalCode);

                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode(), WorkflowEventHandlingCust.RunWorkflowOnSendRequisitionDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnSendVendorBankAccDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnSendGLBudNameDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnSendGLDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnSendPMDocForApprovalCode);

                end;

            WorkflowResponseHandling.SendApprovalRequestForApprovalCode:
                begin
                    //                     WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandlingCust.                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CreateApprovalRequestsCode(), WorkflowEventHandlingCust.RunWorkflowOnSendBUDBATCHDocForApprovalCode);
                    // );
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendBUDBATCHDocForApprovalCode);

                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendRequisitionDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendVendorBankAccDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendGLBudNameDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendGLDocForApprovalCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendPMDocForApprovalCode);

                end;
            WorkflowResponseHandling.CancelAllApprovalRequestsCode:
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnCancelBudgetApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnCancelBUDBATCHApprovalRequestCode);

                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnCancelRequisitionMasterApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnCancelVendorBankAccApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnCancelGLBudNameApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnCancelGLApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnCancelPMApprovalRequestCode);

                end;
            WorkflowResponseHandling.OpenDocumentCode:
                begin
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandlingCust.RunWorkflowOnCancelRequisitionApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandlingCust.RunWorkflowOnCancelVendorBankAccApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandlingCust.RunWorkflowOnCancelGLBudNameApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandlingCust.RunWorkflowOnCancelGLApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandlingCust.RunWorkflowOnCancelPMApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandlingCust.RunWorkflowOnCancelBudgetApprovalRequestCode);
                    WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandlingCust.RunWorkflowOnCancelBUDBATCHApprovalRequestCode);

                END;

        end;
    end;






    var
        myInt: Integer;
}
