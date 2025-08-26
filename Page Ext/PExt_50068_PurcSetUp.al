pageextension 50068 PurcSetUpExt extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Order Nos.")
        {
            field("Purch. Requisition"; rec."Purch. Requisition")
            {
                ApplicationArea = all;
            }
            field("Archie Requisition No."; Rec."Archie Requisition No.")
            {
                ApplicationArea = all;
            }
            field("Material Requisition"; Rec."Material Requisition")
            {
                ApplicationArea = all;
            }
            field("Catering Requisition"; Rec."Catering Requisition")
            {
                ApplicationArea = all;
            }
            field("Posted Staff Invoice"; Rec."Posted Staff Invoice")
            {
                ApplicationArea = all;
            }
            field("Staff Invoice"; Rec."Staff Invoice")
            {
                ApplicationArea = all;
            }
            field("Direct Invoice"; Rec."Direct Invoice")
            {
                ApplicationArea = all;
            }
            field("Posted Direct Invoice"; Rec."Posted Direct Invoice")
            {
                ApplicationArea = all;
            }
            field("Cash Invoice"; Rec."Cash Invoice")
            {
                ApplicationArea = all;
            }
            field("Posted Cash Invoice"; Rec."Posted Cash Invoice")
            {
                ApplicationArea = all;
            }
        }
        addafter("Number Series")
        {
            group("Visual Inspection Setup")
            {
                field("Visual Inspection Mandatory"; Rec."Visual Inspection Mandatory")
                {
                    ApplicationArea = all;
                }
                field("Store User Mandatory"; Rec."Store User Mandatory")
                {
                    ApplicationArea = all;
                }
                field("Internal Auditor Mandatory"; Rec."Internal Auditor Mandatory")
                {
                    ApplicationArea = all;
                }
                field("Contract Manager Mandatory"; Rec."Contract Manager Mandatory")
                {
                    ApplicationArea = all;
                }
            }
            group(WHT)
            {
                Caption = 'WHT';
                field("WHT Certificate No. Series"; rec."WHT Certificate No. Series")
                {
                    ApplicationArea = all;
                }
                field("Print Dialog"; rec."Print Dialog")
                {
                    ApplicationArea = all;
                }
                field("Print WHT Docs. on Pay. Post"; rec."Print WHT Docs. on Pay. Post")
                {
                    ApplicationArea = all;
                }
                field("Print WHT Docs. on Credit Memo"; rec."Print WHT Docs. on Credit Memo")
                {
                    ApplicationArea = all;
                }
            }
            group("Vendor Bank Approver")
            {
                field("Vend Bank Approval Group"; Rec."Vend Bank Approval Group")
                {
                    ApplicationArea = all;
                }
            }
        }
    }



    var
        myInt: Integer;
}