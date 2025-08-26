page 50111 VendorBANK
{
    Caption = 'VendorBANK';
    PageType = card;
    SourceTable = "Vendor Bank Account";


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor No. field.', Comment = '%';
                }
                field("Bank Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a code to identify this vendor bank account.';
                }
                field("Bank Account Name"; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the bank where the vendor has this bank account.';
                }
                field("Bank Account No."; Rec."Bank Account No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number used by the bank for the bank account.';
                }
                field("Branch Name"; Rec."Address 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Name 2 field.', Comment = '%';
                }
            }
        }
    }
}
