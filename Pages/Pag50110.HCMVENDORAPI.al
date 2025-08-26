page 50110 "HCM VENDOR API"
{
    ApplicationArea = All;
    Caption = 'HCM VENDOR API';
    PageType = card;
    SourceTable = Vendor;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Vendor No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Bank code"; Rec."Preferred Bank Account Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor bank account that will be used by default on payment journal lines for export to a payment bank file.';
                }
                field("TIN No."; Rec."VAT Registration No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor''s VAT registration number.';
                }
            }
            part(VendorBANK; VendorBANK)
            {
                ApplicationArea = all;
                SubPageLink = "Vendor No." = field("No.");
            }
        }
    }
    var
        v: page "Vendor Bank Account Card";
}
