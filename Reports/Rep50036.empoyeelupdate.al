report 50040 "empoyee lupdate"
{
    ApplicationArea = All;
    Caption = 'empoyee lupdate';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    Permissions = tabledata 5200 = rimd;
    dataset
    {
        dataitem(Employee; Employee)
        {
            trigger OnPreDataItem()

            begin
                genled.Get();
                dimcode[1] := genled."Shortcut Dimension 1 Code";
                dimcode[2] := genled."Shortcut Dimension 2 Code";
                dimcode[3] := genled."Shortcut Dimension 3 Code";
                dimcode[4] := genled."Shortcut Dimension 4 Code";
                dimcode[5] := genled."Shortcut Dimension 5 Code";
                dimcode[6] := genled."Shortcut Dimension 6 Code";
                dimcode[7] := genled."Shortcut Dimension 7 Code";
                dimcode[8] := genled."Shortcut Dimension 8 Code";
                dimcode[9] := genled."Shortcut Dimension 9";
                dimcode[10] := genled."Shortcut Dimension 10";

                value[1] := '160500';
                value[2] := '00000';
                value[3] := '1';
                value[4] := '002';
                value[5] := '1310100100';
                value[6] := '0000';
                value[7] := '460081 ';
                value[8] := '000';
                value[9] := '00000';
                value[10] := '0000000000';
            end;

            trigger OnAfterGetRecord()
            begin
                dim.Reset();
                dim.SetRange("Table ID", 5200);
                dim.SetRange("No.", Employee."No.");
                if dim.FindFirst() then
                    dim.DeleteAll();
                Clear(i);
                for i := 1 to 10 do begin
                    dim.Init();
                    dim.Validate("Table ID", 5200);
                    dim.Validate("No.", Employee."No.");
                    dim.Validate("Dimension Code", dimcode[i]);
                    dim.Insert();
                    dim.Validate("Parent Type", dim."Parent Type"::Employee);
                    dim.validate("Dimension Value Code", value[i]);
                    dim.modify();
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        i: Integer;
        emp: Record Employee;
        dim: Record "Default Dimension";
        dimcode: array[10] of Code[20];
        value: array[10] of Code[20];
        genled: Record "General Ledger Setup";
}
