page 50122 "Pay advice slip EFT BUFFER"
{
    ApplicationArea = All;
    Caption = 'Pay advice slip EFT BUFFER';
    PageType = List;
    SourceTable = "EFT Excel Generation";
    UsageCategory = Lists;
    SourceTableView = where(reversal = const(true));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("Effective Date"; Rec."Effective Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Effective Date field.', Comment = '%';
                }
                field("Debit Account"; Rec."Debit Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Debit Account field.', Comment = '%';
                }
                field("Debit Account Branch"; Rec."Debit Account Branch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Debit Account Branch field.', Comment = '%';
                }
                field("Debit Account Currency"; Rec."Debit Account Currency")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Debit Account Currency field.', Comment = '%';
                }
                field("Debit Amount"; Rec."Debit Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Debit Amount field.', Comment = '%';
                }
                field("Debit Amount Currency"; Rec."Debit Amount Currency")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Debit Amount Currency field.', Comment = '%';
                }
                field("Beneficiary Account"; Rec."Beneficiary Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Beneficiary Account field.', Comment = '%';
                }
                field("Beneficiary Account Currency"; Rec."Beneficiary Account Currency")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Beneficiary Account Currency field.', Comment = '%';
                }
                field("Beneficiary Name"; Rec."Beneficiary Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Beneficiary Name field.', Comment = '%';
                }
                field("Beneficiary Address"; Rec."Beneficiary Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Beneficiary Address field.', Comment = '%';
                }
                field("Beneficiary city"; Rec."Beneficiary city")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Beneficiary city field.', Comment = '%';
                }
                field("Beneficiary Country"; Rec."Beneficiary Country")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Beneficiary Country field.', Comment = '%';
                }
                field("Beneficiary bank id code"; Rec."Beneficiary bank id code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Beneficiary bank id code field.', Comment = '%';
                }
                field("Beneficiary Country code"; Rec."Beneficiary Country code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Beneficiary Country code field.', Comment = '%';
                }
                field("Originator Reference"; Rec."Originator Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Originator Reference field.', Comment = '%';
                }
                field("Payment Description 2"; Rec."Payment Description 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Description 2 field.', Comment = '%';
                }
                field("Payment Description 3"; Rec."Payment Description 3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Description 3 field.', Comment = '%';
                }
                field("Payment code"; Rec."Payment code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment code field.', Comment = '%';
                }
                field("Eft Generated"; Rec."Eft Generated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Eft Generated field.', Comment = '%';
                }
                field("Approved invoice Date"; Rec."Approved invoice Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Approved invoice Date field.', Comment = '%';
                }
                field("Payment Description 1"; Rec."Payment Description 1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Description 1 field.', Comment = '%';
                }
                field("BOU Transaction Type"; Rec."BOU Transaction Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BOU Transaction Type field.', Comment = '%';
                }
                field("Batch number"; Rec."Batch number")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Batch number field.', Comment = '%';
                }
                field("Cr ccy code"; Rec."Cr ccy code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cr ccy code field.', Comment = '%';
                }
                field("Brn code origin acc"; Rec."Brn code origin acc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Brn code origin acc field.', Comment = '%';
                }
                field("Txn code"; Rec."Txn code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Txn code field.', Comment = '%';
                }
                field("Credit Amount"; Rec."Credit Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Credit Amount field.', Comment = '%';
                }
                field("Ultimate ben1"; Rec."Ultimate ben1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ultimate ben1 field.', Comment = '%';
                }
                field("Ultimate ben2"; Rec."Ultimate ben2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ultimate ben2 field.', Comment = '%';
                }
                field("Payment details4"; Rec."Payment details4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment details4 field.', Comment = '%';
                }
                field("Intermediary detail1"; Rec."Intermediary detail1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Intermediary detail1 field.', Comment = '%';
                }
                field("Intermediary detail2"; Rec."Intermediary detail2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Intermediary detail2 field.', Comment = '%';
                }
                field("Intermediary detail3"; Rec."Intermediary detail3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Intermediary detail3 field.', Comment = '%';
                }
                field("Intermediary detail4"; Rec."Intermediary detail4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Intermediary detail4 field.', Comment = '%';
                }
                field(Charges; Rec.Charges)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Charges field.', Comment = '%';
                }
                field("Addl info"; Rec."Addl info")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Addl info field.', Comment = '%';
                }
                field("Acc with inst1"; Rec."Acc with inst1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Acc with inst1 field.', Comment = '%';
                }
                field("Ultimate ben3"; Rec."Ultimate ben3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ultimate ben3 field.', Comment = '%';
                }
                field("Ultimate ben4"; Rec."Ultimate ben4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ultimate ben4 field.', Comment = '%';
                }
                field("Foreign Amount"; Rec."Foreign Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Foreign Amount field.', Comment = '%';
                }
                field("Credit Amt"; Rec."Credit Amt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Credit Amt field.', Comment = '%';
                }
                field(Reversal; Rec.Reversal)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Reversal field.', Comment = '%';
                }
                field("PA Description"; Rec."PA Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PA Description field.', Comment = '%';
                }
                field("PA Debit account"; Rec."PA Debit account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PA Debit account field.', Comment = '%';
                }
                field("PA Debit Account branch"; Rec."PA Debit Account branch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PA Debit Account branch field.', Comment = '%';
                }
                field("PO Beneficiary Name"; Rec."PO Beneficiary Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PO Beneficiary Name field.', Comment = '%';
                }
                field("PO Bank ID Code"; Rec."PO Bank ID Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PO Bank ID Code field.', Comment = '%';
                }
                field("PA Ref Entry No"; Rec."PA Ref Entry No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PA Ref Entry No field.', Comment = '%';
                }
                field("PA AMount"; Rec."PA AMount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PA AMount field.', Comment = '%';
                }
            }
        }
    }
}
