report 50051 encumbered1
{
    Caption = 'Encumberance report-N';
    UsageCategory = Administration;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\encumbered.rdl';
    dataset
    {
        dataitem("Encumerance Buffer Table"; "Encumerance Buffer Table")
        {
            //RequestFilterFields = "Document Type", status;
            column(CompanyName; CompanyInfo.Name)
            {

            }
            column(Companyadd; CompanyInfo.Address)
            {

            }
            column(Companyadd2; CompanyInfo."Address 2")
            {

            }
            column(Companycity; CompanyInfo.City)
            {

            }
            column(Companypicture; CompanyInfo.Picture)
            {

            }
            column(No_; "No")
            {

            }
            column(Document_No_; "Document No.")
            {

            }
            column(Order_Date; encumdate)
            {

            }
            column(Description; Description)
            {

            }
            column(Amount; Amount)
            {

            }
            trigger OnAfterGetRecord()
            var
                purhead: Record "Purchase Header";
                puline: record "Purchase Line";
            begin
                // purhead.Reset();
                // purhead.SetRange("Document Type", "PuLine"."Document Type");
                // purhead.SetRange("No.", "PuLine"."Document No.");
                // if purhead.FindFirst() then
                //     encumdate := purhead.encumdate;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                field(edms; edms)
                {
                    Caption = 'Save Document';
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    var
                        FileName: Text[100];
                        // EDMSLin1: DotNet EDMSL;
                        Resp: Text[2999];
                    begin
                        FileName := 'D:\Upload\' + 'Upload' + '.pdf';
                        REPORT.SaveAsPdf(REPORT::encumbered, FileName, "Encumerance Buffer Table");
                        // EDMSLin1 := EDMSLin1.EDMSUpload();
                        // Resp := EDMSLin1.UploadFile('1040', '7', FileName, 'BC200', 'encumbered');
                        Message(Resp);
                    end;
                }
            }
        }
    }
    trigger OnPreReport()
    begin
        companyinfo.get();
        companyinfo.CalcFields(Picture);
    end;

    var
        companyinfo: Record "Company Information";
        edms: Label 'Click to Save';
    // encumdate: DateTime;
}