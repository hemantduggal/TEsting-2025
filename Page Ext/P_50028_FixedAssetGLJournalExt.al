pageextension 50028 FixedAssetGLJournalExt extends "Fixed Asset G/L Journal"
{


    layout
    {


        addafter(CurrentJnlBatchName)
        {

            field(Status; Rec.Status)
            {
                ApplicationArea = all;
            }
            // field("FAGL Status"; Rec."FAGL Status")
            // {
            //     ApplicationArea = all;
            // }
        }
        // addafter("Document Type")
        // {
        //     field("FAGL Status"; Rec."FAGL Status")
        //     {
        //         ApplicationArea = all;
        //         Editable = false;
        //     }

        // }
    }
    actions
    {
        addafter("P&osting")
        {
            group("Request Approval")
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    Caption = 'Send Approval Request LINE';

                    Image = SendApprovalRequest;
                    visible = false;
                    Promoted = true;
                    // PromotedCategory = Category5;
                    Enabled = rec."Status" = rec."Status"::Open;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approval Management Custom";
                        batch: record "Gen. Journal Batch";
                        p: page "Payment Journal";
                        line: record "Gen. Journal Line";
                        DimMgt: Codeunit DimensionManagement;
                        ShortcutDimensionCode: array[8] of Code[20];
                        i: Integer;
                        l1: label 'All dimension must have value';
                    begin
                        line.Reset();
                        line.SetRange("Journal Template Name", rec."Journal Template Name");
                        line.SetRange("Journal Batch Name", rec."Journal Batch Name");
                        if line.FindSet() then
                            repeat
                                Clear(ShortcutDimensionCode);
                                DimMgt.GetShortcutDimensions(line."Dimension Set ID", ShortcutDimensionCode);
                                Clear(i);
                                for i := 1 to 8 do begin
                                    if ShortcutDimensionCode[i] = '' then
                                        Error(l1);
                                end;

                            // rec.TestField("Shortcut Dimension 1 Code");
                            // rec.TestField("Shortcut Dimension 2 Code");
                            // rec.TestField("Shortcut dimension 9");
                            // rec.TestField("Shortcut dimension 10");
                            until line.Next() = 0;



                        //Iappc - Mandatory Fields Before Sending Approval
                        if ApprovalsMgmt.CheckGLApprovalsWorkflowEnabled(Rec) then begin
                            ApprovalsMgmt.OnSendGLForApproval(Rec);
                            //     Batch.Reset();
                            //     Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                            //     Batch.SetRange(Name, Rec."Journal Batch Name");
                            //     if Batch.FindFirst() then begin
                            //         Batch.Status := Batch.Status::"Pending For Approval";
                            //         Batch.Modify();
                            //     END;
                            // edi := false;
                            Message('Approval request sent');
                            // end;
                            //     
                        end;


                    end;
                }
                action(SendApprovalRequestJournalBatch)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Journal Batch';
                    Enabled = rec."Status" = rec."Status"::Open;
                    // Enabled = NOT OpenApprovalEntriesOnBatchOrAnyJnlLineExist AND CanRequestFlowApprovalForBatchAndAllLines;
                    Image = SendApprovalRequest;

                    ToolTip = 'Send all journal lines for approval, also those that you may not see because of filters.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        batch: record "Gen. Journal Batch";
                        line: record "Gen. Journal Line";
                        DimMgt: Codeunit DimensionManagement;
                        ShortcutDimensionCode: array[8] of Code[20];
                        i: Integer;
                        l1: label 'All dimension must have value';
                    begin
                        line.Reset();
                        line.SetRange("Journal Template Name", rec."Journal Template Name");
                        line.SetRange("Journal Batch Name", rec."Journal Batch Name");
                        if line.FindSet() then
                            repeat
                                Clear(ShortcutDimensionCode);
                                DimMgt.GetShortcutDimensions(line."Dimension Set ID", ShortcutDimensionCode);
                                Clear(i);
                                for i := 1 to 8 do begin
                                    if ShortcutDimensionCode[i] = '' then
                                        Error(l1);
                                end;

                            // rec.TestField("Shortcut Dimension 1 Code");
                            // rec.TestField("Shortcut Dimension 2 Code");
                            // rec.TestField("Shortcut dimension 9");
                            // rec.TestField("Shortcut dimension 10");
                            until line.Next() = 0;
                        ApprovalsMgmt.TrySendJournalBatchApprovalRequest(Rec);
                        SetControlAppearanceFromBatch;
                        SetControlAppearance;

                        Batch.Reset();
                        Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                        Batch.SetRange(Name, Rec."Journal Batch Name");
                        if Batch.FindFirst() then begin
                            Batch.Status := Batch.Status::"Pending For Approval";
                            Batch.Modify();
                            // edi := false;
                        END;
                        Rec."FAGL Status" := rec."FAGL Status"::"Pending for approval";
                        rec.Modify();
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest LINE';

                    Image = Cancel;
                    visible = false;
                    Promoted = true;
                    Enabled = rec."Status" = rec."Status"::"Pending for approval";
                    // PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approval Management Custom";//"Approvals Mgmt.";
                        recotoapp: Record "Approval Entry";
                        batch: record "Gen. Journal Batch";
                    begin
                        // Batch.Reset();
                        // Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                        // Batch.SetRange(Name, Rec."Journal Batch Name");
                        // if Batch.FindFirst() then begin

                        recotoapp.RESET;
                        recotoapp.SETRANGE("Record ID to Approve", Rec.RECORDID);
                        recotoapp.SETFILTER(Status, '%1|%2', recotoapp.Status::Open, recotoapp.Status::Created);
                        IF recotoapp.FINDFIRST THEN
                            REPEAT
                                recotoapp.Status := recotoapp.Status::Canceled;
                                recotoapp.MODIFY;
                            // edi := true;
                            UNTIL recotoapp.NEXT = 0;
                        Rec."FAGL Status" := Rec."FAGL Status"::Open;
                        Rec.MODIFY;
                        Message('Approval request cancelled');

                    end;
                    //     Batch.Status := Batch.Status::Open;
                    //     Batch.Modify();
                    // end;

                }
                action(CancelApprovalRequestJournalBatch)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cancel Journal Batch';
                    Enabled = rec."Status" = rec."Status"::"Pending for approval";
                    // Enabled = CanCancelApprovalForJnlBatch OR CanCancelFlowApprovalForBatch;
                    Image = CancelApprovalRequest;
                    ToolTip = 'Cancel sending all journal lines for approval, also those that you may not see because of filters.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        batch: record "Gen. Journal Batch";
                    begin
                        ApprovalsMgmt.TryCancelJournalBatchApprovalRequest(Rec);
                        SetControlAppearanceFromBatch;
                        SetControlAppearance;
                        Batch.Reset();
                        Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                        Batch.SetRange(Name, Rec."Journal Batch Name");
                        if Batch.FindFirst() then begin
                            Batch.Status := Batch.Status::open;
                            Batch.Modify();
                            // edi := true;
                        END;
                        rec."FAGL Status" := rec."FAGL Status"::Open;
                        rec.Modify();
                    end;
                }

            }


        }
    }



    trigger OnDeleteRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access FA G/L Journals", '%1', UserSetup."Access FA G/L Journals"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR(' You can not delete the Fixed Asset G/L Journal');

        if rec.Status <> rec.status::Open then
            Error('You cannot delete when status is not equal to open');
        //PRU_DD 1.10
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access FA G/L Journals", '%1', UserSetup."Access FA G/L Journals"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        // edi := true;
        //PRU_DD 1.10
    end;

    trigger OnModifyRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access FA G/L Journals", '%1', UserSetup."Access FA G/L Journals"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR(' You can not modify the Fixed Asset G/L Journal');
        if rec.Status <> rec.status::Open then
            Error('You cannot modify when status is not equal to open');
        //PRU_DD 1.10
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access FA G/L Journals", '%1', UserSetup."Access FA G/L Journals"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        // edi := true;
        //PRU_DD 1.10
    end;

    trigger OnOpenPage()
    begin
        //PRU_DD 1.10
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access FA G/L Journals", '%1', UserSetup."Access FA G/L Journals"::" ");
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Fixed Asset G/L Journals');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access FA G/L Journals", '%1', UserSetup."Access FA G/L Journals"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //PRU_DD 1.10
    end;



    var
        myInt: Integer;
        UserSetup: Record 91;
        CanCancelApprovalForJnlBatch: Boolean;
        CanRequestFlowApprovalForBatch: Boolean;
        CanRequestFlowApprovalForBatchAndAllLines: Boolean;
        CanRequestFlowApprovalForBatchAndCurrentLine: Boolean;

        CanCancelFlowApprovalForBatch: Boolean;
        CanCancelFlowApprovalForLine: Boolean;
        BackgroundErrorCheck: Boolean;
        ShowAllLinesEnabled: Boolean;
        BackgroundErrorHandlingMgt: Codeunit "Background Error Handling Mgt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExistForCurrUserBatch: Boolean;
        OpenApprovalEntriesOnJnlBatchExist: Boolean;
        OpenApprovalEntriesOnJnlLineExist: Boolean;
        OpenApprovalEntriesOnBatchOrCurrJnlLineExist: Boolean;
        OpenApprovalEntriesOnBatchOrAnyJnlLineExist: Boolean;
        CanCancelApprovalForJnlLine: Boolean;
    // edi: Boolean;


    local procedure SetControlAppearanceFromBatch()
    var
        GenJournalBatch: Record "Gen. Journal Batch";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
        CanRequestFlowApprovalForAllLines: Boolean;
        JournalErrorsMgt: Codeunit "Journal Errors Mgt.";
        CanCancelApprovalForJnlLine: Boolean;
    begin
        if not GenJournalBatch.Get(rec.GetRangeMax(rec."Journal Template Name"), rec."Journal Batch Name") then
            exit;

        CheckOpenApprovalEntries(GenJournalBatch.RecordId);

        CanCancelApprovalForJnlBatch := ApprovalsMgmt.CanCancelApprovalForRecord(GenJournalBatch.RecordId);

        WorkflowWebhookManagement.GetCanRequestAndCanCancelJournalBatch(
          GenJournalBatch, CanRequestFlowApprovalForBatch, CanCancelFlowApprovalForBatch, CanRequestFlowApprovalForAllLines);
        CanRequestFlowApprovalForBatchAndAllLines := CanRequestFlowApprovalForBatch and CanRequestFlowApprovalForAllLines;
        BackgroundErrorCheck := BackgroundErrorHandlingMgt.BackgroundValidationFeatureEnabled();
        ShowAllLinesEnabled := true;
        // SwitchLinesWithErrorsFilter(ShowAllLinesEnabled);
        JournalErrorsMgt.SetFullBatchCheck(true);
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
        CanRequestFlowApprovalForLine: Boolean;
    begin
        OpenApprovalEntriesExistForCurrUser :=
          OpenApprovalEntriesExistForCurrUserBatch or ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(rec.RecordId);

        OpenApprovalEntriesOnJnlLineExist := ApprovalsMgmt.HasOpenApprovalEntries(rec.RecordId);
        OpenApprovalEntriesOnBatchOrCurrJnlLineExist := OpenApprovalEntriesOnJnlBatchExist or OpenApprovalEntriesOnJnlLineExist;

        CanCancelApprovalForJnlLine := ApprovalsMgmt.CanCancelApprovalForRecord(rec.RecordId);

        WorkflowWebhookManagement.GetCanRequestAndCanCancel(rec.RecordId, CanRequestFlowApprovalForLine, CanCancelFlowApprovalForLine);
        CanRequestFlowApprovalForBatchAndCurrentLine := CanRequestFlowApprovalForBatch and CanRequestFlowApprovalForLine;
    end;

    local procedure CheckOpenApprovalEntries(BatchRecordId: RecordID)
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUserBatch := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(BatchRecordId);

        OpenApprovalEntriesOnJnlBatchExist := ApprovalsMgmt.HasOpenApprovalEntries(BatchRecordId);

        OpenApprovalEntriesOnBatchOrAnyJnlLineExist :=
          OpenApprovalEntriesOnJnlBatchExist or
          ApprovalsMgmt.HasAnyOpenJournalLineApprovalEntries(rec."Journal Template Name", rec."Journal Batch Name");
    end;



}