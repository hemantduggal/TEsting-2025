page 50069 paymentbudet
{
    PageType = List;
    Caption = 'Budget Payments';
    UsageCategory = Administration;
    // ApplicationArea = all;
    SourceTable = "Purch. Inv. Line";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = all;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = all;
                }
                field("Budgeted GL"; Rec."Budgeted GL")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        invesetup: Record "Inventory Posting Setup";
        fagroup: Record "FA Posting Group";
    begin
        if Rec.Type = rec.Type::"G/L Account" then
            rec."Budgeted GL" := rec."No.";
        if Rec.Type = rec.Type::Item then
            if (Rec."Location Code" <> '') and (Rec."Posting Group" <> '') then
                if invesetup.get(Rec."Location Code", Rec."Posting Group") then
                    Rec."Budgeted GL" := invesetup."Inventory Account";
        if Rec.Type = rec.Type::"G/L Account" then
            if (Rec."Location Code" <> '') and (Rec."Posting Group" <> '') then
                if fagroup.get(Rec."Posting Group") then
                    Rec."Budgeted GL" := fagroup."Acquisition Cost Account";
        rec.Modify();
    end;
}