report 50049 "EFT Payment Voucher"
{

    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\EFTPaymentVoucher.rdl';


    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            DataItemTableView = SORTING("Document No.")
                    WHERE(Amount = filter(> 0));
            RequestFilterFields = "Document No.";

            column(Comp_picture; CompInfo.Picture)
            {

            }
            column(CompNmae; CompInfo.Name)
            {

            }
            column(CompAddress; CompInfo.Address)
            {

            }
            column(CompAddress2; CompInfo."Address 2")
            {

            }

            column(Compcity; CompInfo.City)
            {

            }
            column(CompPostcode; CompInfo."Post Code")
            {

            }
            column(Compstate; 'UGANDA')
            {

            }
            column(Compphone; CompInfo."Phone No.")
            {

            }
            column(CompEmail; CompInfo."E-Mail")
            {

            }
            column(Document_No_; "Document No.")
            {

            }
            column(Posting_Date; "Posting Date")
            {

            }
            column(Amount; Amount)
            {

            }
            column(Global_Dimension_1_Code; "Global Dimension 1 Code")
            {

            }
            column(Shortcut_Dimension_7_Code; "Shortcut Dimension 7 Code")
            {

            }
            column(G_L_Account_No_; "G/L Account No.")
            {

            }
            column(AmountInWords; AmountInWords[1])
            {

            }
            column(Description; Description)
            {

            }

            trigger OnAfterGetRecord();
            var
            begin
                grand_total += Amount;

                CLEAR(AmountInWords);
                Check.InitTextVariable;
                Check.FormatNoText3(AmountInWords, Round(grand_total), 'UGX');









            end;


        }
    }


    requestpage
    {
        SaveValues = true;
        layout
        {
            area(Content)
            {
                group(GroupName)
                {


                }
            }
        }


    }
    trigger OnPreReport()
    var
    begin
        CompInfo.Get;
        CompInfo.CalcFields(CompInfo.Picture);
    end;



    var
        myInt: Integer;
        CompInfo: Record "Company Information";
        AmountInWords: array[2] of Text;
        Check: Report 50029;
        grand_total: Decimal;



}
