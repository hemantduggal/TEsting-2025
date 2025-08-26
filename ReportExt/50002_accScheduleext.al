reportextension 50002 "Account Schedule" extends "Account Schedule"
{
    RDLCLayout = 'ReportLayout\AccountSchedule.rdl';
    dataset
    {
        add("Acc. Schedule Line")
        {
            column(compinfo_pic; compinfo.Picture)
            {

            }
        }
    }
    trigger OnPreReport()
    var
    begin
        compinfo.get();
        compinfo.CalcFields(compinfo.Picture);
    end;

    var
        compinfo: record "Company Information";
}
