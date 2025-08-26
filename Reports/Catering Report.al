report 50009 cateringReport
{
    UsageCategory = Administration;
    ApplicationArea = All;
    Caption = 'Catering Report';
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\CateringReport.rdl';

    dataset
    {
        dataitem("Catering Header"; "Catering Header")
        {
            RequestFilterFields = "No.";

            column(CompanyName; CompanyInfo.Name)
            {

            }
            column(No_; "No.")
            {

            }
            column(createddate; createddate)
            {

            }
            column(meetingdate; meetingdate)
            {

            }
            column(meetingTime; meetingTime)
            {

            }
            column(Description_h; Description)
            {

            }
            column(Venue; Venue)
            {

            }
            column("UserID1"; frstapprover)
            {

            }
            column("User_ID2"; secondapprover)
            {

            }
            column("User_ID3"; thirdapprover)
            {

            }
            column(user; userrr)
            {

            }
            column("frstComment"; "1st Reject Comment")
            {

            }
            column("secnd_Reject_Comment"; "2nd Reject Comment")
            {

            }
            column("thrd_Reject_Comment"; "3rd Reject Comment")
            {

            }
            dataitem("Catering Lines"; "Catering Lines")
            {
                DataItemLink = docno = field("No.");
                column(Sno; Sno)
                {

                }
                column(Description; Description)
                {

                }
                column(UnitCost; UnitCost)
                {

                }
                column(quantity; quantity)
                {

                }
                column(NoOfDays; NoOfDays)
                {

                }
                column(servingTime; servingTime)
                {

                }
                column(frststatus; frststatus)
                {

                }
                column(secndstatus; secndstatus)
                {

                }
                column(thirdstatus; thirdstatus)
                {

                }
                column(Amount; Amount)
                {

                }


                trigger OnAfterGetRecord();
                var

                begin
                    Sno := Sno + 1;
                end;
            }
            trigger OnAfterGetRecord()
            begin
                Clear(frstapprover);
                userRec.reset();
                userRec.SetRange("User Name", "Catering Header"."1st Approved/Rejected User ID");
                if userRec.FindFirst() then
                    frstapprover := userRec."Full Name";

                Clear(secondapprover);
                userRec.reset();
                userRec.SetRange("User Name", "Catering Header"."2nd Approved/Rejected User ID");
                if userRec.FindFirst() then
                    secondapprover := userRec."Full Name";

                Clear(thirdapprover);
                userRec.reset();
                userRec.SetRange("User Name", "Catering Header"."3rd Approved/Rejected User ID");
                if userRec.FindFirst() then
                    thirdapprover := userRec."Full Name";

                Clear(userrr);
                userRec.reset();
                userRec.SetRange("User Name", "Catering Header".user);
                if userRec.FindFirst() then
                    userrr := userRec."Full Name";

                if "1st Approved/Rejected Date" <> 0D then
                    frststatus := 'Approved'
                else
                    frststatus := 'Pending';

                if "2nd Approved/Rejected Date" <> 0D then
                    secndstatus := 'Approved'
                else
                    secndstatus := 'Pending';

                if "3rd Approved/Rejected Date" <> 0D then
                    thirdstatus := 'Approved'
                else
                    thirdstatus := 'Pending';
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
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }


    trigger OnPreReport()
    var
    begin
        CompanyInfo.Get;
        Sno := 0;
    end;

    var
        myInt: Integer;
        Sno: Integer;
        CompanyInfo: Record "Company Information";
        userRec: Record User;
        frstapprover: Text;
        secondapprover: Text;
        thirdapprover: Text;
        userrr: Text;
        frststatus: Text;
        secndstatus: Text;
        thirdstatus: Text;
}