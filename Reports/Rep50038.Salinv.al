report 50038 Salinv
{
    ApplicationArea = All;
    Caption = 'Salinv';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\SalaryinvoiceNew.rdl';
    dataset
    {
        dataitem(EmployeeLedgerEntry; "Employee Ledger Entry")
        {
            column(Sno; sno)
            { }
            column(FromDate; FromDate)
            {

            }

            column(ToDate; ToDate)
            {

            }
            column(CompanyName; CompanyInfo.Name)
            {

            }
            column(comppic; CompanyInfo.Picture)
            {

            }
            column(Empname; emp.FullName) { }
            column(Amount; Amount) { }
            column(EmployeeNo; "Employee No.")
            {
            }
            column(Description; Description)
            { }
            column(PostingDate; "Posting Date")
            {
            }
            column(DocumentType; "Document Type")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            trigger OnAfterGetRecord()
            begin
                sno := sno + 1;
                if emp.Get("Employee No.") then;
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
                    field(startdate; FromDate)
                    {
                        Caption = 'Start Date';
                        ApplicationArea = all;
                    }
                    field(Enddate; ToDate)
                    {
                        Caption = 'End Date';
                        ApplicationArea = all;
                    }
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
    trigger OnPreReport()
    begin

        sno := 0;
        // CompanyInfo.GET;
        // CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;

    var
        sno: Integer;
        emp: record Employee;
        CompanyInfo: Record "Company Information";
        FromDate: Date;
        ToDate: Date;
}
