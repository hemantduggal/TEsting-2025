report 50057 "Supplier Bank Acc.Info Report"
{

    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\SupplierBankinfo.rdl';


    dataset
    {
        dataitem(Vendor; Vendor)
        {
            DataItemTableView = where(status = filter(Approved));

            column(Name; Name)
            {

            }
            column(comppic; CompanyInfo.Picture)
            {

            }
            column(No_; "No.")
            {

            }
            column(CompanyName; CompanyInfo.Name)
            {

            }

            column(SystemCreatedBy; VSystemCreatedBy)
            {

            }

            column(currency; "currency code")
            {

            }

            column(SystemCreatedAt; SystemCreatedAt)
            {

            }
            column(SystemModifiedBy; VSystemModifiedBy)
            {

            }
            column(SystemModifiedAt; SystemModifiedAt)
            {

            }


            dataitem("Vendor Bank Account"; "Vendor Bank Account")
            {
                DataItemLink = "Vendor No." = field("No.");

                column(bankName; Name)
                {

                }
                column(Address_2; "Address 2")
                {

                }
                column(Bank_Account_No_; "Bank Account No.")
                {

                }
            }
            trigger OnAfterGetRecord()
            begin
                user.Reset();
                if user.Get(Vendor.SystemModifiedBy) then
                    vSystemModifiedBy := user."User Name";

                if user.Get(Vendor.SystemCreatedBy) then
                    vSystemCreatedBy := user."User Name";
            end;
        }
    }
    trigger OnPreReport()
    var
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;

    var
        CompanyInfo: Record "Company Information";
        user: record User;
        vSystemCreatedBy: code[20];
        vSystemModifiedBy: code[20];

    procedure GetUserNameFromSecurityId(UserSecurityID: Guid): Code[50]
    var
        User: Record User;
    begin
        User.Get(UserSecurityID);
        exit(User."User Name");
    end;



}