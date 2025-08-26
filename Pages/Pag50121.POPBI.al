page 50121 POPBI
{
    ApplicationArea = All;
    Caption = 'POPBI';
    PageType = List;
    SourceTable = "Purchase Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.', Comment = '%';
                }
            }
        }
    }
    // trigger OnOpenPage()
    // var
    //     prh: record "Purch. Rcpt. Header";
    // begin
    //     prh.Reset();
    //     prh.SetRange("Order No.", rec."No.");
    //     if prh.FindFirst() then begin
    //         datediff := evaluate(prh."Posting Date" - rec.SystemCreatedAt);
    //     end;

    // end;

    var
        datediff: integer;
        datetime: datetime;
}
