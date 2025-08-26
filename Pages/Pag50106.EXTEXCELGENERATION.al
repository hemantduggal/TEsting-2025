page 50106 "EFT Excel Generation- EXT"
{
    ApplicationArea = All;
    Caption = '.EXT Excel Generation';//h.d batch1
    PageType = List;
    SourceTable = "EFT Excel Generation";
    SourceTableView = where("BOU Transaction Type" = filter("EXT"));
    UsageCategory = Lists;
    Editable = false;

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
                field("Batch number"; Rec."Batch number")
                {
                    ApplicationArea = all;
                }
                field("Effective Date"; Rec."Effective Date")
                {
                    ApplicationArea = all;
                    caption = 'Value Date';
                }

                field("Cr ccy code"; Rec."Cr ccy code")
                {
                    ToolTip = 'Specifies the value of the Cr ccy code field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Debit Account Currency"; Rec."Debit Account Currency")
                {
                    ApplicationArea = all;
                    Caption = 'Dr CCY code';
                }

                field("Debit Account"; Rec."Debit Account")
                {
                    ApplicationArea = all;
                }
                // field("Foreign Amount"; Rec."Foreign Amount")
                // {
                //     ApplicationArea = all;
                // }

                field("Brn code origin acc"; Rec."Brn code origin acc")
                {
                    ApplicationArea = ALl;
                }
                field("Originator Reference"; Rec."Originator Reference")
                {
                    ApplicationArea = ALl;
                }
                field("Txn code"; Rec."Txn code")
                {
                    ApplicationArea = ALl;
                }
                field("Credit Amount"; Rec."Credit Amt")
                {
                    ApplicationArea = ALl;
                }
                field("Ultimate ben1"; Rec."Ultimate ben1")
                {
                    ToolTip = 'Specifies the value of the Ultimate ben1 field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Ultimate ben2"; Rec."Ultimate ben2")
                {
                    ToolTip = 'Specifies the value of the Ultimate ben2 field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Payment Description 1"; Rec."Payment Description 1")
                {
                    ApplicationArea = ALl;
                }
                field("Payment Description 2"; Rec."Payment Description 2")
                {
                    ApplicationArea = all;
                }
                field("Payment Description 3"; Rec."Payment Description 3")
                {
                    ApplicationArea = all;
                }
                field("Payment details4"; Rec."Payment details4")
                {
                    ToolTip = 'Specifies the value of the Payment details4 field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Intermediary detail1"; Rec."Intermediary detail1")
                {
                    ToolTip = 'Specifies the value of the Intermediary detail1 field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Intermediary detail2"; Rec."Intermediary detail2")
                {
                    ToolTip = 'Specifies the value of the Intermediary detail2 field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Intermediary detail3"; Rec."Intermediary detail3")
                {
                    ToolTip = 'Specifies the value of the Intermediary detail3 field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Intermediary detail4"; Rec."Intermediary detail4")
                {
                    ToolTip = 'Specifies the value of the Intermediary detail4 field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field(Charges; Rec.Charges)
                {
                    ToolTip = 'Specifies the value of the Charges field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Addl info"; Rec."Addl info")
                {
                    ToolTip = 'Specifies the value of the Addl info field.', Comment = '%';
                    ApplicationArea = ALl;
                }
                field("Acc with inst1"; Rec."Acc with inst1")
                {
                    ApplicationArea = all;
                }





                field("Ultimate ben3"; Rec."Ultimate ben3")
                {
                    ToolTip = 'Specifies the value of the Ultimate ben3 field.', Comment = '%';
                    ApplicationArea = ALl;

                }
                field("Ultimate ben4"; Rec."Ultimate ben4")
                {
                    ToolTip = 'Specifies the value of the Ultimate ben4 field.', Comment = '%';
                    ApplicationArea = ALl;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        rec."Credit Amt" := Format(Round(rec."Credit Amount", 1, '='), 0, '<Integer><Decimal>');
    end;
}
