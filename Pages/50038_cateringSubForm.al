page 50038 "Catering SubForm"
{
    PageType = ListPart;
    //UsageCategory = Administration;
    PopulateAllFields = true;
    //ApplicationArea = all;
    SourceTable = "Catering Lines";
    Caption = 'Catering SubForm';
    AutoSplitKey = true;
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Line No."; Rec."Line No.")
                {
                    // ApplicationArea = all;
                    Editable = false;
                    Visible = false;
                }
                field(DocNo; Rec.DocNo)
                {
                    Visible = false;
                }
                field(CateringItem; Rec.CateringItem)
                {
                    Caption = 'Item';
                    ApplicationArea = all;
                    LookupPageId = "Catering Item list";
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                }
                field(UnitCost; Rec.UnitCost)
                {
                    Caption = 'Unit Cost';
                    ApplicationArea = all;
                }
                field(quantity; Rec.quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin

                    end;
                }
                field(NoOfDays; Rec.NoOfDays)
                {
                    Caption = 'No. of Days';
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin

                    end;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                }
                field(servingTime; Rec.servingTime)
                {
                    Caption = 'Time to Serve';
                    ApplicationArea = all;
                }
            }
            // group(Totals)
            // {
            //     field("Total Amount"; total)
            //     {
            //         Editable = false;
            //         ApplicationArea = all;
            //     }
            // }
        }
    }

    // procedure calcu()
    // begin
    //     Clear(total);
    //     lines.Reset();
    //     lines.SetRange(DocNo, Rec.DocNo);
    //     if lines.FindFirst() then
    //         repeat
    //             total += lines.UnitCost * lines.quantity * lines.NoOfDays;
    //         until lines.Next() = 0;
    // end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.quantity := 1;
        Rec.NoOfDays := 1;
    end;

    trigger OnAfterGetRecord()
    begin

    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        head.SetRange("No.", Rec."DocNo");
        if head.FindFirst() then
            head.TestField("User", UserId);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        head.SetRange("No.", Rec."DocNo");
        if head.FindFirst() then
            head.TestField("User", UserId);
    end;

    trigger OnOpenPage()
    begin

    end;

    var
        total: Decimal;
        head: Record "Catering Header";
}