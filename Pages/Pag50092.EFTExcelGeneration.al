page 50105 "EFT Excel Generation"
{
    ApplicationArea = All;
    Caption = '.Pay Excel Generation';//h.d batch1
    PageType = List;
    SourceTable = "EFT Excel Generation";
    SourceTableView = where("BOU Transaction Type" = filter("Pay"));
    UsageCategory = Lists;
    // Editable = false;
    // 
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Eft Generated"; Rec."Eft Generated")
                {
                    ApplicationArea = all;
                }
                field("BOU Transaction Type"; Rec."BOU Transaction Type")
                {
                    ApplicationArea = all;
                }
                field("Approved invoice Date"; Rec."Approved invoice Date")
                {
                    ApplicationArea = all;
                }
                field("Effective Date"; Rec."Effective Date")
                {
                    ApplicationArea = all;
                }


                field("Debit Account"; Rec."Debit Account")
                {
                    ApplicationArea = all;
                }
                field("Debit Account Branch"; Rec."Debit Account Branch")
                {
                    ApplicationArea = all;
                }
                field("Debit Account Currency"; Rec."Debit Account Currency")
                {
                    ApplicationArea = all;
                }
                field("Debit Amount"; Rec."Debit Amount")
                {
                    ApplicationArea = all;
                }
                field("Debit Amount Currency"; Rec."Debit Amount Currency")
                {
                    ApplicationArea = all;
                }
                field("Beneficiary Account"; Rec."Beneficiary Account")
                {
                    ApplicationArea = all;
                }
                field("Beneficiary Account Currency"; Rec."Beneficiary Account Currency")
                {
                    ApplicationArea = all;
                }
                field("Beneficiary Name"; Rec."Beneficiary Name")
                {
                    ApplicationArea = all;
                }
                field("Beneficiary Address"; Rec."Beneficiary Address")
                {
                    ApplicationArea = all;
                }
                field("Beneficiary city"; Rec."Beneficiary city")
                {
                    ApplicationArea = all;
                }
                field("Beneficiary Country"; Rec."Beneficiary Country")
                {
                    ApplicationArea = all;
                }
                field("Beneficiary bank id code"; Rec."Beneficiary bank id code")
                { ApplicationArea = all; }
                field("Beneficiary Country code"; Rec."Beneficiary Country code")
                {
                    ApplicationArea = all;
                }
                field("Originator Reference"; Rec."Originator Reference")
                {
                    ApplicationArea = all;
                }
                field("Payment Description 2"; Rec."Payment Description 2")
                {
                    ApplicationArea = all;
                }
                field("Payment Description 3"; Rec."Payment Description 3")
                {
                    ApplicationArea = all;
                }
                field("Payment code"; Rec."Payment code")
                {
                    ApplicationArea = all;
                }


            }
        }
    }
}
