codeunit 50050 CaptureGLEntryInconsistencies
{
    SingleInstance = true;

    VAR
        TempGLEntry: Record "G/L Entry" temporary;
        StoreToTemp: Boolean;

    trigger OnRun()
    BEGIN
        IF NOT StoreToTemp THEN BEGIN
            StoreToTemp := TRUE;
        END ELSE
            PAGE.RUNMODAL(0, TempGLEntry);
    END;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInsertGlobalGLEntry', '', true, true)]
    PROCEDURE InsertGL(var GLEntry: Record "G/L Entry");
    BEGIN
        IF StoreToTemp THEN BEGIN
            TempGLEntry := GLEntry;
            IF NOT TempGLEntry.INSERT THEN BEGIN
                TempGLEntry.DELETEALL;
                TempGLEntry.INSERT;
            END;
        END;
    END;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnBeforeApprovalEntryInsert', '', false, false)]
    local procedure OnBeforeApprovalEntryInsert(var ApprovalEntry: Record "Approval Entry"; ApprovalEntryArgument: Record "Approval Entry"; WorkflowStepArgument: Record "Workflow Step Argument"; ApproverId: Code[50]; var IsHandled: Boolean);
    begin
    end;

    //lomesh
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnAfterReleasePurchaseDoc', '', false, false)]
    local procedure "Release Purchase Document_OnAfterReleasePurchaseDoc"(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    var
        purchpost: Codeunit "Purch.-Post";
    begin
        if PreviewMode = false then begin
            if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice then begin
                if PurchaseHeader.Status = PurchaseHeader.Status::Released then
                    purchpost.Run(PurchaseHeader);
            end;
        END;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnBeforeReleaseDocument', '', false, false)]
    local procedure OnBeforeReleaseDocument(var Variant: Variant);
    var
        RecRef: RecordRef;
        vend: Record Vendor;
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', false, false)]
    local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean);
    var
        ven: Record Vendor;
        vend1: Record Vendor;
    begin
        if RecRef.Number() = 23 then begin
            RecRef.SetTable(ven);
            vend1.get(ven."No.");
            vend1.status := vend1.status::Approved;
            vend1.Modify();
            Handled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Correct Posted Purch. Invoice", 'OnBeforePurchaseHeaderInsert', '', false, false)]
    local procedure "Correct Posted Purch. Invoice_OnBeforePurchaseHeaderInsert"(var PurchaseHeader: Record "Purchase Header"; PurchInvHeader: Record "Purch. Inv. Header")
    begin
        PurchaseHeader."Vendor Type" := PurchInvHeader."Vendor Type";
        PurchaseHeader.Direct := PurchInvHeader.Direct;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Factbox", 'OnBeforeDrillDown', '', false, false)]
    local procedure "Document Attachment Factbox_OnBeforeDrillDown"(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        recrf: RecordRef;
        eft: Record "EFT Setup";
        glentry: Record "G/L Entry";
    begin
        if DocumentAttachment."Table ID" = 50038 then begin
            eft.Reset();
            RecRef.Open(Database::"EFT Setup");
            eft.GET('EFT');
            eft.attchType := DocumentAttachment."No.";
            eft.Modify();
            Commit();
            // eft.SetRange(tableID, 50076);
            // eft.SetRange("publicdocumentno.", 'Public');
            RecRef.GetTable(eft);
        end;
        if DocumentAttachment."Table ID" = 17 then begin
            glentry.Reset();
            glentry.SetRange("Document No.", DocumentAttachment."No.");
            if glentry.FindFirst() then;
            RecRef.GetTable(glentry);
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Details", 'OnAfterOpenForRecRef', '', false, false)]
    local procedure "Document Attachment Details_OnAfterOpenForRecRef"(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef; var FlowFieldsEditable: Boolean)
    var
        fieldrf: FieldRef;
        pa: Page 1173;
        cod: Codeunit "Document Attachment Mgmt";
    begin
        if RecRef.Number = Database::"EFT Setup" then begin
            fieldrf := RecRef.Field(10);
            DocumentAttachment.SetRange("No.", fieldrf.Value);
        end;
        if RecRef.Number = 17 then begin
            fieldrf := RecRef.Field(6);
            DocumentAttachment.SetRange("No.", fieldrf.Value);
        end;
    end;


    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", 'OnAfterInitFieldsFromRecRef', '', false, false)]
    local procedure "Document Attachment_OnAfterInitFieldsFromRecRef"(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    begin
        if RecRef.Number = Database::"EFT Setup" then
            DocumentAttachment."No." := RecRef.Field(10).Value;
        if RecRef.Number = 17 then
            DocumentAttachment."No." := RecRef.Field(6).Value;
    end;



}