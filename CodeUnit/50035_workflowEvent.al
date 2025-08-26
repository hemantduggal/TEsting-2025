
codeunit 50035 WorkflowEventExt
{
    trigger OnRun()
    begin

    end;

    //Gen. Journal Line

    procedure RunWorkflowOnSendGLDocForApprovalCode(): code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendGLDocForApproval'));
    end;

    procedure RunWorkflowOnCancelGLApprovalRequestCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelGLApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseGLDocCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseGLDoc'));
    end;

    //GL ENTRY
    //



    //BudBATCH

    // procedure RunWorkflowOnSendBudBATCHDocForApprovalCode(): code[128]
    // var
    //     myInt: Integer;
    // begin
    //     EXIT(UPPERCASE('RunWorkflowOnSendBudBATCHDocForApproval'));
    // end;

    // procedure RunWorkflowOnCancelBudBATCHApprovalRequestCode(): Code[128]
    // var
    //     myInt: Integer;
    // begin
    //     EXIT(UPPERCASE('RunWorkflowOnCancelGLApprovalRequest'));
    // end;

    // procedure RunWorkflowOnAfterReleaseBudBATCHDocCode(): Code[128]
    // var
    //     myInt: Integer;
    // begin
    //     EXIT(UPPERCASE('RunWorkflowOnAfterReleaseBudBATCHDoc'));
    // end;

    // //BudBATCH
    //


    procedure RunWorkflowOnSendBudgetDocForApprovalCode(): code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendBudgetDocForApproval'));
    end;

    procedure RunWorkflowOnCancelBudgetApprovalRequestCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelBudgetApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseBudgetDocCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseBudgetDoc'));
    end;

    //GL ENTRY

    //
    //Project management

    procedure RunWorkflowOnSendPMDocForApprovalCode(): code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendPMDocForApproval'));
    end;

    procedure RunWorkflowOnCancelPMApprovalRequestCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelPMApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleasePMDocCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleasePMDoc'));
    end;

    //Project management

    ////start Requisition workflow code

    procedure RunWorkflowOnSendRequisitionDocForApprovalCode(): code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendRequisitionDocForApproval'));
    end;

    procedure RunWorkflowOnCancelRequisitionApprovalRequestCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelRequisitionApprovalRequest'));
    end;


    procedure RunWorkflowOnCancelRequisitionMasterApprovalRequestCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelRequisitionMasterApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseRequisitionDocCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseRequisitionDoc'));
    end;
    ////end requisition workflow code

    /// start Bank Ledger Workflow code
    procedure RunWorkflowOnSendVendorBankAccDocForApprovalCode(): code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendVendorBankAccDocForApproval'));
    end;

    procedure RunWorkflowOnCancelVendorBankAccApprovalRequestCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelVendorBankAccApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseVendorBankAccDocCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseVendorBankAccDoc'));
    end;

    //////////////////
    /// start GLBudName code

    procedure RunWorkflowOnSendGLBudNameDocForApprovalCode(): code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendGLBudNameDocForApproval'));
    end;

    procedure RunWorkflowOnCancelGLBudNameApprovalRequestCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelGLBudNameApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseGLBudNameDocCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseGLBudNameDoc'));
    end;

    /// /////////////end GLBudName code


    procedure RunWorkflowOnSendBUDBATCHDocForApprovalCode(): code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendBUDBATCHDocForApproval'));
    end;

    procedure RunWorkflowOnCancelBUDBATCHApprovalRequestCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelBUDBATCHApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseBUDBATCHDocCode(): Code[128]
    var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseBUDBATCHDoc'));
    end;

    /// /////////////end GLBudName code


    /// end bank ledger workflow code

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', true, true)]
    local procedure OnSetStatusToPendingApproval(RecRef: RecordRef; Var Variant: Variant; Var IsHandled: Boolean)
    var
        Requisitionmaster: Record "Requisition Header";
        Requisitionmaster1: Record "Requisition Header";
        VendBankAcc: Record "Vendor Bank Account";
        GLBudName: Record "G/L Budget Name";
        gl: record "Gen. Journal Line";
        gl1: record "Gen. Journal Line";
        PM1: record pcn;
        Pm: record PCN;
        bud: record "Reallocation Batch";

    begin
        case RecRef.Number of
            DATABASE::"Requisition Header":
                begin
                    RecRef.SetTable(Requisitionmaster);
                    Requisitionmaster.Status := Requisitionmaster.Status::"Pending For Approval";
                    Requisitionmaster."Requested User ID" := UserId;
                    Requisitionmaster."Request Date" := Today;
                    Requisitionmaster.Modify;
                    IsHandled := true;
                end;
            Database::"Vendor Bank Account":
                begin
                    RecRef.SetTable(VendBankAcc);
                    VendBankAcc.Status := VendBankAcc.Status::"Pending For Approval";
                    VendBankAcc.Modify;
                    IsHandled := true;
                end;
            Database::"G/L Budget Name":
                begin
                    RecRef.SetTable(GLBudName);
                    GLBudName."Budget Status" := GLBudName."Budget Status"::"Approval Pending";
                    GLBudName.Modify;
                    IsHandled := true;
                end;
            Database::PCN:
                begin
                    RecRef.SetTable(Pm);
                    PM."Status" := PM."Status"::"Pending Approval";
                    Pm.Modify;
                    IsHandled := true;
                end;
            Database::"Reallocation Batch":
                begin

                    recref.SetTable(bud);
                    bud."Status" := bud."Status"::"Pending For Approval";
                    bud.Modify();
                    IsHandled := true;
                end;

            DATABASE::"Gen. Journal Line":
                begin
                    RecRef.SetTable(gl);
                    Message('Hell %1', gl."Document No.");
                    gl1.Reset();
                    gl1.SetRange("document No.", gl."document No.");
                    // gl1.SetRange("Line No.", gl."Line No.");
                    if gl1.FindFirst() then begin
                        gl1.Status := gl1.Status::"Pending For Approval";
                        gl1."FAGL Status" := gl1."FAGL Status"::"Pending For Approval";
                        // gl1."User ID" := UserId;
                        gl1.Modify;
                        Message('%1 status--', gl1."FAGL Status");
                        // Message('%1..%2..%3', FixedAssetmaster1."Service Item Group", FixedAssetmaster1."start Date", FixedAssetmaster1."End date");
                    END;
                    // gl.Status := gl.Status::"Pending For Approval";
                    // gl.Modify;
                    IsHandled := true;
                end;


        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnRejectApprovalRequest', '', true, true)]
    local procedure OnRejectApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    var
        RequisitionMaster: Record "Requisition Header";
        VarFilter: Text;
        EmployeeCodeVar: Code[20];
        EntryNoVarText: Text;
        EntryNoVar: Integer;
        approvalm: Codeunit "Approvals Mgmt.";
        VendBankAcc: Record "Vendor Bank Account";
        GLBudName: Record "G/L Budget Name";
        gl: record "Gen. Journal Line";
        Pm: record PCN;
        bud: record "Reallocation Batch";
    begin
        case ApprovalEntry."Table ID" of
            DATABASE::"Requisition Header":
                begin
                    // Message(Format(ApprovalEntry."Record ID to Approve"));
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");

                    EmployeeCodeVar := SelectStr(2, VarFilter);
                    EntryNoVarText := SelectStr(2, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    RequisitionMaster.reset();
                    //RequisitionMaster.SetRange("item Category Code", EntryNoVarText);
                    RequisitionMaster.SetRange(STATUS, RequisitionMaster.STATUS::"Pending For Approval");
                    if RequisitionMaster.FindFirst() then begin
                        RequisitionMaster.Status := RequisitionMaster.Status::Rejected;
                        RequisitionMaster."1st Approved/Rejected Date" := Today;
                        RequisitionMaster.Modify();
                    end;

                end;
            DATABASE::"Vendor Bank Account":
                begin
                    // Message(Format(ApprovalEntry."Record ID to Approve"));
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");
                    EmployeeCodeVar := SelectStr(2, VarFilter);
                    EntryNoVarText := SelectStr(2, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    VendBankAcc.reset();
                    VendBankAcc.SetRange(STATUS, VendBankAcc.STATUS::"Pending For Approval");
                    if VendBankAcc.FindFirst() then begin
                        VendBankAcc.Status := VendBankAcc.Status::Rejected;
                        VendBankAcc.Modify();
                    end;
                end;
            DATABASE::"G/L Budget Name":
                begin
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");
                    EmployeeCodeVar := SelectStr(2, VarFilter);
                    EntryNoVarText := SelectStr(2, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    GLBudName.reset();
                    GLBudName.SetRange("Budget Status", GLBudName."Budget Status"::"Approval Pending");
                    if GLBudName.FindFirst() then begin
                        GLBudName."Budget Status" := GLBudName."Budget Status"::"Revised Budget";
                        GLBudName.Modify();
                    end;

                end;
            DATABASE::"Gen. Journal Line":
                begin
                    // Message(Format(ApprovalEntry."Record ID to Approve"));
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");

                    EmployeeCodeVar := SelectStr(2, VarFilter);
                    EntryNoVarText := SelectStr(2, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    GL.reset();
                    GL.SetRange("Document No.", ApprovalEntry."Document No.");
                    GL.SetRange("FAGL Status", GL."FAGL Status"::"Pending For Approval");
                    if GL.FindFirst() then begin
                        gl.Status := gl.Status::Open;
                        GL."FAGL Status" := GL."FAGL Status"::Open;
                        gl."Preview posting" := false;
                        gl.Modify();
                        Message('ok ');

                    end;

                    GL.reset();
                    GL.SetRange(status, gl.Status::"Pending For Approval");

                    if GL.FindFirst() then begin
                        // gl.Status := gl.Status::Open;
                        gl."Preview posting" := false;
                        gl.Modify();
                        Message('ok ');

                    end;

                end;

            DATABASE::PCN:
                begin
                    // Message(Format(ApprovalEntry."Record ID to Approve"));
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");

                    EmployeeCodeVar := SelectStr(2, VarFilter);
                    EntryNoVarText := SelectStr(2, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    PM.reset();
                    PM.SetRange("Project No", ApprovalEntry."Document No.");
                    PM.SetRange("Status", PM."Status"::"Pending Approval");
                    if PM.FindFirst() then begin
                        PM.Status := PM.Status::Open;
                        Pm.Modify();
                        Message('ok ');

                    end;

                end;
            DATABASE::"Reallocation Batch":
                begin
                    // Message(Format(ApprovalEntry."Record ID to Approve"));
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");

                    // EmployeeCodeVar := SelectStr(1, VarFilter);
                    // EntryNoVarText := SelectStr(1, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    bud.reset();
                    // bud.SetRange("line No.", ApprovalEntry."Line No.");
                    bud.SetRange(BatchName, ApprovalEntry."Document No.");
                    bud.SetRange("Status", bud."Status"::"Pending for Approval");
                    if bud.FindFirst() then begin
                        bud."Status" := bud."Status"::Open;
                        bud.Modify();
                        // Message('ok ');

                    end;

                end;

        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', true, true)]
    local procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    var
        RequisitionMaster: Record "Requisition Header";
        VarFilter: Text;
        EmployeeCodeVar: Code[20];
        EntryNoVarText: Text;
        EntryNoVar: Integer;
        approvalm: Codeunit "Approvals Mgmt.";
        AppEnRec: Record "Approval Entry";
        VendBankAcc: Record "Vendor Bank Account";
        GLBudName: Record "G/L Budget Name";
        gl: record "Gen. Journal Line";
        pm: record PCN;
        bud: record "Reallocation Batch";
    begin
        case ApprovalEntry."Table ID" of
            DATABASE::"Requisition Header":
                begin
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");
                    EntryNoVarText := CopyStr(VarFilter, 37, StrLen(VarFilter));
                    RequisitionMaster.reset();
                    RequisitionMaster.SetRange(STATUS, RequisitionMaster.STATUS::"Pending For Approval");
                    if RequisitionMaster.FindFirst() then begin
                        RequisitionMaster.Status := RequisitionMaster.Status::Approved;
                        RequisitionMaster."1st Approved/Rejected Date" := Today;
                        RequisitionMaster.Modify();
                    end;
                end;
            DATABASE::"Vendor Bank Account":
                begin
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");
                    EntryNoVarText := CopyStr(VarFilter, 37, StrLen(VarFilter));
                    VendBankAcc.reset();
                    VendBankAcc.SetRange(STATUS, VendBankAcc.STATUS::"Pending For Approval");
                    if VendBankAcc.FindFirst() then begin
                        VendBankAcc.Status := VendBankAcc.Status::Released;
                        VendBankAcc.Modify();
                    end;
                end;
            DATABASE::"G/L Budget Name":
                begin
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");
                    EntryNoVarText := CopyStr(VarFilter, 37, StrLen(VarFilter));
                    VendBankAcc.reset();
                    GLBudName.SetRange("Budget Status", GLBudName."Budget Status"::"Approval Pending");
                    if GLBudName.FindFirst() then begin
                        GLBudName."Budget Status" := GLBudName."Budget Status"::"Final Budget";
                        GLBudName.Modify();
                    end;
                end;
            DATABASE::"Gen. Journal Line":
                begin
                    Message('%1..%2', ApprovalEntry."Document No.", Format(ApprovalEntry."Record ID to Approve"));
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");
                    //  EmployeeCodeVar := SelectStr(2, VarFilter);
                    EntryNoVarText := SelectStr(2, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    Message(EntryNoVarText);

                    GL.reset();
                    GL.SetRange(GL."Document No.", ApprovalEntry."Document No.");
                    GL.SetRange("FAGL Status", GL."FAGL Status"::"Pending For Approval");
                    if GL.FindFirst() then begin
                        GL."FAGL Status" := GL."FAGL Status"::Approved;
                        gl.Modify();

                    end;
                end;

            DATABASE::PCN:
                begin
                    Message('%1..%2', ApprovalEntry."Document No.", Format(ApprovalEntry."Record ID to Approve"));
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");
                    //  EmployeeCodeVar := SelectStr(2, VarFilter);
                    EntryNoVarText := SelectStr(2, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    Message(EntryNoVarText);

                    PM.reset();
                    PM.SetRange(PM."Project No", ApprovalEntry."Document No.");
                    PM.SetRange("Status", PM."Status"::"Pending Approval");
                    if PM.FindFirst() then begin
                        PM."Status" := PM."Status"::Approved;
                        PM.Modify();

                    end;
                end;
            DATABASE::"Reallocation Batch":
                begin
                    Message('%1..%2', ApprovalEntry."Document No.", Format(ApprovalEntry."Record ID to Approve"));
                    VarFilter := Format(ApprovalEntry."Record ID to Approve");
                    //  EmployeeCodeVar := SelectStr(2, VarFilter);
                    EntryNoVarText := SelectStr(2, DelChr(CONVERTSTR(SelectStr(1, VarFilter), ':', ','), '=', ' '));
                    Message(EntryNoVarText);

                    Bud.reset();
                    Bud.SetRange(Bud.BatchName, ApprovalEntry."Document No.");
                    Bud.SetRange("Status", Bud."Status"::"Pending for Approval");
                    if Bud.FindFirst() then begin
                        Bud."Status" := bud."status"::approved;
                        bud.Modify();

                    end;
                end;

        end;
    end;
    ///start code for Requisition Approval
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', false, false)]
    Procedure AddEventToLibrary()
    begin
        //
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendGlDocForApprovalCode, DATABASE::"Gen. Journal Line", 'Approval of a Gen.Journal Line is requested.', 0, FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelGLApprovalRequestCode, DATABASE::"Gen. Journal Line", 'An Approval request for a Gen.Journal Line  is cancelled.', 0, FALSE);

        //
        //
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendBUDBATCHDocForApprovalCode, DATABASE::"Reallocation Batch", 'Approval of a BUDBATCH is requested.', 0, FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelBUDBATCHApprovalRequestCode, DATABASE::"Reallocation Batch", 'An Approval request for a BUDBATCH  is cancelled.', 0, FALSE);

        //
        //
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendBudgetDocForApprovalCode, DATABASE::"Reallocation Batch", 'Approval of a Budget Reallocation B is requested.', 0, FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelBudgetApprovalRequestCode, DATABASE::"Reallocation Batch", 'An Approval request for a Budget Reallocation  is cancelled.', 0, FALSE);

        //

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendRequisitionDocForApprovalCode, DATABASE::"Requisition Header", 'Approval of a Requisition Master is requested.', 0, FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelRequisitionApprovalRequestCode, Database::"Requisition Header", 'Approval of a Requisition Master is cancelled', 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelRequisitionMasterApprovalRequestCode, Database::"Requisition Header", 'Approval of Requisition Master is cancelled', 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendVendorBankAccDocForApprovalCode(), DATABASE::"Vendor Bank Account", 'Approval of a Vendor Bank Account is requested.', 0, FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelVendorBankAccApprovalRequestCode(), Database::"Vendor Bank Account", 'Approval of a Vendor Bank Account is cancelled', 0, false);
        //////////////
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendGLBudNameDocForApprovalCode(), DATABASE::"G/L Budget Name", 'Approval of a GLBudName is requested.', 0, FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelGLBudNameApprovalRequestCode(), Database::"G/L Budget Name", 'Approval of a GLBudName is cancelled', 0, false);
        //
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendPMDocForApprovalCode(), DATABASE::PCN, 'Approval of a PCN is requested.', 0, FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelPMApprovalRequestCode(), Database::pcn, 'Approval of a PCN is cancelled', 0, false);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelGLForApproval', '', false, false)]
    Procedure RunWorkflowOnCancelGLApprovalRequest(var GL: record "Gen. Journal Line")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnCancelGLApprovalRequestCode, GL);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelBUDBATCHForApproval', '', false, false)]
    Procedure RunWorkflowOnCancelBUDBATCHApprovalRequest(var BUDBATCH: record "Reallocation Batch")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnCancelGLApprovalRequestCode, BUDBATCH);

    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelBudgetForApproval', '', false, false)]
    Procedure RunWorkflowOnCancelBudgetApprovalRequest(var Bud: record "Reallocation Batch")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnCancelBudgetApprovalRequestCode, bud);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelPMForApproval', '', false, false)]
    Procedure RunWorkflowOnCancelPMApprovalRequest(var PM: record PCN)
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnCancelGLApprovalRequestCode, pm);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelRequisitionForApproval', '', false, false)]
    Procedure RunWorkflowOnCancelRequisitionApprovalRequest(var RequisitionMaster: Record "Requisition Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelRequisitionApprovalRequestCode, RequisitionMaster);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelRequisitionMasterForApproval', '', false, false)]
    Procedure RunWorkflowOnCancelRequisitionMasterApprovalRequest(var RequisitionMaster: Record "Requisition Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelRequisitionMasterApprovalRequestCode, RequisitionMaster);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnSendRequisitionForApproval', '', false, false)]
    Procedure RunWorkflowOnSendRequisitionForApproval(var Requisitionmaster: Record "Requisition Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendRequisitionDocForApprovalCode, Requisitionmaster);
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnSendBudgetForApproval', '', false, false)]
    // Procedure RunWorkflowOnSendBudgetForApproval(var Bud: Record "Reallocation Batch")
    // begin
    //     WorkflowManagement.HandleEvent(RunWorkflowOnSendBudgetDocForApprovalCode, bud);
    // end;
    ////End code for Requisition Approval

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnSendGLForApproval', '', false, false)]
    Procedure RunWorkflowOnSendGLForApproval(var GL: record "Gen. Journal Line")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendGLDocForApprovalCode, gl);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnSendBUDBATCHForApproval', '', false, false)]
    Procedure RunWorkflowOnSendBUDBATCHForApproval(var BUDBATCH: record "Reallocation Batch")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendBUDBATCHDocForApprovalCode, BUDBATCH);

    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelBUDBATCHDocForApproval', '', false, false)]
    // Procedure RunWorkflowOnCancelBUDBATCHDocApprovalRequest(var BUDBATCH: Record "Reallocation Batch")
    // begin
    //     WorkflowManagement.HandleEvent(RunWorkflowOnCancelBUDBATCHDocApprovalRequestCode, budbatch);
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnSendPMForApproval', '', false, false)]
    Procedure RunWorkflowOnSendPMForApproval(var PM: record PCN)
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendGLDocForApprovalCode, pm);

    end;

    ///start code for Bank Account Approval
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelVendorBankAccForApproval', '', false, false)]
    Procedure RunWorkflowOnCancelVendorBankAccApprovalRequest(var VendBankAcc: Record "Vendor Bank Account")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelVendorBankAccApprovalRequestCode, VendBankAcc);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnSendVendorBankAccForApproval', '', false, false)]
    Procedure RunWorkflowOnSendVendorBankAccForApproval(var VendBankAcc: Record "Vendor Bank Account")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendVendorBankAccDocForApprovalCode, VendBankAcc);
    end;

    ///end code for Bank Account Approval
    ////////////////////////

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnCancelGLBudNameForApproval', '', false, false)]
    Procedure RunWorkflowOnCancelGLBudNameApprovalRequest(var GLBudName: Record "G/L Budget Name")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelGLBudNameApprovalRequestCode, GLBudName);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approval Management Custom", 'OnSendGLBudNameForApproval', '', false, false)]
    Procedure RunWorkflowOnSendGLBudNameForApproval(var GLBudName: Record "G/L Budget Name")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendGLBudNameDocForApprovalCode, GLBudName);
    end;

    /// ///////////////////


    // Start Pru Sh20042022
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Page Management", 'OnAfterGetPageID', '', true, true)]

    local procedure OnAfterGetPageID(RecordRef: RecordRef; var PageID: Integer)
    var

    begin
        if PageID = 0 then
            PageID := GetConditionalCardPageID(RecordRef);
    end;

    local procedure GetConditionalCardPageID(RecordRef: RecordRef): Integer
    begin
        case RecordRef.Number of
            Database::"Requisition Header":
                exit(Page::RequisitionCard);
            Database::"Vendor Bank Account":
                exit(Page::"Vendor Bank Account Card");
            Database::"G/L Budget Name":
                exit(Page::"G/L Budget Standard");
            Database::"Gen. Journal Line":
                exit(Page::"Fixed Asset G/L Journal");
            Database::PCN:
                exit(Page::PCN);
            Database::"Reallocation Batch":
                exit(Page::"Reallocation Batch");

        end;
    end;
    // End Pru Sh20042022
    var
        myInt: Integer;

        worlfloeeven: Codeunit 1520;
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
        WorkflowManagement: Codeunit "Workflow Management";
        pageMgt: Codeunit "Page Management";
        workflowevent: Record 1509;

}

