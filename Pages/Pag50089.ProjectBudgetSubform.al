page 50089 "Project Budget Subform"
{
    Caption = 'Project Budget Subform';
    AutoSplitKey = true;
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Project Budget";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        updatetotal();

                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description 2 field.', Comment = '%';
                }
                field("Budget Amount"; Rec."Budget Amount")
                {
                    ApplicationArea = All;
                    Visible = false;//vishal 05082025
                    ToolTip = 'Specifies the value of the Budget Amount field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        updatetotal;

                    end;
                }
            }
            group(Control43)
            {
                ShowCaption = false;
                Visible = false;//vishal 05082025
                group(Control37)
                {
                    ShowCaption = false;
                    field(Total; Rec.Total)
                    {
                        ApplicationArea = All;
                        Visible = false;

                        ToolTip = 'Specifies the value of the Total field.', Comment = '%';
                    }
                    field("Total  (LCY)"; Rec."Total  (LCY)")
                    {
                        ApplicationArea = All;
                        Visible = false;

                        ToolTip = 'Specifies the value of the Total  (LCY) field.', Comment = '%';
                    }
                    field("Currency Code"; Rec."Currency Code")
                    {
                        ApplicationArea = All;
                        Visible = false;

                        ToolTip = 'Specifies the value of the Currency Code field.', Comment = '%';
                    }
                }
            }
        }
    }


    procedure updatetotal();
    var
        PB: record "Project Budget";
        PC: record Job;
        T1: decimal;
        T2: decimal;
        c: code[20];
    begin
        Pc.Reset();
        pc.SetRange("No.", pc."No.");
        if pc.FindFirst() then begin
            pb.Reset();
            pb.SetRange("Job No", pc."No.");
            if pb.FindFirst() then
                repeat
                    t1 += pb."Budget Amount";
                    t2 += pb."Budget Amount";

                until pb.Next() = 0;
            pb.Total := T1;
            pb."Total  (LCY)" := t2;
            pb."Currency Code" := pc."Currency Code";
            pb.Modify();
        end;

    end;
}
